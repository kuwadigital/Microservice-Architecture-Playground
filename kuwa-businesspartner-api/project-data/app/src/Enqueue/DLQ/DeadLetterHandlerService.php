<?php

namespace App\Enqueue\DLQ;

use Interop\Queue\Context;
use Interop\Queue\Message;
use Interop\Queue\Processor;
use Psr\Log\LoggerInterface;
use Throwable;

class DeadLetterHandlerService
{
    private Context $context;
    private LoggerInterface $logger;
    private string $dlqTopicName;

    public function __construct(Context $context, LoggerInterface $logger, string $dlqTopicName ="enqueue.kuwa_businesspartner_api.failed")
    {
        $this->context = $context;
        $this->logger = $logger;
        $this->dlqTopicName = $dlqTopicName;
    }

    public function handle(Message $originalMessage, Throwable $exception, int $attempts): void
    {
        $this->logger->error('Sending message to DLQ: ' . $exception->getMessage(), [
            'attempts' => $attempts,
        ]);

        $dlqMessage = $this->context->createMessage(
            $originalMessage->getBody(),
            $originalMessage->getProperties(),
            array_merge($originalMessage->getHeaders(),[
                'retry_attempts' => $attempts,
                'error' => $exception->getMessage(),
            ])
        );

        $queue = $this->context->createQueue($this->dlqTopicName);
        $producer = $this->context->createProducer();
        $producer->send($queue, $dlqMessage);
    }
}
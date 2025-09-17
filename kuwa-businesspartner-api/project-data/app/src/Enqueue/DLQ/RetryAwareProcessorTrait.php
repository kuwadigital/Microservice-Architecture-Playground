<?php

namespace App\Enqueue\DLQ;

use Interop\Queue\Context;
use Interop\Queue\Message;
use Interop\Queue\Processor;

trait RetryAwareProcessorTrait
{
    private int $maxAttempts = 3;

    public function handleWithRetry(Message $message, Context $context, callable $handler): string
    {
        try {
            $handler($message);
            return Processor::ACK;
        } catch (\Throwable $e) {
            $attempts = (int) $message->getHeader('retry_attempts', 0);

            if ($attempts >= $this->maxAttempts) {
                $this->dlqHandler->handle($message, $e, $attempts);
                return Processor::ACK;
            }

            $message->setHeader('retry_attempts', $attempts + 1);
            return Processor::REQUEUE;
        }
    }
}
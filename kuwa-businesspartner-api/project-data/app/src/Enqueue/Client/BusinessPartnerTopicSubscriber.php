<?php

namespace App\Enqueue\Client;

use App\Enqueue\DLQ\DeadLetterHandlerService;
use App\Enqueue\DLQ\RetryAwareProcessorTrait;
use Enqueue\Client\TopicSubscriberInterface;
use Interop\Queue\Context;
use Interop\Queue\Message;
use Interop\Queue\Processor;


class BusinessPartnerTopicSubscriber implements Processor, TopicSubscriberInterface 
{

    use RetryAwareProcessorTrait;


    private DeadLetterHandlerService $dlqHandler;

    protected function getDlqHandler(): DeadLetterHandlerService
    {
        return $this->dlqHandler;
    }

    public function __construct(DeadLetterHandlerService $dlqHandler)
    {
        $this->dlqHandler = $dlqHandler;
    }

    public function process(Message $message, Context $context):string|object
    {
        return $this->handleWithRetry($message, $context, function (Message $msg) {
            $data = json_decode($msg->getBody(), true);

            // if (empty($data['name'])) {
                throw new \RuntimeException('Missing name field');
            // }

            // business logic...
        });
        
       
    }

    public static function getSubscribedTopics(): string|array
    {
        return ['dev.business_partner.events'];
    }
}
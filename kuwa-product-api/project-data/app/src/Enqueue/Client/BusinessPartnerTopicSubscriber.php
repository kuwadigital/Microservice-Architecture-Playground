<?php

namespace App\Enqueue\Client;

use Enqueue\Client\TopicSubscriberInterface;
use Interop\Queue\Context;
use Interop\Queue\Message;
use Interop\Queue\Processor;


class BusinessPartnerTopicSubscriber implements Processor, TopicSubscriberInterface 
{
    public function process(Message $message, Context $context)
    {
        // Process the message here
        echo "\n";
        echo "\n";
        echo $message->getBody();

        return self::ACK;
        // return self::REJECT; // when the message is broken
        // return self::REQUEUE; // the message is fine but you want to postpone processing
       
    }

    public static function getSubscribedTopics()
    {
        return ['dev.business_partner.events'];
    }
}
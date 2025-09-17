<?php

namespace App\Command;

use Enqueue\RdKafka\RdKafkaProducer;
use Symfony\Component\Console\Attribute\AsCommand;
use Symfony\Component\Console\Command\Command;
use Symfony\Component\Console\Input\InputArgument;
use Symfony\Component\Console\Input\InputInterface;
use Symfony\Component\Console\Input\InputOption;
use Symfony\Component\Console\Output\OutputInterface;
use Symfony\Component\Console\Style\SymfonyStyle;
use Enqueue\Client\Message;
use Enqueue\Client\ProducerInterface;
use Enqueue\SimpleClient\SimpleClient;

#[AsCommand(
    name: 'test-kafka',
    aliases: ['tf'],
    description: 'Add a short description for your command',
)]
class TestKafkaCommand extends Command
{
    public function __construct( protected ProducerInterface $producer )
    {
        parent::__construct();
    }


    protected function configure(): void
    {
        $this
            ->addArgument('message', InputArgument::REQUIRED, 'event message')
        ;
    }

    protected function execute(InputInterface $input, OutputInterface $output): int
    {
        /** @var ProducerInterface $producer **/
        $producer = $this->producer;
        
        $messageBody =  $input->getArgument('message');
        $producer->sendEvent('dev.business_partner.events',new Message( $messageBody, [],[]) );

        $output->writeln("Message Sent");
        return Command::SUCCESS;
    }
}

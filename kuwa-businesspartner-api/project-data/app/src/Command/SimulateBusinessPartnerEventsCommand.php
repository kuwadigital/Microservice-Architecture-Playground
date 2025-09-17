<?php

namespace App\Command;

use App\Entity\BusinessPartner;
use Doctrine\ORM\EntityManagerInterface;
use Enqueue\Client\ProducerInterface;
use Faker\Factory;
use Symfony\Component\Console\Attribute\AsCommand;
use Symfony\Component\Console\Command\Command;
use Symfony\Component\Console\Input\InputInterface;
use Symfony\Component\Console\Output\OutputInterface;
use Symfony\Component\Console\Style\SymfonyStyle;
use Enqueue\Client\Message;
use Symfony\Component\Console\Input\InputArgument;

#[AsCommand(
    name: 'app:simulate:business-partner:event',
    description: 'Seed random BusinessPartner data into the database',
)]
class SimulateBusinessPartnerEventsCommand extends Command
{
    private EntityManagerInterface $entityManager;
    private $faker;

    public function __construct(EntityManagerInterface $entityManager, protected ProducerInterface $producer)
    {
        parent::__construct();
        $this->entityManager = $entityManager;
        $this->faker = Factory::create('de_DE');
    }



    protected function configure(): void
    {
        $this
            ->addArgument('eventType', InputArgument::REQUIRED, 'The type of event: CREATE, DELETE, or UPDATE')
            ->addArgument('number', InputArgument::REQUIRED, 'Number of business partners to simulate');
    }



    protected function execute(InputInterface $input, OutputInterface $output): int
    {
        $io = new SymfonyStyle($input, $output);

        $eventType = strtoupper($input->getArgument('eventType'));
        $count = (int) $input->getArgument('number');
    
        $validTypes = ['CREATE', 'DELETE', 'UPDATE'];

        if (!in_array($eventType, $validTypes)) {
            $io->error("Invalid event type '$eventType'. Allowed values are: " . implode(', ', $validTypes));
            return Command::FAILURE;
        }

        $io->title("Simulating $eventType event(s) for $count BusinessPartner(s)...");
        return match ($eventType) {
            "CREATE" => $this->executeCreateBusinessPartner($count, $io),
            "UPDATE" => $this->executeUpdateBusinessPartner($count, $io),
            "DELETE" => $this->executeDeleteBusinessPartner($count, $io),
        };
    }




    protected function executeUpdateBusinessPartner(int $count , SymfonyStyle $io){
        // Fetch random business partners
        $businessPartners =  $this->entityManager->getRepository(BusinessPartner::class)
            ->createQueryBuilder('bp')
            ->setMaxResults($count)
            ->getQuery()
            ->getResult()
        ;
    
        if (empty($businessPartners)) {
            $io->warning('No business partners found to update.');
            return;
        }
    
        foreach ($businessPartners as $businessPartner) {
            // Toggle status: 1 -> 0, 0 -> 1
            $newStatus = $businessPartner->getStatus() === 1 ? 0 : 1;
            $businessPartner->setStatus($newStatus);
    
            // Persist the change
            $this->entityManager->persist($businessPartner);
    
            $io->success(sprintf(
                'Updated Business Partner ID %d to status %d',
                $businessPartner->getId(),
                $newStatus
            ));
        }
    
        // Flush changes to the database
        $this->entityManager->flush();
    
        $io->success(sprintf('Successfully updated %d business partners.', count($businessPartners)));
    }



    protected function executeDeleteBusinessPartner(int $count , SymfonyStyle $io){
        $businessPartners = $this->entityManager->getRepository(BusinessPartner::class)->findAll();
        $randomBusinessPartners = array_rand($businessPartners, $count);

        foreach ($randomBusinessPartners as $index) {
            $this->entityManager->wrapInTransaction(function () use ($businessPartners, $io, $randomBusinessPartners, $index) {
                $businessPartner = $businessPartners[$index];
                $this->entityManager->remove($businessPartner);

                // dispatch event to so that other services (like kuwa-datasync-api) can listen to it 
                $io->note("Dispatching BusinessPartnerDeletedEvent event to dev.business_partner.events");
                $this->producer->sendEvent('dev.business_partner.events', new Message("DELETED", ["businessPartnerNr" => $businessPartner->getBusinessPartnerNr()], ['type' => 'BusinessPartnerDeletedEvent']));
                $io->note("Successfully Dispatched BusinessPartnerDeletedEvent event to dev.business_partner.events");
            });
        
        }

        $io->success("$count BusinessPartner records have been deleted from the database.");
        return Command::SUCCESS;
    }




    protected function executeCreateBusinessPartner(int $count , SymfonyStyle $io): int{

        $io->success("Seeding $count BusinessPartner into the database.");
        for ($i = 0; $i < $count; $i++) {
            $this->entityManager->wrapInTransaction(function (EntityManagerInterface $entityManager) use ($io) {
                $businessPartner = new BusinessPartner();
                $businessPartner->setBusinessPartnerNr($this->faker->unique()->numerify('BP#######'))
                    ->setName1($this->faker->company())
                    ->setName2($this->faker->companySuffix())
                    ->setStreet($this->faker->streetName())
                    ->setHouseNo($this->faker->buildingNumber())
                    ->setZip($this->faker->postcode())
                    ->setCity($this->faker->city())
                    ->setCountry($this->faker->country())
                    ->setLanguage($this->faker->languageCode())
                    ->setTelefon($this->faker->phoneNumber())
                    ->setFax($this->faker->phoneNumber())
                    ->setEMail($this->faker->email())
                    ->setStatus($this->faker->numberBetween(0, 1))
                    ->setLongitude($this->faker->longitude())
                    ->setLatitude($this->faker->latitude())
                    ->setSector($this->faker->randomElement([ 'Finance', 'Healthcare', 'Technology', 'Retail', 'Education' ]))
                    ->setSearchTerm1($this->faker->word()) // Add this line
                    ->setSearchTerm2($this->faker->word()) // Add this line
                    ->setUri($this->faker->url())
                    ->setVat($this->faker->word())
                    ->setTax($this->faker->word())
                    ->setIban($this->faker->iban())
                    ->setSwift($this->faker->swiftBicNumber())
                    ->setInstitute($this->faker->word())
                    ->setJurisdiction($this->faker->word())
                    ->setBankName($this->faker->word())
                    ->setIdnumber($this->faker->randomNumber(5))
                    ->setZrValidFrom($this->faker->dateTime())
                    ->setZrValidTo($this->faker->dateTime())
                ;
                $entityManager->persist($businessPartner);

                // dispatch event to so that other services (like kuwa-datasync-api) can listen to it 
                $io->note("Dispatching BusinessPartnerCreatedEvent event to  dev.business_partner.events");
                $this->producer->sendEvent('dev.business_partner.events', new Message("CREATED", ["businessPartnerNr" => $businessPartner->getBusinessPartnerNr()], [ 'type' => 'BusinessPartnerCreatedEvent' ]));
                $io->note("Successfully Dispatched BusinessPartnerCreatedEvent event to  dev.business_partner.events");
            });
        }

        $io->success("$count BusinessPartner records have been seeded into the database.");

        return Command::SUCCESS;
    }
}
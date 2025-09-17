<?php

namespace App\State;

use ApiPlatform\Metadata\Operation;
use ApiPlatform\State\ProcessorInterface;
use App\Entity\BusinessPartner;
use App\Saga\BusinessPartnerSync\Step\DataSyncApiStep;
use App\Saga\BusinessPartnerSync\Step\Ext2ProviderApiStep;
use App\Saga\BusinessPartnerSync\Step\ExtProviderApiStep;
use Symfony\Component\DependencyInjection\Attribute\Autowire;
use Symfony\Component\Workflow\WorkflowInterface;
use KUWA\Saga\Context\SagaContext;
use KUWA\Saga\Orchestrator\SequentialSagaOrchestrator;

class BusinessPartnerStateProcessor implements ProcessorInterface
{

    public function __construct(
        #[Autowire(service: 'api_platform.doctrine.orm.state.persist_processor')]
        private ProcessorInterface $persistProcessor,
        #[Autowire(service: 'api_platform.doctrine.orm.state.remove_processor')]
        private ProcessorInterface $removeProcessor,
        private  WorkflowInterface $businessPartnerSyncStateMachine,
        private  SequentialSagaOrchestrator $sequentialSagaOrchestrator
    )
    {
    }

    public function process(mixed $data, Operation $operation, array $uriVariables = [], array $context = []): ?BusinessPartner
    {

        // Let API Platform persist it first (with Doctrine)
        $result = $this->persistProcessor->process($data, $operation, $uriVariables, $context);
        
        // build the saga context which will be passed to all steps in the saga
        $sagaContext = new SagaContext();
        $sagaContext->set('businessPartner', $data);
        $sagaContext->set('workflow', $this->businessPartnerSyncStateMachine);
        $sagaContext->setSagaName('business_partner_sync');

        
        $this->sequentialSagaOrchestrator->addStep(new DataSyncApiStep());  // first sync to datasync api  
        $this->sequentialSagaOrchestrator->addStep(new ExtProviderApiStep()); // sync to an external provider api
        $this->sequentialSagaOrchestrator->addStep(new Ext2ProviderApiStep()); // sync to another external provider api 

        // start the saga
        // saga if any error happens in a step's execute method, 
        // the backward method will be called to rollback any changes
        $this->sequentialSagaOrchestrator->execute($sagaContext);


        // Optional flush in case saga updates state
        return $result;
    }
}

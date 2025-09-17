<?php

namespace App\Saga\BusinessPartnerSync\Step;

use KUWA\Saga\Step\SagaStep;
use KUWA\Saga\Context\SagaContext;

// TODO: All saga steps should be idempotent and not depend on each other
// TODO: Idempotent means that the steps can be executed in any order and still produce the same result

class DataSyncApiStep extends SagaStep
{
    public function getName(): string
    {
        return 'datasyncapi';
    }

    public function execute(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'to_extproviderapi')) {
            //TODO: sync data here to datasync api and apply transition to next stage
            
            $workflow->apply($partner, 'to_extproviderapi');
        }
    }

    public function compensate(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'fail_datasyncapi')) {
            // TODO rollback any changes made in the execute method
            // remove the data from datasync api if it was created - use the business partner number and get endpoint to check for existence before calling the delete
            // update sync status to fail_datasyncapi so it can be retried manually
            $workflow->apply($partner, 'fail_datasyncapi');

            if ($workflow->can($partner, 'to_datasyncapi_retry')) {
                $workflow->apply($partner, 'to_datasyncapi_retry');
            }

        }
    }
}

<?php

namespace App\Saga\BusinessPartnerSync\Step;

use KUWA\Saga\Step\SagaStep;
use KUWA\Saga\Context\SagaContext;

// TODO: All saga steps should be idempotent and not depend on each other
// TODO: Idempotent means that the steps can be executed in any order and still produce the same result


class ExtProviderApiStep extends SagaStep
{
    public function getName(): string
    {
        return 'ExtProviderApiStep';
    }

    public function execute(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'to_ext2provider')) {
            // use DB Transactions so status only updates when external sync is successfull
            $workflow->apply($partner, 'to_ext2provider');
            //TODO: sync data here to datasync api and apply transition to next stage
        }
    }

    /**
     * rollback changes made by the execute method
     * @param \KUWA\Saga\Context\SagaContext $context
     * @return void
     */
    public function compensate(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'fail_extprovider')) {
            // TODO rollback any changes made in the execute method
            // remove the data from datasync api if it was created - use the business partner number and get endpoint to check for existence before calling the delete
            // update sync status to fail_extprovider so it can be retried manually
            $workflow->apply($partner, 'fail_extprovider');

            if ($workflow->can($partner, 'to_extprovider_retry')) {
                $workflow->apply($partner, 'to_extprovider_retry');
            }
        }
    }
}

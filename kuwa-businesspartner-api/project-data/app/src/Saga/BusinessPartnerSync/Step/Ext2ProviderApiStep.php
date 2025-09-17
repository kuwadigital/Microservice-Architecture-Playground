<?php

namespace App\Saga\BusinessPartnerSync\Step;

use KUWA\Saga\Step\SagaStep;
use KUWA\Saga\Context\SagaContext;

// TODO: All saga steps should be idempotent and not depend on each other
// TODO: Idempotent means that the steps can be executed in any order and still produce the same result

class Ext2ProviderApiStep extends SagaStep
{
    public function getName(): string
    {
        return 'Ext2ProviderApiStep';
    }

    public function execute(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'to_completed')) {
            // TODO: use db transaction so that status only updates when external sync is successfull
            $workflow->apply($partner, 'to_completed');
            //TODO: sync data here to ext2provider api and apply transition to next stage
        }
    }

    public function compensate(SagaContext $context): void
    {
        $partner = $context->get('businessPartner');
        $workflow = $context->get('workflow');

        if ($workflow->can($partner, 'fail_ext2provider')) {
            // TODO rollback any changes made in the execute method
            // remove the data from datasync api if it was created - use the business partner number and get endpoint to check for existence before calling the delete
            // update sync status to fail_ext2provider so it can be retried manually
            $workflow->apply($partner, 'fail_ext2provider');

            if ($workflow->can($partner, 'to_ext2provider_retry')) {
                $workflow->apply($partner, 'to_ext2provider_retry');
            }

        }
    }
}

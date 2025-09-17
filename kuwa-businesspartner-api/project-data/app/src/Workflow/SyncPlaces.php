<?php

namespace App\Workflow;

use App\Enum\BusinessPartnerSyncStatus;

final class SyncPlaces
{
    public const PENDING_DATASYNC = BusinessPartnerSyncStatus::PendingDataSync->value;
    public const PENDING_EXTPROVIDER = BusinessPartnerSyncStatus::PendingExtProviderSync->value;
    public const PENDING_EXT2PROVIDER = BusinessPartnerSyncStatus::PendingExt2ProviderSync->value;
    public const COMPLETED = BusinessPartnerSyncStatus::SyncCompleted->value;
    public const FAIL_DATASYNC = BusinessPartnerSyncStatus::FailedDataSync->value;
    public const FAIL_EXTPROVIDER = BusinessPartnerSyncStatus::FailedExtProviderSync->value;
    public const FAIL_EXT2PROVIDER = BusinessPartnerSyncStatus::FailedExt2ProviderSync->value;
}

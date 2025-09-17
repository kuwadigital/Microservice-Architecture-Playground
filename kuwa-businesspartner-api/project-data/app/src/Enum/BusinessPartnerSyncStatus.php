<?php

namespace App\Enum;

enum BusinessPartnerSyncStatus: string
{
    case PendingDataSync = 'pending-datasyncapi-sync';
    case PendingExtProviderSync = 'pending-extproviderapi-sync';
    case PendingExt2ProviderSync = 'pending-ext2provider-sync';
    case SyncCompleted = 'sync-completed';
    case FailedDataSync = 'pending-datasyncapi-sync-failed';
    case FailedExtProviderSync = 'pending-extproviderapi-sync-failed';
    case FailedExt2ProviderSync = 'pending-ext2provider-sync-failed';
}

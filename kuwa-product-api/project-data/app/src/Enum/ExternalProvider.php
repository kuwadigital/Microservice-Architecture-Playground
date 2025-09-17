<?php

namespace App\Enum;

use Elao\Enum\Attribute\EnumCase;
use Elao\Enum\Attribute\ReadableEnum;
use Elao\Enum\ReadableEnumInterface;
use Elao\Enum\ReadableEnumTrait;


#[ReadableEnum(
    prefix: 'externalProvider.',
    //    useValueAsDefault: true,
)]
enum ExternalProvider: string implements ReadableEnumInterface
{
    use ReadableEnumTrait;

    #[EnumCase('HQ')]
    case HQ = 'HQ';

    #[EnumCase('NONE')]
    case NONE = 'NONE';
}

<?php

namespace App\Doctrine\Orm\Extension;

use ApiPlatform\Doctrine\Orm\Extension\QueryCollectionExtensionInterface;
use ApiPlatform\Doctrine\Orm\Extension\QueryItemExtensionInterface;
use ApiPlatform\Doctrine\Orm\Util\QueryNameGeneratorInterface;
use ApiPlatform\Metadata\Operation;
use Doctrine\ORM\QueryBuilder;
use Symfony\Bundle\SecurityBundle\Security;

final class UserResourceScopeExtension implements QueryCollectionExtensionInterface, QueryItemExtensionInterface
{
    public function __construct(
        private Security $security,
    ) {
    }

    public function applyToCollection(QueryBuilder $queryBuilder, QueryNameGeneratorInterface $queryNameGenerator, string $resourceClass, Operation $operation = null, array $context = []): void
    {
        $this->addWhere($queryBuilder, $queryNameGenerator, $resourceClass);
    }

    public function applyToItem(QueryBuilder $queryBuilder, QueryNameGeneratorInterface $queryNameGenerator, string $resourceClass, array $identifiers, Operation $operation = null, array $context = []): void
    {
        $this->addWhere($queryBuilder, $queryNameGenerator, $resourceClass);
    }

    private function addWhere(QueryBuilder $queryBuilder, QueryNameGeneratorInterface $queryNameGenerator, string $resourceClass): void
    {
        $user = $this->security->getUser();

        if (null == $user) {
            return;
        }

        $permissions = $user->getPermissions();

        // we limit the business partners the user can see based on the resource scope set
        $userBusinessPartnerResourceScope = array_filter($permissions, fn ($resource) => $resource->getName() == "BusinessPartner");
        $userBusinessPartnerResourceScope = !empty($userBusinessPartnerResourceScope) ? end($userBusinessPartnerResourceScope)->getScopes() : [];

        // determine the country from the given user resource scope e.g "read_bp_de"
        $scopeBusinessPartnerCountryList = [];
        foreach ($userBusinessPartnerResourceScope as $scope) {
            if (preg_match('/^filter_read_(\w{2})$/', $scope, $matches)) {
                $scopeBusinessPartnerCountryList[] =strtoupper($matches[1]);
            }
        }

        return;
    }
}

<?php

namespace App\Doctrine\Orm\Extension;

use ApiPlatform\Doctrine\Orm\Extension\QueryCollectionExtensionInterface;
use ApiPlatform\Doctrine\Orm\Extension\QueryItemExtensionInterface;
use ApiPlatform\Doctrine\Orm\Util\QueryNameGeneratorInterface;
use ApiPlatform\Metadata\Operation;
use App\Entity\BusinessPartner;
use App\Repository\BusinessPartnerRepository;
use Doctrine\ORM\QueryBuilder;
use Symfony\Bundle\SecurityBundle\Security;

final class UserResourceScopeExtension implements QueryCollectionExtensionInterface, QueryItemExtensionInterface
{
    public function __construct(
        private Security $security,
        private BusinessPartnerRepository $businessPartnerRepository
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

        $rootAlias = $queryBuilder->getRootAliases()[0];
        switch ($resourceClass) {
            case BusinessPartner::class:
                if (!empty($scopeBusinessPartnerCountryList)) {
                    $queryBuilder
                        ->andWhere(sprintf('%s.country IN (:countryList)', $rootAlias))
                        ->setParameter('countryList', $scopeBusinessPartnerCountryList)
                    ;
                    return;
                }
                break;
            default:
                return;
        }

        return;
    }
}

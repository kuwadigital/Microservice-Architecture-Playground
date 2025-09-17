<?php

namespace App\Entity;

use ApiPlatform\Doctrine\Orm\Filter\DateFilter;
use ApiPlatform\Doctrine\Orm\Filter\ExistsFilter;
use ApiPlatform\Doctrine\Orm\Filter\SearchFilter;
use ApiPlatform\Metadata\ApiFilter;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use ApiPlatform\Metadata\Patch;
use App\Repository\LicenseRepository;
use DateTimeInterface;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;


#[ORM\Entity(repositoryClass: LicenseRepository::class)]
#[ApiResource(
    operations: [
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'license:collection:get' ] ]
        ),
        new Get(
            normalizationContext: [ 'groups' => [ 'license:item:get' ] ]
        ),
        new Patch(
            normalizationContext: [ 'groups' => [ 'license:item:get' ] ],
            denormalizationContext: [ 'groups' => [ 'license:item:patch' ] ],
        )
    ],
    extraProperties: [ 'standard_put' => true, ],
)]
#[ApiFilter(DateFilter::class, properties: [ 'updatedAt', 'createdAt' ])]
#[ApiFilter(SearchFilter::class, properties: [
    'keycloakUserUuid' => 'exact',
    'subscription.orderItem.product.name' => 'partial',
    'subscription.orderItem.product.productUuid' => 'exact',
    'subscription.orderItem.product.externalArticleNumber' => 'exact',
    'subscription.orderItem.order.businessPartnerNr' => 'exact'
])]
#[ApiFilter(ExistsFilter::class, properties: [ 'keycloakUserUuid'])]

class License
{

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'license:collection:get',
        'license:item:get',
        'orderitem:item:get',
    ])]
    private ?DateTimeInterface $deletedAt = null;

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'license:collection:get',
        'license:item:get',
        'license:item:patch',
        'orderitem:item:get',
    ])]
    private ?DateTimeInterface $invalidAt = null;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255, unique: true)]
    #[Groups([
        'license:item:get',
        'subscription:item:get',
        'orderitem:item:get',
    ])]
    private ?string $licenseKey = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'license:collection:get',
        'license:item:get',
        'license:item:patch',
        'orderitem:item:get',
        'subscription:item:get',
    ])]
    private ?string $keycloakUserUuid = null;

    #[ORM\ManyToOne(inversedBy: 'licenses', cascade: [ 'persist' ])]
    #[ORM\JoinColumn(nullable: true)]
    #[Groups([
        'license:item:get',
    ])]
    private ?Subscription $subscription = null;

    #[ORM\Column(nullable: true)]
    private ?\DateTimeImmutable $lastSyncAt = null;



    public function getDeletedAt(): ?DateTimeInterface
    {
        return $this->deletedAt;
    }

    public function setDeletedAt(?DateTimeInterface $deletedAt): static
    {
        $this->deletedAt = $deletedAt;
        return $this;
    }

    public function getInvalidAt(): ?DateTimeInterface
    {
        return $this->invalidAt;
    }

    public function setInvalidAt(?DateTimeInterface $invalidAt): static
    {
        $this->invalidAt = $invalidAt;
        return $this;
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getLicenseKey(): ?string
    {
        return $this->licenseKey;
    }

    public function setLicenseKey(string $licenseKey): static
    {
        $this->licenseKey = $licenseKey;

        return $this;
    }

    public function getKeycloakUserUuid(): ?string
    {
        return $this->keycloakUserUuid;
    }

    public function setKeycloakUserUuid(?string $keycloakUserUuid): static
    {
        $this->keycloakUserUuid = $keycloakUserUuid;

        return $this;
    }

 
    public function getSubscription(): ?Subscription
    {
        return $this->subscription;
    }

    public function setSubscription(?Subscription $subscription): static
    {
        $this->subscription = $subscription;

        return $this;
    }

    public function getLastSyncAt(): ?\DateTimeImmutable
    {
        return $this->lastSyncAt;
    }

    public function setLastSyncAt(?\DateTimeImmutable $lastSyncAt): static
    {
        $this->lastSyncAt = $lastSyncAt;

        return $this;
    }
}

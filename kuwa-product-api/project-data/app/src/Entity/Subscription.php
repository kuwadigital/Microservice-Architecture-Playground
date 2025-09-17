<?php

namespace App\Entity;

use ApiPlatform\Doctrine\Orm\Filter\SearchFilter;
use ApiPlatform\Metadata\ApiFilter;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use App\Entity\License;
use App\Entity\OrderItem;
use App\Repository\SubscriptionRepository;
use DateTime;
use DateTimeInterface;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;


#[ORM\Entity(repositoryClass: SubscriptionRepository::class)]
#[ApiResource(
    operations: [
        new Get(
            normalizationContext: [ 'groups' => [ 'subscription:item:get' ] ]
        ),
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'subscription:collection:get' ] ]
        )
    ],
    extraProperties: [ 'standard_put' => true ]
)]
#[ApiFilter(SearchFilter::class, properties: [
    'orderItem.product.name' => 'partial',
    'orderItem.product.productUuid' => 'exact',
    'orderItem.product.externalArticleNumber' => 'exact',
    'orderItem.order.businessPartnerNr' => 'exact',
    'licenses.keycloakUserUuid' => 'exact',
])]
class Subscription
{
   
    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'license:item:get',
    ])]
    private ?DateTimeInterface $deletedAt = null;

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'license:item:get',
        'orderitem:item:get',
    ])]
    private ?DateTimeInterface $cancelledAt = null;

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'license:item:get',
        'orderitem:item:get',
    ])]
    private ?DateTimeInterface $retainTill = null;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\OneToOne(inversedBy: 'subscription', cascade: ['persist', 'remove'])]
    #[ORM\JoinColumn(nullable: false)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
    ])]
    private ?OrderItem $orderItem = null;

    #[ORM\OneToMany(mappedBy: 'subscription', targetEntity: License::class, orphanRemoval: true, cascade: [ 'persist' ])]
    #[Groups([
        'subscription:item:get',
        'order:hq:item:get',
        'orderitem:item:get',
    ])]
    #[ORM\OrderBy([ 'createdAt' => 'DESC' ])]
    private Collection $licenses;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'order:hq:item:get',
    ])]
    private ?string $keycloakRedirectUrl = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'order:hq:item:get',
        'license:item:get',
        'orderitem:item:get',
    ])]
    private ?string $applicationSsoUrl = null;

    #[ORM\Column(type: Types::TEXT, nullable: true)]
    #[Groups([
        'subscription:item:get',
    ])]
    private ?string $notice = null;


    /**
     * Check if the cancelledAt date is less than or equal to the current date and time.
     *
     * @return bool
     */
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
    ])]
    public function isCancelled()
    {
        if ($this->cancelledAt instanceof DateTimeInterface) {
            return $this->cancelledAt <= new DateTime();
        }

        return false; // If cancelledAt is null
    }

    /**
     * Check if the retainTill date is less than or equal to the current date and time.
     *
     * @return bool
     */
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
    ])]
    public function isRetainExpired()
    {
        if ($this->retainTill instanceof DateTimeInterface) {
            return $this->retainTill <= new DateTime();
        }

        return false; // If retainTill is null
    }

    /**
     * Get the owner (business partner number) of the subscription
     */
    #[Groups([
        'subscription:collection:get',
        'subscription:item:get',
        'license:item:get',
    ])]
    public function getBusinessPartnerNr(): string
    {
        return $this->orderItem->getOrder()->getBusinessPartnerNr();
    }



    //----------------
    // Default : Blocks of functions that are directly associated with the entity's default attributes. Default getters and setters
    //----------------
    public function __construct()
    {
        $this->licenses = new ArrayCollection();
    }

    public function getDeletedAt(): ?DateTimeInterface
    {
        return $this->deletedAt;
    }

    public function setDeletedAt(?DateTimeInterface $deletedAt): static
    {
        $this->deletedAt = $deletedAt;
        return $this;
    }

    public function getCancelledAt(): ?DateTimeInterface
    {
        return $this->cancelledAt;
    }

    public function setCancelledAt(?DateTimeInterface $cancelledAt): static
    {
        $this->cancelledAt = $cancelledAt;

        return $this;
    }

    public function getRetainTill(): ?DateTimeInterface
    {
        return $this->retainTill;
    }

    public function setRetainTill(?DateTimeInterface $retainTill): static
    {
        $this->retainTill = $retainTill;
        return $this;
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getOrderItem(): ?OrderItem
    {
        return $this->orderItem;
    }

    public function setOrderItem(OrderItem $orderItem): static
    {
        $this->orderItem = $orderItem;

        return $this;
    }

    /**
     * @return Collection<int, License>
     */
    public function getLicenses(): Collection
    {
        return $this->licenses;
    }

    public function addLicense(License $license): static
    {
        if (!$this->licenses->contains($license)) {
            $this->licenses->add($license);
            $license->setSubscription($this);
        }

        return $this;
    }

    public function removeLicense(License $license): static
    {
        if ($this->licenses->removeElement($license)) {
            // set the owning side to null (unless already changed)
            if ($license->getSubscription() === $this) {
                $license->setSubscription(null);
            }
        }

        return $this;
    }

    public function getKeycloakRedirectUrl(): ?string
    {
        return $this->keycloakRedirectUrl;
    }

    public function setKeycloakRedirectUrl(?string $keycloakRedirectUrl): static
    {
        $this->keycloakRedirectUrl = $keycloakRedirectUrl;

        return $this;
    }

    public function getApplicationSsoUrl(): ?string
    {
        return $this->applicationSsoUrl;
    }

    public function setApplicationSsoUrl(?string $applicationSsoUrl): static
    {
        $this->applicationSsoUrl = $applicationSsoUrl;

        return $this;
    }

    /**
     * @return
     */
    public function getNotice(): ?string
    {
        return $this->notice;
    }

    /**
     * @param  $notice
     * @return self
     */
    public function setNotice(?string $notice): self
    {
        $this->notice = $notice;
        return $this;
    }
}

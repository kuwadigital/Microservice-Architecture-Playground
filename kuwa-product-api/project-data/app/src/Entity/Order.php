<?php

namespace App\Entity;

use ApiPlatform\Doctrine\Orm\Filter\DateFilter;
use ApiPlatform\Doctrine\Orm\Filter\ExistsFilter;
use ApiPlatform\Doctrine\Orm\Filter\SearchFilter;
use ApiPlatform\Metadata\ApiFilter;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use App\Repository\OrderRepository;
use DateTimeInterface;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;


#[ORM\Entity(repositoryClass: OrderRepository::class)]
#[ORM\Table(name: '`order`')] // workaround because order is a sql keyword in mysql
#[ApiResource(
    operations: [
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'order:collection:get' ] ],
        ),
        new Get(
            normalizationContext: [ 'groups' => [ 'order:item:get' ] ],
        )
    ],
    extraProperties: [ 'standard_put' => true, ],
)]
#[ApiFilter(DateFilter::class, properties: [ 'updatedAt', 'createdAt' ])]
#[ApiFilter(SearchFilter::class, properties: [
    'businessPartnerNr' => 'exact',
    'externalIdentifier' => 'exact',
    'orderItem.product.productUuid' => 'exact',
    'orderItem.product.name' => 'partial',
    'orderItem.product.externalArticleNumber' => 'exact',
    'orderItem.product.externalArticleProvider' => 'exact',
])]
#[ApiFilter(ExistsFilter::class, properties: [ 'deletedAt' ])]
class Order
{

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'order:collection:get',
        'order:item:get',
    ])]
    private ?DateTimeInterface $deletedAt = null;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    #[Groups([
        'order:collection:get',
        'order:item:get',
        'orderitem:item:get',
    ])]
    private ?string $businessPartnerNr = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'order:collection:get',
        'order:item:get'
    ])]
    private ?string $externalIdentifier = null;

    #[ORM\OneToMany(mappedBy: 'order', targetEntity: OrderItem::class, orphanRemoval: true, cascade: [ 'persist' ])]
    #[Groups([
        'order:item:get'
    ])]
    private Collection $orderItems;


    //----------------
    // Default : Blocks of functions that are directly associated with the entity's default attributes. Default getters and setters
    //----------------
    public function __construct()
    {
        $this->orderItems = new ArrayCollection();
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

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getBusinessPartnerNr(): ?string
    {
        return $this->businessPartnerNr;
    }

    public function setBusinessPartnerNr(string $businessPartnerNr): static
    {
        $this->businessPartnerNr = $businessPartnerNr;

        return $this;
    }

    /**
     * @return Collection<int, OrderItem>
     */
    public function getOrderItems(): Collection
    {
        return $this->orderItems;
    }

    public function addOrderItem(OrderItem $orderItem): static
    {
        if (!$this->orderItems->contains($orderItem)) {
            $this->orderItems->add($orderItem);
            $orderItem->setOrder($this);
        }

        return $this;
    }

    public function removeOrderItem(OrderItem $orderItem): static
    {
        if ($this->orderItems->removeElement($orderItem)) {
            // set the owning side to null (unless already changed)
            if ($orderItem->getOrder() === $this) {
                $orderItem->setOrder(null);
            }
        }

        return $this;
    }

    public function getExternalIdentifier(): ?string
    {
        return $this->externalIdentifier;
    }

    public function setExternalIdentifier(?string $externalIdentifier): static
    {
        $this->externalIdentifier = $externalIdentifier;

        return $this;
    }
}

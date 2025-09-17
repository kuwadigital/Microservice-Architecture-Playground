<?php

namespace App\Entity;

use ApiPlatform\Doctrine\Orm\Filter\ExistsFilter;
use ApiPlatform\Doctrine\Orm\Filter\SearchFilter;
use ApiPlatform\Metadata\ApiFilter;
use ApiPlatform\Metadata\ApiProperty;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use App\Enum\ExternalProvider;
use App\Repository\ProductRepository;
use DateTimeInterface;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;

#[ORM\Entity(repositoryClass: ProductRepository::class)]
#[ORM\UniqueConstraint(
    name: 'external_product',
    columns: [ 'external_article_number', 'external_article_provider' ]
)]
#[ApiResource(
    operations: [
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'product:collection:get' ] ],
        ),
        new Get(
            normalizationContext: [ 'groups' => [ 'product:item:get' ] ],
        )
    ],
    extraProperties: [ 'standard_put' => true, ],
)]
#[ApiFilter(SearchFilter::class, properties: [
    'name' => 'partial',
    'description' => 'partial',
    'productUuid' => 'exact',
    'externalArticleNumber' => 'exact',
    'externalArticleProvider' => 'exact',
    'orderItems.order.businessPartnerNr' => 'exact',

])]
#[ApiFilter(ExistsFilter::class, properties: [ 'deletedAt', 'disabledAt' ])]
class Product
{

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'product:collection:get',
        'product:item:get'
    ])]
    private ?DateTimeInterface $deletedAt = null;

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable: true)]
    #[Groups([
        'product:collection:get',
        'product:item:get'
    ])]
    private ?DateTimeInterface $disabledAt = null;

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    #[ApiProperty(identifier: false)]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    #[Groups([
        'product:collection:get',
        'product:item:get',
        'license:collection:get',
        'license:item:get',
        'subscription:collection:get',
        'subscription:item:get',
        'order:item:get',
        'orderitem:item:get',
    ])]
    private ?string $name = null;

    #[ORM\Column(type: Types::TEXT, nullable: true)]
    #[Groups([
        'product:collection:get',
        'product:item:get',
    ])]
    private ?string $description = null;

    #[ORM\Column(length: 255, unique: true)]
    #[ApiProperty(identifier: true)]
    #[Groups([
        'product:collection:get',
        'product:item:get',
        'license:collection:get',
        'license:item:get',
        'subscription:collection:get',
        'subscription:item:get',
        'order:item:get',
        'orderitem:item:get',
    ])]
    private ?string $productUuid = null;


    #[ORM\OneToMany(mappedBy: 'product', targetEntity: OrderItem::class, orphanRemoval: true)]
    private Collection $orderItems;


    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'product:collection:get',
        'product:item:get',
        'subscription:collection:get',
        'subscription:item:get',
    ])]
    private ?string $externalArticleNumber = null;

    #[ORM\Column(type: ExternalProvider::class)]
    #[Groups([
        'product:collection:get',
        'product:item:get',
    ])]
    private ExternalProvider $externalArticleProvider = ExternalProvider::NONE;

    #[ORM\Column(nullable: true)]
    private ?int $subscriptionLicenseLimit = null;

    #[ORM\Column(nullable: true)]
    private ?int $orderLimit = null;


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

    public function getDisabledAt(): ?DateTimeInterface
    {
        return $this->disabledAt;
    }

    public function setDisabledAt(?DateTimeInterface $disabledAt): static
    {
        $this->disabledAt = $disabledAt;
        return $this;
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getName(): ?string
    {
        return $this->name;
    }

    public function setName(string $name): static
    {
        $this->name = $name;

        return $this;
    }

    public function getDescription(): ?string
    {
        return $this->description;
    }

    public function setDescription(?string $description): static
    {
        $this->description = $description;

        return $this;
    }

    public function getProductUuid(): ?string
    {
        return $this->productUuid;
    }

    public function setProductUuid(string $productUuid): static
    {
        $this->productUuid = $productUuid;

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
            $orderItem->setProduct($this);
        }

        return $this;
    }

    public function removeOrderItem(OrderItem $orderItem): static
    {
        if ($this->orderItems->removeElement($orderItem)) {
            // set the owning side to null (unless already changed)
            if ($orderItem->getProduct() === $this) {
                $orderItem->setProduct(null);
            }
        }

        return $this;
    }

   

    public function getExternalArticleNumber(): ?string
    {
        return $this->externalArticleNumber;
    }

    public function setExternalArticleNumber(?string $externalArticleNumber): static
    {
        $this->externalArticleNumber = $externalArticleNumber;

        return $this;
    }

    public function getExternalArticleProvider(): ExternalProvider
    {
        return $this->externalArticleProvider;
    }

    public function setExternalArticleProvider(ExternalProvider $externalArticleProvider): static
    {
        $this->externalArticleProvider = $externalArticleProvider;

        return $this;
    }

    public function getSubscriptionLicenseLimit(): ?int
    {
        return $this->subscriptionLicenseLimit;
    }

    public function setSubscriptionLicenseLimit(?int $subscriptionLicenseLimit): static
    {
        $this->subscriptionLicenseLimit = $subscriptionLicenseLimit;

        return $this;
    }

    public function getOrderLimit(): ?int
    {
        return $this->orderLimit;
    }

    public function setOrderLimit(?int $orderLimit): static
    {
        $this->orderLimit = $orderLimit;

        return $this;
    }

}

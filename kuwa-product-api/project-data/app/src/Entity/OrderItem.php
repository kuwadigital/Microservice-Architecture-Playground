<?php

namespace App\Entity;

use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use App\Entity\Order;
use App\Entity\Product;
use App\Entity\Subscription;
use App\Repository\OrderItemRepository;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;

#[ORM\Entity(repositoryClass: OrderItemRepository::class)]
#[ApiResource(
    operations: [
        new Get(
            normalizationContext: [ 'groups' => [ 'orderitem:item:get' ] ],
        ),
    ],
    extraProperties: [ 'standard_put' => true, ],
)]
class OrderItem
{

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\ManyToOne(inversedBy: 'orderItems', cascade: [ 'persist' ])]
    #[ORM\JoinColumn(nullable: false)]
    #[Groups([
        'orderitem:item:get',
    ])]
    private ?Order $order = null;

    #[ORM\ManyToOne(inversedBy: 'orderItems')]
    #[ORM\JoinColumn(nullable: false)]
    #[Groups([
        'orderitem:item:get',
        'order:item:get',
        'subscription:collection:get',
        'subscription:item:get',
    ])]
    private ?Product $product = null;

    #[ORM\OneToOne(mappedBy: 'orderItem', cascade: [ 'persist', 'remove' ])]
    #[Groups([
        'orderitem:item:get',
    ])]
    private ?Subscription $subscription = null;




    //----------------
    // Default : Blocks of functions that are directly associated with the entity's default attributes. Default getters and setters
    //----------------
    public function __construct()
    {
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getOrder(): ?Order
    {
        return $this->order;
    }

    public function setOrder(?Order $order): static
    {
        $this->order = $order;

        return $this;
    }


    public function getProduct(): ?Product
    {
        return $this->product;
    }

    public function setProduct(?Product $product): static
    {
        $this->product = $product;

        return $this;
    }

    public function getSubscription(): ?Subscription
    {
        return $this->subscription;
    }

    public function setSubscription(Subscription $subscription): static
    {
        // set the owning side of the relation if necessary
        if ($subscription->getOrderItem() !== $this) {
            $subscription->setOrderItem($this);
        }

        $this->subscription = $subscription;

        return $this;
    }
}

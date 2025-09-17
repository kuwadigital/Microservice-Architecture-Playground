<?php

namespace App\Entity;

use ApiPlatform\Metadata\ApiProperty;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use App\Repository\AssociationRepository;
use Doctrine\ORM\Mapping as ORM;
use Symfony\Component\Serializer\Annotation\Groups;

#[ORM\Entity(repositoryClass: AssociationRepository::class)]
#[ApiResource(
    operations: [
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'association:collection:get' ] ],
            // security: 'is_granted("ROLE_ACCOUNTINGDOCUMENT_READ")',
        ),
        new Get(
            normalizationContext: [ 'groups' => [ 'association:item:get' ] ],
            // security: 'is_granted("ROLE_ACCOUNTINGDOCUMENT_READ")',
        )
    ],
    extraProperties: [ 'standard_put' => true, ],
)]
class Association
{

    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    #[ApiProperty(identifier: false)]
    private ?int $id = null;

    #[ORM\Column(type: 'string', length: 20, unique: true)]
    #[ApiProperty(identifier: true)]
    #[Groups([
        'association:collection:get',
        'association:item:get'
    ])]
    private ?string $associationNr = null;

    #[ORM\Column(length: 255)]
    #[Groups([
        'association:collection:get',
        'association:item:get'
    ])]
    private ?string $name = null;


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

    public function getAssociationNr(): ?string
    {
        return $this->associationNr;
    }

    public function setAssociationNr(string $associationNr): static
    {
        $this->associationNr = $associationNr;

        return $this;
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
}

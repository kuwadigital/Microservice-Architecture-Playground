<?php

namespace App\Entity;

use ApiPlatform\Metadata\ApiProperty;
use ApiPlatform\Metadata\ApiResource;
use ApiPlatform\Metadata\Get;
use ApiPlatform\Metadata\GetCollection;
use ApiPlatform\Metadata\Post;
use App\Enum\BusinessPartnerSyncStatus;
use App\Repository\BusinessPartnerRepository;
use App\State\BusinessPartnerStateProcessor;
use DateTimeInterface;
use Doctrine\DBAL\Types\Types;
use Doctrine\ORM\Mapping as ORM;
use Faker\Factory;
use Gedmo\Mapping\Annotation as Gedmo;
use Symfony\Component\Serializer\Annotation\Groups;
use Symfony\Component\Validator\Constraints as Assert;


#[ORM\Entity(repositoryClass: BusinessPartnerRepository::class)]
#[ApiResource(
    operations: [
        new Post(
            processor: BusinessPartnerStateProcessor::class,
            denormalizationContext: [ 'groups' => [ 'businesspartner:item:post' ] ],
            normalizationContext: [ 'groups' => [ 'businesspartner:item:get' ] ]
        ), 
        new GetCollection(
            normalizationContext: [ 'groups' => [ 'businesspartner:collection:get' ] ],
            // security: 'is_granted("ROLE_ACCOUNTINGDOCUMENT_READ")',
        ),
        new Get(
            normalizationContext: [ 'groups' => [ 'businesspartner:item:get' ] ],
            // security: 'is_granted("ROLE_ACCOUNTINGDOCUMENT_READ")',
        ),

    ]
)]
class BusinessPartner
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    #[ApiProperty(identifier: false)]
    private ?int $id = null;

    #[ORM\Column(type: 'string', length: 20, unique: true)]
    #[ApiProperty(identifier: true)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
    ])]
    private ?string $businessPartnerNr = null;

    #[ORM\Column(enumType: BusinessPartnerSyncStatus::class)]
    private ?BusinessPartnerSyncStatus $syncStatus = BusinessPartnerSyncStatus::PendingDataSync;


    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get'
    ])]
    private ?string $sector = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $searchTerm1 = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $searchTerm2 = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $name1 = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $name2 = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $street = null;

    #[ORM\Column(length: 20)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $houseNo = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 2)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $country = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $zip = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Type('string')]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $city = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $language = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $telefon = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $fax = null;

    #[ORM\Column(length: 255)]
    #[Assert\NotBlank]
    #[Assert\Email]
    #[Assert\Length(max: 255)]
    #[Groups([
        'businesspartner:item:get',
        'businesspartner:item:post'
    ])]
    private ?string $eMail = null;

    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetName = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetName1 = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetName2 = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetStreet = null;

    #[ORM\Column(length: 10, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetHouseNo = null;


    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetZip = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetCity = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetTelefon = null;

    #[ORM\Column(nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?int $internetTelefonExt = null;

    #[ORM\Column(nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetFax = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetEmail = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetAlternativeEmail = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetCountryIso = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetUri = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetUri1 = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $internetWebCardUrl = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $uri = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $vat = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $tax = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $iban = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $swift = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $bankName = null;

    #[ORM\Column(length: 255, nullable:true)]
    private ?string $idnumber = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $institute = null;

    #[ORM\Column(length: 255, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $jurisdiction = null;


    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?DateTimeInterface $zrValidFrom = null;

    #[ORM\Column(type: Types::DATETIME_MUTABLE, nullable:true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?DateTimeInterface $zrValidTo = null;

    #[ORM\Column(nullable:true)]
    #[Groups([
        'businesspartner:collection:get',
        'businesspartner:item:get'
    ])]
    private ?int $status = null;

    #[ORM\Column(type: Types::FLOAT)]
    #[Groups([ 'businesspartner:collection:get', 'businesspartner:item:get' ])]
    private float $longitude = 0;

    #[ORM\Column(type: Types::FLOAT)]
    #[Groups([ 'businesspartner:collection:get', 'businesspartner:item:get' ])]
    private float $latitude = 0;

    #[ORM\Column(type: Types::TEXT, nullable: true)]
    #[Groups([
        'businesspartner:item:get',
    ])]
    private ?string $notice = null;


    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $generalPartnerName = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $generalPartnerHrb = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $generalPartnerJurisdiction = null;

    #[ORM\Column(length: 255, nullable: true)]
    #[Groups([
        'businesspartner:item:get'
    ])]
    private ?string $generalPartnerVat = null;



    #[Groups([ 'businesspartner:collection:get', 'businesspartner:item:get' ])]
    public function getName(): string
    {
        return $this->name1 . ' ' . $this->name2;
    }

    //----------------
    // Default : Blocks of functions that are directly associated with the entity's default attributes. Default getters and setters
    //----------------
    public function __construct()
    {
        $faker = Factory::create('de_DE');
        $this->setBusinessPartnerNr($faker->unique()->numerify('BP#######'));
    }

    /**
     * @return
     */
    public function getId(): ?int
    {
        return $this->id;
    }

    /**
     * @param  $id
     * @return self
     */
    public function setId(?int $id): self
    {
        $this->id = $id;
        return $this;
    }

    /**
     * @return
     */
    public function getBusinessPartnerNr(): ?string
    {
        return $this->businessPartnerNr;
    }

    /**
     * @param  $businessPartnerNr
     * @return self
     */
    public function setBusinessPartnerNr(?string $businessPartnerNr): static
    {
        $this->businessPartnerNr = $businessPartnerNr;
        return $this;
    }

    public function getSyncStatus(): ?string
    {
        return $this->syncStatus->value;
    }

    public function setSyncStatus(mixed $syncStatus): static
    {
        $this->syncStatus = is_string($syncStatus) ? BusinessPartnerSyncStatus::from($syncStatus) : $syncStatus;
        return $this;
    }

    /**
     * @return
     */
    public function getSector(): ?string
    {
        return $this->sector;
    }

    /**
     * @param  $sector
     * @return self
     */
    public function setSector(?string $sector): static
    {
        $this->sector = $sector;
        return $this;
    }

    /**
     * @return
     */
    public function getSearchTerm1(): ?string
    {
        return $this->searchTerm1;
    }

    /**
     * @param  $searchTerm1
     * @return self
     */
    public function setSearchTerm1(?string $searchTerm1): static
    {
        $this->searchTerm1 = $searchTerm1;
        return $this;
    }

    /**
     * @return
     */
    public function getSearchTerm2(): ?string
    {
        return $this->searchTerm2;
    }

    /**
     * @param  $searchTerm2
     * @return self
     */
    public function setSearchTerm2(?string $searchTerm2): static
    {
        $this->searchTerm2 = $searchTerm2;
        return $this;
    }

    /**
     * @return
     */
    public function getName1(): ?string
    {
        return $this->name1;
    }

    /**
     * @param  $name1
     * @return self
     */
    public function setName1(?string $name1): static
    {
        $this->name1 = $name1;
        return $this;
    }

    /**
     * @return
     */
    public function getName2(): ?string
    {
        return $this->name2;
    }

    /**
     * @param  $name2
     * @return self
     */
    public function setName2(?string $name2): static
    {
        $this->name2 = $name2;
        return $this;
    }

    /**
     * @return
     */
    public function getStreet(): ?string
    {
        return $this->street;
    }

    /**
     * @param  $street
     * @return self
     */
    public function setStreet(?string $street): static
    {
        $this->street = $street;
        return $this;
    }

    public function getInternetName1(): ?string
    {
        return $this->internetName1;
    }

    public function setInternetName1(?string $internetName1): static
    {
        $this->internetName1 = $internetName1;

        return $this;
    }

    public function getInternetName2(): ?string
    {
        return $this->internetName2;
    }

    public function setInternetName2(?string $internetName2): static
    {
        $this->internetName2 = $internetName2;

        return $this;
    }

    public function getInternetName(): ?string
    {
        return $this->internetName ?? trim("{$this->internetName1} {$this->internetName2}");
    }

    public function setInternetName(?string $internetName): static
    {
        $this->internetName = $internetName;

        return $this;
    }

    /**
     * @return
     */
    public function getInternetStreet(): ?string
    {
        return $this->internetStreet;
    }

    /**
     * @param  $internetStreet
     * @return self
     */
    public function setInternetStreet(?string $internetStreet): static
    {
        $this->internetStreet = $internetStreet;
        return $this;
    }

    /**
     * @return
     */
    public function getHouseNo(): ?string
    {
        return $this->houseNo;
    }

    /**
     * @param  $houseNo
     * @return self
     */
    public function setHouseNo(?string $houseNo): static
    {
        $this->houseNo = $houseNo;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetHouseNo(): ?string
    {
        return $this->internetHouseNo;
    }

    /**
     * @param  $internetHouseNo
     * @return self
     */
    public function setInternetHouseNo(?string $internetHouseNo): static
    {
        $this->internetHouseNo = $internetHouseNo;
        return $this;
    }

    /**
     * @return
     */
    public function getCountry(): ?string
    {
        return $this->country;
    }

    /**
     * @param  $country
     * @return self
     */
    public function setCountry(?string $country): static
    {
        $this->country = $country;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetCountryIso(): ?string
    {
        return $this->internetCountryIso;
    }

    /**
     * @param  $internetCountryIso
     * @return self
     */
    public function setInternetCountryIso(?string $internetCountryIso): static
    {
        $this->internetCountryIso = $internetCountryIso;
        return $this;
    }


    /**
     * @return
     */
    public function getZip(): ?string
    {
        return $this->zip;
    }

    /**
     * @param  $zip
     * @return self
     */
    public function setZip(?string $zip): static
    {
        $this->zip = $zip;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetZip(): ?string
    {
        return $this->internetZip;
    }

    /**
     * @param  $internetZip
     * @return self
     */
    public function setInternetZip(?string $internetZip): static
    {
        $this->internetZip = $internetZip;
        return $this;
    }

    /**
     * @return
     */
    public function getCity(): ?string
    {
        return $this->city;
    }

    /**
     * @param  $city
     * @return self
     */
    public function setCity(?string $city): static
    {
        $this->city = $city;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetCity(): ?string
    {
        return $this->internetCity;
    }

    /**
     * @param  $internetCity
     * @return self
     */
    public function setInternetCity(?string $internetCity): static
    {
        $this->internetCity = $internetCity;
        return $this;
    }

    /**
     * @return
     */
    public function getLanguage(): ?string
    {
        return $this->language;
    }

    /**
     * @param  $language
     * @return self
     */
    public function setLanguage(?string $language): static
    {
        $this->language = $language;
        return $this;
    }

    /**
     * @return
     */
    public function getTelefon(): ?string
    {
        return $this->telefon;
    }

    /**
     * @param  $telefon
     * @return self
     */
    public function setTelefon(?string $telefon): static
    {
        $this->telefon = $telefon;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetTelefon(): ?string
    {
        return $this->internetTelefon;
    }

    /**
     * @param  $internetTelefon
     * @return self
     */
    public function setInternetTelefon(?string $internetTelefon): static
    {
        $this->internetTelefon = $internetTelefon;
        return $this;
    }

    /**
     * @return
     */
    public function getFax(): ?string
    {
        return $this->fax;
    }

    /**
     * @param  $fax
     * @return self
     */
    public function setFax(?string $fax): static
    {
        $this->fax = $fax;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetFax(): ?string
    {
        return $this->internetFax;
    }

    /**
     * @param  $internetFax
     * @return self
     */
    public function setInternetFax(?string $internetFax): static
    {
        $this->internetFax = $internetFax;
        return $this;
    }

    /**
     * @return
     */
    public function getEMail(): ?string
    {
        return $this->eMail;
    }

    /**
     * @param  $eMail
     * @return self
     */
    public function setEMail(?string $eMail): static
    {
        $this->eMail = $eMail;
        return $this;
    }

    /**
     * @return
     */
    public function getInternetEmail(): ?string
    {
        return $this->internetEmail;
    }

    /**
     * @param  $internetEmail
     * @return self
     */
    public function setInternetEmail(?string $internetEmail): static
    {
        $this->internetEmail = $internetEmail;
        return $this;
    }

    /**
     * @return
     */
    public function getUri(): ?string
    {
        return $this->uri;
    }

    /**
     * @param  $uri
     * @return self
     */
    public function setUri(?string $uri): static
    {
        $this->uri = $uri;
        return $this;
    }


    public function getInternetUri(): ?string
    {
        return $this->internetUri;
    }

    /**
     * @param  $internetUri
     * @return self
     */
    public function setInternetUri(?string $internetUri): static
    {
        $this->internetUri = $internetUri;
        return $this;
    }

    /**
     * @return
     */
    public function getVat(): ?string
    {
        return $this->vat;
    }

    /**
     * @param  $vat
     * @return self
     */
    public function setVat(?string $vat): static
    {
        $this->vat = $vat;
        return $this;
    }

    /**
     * @return
     */
    public function getTax(): ?string
    {
        return $this->tax;
    }

    /**
     * @param  $tax
     * @return self
     */
    public function setTax(?string $tax): static
    {
        $this->tax = $tax;
        return $this;
    }

    /**
     * @return
     */
    public function getIban(): ?string
    {
        return $this->iban;
    }

    /**
     * @param  $iban
     * @return self
     */
    public function setIban(?string $iban): static
    {
        $this->iban = $iban;
        return $this;
    }

    /**
     * @return
     */
    public function getSwift(): ?string
    {
        return $this->swift;
    }

    /**
     * @param  $swift
     * @return self
     */
    public function setSwift(?string $swift): static
    {
        $this->swift = $swift;
        return $this;
    }

    /**
     * @return
     */
    public function getBankName(): ?string
    {
        return $this->bankName;
    }

    /**
     * @param  $bankName
     * @return self
     */
    public function setBankName(?string $bankName): static
    {
        $this->bankName = $bankName;
        return $this;
    }

    /**
     * @return
     */
    public function getIdnumber(): ?string
    {
        return $this->idnumber;
    }

    /**
     * @param  $idnumber
     * @return self
     */
    public function setIdnumber(?string $idnumber): static
    {
        $this->idnumber = $idnumber;
        return $this;
    }

    /**
     * @return
     */
    public function getInstitute(): ?string
    {
        return $this->institute;
    }

    /**
     * @param  $institute
     * @return self
     */
    public function setInstitute(?string $institute): static
    {
        $this->institute = $institute;
        return $this;
    }

    /**
     * @return
     */
    public function getJurisdiction(): ?string
    {
        return $this->jurisdiction;
    }

    /**
     * @param  $jurisdiction
     * @return self
     */
    public function setJurisdiction(?string $jurisdiction): static
    {
        $this->jurisdiction = $jurisdiction;
        return $this;
    }

    /**
     * @return
     */
    public function getZrValidFrom(): ?DateTimeInterface
    {
        return $this->zrValidFrom;
    }

    /**
     * @param  $zrValidFrom
     * @return self
     */
    public function setZrValidFrom(?DateTimeInterface $zrValidFrom): static
    {
        $this->zrValidFrom = $zrValidFrom;
        return $this;
    }

    /**
     * @return
     */
    public function getZrValidTo(): ?DateTimeInterface
    {
        return $this->zrValidTo;
    }

    /**
     * @param  $zrValidTo
     * @return self
     */
    public function setZrValidTo(?DateTimeInterface $zrValidTo): static
    {
        $this->zrValidTo = $zrValidTo;
        return $this;
    }

    /**
     * @return
     */
    public function getStatus(): ?int
    {
        return $this->status;
    }

    /**
     * @param  $status
     * @return self
     */
    public function setStatus(?int $status): static
    {
        $this->status = $status;
        return $this;
    }


    public function getLongitude(): float
    {
        return $this->longitude;
    }

    public function setLongitude(float $longitude): static
    {
        $this->longitude = $longitude;

        return $this;
    }

    public function getLatitude(): float
    {
        return $this->latitude;
    }

    public function setLatitude(float $latitude): static
    {
        $this->latitude = $latitude;

        return $this;
    }

    public function getNotice(): ?string
    {
        return $this->notice;
    }

    public function setNotice(?string $notice): static
    {
        $this->notice = $notice;
        return $this;
    }

    public function getInternetTelefonExt(): ?int
    {
        return $this->internetTelefonExt;
    }

    public function setInternetTelefonExt(?int $internetTelefonExt): static
    {
        $this->internetTelefonExt = $internetTelefonExt;

        return $this;
    }

    public function getInternetAlternativeEmail(): ?string
    {
        return $this->internetAlternativeEmail;
    }

    public function setInternetAlternativeEmail(?string $internetAlternativeEmail): static
    {
        $this->internetAlternativeEmail = $internetAlternativeEmail;

        return $this;
    }

    public function getInternetUri1(): ?string
    {
        return $this->internetUri1;
    }

    public function setInternetUri1(?string $internetUri1): static
    {
        $this->internetUri1 = $internetUri1;

        return $this;
    }

    public function getInternetWebCardUrl(): ?string
    {
        return $this->internetWebCardUrl;
    }

    public function setInternetWebCardUrl(?string $internetWebCardUrl): static
    {
        $this->internetWebCardUrl = $internetWebCardUrl;

        return $this;
    }

    public function getGeneralPartnerName(): ?string
    {
        return $this->generalPartnerName;
    }

    public function setGeneralPartnerName(?string $generalPartnerName): static
    {
        $this->generalPartnerName = $generalPartnerName;

        return $this;
    }

    public function getGeneralPartnerHrb(): ?string
    {
        return $this->generalPartnerHrb;
    }

    public function setGeneralPartnerHrb(?string $generalPartnerHrb): static
    {
        $this->generalPartnerHrb = $generalPartnerHrb;

        return $this;
    }

    public function getGeneralPartnerJurisdiction(): ?string
    {
        return $this->generalPartnerJurisdiction;
    }

    public function setGeneralPartnerJurisdiction(?string $generalPartnerJurisdiction): static
    {
        $this->generalPartnerJurisdiction = $generalPartnerJurisdiction;

        return $this;
    }

    public function getGeneralPartnerVat(): ?string
    {
        return $this->generalPartnerVat;
    }

    public function setGeneralPartnerVat(?string $generalPartnerVat): static
    {
        $this->generalPartnerVat = $generalPartnerVat;

        return $this;
    }


  

}

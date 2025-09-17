<?php

declare(strict_types=1);

namespace DoctrineMigrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20250317122201 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('CREATE TABLE association (id INT AUTO_INCREMENT NOT NULL, association_nr VARCHAR(20) NOT NULL, name VARCHAR(255) NOT NULL, UNIQUE INDEX UNIQ_FD8521CC542CEB33 (association_nr), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('CREATE TABLE business_partner (id INT AUTO_INCREMENT NOT NULL, business_partner_nr VARCHAR(20) NOT NULL, sector VARCHAR(255) NOT NULL, search_term1 VARCHAR(255) NOT NULL, search_term2 VARCHAR(255) NOT NULL, name1 VARCHAR(255) NOT NULL, name2 VARCHAR(255) NOT NULL, street VARCHAR(255) NOT NULL, house_no VARCHAR(20) NOT NULL, country VARCHAR(255) NOT NULL, zip VARCHAR(255) NOT NULL, city VARCHAR(255) NOT NULL, language VARCHAR(255) NOT NULL, telefon VARCHAR(255) NOT NULL, fax VARCHAR(255) NOT NULL, e_mail VARCHAR(255) NOT NULL, internet_name1 VARCHAR(255) DEFAULT NULL, internet_name2 VARCHAR(255) DEFAULT NULL, internet_street VARCHAR(255) DEFAULT NULL, internet_house_no VARCHAR(10) DEFAULT NULL, internet_zip VARCHAR(255) DEFAULT NULL, internet_city VARCHAR(255) DEFAULT NULL, internet_telefon VARCHAR(255) DEFAULT NULL, internet_telefon_ext INT DEFAULT NULL, internet_fax VARCHAR(255) DEFAULT NULL, internet_email VARCHAR(255) DEFAULT NULL, internet_alternative_email VARCHAR(255) DEFAULT NULL, internet_country_iso VARCHAR(255) DEFAULT NULL, internet_uri VARCHAR(255) DEFAULT NULL, internet_uri1 VARCHAR(255) DEFAULT NULL, internet_web_card_url VARCHAR(255) DEFAULT NULL, uri VARCHAR(255) NOT NULL, vat VARCHAR(255) NOT NULL, tax VARCHAR(255) NOT NULL, iban VARCHAR(255) NOT NULL, swift VARCHAR(255) NOT NULL, bank_name VARCHAR(255) NOT NULL, idnumber VARCHAR(255) NOT NULL, institute VARCHAR(255) NOT NULL, jurisdiction VARCHAR(255) NOT NULL, zr_valid_from DATETIME NOT NULL, zr_valid_to DATETIME NOT NULL, status INT NOT NULL, longitude DOUBLE PRECISION NOT NULL, latitude DOUBLE PRECISION NOT NULL, notice LONGTEXT DEFAULT NULL, general_partner_name VARCHAR(255) DEFAULT NULL, general_partner_hrb VARCHAR(255) DEFAULT NULL, general_partner_jurisdiction VARCHAR(255) DEFAULT NULL, general_partner_vat VARCHAR(255) DEFAULT NULL, UNIQUE INDEX UNIQ_6C18855BE8A5D3C3 (business_partner_nr), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('DROP TABLE association');
        $this->addSql('DROP TABLE business_partner');
    }
}

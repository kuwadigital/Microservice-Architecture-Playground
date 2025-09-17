<?php

declare(strict_types=1);

namespace DoctrineMigrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20250422103444 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE business_partner CHANGE sector sector VARCHAR(255) DEFAULT NULL, CHANGE search_term1 search_term1 VARCHAR(255) DEFAULT NULL, CHANGE search_term2 search_term2 VARCHAR(255) DEFAULT NULL, CHANGE language language VARCHAR(255) DEFAULT NULL, CHANGE telefon telefon VARCHAR(255) DEFAULT NULL, CHANGE fax fax VARCHAR(255) DEFAULT NULL, CHANGE uri uri VARCHAR(255) DEFAULT NULL, CHANGE vat vat VARCHAR(255) DEFAULT NULL, CHANGE tax tax VARCHAR(255) DEFAULT NULL, CHANGE iban iban VARCHAR(255) DEFAULT NULL, CHANGE swift swift VARCHAR(255) DEFAULT NULL, CHANGE bank_name bank_name VARCHAR(255) DEFAULT NULL, CHANGE idnumber idnumber VARCHAR(255) DEFAULT NULL, CHANGE institute institute VARCHAR(255) DEFAULT NULL, CHANGE jurisdiction jurisdiction VARCHAR(255) DEFAULT NULL, CHANGE zr_valid_from zr_valid_from DATETIME DEFAULT NULL, CHANGE zr_valid_to zr_valid_to DATETIME DEFAULT NULL, CHANGE status status INT DEFAULT NULL');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE business_partner CHANGE sector sector VARCHAR(255) NOT NULL, CHANGE search_term1 search_term1 VARCHAR(255) NOT NULL, CHANGE search_term2 search_term2 VARCHAR(255) NOT NULL, CHANGE language language VARCHAR(255) NOT NULL, CHANGE telefon telefon VARCHAR(255) NOT NULL, CHANGE fax fax VARCHAR(255) NOT NULL, CHANGE uri uri VARCHAR(255) NOT NULL, CHANGE vat vat VARCHAR(255) NOT NULL, CHANGE tax tax VARCHAR(255) NOT NULL, CHANGE iban iban VARCHAR(255) NOT NULL, CHANGE swift swift VARCHAR(255) NOT NULL, CHANGE bank_name bank_name VARCHAR(255) NOT NULL, CHANGE idnumber idnumber VARCHAR(255) NOT NULL, CHANGE institute institute VARCHAR(255) NOT NULL, CHANGE jurisdiction jurisdiction VARCHAR(255) NOT NULL, CHANGE zr_valid_from zr_valid_from DATETIME NOT NULL, CHANGE zr_valid_to zr_valid_to DATETIME NOT NULL, CHANGE status status INT NOT NULL');
    }
}

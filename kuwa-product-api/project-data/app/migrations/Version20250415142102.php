<?php

declare(strict_types=1);

namespace DoctrineMigrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20250415142102 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('CREATE TABLE license (id INT AUTO_INCREMENT NOT NULL, subscription_id INT DEFAULT NULL, deleted_at DATETIME DEFAULT NULL, invalid_at DATETIME DEFAULT NULL, license_key VARCHAR(255) NOT NULL, keycloak_user_uuid VARCHAR(255) DEFAULT NULL, last_sync_at DATETIME DEFAULT NULL COMMENT \'(DC2Type:datetime_immutable)\', UNIQUE INDEX UNIQ_5768F419C54B2 (license_key), INDEX IDX_5768F4199A1887DC (subscription_id), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('CREATE TABLE `order` (id INT AUTO_INCREMENT NOT NULL, deleted_at DATETIME DEFAULT NULL, business_partner_nr VARCHAR(255) NOT NULL, external_identifier VARCHAR(255) DEFAULT NULL, PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('CREATE TABLE order_item (id INT AUTO_INCREMENT NOT NULL, order_id INT NOT NULL, product_id INT NOT NULL, INDEX IDX_52EA1F098D9F6D38 (order_id), INDEX IDX_52EA1F094584665A (product_id), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('CREATE TABLE product (id INT AUTO_INCREMENT NOT NULL, deleted_at DATETIME DEFAULT NULL, disabled_at DATETIME DEFAULT NULL, name VARCHAR(255) NOT NULL, description LONGTEXT DEFAULT NULL, product_uuid VARCHAR(255) NOT NULL, external_article_number VARCHAR(255) DEFAULT NULL, external_article_provider ENUM(\'HQ\', \'NONE\') NOT NULL COMMENT \'(DC2Type:App\\\\Enum\\\\ExternalProvider)\', subscription_license_limit INT DEFAULT NULL, order_limit INT DEFAULT NULL, UNIQUE INDEX UNIQ_D34A04AD5C977207 (product_uuid), UNIQUE INDEX external_product (external_article_number, external_article_provider), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('CREATE TABLE subscription (id INT AUTO_INCREMENT NOT NULL, order_item_id INT NOT NULL, deleted_at DATETIME DEFAULT NULL, cancelled_at DATETIME DEFAULT NULL, retain_till DATETIME DEFAULT NULL, keycloak_redirect_url VARCHAR(255) DEFAULT NULL, application_sso_url VARCHAR(255) DEFAULT NULL, notice LONGTEXT DEFAULT NULL, UNIQUE INDEX UNIQ_A3C664D3E415FB15 (order_item_id), PRIMARY KEY(id)) DEFAULT CHARACTER SET utf8mb4 COLLATE `utf8mb4_unicode_ci` ENGINE = InnoDB');
        $this->addSql('ALTER TABLE license ADD CONSTRAINT FK_5768F4199A1887DC FOREIGN KEY (subscription_id) REFERENCES subscription (id)');
        $this->addSql('ALTER TABLE order_item ADD CONSTRAINT FK_52EA1F098D9F6D38 FOREIGN KEY (order_id) REFERENCES `order` (id)');
        $this->addSql('ALTER TABLE order_item ADD CONSTRAINT FK_52EA1F094584665A FOREIGN KEY (product_id) REFERENCES product (id)');
        $this->addSql('ALTER TABLE subscription ADD CONSTRAINT FK_A3C664D3E415FB15 FOREIGN KEY (order_item_id) REFERENCES order_item (id)');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE license DROP FOREIGN KEY FK_5768F4199A1887DC');
        $this->addSql('ALTER TABLE order_item DROP FOREIGN KEY FK_52EA1F098D9F6D38');
        $this->addSql('ALTER TABLE order_item DROP FOREIGN KEY FK_52EA1F094584665A');
        $this->addSql('ALTER TABLE subscription DROP FOREIGN KEY FK_A3C664D3E415FB15');
        $this->addSql('DROP TABLE license');
        $this->addSql('DROP TABLE `order`');
        $this->addSql('DROP TABLE order_item');
        $this->addSql('DROP TABLE product');
        $this->addSql('DROP TABLE subscription');
    }
}

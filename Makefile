
# Makefile for "demo" project
SHELL := /bin/bash

OS=$(shell uname)

PROJECT_INFRASTRUCTURE= $(CURDIR)
KEYCLOAK_PROJECT_SRC= $(CURDIR)/keycloak/project-data
SYMFONY_MODULES_SRC= $(CURDIR)/modules


# kuwa-businesspartner-api paths
SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SQL_FILE= $(CURDIR)/kuwa-businesspartner-api/project-data/db
SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC= $(CURDIR)/kuwa-businesspartner-api/project-data/app

# kuwa-product-api paths
SYMFONY_KUWA_PRODUCT_API_PROJECT_SQL_FILE= $(CURDIR)/kuwa-product-api/project-data/db
SYMFONY_KUWA_PRODUCT_API_PROJECT_SRC= $(CURDIR)/kuwa-product-api/project-data/app

# kuwa-datasync-api paths
SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SQL_FILE= $(CURDIR)/kuwa-datasync-api/project-data/db
SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SRC= $(CURDIR)/kuwa-datasync-api/project-data/app


include $(shell find ${PROJECT_INFRASTRUCTURE} -maxdepth 3 -name '.env*' ! -name '*.dist' -not -path '*/.history/*' | sort -n )

USER_UID=$(shell id -u)
USER_GID=$(shell id -g)

# Export variables to make them available to sub-processes
export USER_UID
export USER_GID

# set docker build environment based on env variable DOCKER_BUILD_ENVIRONMENT
DOCKER_COMPOSE_FILES=-f ${PROJECT_INFRASTRUCTURE}/docker-compose.keycloak.yaml -f ${PROJECT_INFRASTRUCTURE}/docker-compose.kafka.yaml -f ${PROJECT_INFRASTRUCTURE}/docker-compose.api.yaml -f ${PROJECT_INFRASTRUCTURE}/docker-compose.frontend.yaml

# set debug output option
ifeq (${MAKE_DEBUG_OUTPUT}, 0)
	DEBUG_OUTPUT_OPTION=2>&1> /dev/null
else
	DEBUG_OUTPUT_OPTION=
endif

#####################
#### HELPER FUNCTION
#####################
list-env:
	@echo "Listing all .env files:"
	@find ${PROJECT_INFRASTRUCTURE} -maxdepth 3 -name '.env*' ! -name '*.dist' -not -path '*/.history/*' | sort -n

# Target to display all environment variables loaded from .env files
.PHONY: show-env
show-env:
	@echo "Displaying all environment variables loaded from .env files:"
	@grep -E '^[^#]' $(shell find ${PROJECT_INFRASTRUCTURE} -maxdepth 3 -name '.env*' ! -name '*.dist' -not -path '*/.history/*' | sort -n) | sed 's/^/    /'
	@echo
	@echo "USER_UID: ${USER_UID}"
	@echo "USER_GID: ${USER_GID}"
	@echo "PROJECT_INFRASTRUCTURE: ${PROJECT_INFRASTRUCTURE}"
	@echo "SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC: ${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}"
	@echo "SYMFONY_KUWA_PRODUCT_API_PROJECT_SRC: ${SYMFONY_KUWA_PRODUCT_API_PROJECT_SRC}"
	@echo "SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SRC: ${SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SRC}"
	@echo "DOCKER_COMPOSE_FILES: ${DOCKER_COMPOSE_FILES}"

# export the keycloak database and symfony app db
prepare-app-for-push: app-db-export

####################################
### All Applications
####################################

app-build-start: docker-build-start keycloak-db-import businesspartner-api-db-import businesspartner-api-component-init product-api-db-import product-api-component-init datasync-api-db-import datasync-api-component-init


app-db-import: keycloak-db-import businesspartner-api-db-import product-api-db-import datasync-api-db-import
app-db-export: keycloak-db-import businesspartner-api-db-export product-api-db-export datasync-api-db-export

app-rebuild-start: app-destroy app-build-start

app-destroy: docker-destroy

app-start: docker-start

app-stop: docker-stop

app-destroy: docker-destroy

app-restart: app-stop app-start


###########################
### KEYCLOAK APP 
###########################
keycloak-shell:
	$(MAKE) docker-cli service="${KEYCLOAK_APP_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

keycloak-shell-root:
	$(MAKE) docker-cli-root service="${KEYCLOAK_APP_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

keycloak-logs:
	$(MAKE) docker-logs service="${KEYCLOAK_APP_SERVICE_NAME}"
	@echo
	@echo
	@echo

keycloak-start:
	$(MAKE) docker-service-start service="${KEYCLOAK_APP_SERVICE_NAME}"
	@echo
	@echo

keycloak-stop:
	$(MAKE) docker-service-stop service="${KEYCLOAK_APP_SERVICE_NAME}"
	@echo
	@echo

keycloak-restart: keycloak-stop keycloak-start

###########################
### KEYCLOAK POSTGRESQL DB 
###########################
keycloak-db-shell:
	$(MAKE) docker-cli service="${KEYCLOAK_DB_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

keycloak-db-shell-root:
	$(MAKE) docker-cli-root service="${KEYCLOAK_DB_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

keycloak-db-logs:
	$(MAKE) docker-logs service="${KEYCLOAK_DB_SERVICE_NAME}"
	@echo
	@echo
	@echo

keycloak-db-start:
	$(MAKE) docker-service-start service="${KEYCLOAK_DB_SERVICE_NAME}"
	@echo
	@echo

keycloak-db-stop:
	$(MAKE) docker-service-stop service="${KEYCLOAK_DB_SERVICE_NAME}"
	@echo
	@echo


keycloak-db-restart: keycloak-db-stop keycloak-db-start

keycloak-db-available:
	@echo "CHECK AVAILABILITY OF ${KEYCLOAK_DB_SERVICE_NAME} ..."
	@WAIT=0; \
	while ! (docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${KEYCLOAK_DB_SERVICE_NAME} \
		psql -U ${POSTGRES_USER} -d ${POSTGRES_DB} -w -v ON_ERROR_STOP=1 >/dev/null 2>&1 <<<'SELECT 1'); do \
		sleep 1; \
		WAIT=$$(($$WAIT + 1)); \
		echo ">> ${KEYCLOAK_DB_SERVICE_NAME} is not available - Waiting $${WAIT}s"; \
		if [ "$$WAIT" -gt 120 ]; then \
			echo ">> Error: Timeout 120s waiting for ${KEYCLOAK_DB_SERVICE_NAME}"; \
			exit 1; \
		fi; \
	done
	@echo ">> ${KEYCLOAK_DB_SERVICE_NAME} service is now available"
	@sleep 2
	@echo
	@echo

# Export Database (to file)
# Usage: make postgres-db-export FILE=my_database.sql
postgres-db-export: keycloak-db-available
	@echo "Using file: ${KEYCLOAK_PROJECT_SRC}/db/db.sql"
	$(eval DB_NAME := $(basename $(notdir ${KEYCLOAK_PROJECT_SRC}/db/db.sql)))
	@echo "Terminating active connections to '$(DB_NAME)'..."
	@docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${KEYCLOAK_DB_SERVICE_NAME} \
		psql -U ${POSTGRES_USER} -d postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '$(DB_NAME)' AND pid <> pg_backend_pid();"
	@echo "Exporting database '$(DB_NAME)' to SQL file ${KEYCLOAK_PROJECT_SRC}/db/db.sql..."
	@docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${KEYCLOAK_DB_SERVICE_NAME} \
		pg_dump -U ${POSTGRES_USER} -Fp --clean --create $(DB_NAME) > ${KEYCLOAK_PROJECT_SRC}/db/db.sql
	@echo "Export completed successfully to ${KEYCLOAK_PROJECT_SRC}/db/db.sql"

# Import Database (from file)
# Usage: make postgres-db-import FILE=my_database.sql
postgres-db-import: keycloak-db-available
	@echo "Using file: ${KEYCLOAK_PROJECT_SRC}/db/db.sql"
	$(eval DB_NAME := $(basename $(notdir ${KEYCLOAK_PROJECT_SRC}/db/db.sql)))
	@echo "Terminating active connections to '$(DB_NAME)'..."
	@docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${KEYCLOAK_DB_SERVICE_NAME} \
		psql -U ${POSTGRES_USER} -d postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '$(DB_NAME)' AND pid <> pg_backend_pid();"
	@echo "Importing database '$(DB_NAME)' from SQL file ${KEYCLOAK_PROJECT_SRC}/db/db.sql..."
	@cat ${KEYCLOAK_PROJECT_SRC}/db/db.sql | docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${KEYCLOAK_DB_SERVICE_NAME} \
		psql -U ${POSTGRES_USER} -d postgres --set=ON_ERROR_STOP=1
	@echo "Import completed successfully for $(DB_NAME)"



keycloak-db-import: postgres-db-import
keycloak-db-export: postgres-db-export


#####################
### MARIADB SERVICE
#####################
mysql-shell:
	$(MAKE) docker-cli service="${MYSQL_APP_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo


mysql-shell-root:
	$(MAKE) docker-cli-root service="${MYSQL_APP_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo


mysql-logs:
	$(MAKE) docker-logs service="${MYSQL_APP_SERVICE_NAME}"
	@echo
	@echo

mysql-start:
	$(MAKE) docker-service-start service="${MYSQL_APP_SERVICE_NAME}"
	@echo
	@echo

mysql-stop:
	$(MAKE) docker-service-stop service="${MYSQL_APP_SERVICE_NAME}"
	@echo
	@echo

mysql-restart: mysql-stop mysql-start

mysql-db-export:
	@echo "EXPORT ${project} ..."
	@for dbPath in $(shell find ${project} -name '*.sql'); do \
		dbName=$$(basename $$dbPath .sql); \
		echo "Exporting $$dbName..."; \
		docker-compose ${DOCKER_COMPOSE_FILES} exec -T  ${MYSQL_APP_SERVICE_NAME} mariadb-dump --single-transaction -u${MARIADB_USER} -p${MARIADB_PASSWORD} $$dbName > "${project}/$$dbName.sql"; \
	done
	@echo ">> Export proccess is finished"
	@echo
	@echo

mysql-db-import: mysql-db-available
	@echo "IMPORT MYSQL-DATABASE ${project} ..."
	@for dbPath in $(shell find ${project} -name '*.sql'); do  \
		dbName=$$(basename $$dbPath .sql); \
		echo "Importing $$dbName..."; \
		if [ -f "${project}/$$dbName.sql" ]; then \
			echo ">> Import database ${project}/$$dbName.sql on ${MYSQL_APP_SERVICE_NAME}"; \
			docker-compose ${DOCKER_COMPOSE_FILES} exec -T  ${MYSQL_APP_SERVICE_NAME} sh -c "mariadb-dump -u${MARIADB_USER} -p${MARIADB_PASSWORD} --no-data --add-drop-table $$dbName | grep ^DROP | mariadb --init-command='SET SESSION FOREIGN_KEY_CHECKS=0;' -u${MARIADB_USER} -p${MARIADB_PASSWORD} -v $$dbName";  \
			docker-compose ${DOCKER_COMPOSE_FILES} exec -T  ${MYSQL_APP_SERVICE_NAME} mariadb --init-command='SET SESSION FOREIGN_KEY_CHECKS=0;' -u root -p${MARIADB_ROOT_PASSWORD} --force $$dbName < "${project}/$$dbName.sql"; \
		fi \
	done
	@echo
	@echo ">> Import proccess is finished"
	@echo
	@echo

mysql-db-available:
	@echo "CHECK AVAILABILITY OF ${MYSQL_APP_SERVICE_NAME}-SERVICE ..."

	@while ! (docker-compose ${DOCKER_COMPOSE_FILES} exec -T ${MYSQL_APP_SERVICE_NAME} mariadb -u ${MARIADB_USER} -p${MARIADB_PASSWORD} --execute='show databases;'); do \
		sleep 1; \
		WAIT=$$(($$WAIT + 1));  \
		echo  ">> ${MYSQL_APP_SERVICE_NAME} service is not available - Waiting $${WAIT}s";  \
		if [ "$$WAIT" -gt 120 ]; then  \
			echo ">> Error: Timeout 120s by waiting for ${MYSQL_APP_SERVICE_NAME} service";  \
			exit 1;  \
		fi  \
	done
	@echo ">> ${MYSQL_APP_SERVICE_NAME} service is now available"
	@sleep 2;
	@echo
	@echo




###########################
### kuwa-BUSINESSPARTNER-API
###########################

businesspartner-api-shell:
	$(MAKE) docker-cli service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

businesspartner-api-shell-root:
	$(MAKE) docker-cli-root service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

businesspartner-api-start:
	$(MAKE) docker-service-start service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}"
	@echo
	@echo

businesspartner-api-stop:
	$(MAKE) docker-service-stop service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}"
	@echo
	@echo

businesspartner-api-restart: businesspartner-api-stop businesspartner-api-start

businesspartner-api-cli:
	$(MAKE) docker-cli option="-T" service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}" command="${APP_DIR}/bin/console $(param)"
	@echo
	@echo

businesspartner-api-assets-init:
	$(MAKE) docker-cli option="-T" service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}" command="${APP_DIR}/bin/console assets:install"
	@echo
	@echo


businesspartner-api-component-init:
	@echo "APP COMPONENT INITIALIZING ..."
	$(MAKE) docker-cli option="-T" service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}" command="composer install" ${DEBUG_OUTPUT_OPTION}
	$(MAKE) businesspartner-api-assets-init ${DEBUG_OUTPUT_OPTION}
	@echo
	@echo

businesspartner-api-component-clean:
	@echo "APP COMPONENT CLEANING ..."
	@FILES=( \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/node_modules*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/vendor*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/public/bundles" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/cache" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/log" \
		); \
	for file in "$${FILES[@]}" ; do \
		echo "Deleting file: $$file" ; \
		rm -rf $$file; \
	done
	@echo
	@echo

businesspartner-api-logs:
	$(MAKE) docker-logs service="${KUWA_BUSINESSPARTNER_API_SERVICE_NAME}"
	@echo
	@echo
	@echo

businesspartner-api-db-import: 
	$(MAKE) mysql-db-import project="${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SQL_FILE}"
businesspartner-api-db-export: 
	$(MAKE) mysql-db-export project="${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SQL_FILE}"


###########################
### kuwa-PRODUCT-API
###########################

product-api-shell:
	$(MAKE) docker-cli service="${KUWA_PRODUCT_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

product-api-shell-root:
	$(MAKE) docker-cli-root service="${KUWA_PRODUCT_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

product-api-start:
	$(MAKE) docker-service-start service="${KUWA_PRODUCT_API_SERVICE_NAME}"
	@echo
	@echo

product-api-stop:
	$(MAKE) docker-service-stop service="${KUWA_PRODUCT_API_SERVICE_NAME}"
	@echo
	@echo

product-api-restart: product-api-stop product-api-start

product-api-cli:
	$(MAKE) docker-cli option="-T" service="${KUWA_PRODUCT_API_SERVICE_NAME}" command="${APP_DIR}/bin/console $(param)"
	@echo
	@echo

product-api-assets-init:
	$(MAKE) docker-cli option="-T" service="${KUWA_PRODUCT_API_SERVICE_NAME}" command="${APP_DIR}/bin/console assets:install"
	@echo
	@echo


product-api-component-init:
	@echo "APP COMPONENT INITIALIZING ..."
	$(MAKE) docker-cli option="-T" service="${KUWA_PRODUCT_API_SERVICE_NAME}" command="composer install" ${DEBUG_OUTPUT_OPTION}
	$(MAKE) businesspartner-api-assets-init ${DEBUG_OUTPUT_OPTION}
	@echo
	@echo

product-api-component-clean:
	@echo "APP COMPONENT CLEANING ..."
	@FILES=( \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/node_modules*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/vendor*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/public/bundles" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/cache" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/log" \
		); \
	for file in "$${FILES[@]}" ; do \
		echo "Deleting file: $$file" ; \
		rm -rf $$file; \
	done
	@echo
	@echo

product-api-logs:
	$(MAKE) docker-logs service="${KUWA_PRODUCT_API_SERVICE_NAME}"
	@echo
	@echo
	@echo

product-api-db-import: 
	$(MAKE) mysql-db-import project="${SYMFONY_KUWA_PRODUCT_API_PROJECT_SQL_FILE}"
product-api-db-export: 
	$(MAKE) mysql-db-export project="${SYMFONY_KUWA_PRODUCT_API_PROJECT_SQL_FILE}"


###########################
### kuwa-PRODUCT-API
###########################

datasync-api-shell:
	$(MAKE) docker-cli service="${KUWA_NOTIFICATION_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

datasync-api-shell-root:
	$(MAKE) docker-cli-root service="${KUWA_NOTIFICATION_API_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

datasync-api-start:
	$(MAKE) docker-service-start service="${KUWA_NOTIFICATION_API_SERVICE_NAME}"
	@echo
	@echo

datasync-api-stop:
	$(MAKE) docker-service-stop service="${KUWA_NOTIFICATION_API_SERVICE_NAME}"
	@echo
	@echo

datasync-api-restart: datasync-api-stop datasync-api-start

datasync-api-cli:
	$(MAKE) docker-cli option="-T" service="${KUWA_NOTIFICATION_API_SERVICE_NAME}" command="${APP_DIR}/bin/console $(param)"
	@echo
	@echo

datasync-api-assets-init:
	$(MAKE) docker-cli option="-T" service="${KUWA_NOTIFICATION_API_SERVICE_NAME}" command="${APP_DIR}/bin/console assets:install"
	@echo
	@echo


datasync-api-component-init:
	@echo "APP COMPONENT INITIALIZING ..."
	$(MAKE) docker-cli option="-T" service="${KUWA_NOTIFICATION_API_SERVICE_NAME}" command="composer install" ${DEBUG_OUTPUT_OPTION}
	$(MAKE) businesspartner-api-assets-init ${DEBUG_OUTPUT_OPTION}
	@echo
	@echo

datasync-api-component-clean:
	@echo "APP COMPONENT CLEANING ..."
	@FILES=( \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/node_modules*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/vendor*" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/public/bundles" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/cache" \
		"${SYMFONY_KUWA_BUSINESSPARTNER_API_PROJECT_SRC}/var/log" \
		); \
	for file in "$${FILES[@]}" ; do \
		echo "Deleting file: $$file" ; \
		rm -rf $$file; \
	done
	@echo
	@echo

datasync-api-logs:
	$(MAKE) docker-logs service="${KUWA_NOTIFICATION_API_SERVICE_NAME}"
	@echo
	@echo
	@echo

datasync-api-db-import: 
	$(MAKE) mysql-db-import project="${SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SQL_FILE}"
datasync-api-db-export: 
	$(MAKE) mysql-db-export project="${SYMFONY_KUWA_NOTIFICATION_API_PROJECT_SQL_FILE}"


#####################
### kafka APP
#####################
kafka-shell:
	$(MAKE) docker-cli service="${KAFKA_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-shell-root:
	$(MAKE) docker-cli-root service="${KAFKA_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-start:
	$(MAKE) docker-service-start service="${KAFKA_SERVICE_NAME}"
	@echo
	@echo

kafka-stop:
	$(MAKE) docker-service-stop service="${KAFKA_SERVICE_NAME}"
	@echo
	@echo

kafka-restart: kafka-stop kafka-start

kafka-cli:
	$(MAKE) docker-cli option="-T" service="${KAFKA_SERVICE_NAME}" command="/opt/kafka/bin/ $(param)"
	@echo
	@echo

#####################
### kafka ui APP
#####################
kafka-ui-shell:
	$(MAKE) docker-cli service="${KAFKA_UI_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-ui-shell-root:
	$(MAKE) docker-cli-root service="${KAFKA_UI_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-ui-start:
	$(MAKE) docker-service-start service="${KAFKA_UI_SERVICE_NAME}"
	@echo
	@echo

kafka-ui-stop:
	$(MAKE) docker-service-stop service="${KAFKA_UI_SERVICE_NAME}"
	@echo
	@echo

kafka-ui-restart: kafka-ui-stop kafka-ui-start

#####################
### kafka connect  APP
#####################
kafka-conncet-shell:
	$(MAKE) docker-cli service="${KAFKA_CONNECT_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-conncet-shell-root:
	$(MAKE) docker-cli-root service="${KAFKA_CONNECT_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

kafka-conncet-start:
	$(MAKE) docker-service-start service="${KAFKA_CONNECT_SERVICE_NAME}"
	@echo
	@echo

kafka-conncet-stop:
	$(MAKE) docker-service-stop service="${KAFKA_CONNECT_SERVICE_NAME}"
	@echo
	@echo

kafka-conncet-restart: kafka-connect-stop kafka-connect-start


#####################
### NEXTJS APP
#####################
businesspartner-frontend-shell:
	$(MAKE) docker-cli service="${NEXT_APP_SERVICE_NAME}" command="${SHELL}"
	@echo
	@echo

businesspartner-frontend-logs:
	$(MAKE) docker-logs service="${NEXT_APP_SERVICE_NAME}"
	@echo
	@echo
	@echo

businesspartner-frontend-start:
	$(MAKE) docker-service-start service="${NEXT_APP_SERVICE_NAME}"
	@echo
	@echo

businesspartner-frontend-stop:
	$(MAKE) docker-service-stop service="${NEXT_APP_SERVICE_NAME}"
	@echo
	@echo

businesspartner-frontend-restart: businesspartner-frontend-stop businesspartner-frontend-start


#####################
### DOCKER
#####################
docker-init:
	@if [ -z  $(shell docker ps -a -q) ]; then  \
		echo "No docker container is running.";  \
	else  \
		docker stop $(shell docker ps -a -q);  \
	fi


docker-build:
	@docker compose ${DOCKER_COMPOSE_FILES} build

docker-build-service-no-cache:
	@docker compose ${DOCKER_COMPOSE_FILES} build --no-cache ${service}

docker-build-service:
	@docker compose ${DOCKER_COMPOSE_FILES} build ${service}

docker-build-start: docker-build docker-start
docker-destroy:
	@docker compose ${DOCKER_COMPOSE_FILES} down --remove-orphans -v


docker-images-destroy:
	@docker compose ${DOCKER_COMPOSE_FILES} down --rmi all


docker-rebuild-start: docker-destroy docker-build-start


docker-start: 
	@echo "Starting Docker containers..."; 
	@docker compose ${DOCKER_COMPOSE_FILES} up -d --force-recreate

docker-service-start:
	@docker compose ${DOCKER_COMPOSE_FILES} start ${service}

docker-stop:
	@docker compose ${DOCKER_COMPOSE_FILES} stop

docker-service-stop:
	@docker compose ${DOCKER_COMPOSE_FILES} stop ${service}


docker-restart: docker-stop docker-start

docker-service-restart:
	@docker compose ${DOCKER_COMPOSE_FILES} restart ${service}


docker-container-restart:
	@docker restart ${container}


docker-status:
	@docker ps
	@echo
	@echo '================================================='
	@echo 'DOCKER-SERVICE NAMES'
	@docker compose ${DOCKER_COMPOSE_FILES} config --service


docker-logs:
	@docker compose ${DOCKER_COMPOSE_FILES} logs -f ${service}


docker-container-logs:
	@docker logs -f $(container)

docker-cli-user:
	@docker compose ${DOCKER_COMPOSE_FILES} exec -u ${user_uid} ${option} ${service} ${command}

docker-cli:
	@docker compose ${DOCKER_COMPOSE_FILES} exec -u $(USER_UID) ${option} ${service} ${command}


docker-container-cli:
	@docker exec -u $(USER_UID) -it $(container) ${command}


docker-cli-root:
	@docker compose ${DOCKER_COMPOSE_FILES} exec -u root ${service} ${command}


docker-container-cli-root:
	@docker exec -u root -it $(container) ${command}


docker-config:
	@docker compose ${DOCKER_COMPOSE_FILES} config

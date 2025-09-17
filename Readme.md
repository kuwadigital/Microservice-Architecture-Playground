# Kafka, Keycloak, Next.js, and Symfony Microservice Architecture Playground

This project is designed for developers to explore and test the concepts of a microservice architecture. It utilizes Keycloak for authentication and authorization, Next.js for the frontend, Kafka as messaging system and Symfony (with API Platform) for the backend.

## Project Structure

This project consists of the following applications: The first part of the string identifies the folder

1. **keycloak -> Keycloak** - Authentication and authorization server
2. **kuwa-businesspartner-frontend -> Next.js Application** - Frontend application for  kuwa-businesspartner-api
3. **kafka -> Apache Kafka** -  Messaging Application (Queue)
4. **kuwa-businesspartner-api -> Symfony Application** - Backend application
5. **kuwa-product-api -> Symfony Application** - Backend application
6. **kuwa-datasync-api -> Symfony Application** - Backend application


## Getting Started

To get started with the project, follow these steps:

### 1. Create the Environment File

First, create a `.env.local` file in the project root directory. You can do this by running the following command:

```bash
mv .env.local.dist .env.local
```

### 2. Configure Application Ports

In the `.env.local` file, you can customize the exposed ports for all  applications. Look for the environment parameters that contain `*_EXPOSE_*` in their names. 

For example, to change the port on which the Keycloak application will be exposed to your local machine, update the following lines in the `.env.local` file:

```plaintext
KEYCLOAK_HTTP_EXPOSE_PORT=8080
KEYCLOAK_HTTPS_EXPOSE_PORT=8444
KEYCLOAK_DB_EXPOSE_PORT=5432
```

Feel free to adjust these values according to your needs.

### 3. Start the Applications

Update your /etc/hosts file and add the following entry: 

Run the command below to edit the file
```bash 
sudo nano /etc/hosts
```

Add the following entry

**127.0.0.1 host.docker.internal**


Once you have configured the ports and updated your /etc/hosts file, you can start the applications. Run the following command

```bash 
# build and start applications
make app-build-start

```

Other commands you can use to rebuild or restart the services:
```bash 
# rebuild and start applications
make app-rebuild-start

# restart applications without building
make app-restart
```

**Application URL with default ports**

- keycloak: `http://localhost:8080`
- Kafka UI: `http://localhost:8285`
- kuwa-businesspartner-frontend: `http://localhost:3004`
- kuwa-businesspartner-api: `http://localhost:8282`
- kuwa-product-api: `http://localhost:8283`
- kuwa-datasync-api: `http://localhost:8284`

### 4 Starting, Stoping and Restating Individual Applications

```bash
# keycloak
make keycloak-start
make keycloak-stop
make keycloak-restart

# keycloak db
make keycloak-db-start
make keycloak-db-stop
make keycloak-db-restart

# nextjs 
make businesspartner-frontend-start
make businesspartner-frontend-stop
make businesspartner-frontend-restart

# Backend services   
make {service-name-without-kuwa-prefix}-start  # e.g make businesspartner-api-start
make {service-name-without-kuwa-prefix}-stop # e.g make businesspartner-api-stop
make {service-name-without-kuwa-prefix}-restart # e.g make businesspartner-api-restart

# symfony mariad db
make mysql-db-start
make mysql-db-stop
make mysql-db-restart
```

### 5. Application Shell 

```bash
# Keycloak
make keycloak-shell

# Keycloak db
make keycloak-db-shell

# Frontend Application
make businesspartner-frontend-shell

# Backend Application  
make {service-name-without-kuwa-prefix}-shell  # e.g make businesspartner-api-shell

# Mariadb
make mysql-db-shell
```

### 6. Application Logs
```bash
# Keycloak
make keycloak-logs

# Keycloak db
make keycloak-db-logs

# Frontend Application
make businesspartner-frontend-logs

# Backend Application  
make {service-name-without-kuwa-prefix}-logs # e.g make businesspartner-api-logs

# Mariad db
make mysql-db-logs
```
---

This README is a work in progress, and more details will be added soon. If you have any questions or suggestions, feel free to contribute!
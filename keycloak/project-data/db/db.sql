--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4 (Debian 17.4-1.pgdg120+2)
-- Dumped by pg_dump version 17.4 (Debian 17.4-1.pgdg120+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE db;
--
-- Name: db; Type: DATABASE; Schema: -; Owner: dbusr
--

CREATE DATABASE db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'de_DE.utf8';


ALTER DATABASE db OWNER TO dbusr;

\connect db

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: admin_event_entity; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.admin_event_entity (
    id character varying(36) NOT NULL,
    admin_event_time bigint,
    realm_id character varying(255),
    operation_type character varying(255),
    auth_realm_id character varying(255),
    auth_client_id character varying(255),
    auth_user_id character varying(255),
    ip_address character varying(255),
    resource_path character varying(2550),
    representation text,
    error character varying(255),
    resource_type character varying(64),
    details_json text
);


ALTER TABLE public.admin_event_entity OWNER TO dbusr;

--
-- Name: associated_policy; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.associated_policy (
    policy_id character varying(36) NOT NULL,
    associated_policy_id character varying(36) NOT NULL
);


ALTER TABLE public.associated_policy OWNER TO dbusr;

--
-- Name: authentication_execution; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.authentication_execution (
    id character varying(36) NOT NULL,
    alias character varying(255),
    authenticator character varying(36),
    realm_id character varying(36),
    flow_id character varying(36),
    requirement integer,
    priority integer,
    authenticator_flow boolean DEFAULT false NOT NULL,
    auth_flow_id character varying(36),
    auth_config character varying(36)
);


ALTER TABLE public.authentication_execution OWNER TO dbusr;

--
-- Name: authentication_flow; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.authentication_flow (
    id character varying(36) NOT NULL,
    alias character varying(255),
    description character varying(255),
    realm_id character varying(36),
    provider_id character varying(36) DEFAULT 'basic-flow'::character varying NOT NULL,
    top_level boolean DEFAULT false NOT NULL,
    built_in boolean DEFAULT false NOT NULL
);


ALTER TABLE public.authentication_flow OWNER TO dbusr;

--
-- Name: authenticator_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.authenticator_config (
    id character varying(36) NOT NULL,
    alias character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.authenticator_config OWNER TO dbusr;

--
-- Name: authenticator_config_entry; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.authenticator_config_entry (
    authenticator_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.authenticator_config_entry OWNER TO dbusr;

--
-- Name: broker_link; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.broker_link (
    identity_provider character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL,
    broker_user_id character varying(255),
    broker_username character varying(255),
    token text,
    user_id character varying(255) NOT NULL
);


ALTER TABLE public.broker_link OWNER TO dbusr;

--
-- Name: client; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client (
    id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    full_scope_allowed boolean DEFAULT false NOT NULL,
    client_id character varying(255),
    not_before integer,
    public_client boolean DEFAULT false NOT NULL,
    secret character varying(255),
    base_url character varying(255),
    bearer_only boolean DEFAULT false NOT NULL,
    management_url character varying(255),
    surrogate_auth_required boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    protocol character varying(255),
    node_rereg_timeout integer DEFAULT 0,
    frontchannel_logout boolean DEFAULT false NOT NULL,
    consent_required boolean DEFAULT false NOT NULL,
    name character varying(255),
    service_accounts_enabled boolean DEFAULT false NOT NULL,
    client_authenticator_type character varying(255),
    root_url character varying(255),
    description character varying(255),
    registration_token character varying(255),
    standard_flow_enabled boolean DEFAULT true NOT NULL,
    implicit_flow_enabled boolean DEFAULT false NOT NULL,
    direct_access_grants_enabled boolean DEFAULT false NOT NULL,
    always_display_in_console boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client OWNER TO dbusr;

--
-- Name: client_attributes; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_attributes (
    client_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.client_attributes OWNER TO dbusr;

--
-- Name: client_auth_flow_bindings; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_auth_flow_bindings (
    client_id character varying(36) NOT NULL,
    flow_id character varying(36),
    binding_name character varying(255) NOT NULL
);


ALTER TABLE public.client_auth_flow_bindings OWNER TO dbusr;

--
-- Name: client_initial_access; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_initial_access (
    id character varying(36) NOT NULL,
    realm_id character varying(36) NOT NULL,
    "timestamp" integer,
    expiration integer,
    count integer,
    remaining_count integer
);


ALTER TABLE public.client_initial_access OWNER TO dbusr;

--
-- Name: client_node_registrations; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_node_registrations (
    client_id character varying(36) NOT NULL,
    value integer,
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_node_registrations OWNER TO dbusr;

--
-- Name: client_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_scope (
    id character varying(36) NOT NULL,
    name character varying(255),
    realm_id character varying(36),
    description character varying(255),
    protocol character varying(255)
);


ALTER TABLE public.client_scope OWNER TO dbusr;

--
-- Name: client_scope_attributes; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_scope_attributes (
    scope_id character varying(36) NOT NULL,
    value character varying(2048),
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_scope_attributes OWNER TO dbusr;

--
-- Name: client_scope_client; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_scope_client (
    client_id character varying(255) NOT NULL,
    scope_id character varying(255) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client_scope_client OWNER TO dbusr;

--
-- Name: client_scope_role_mapping; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.client_scope_role_mapping (
    scope_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.client_scope_role_mapping OWNER TO dbusr;

--
-- Name: component; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.component (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_id character varying(36),
    provider_id character varying(36),
    provider_type character varying(255),
    realm_id character varying(36),
    sub_type character varying(255)
);


ALTER TABLE public.component OWNER TO dbusr;

--
-- Name: component_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.component_config (
    id character varying(36) NOT NULL,
    component_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.component_config OWNER TO dbusr;

--
-- Name: composite_role; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.composite_role (
    composite character varying(36) NOT NULL,
    child_role character varying(36) NOT NULL
);


ALTER TABLE public.composite_role OWNER TO dbusr;

--
-- Name: credential; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    user_id character varying(36),
    created_date bigint,
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.credential OWNER TO dbusr;

--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE public.databasechangelog OWNER TO dbusr;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE public.databasechangeloglock OWNER TO dbusr;

--
-- Name: default_client_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.default_client_scope (
    realm_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.default_client_scope OWNER TO dbusr;

--
-- Name: event_entity; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.event_entity (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    details_json character varying(2550),
    error character varying(255),
    ip_address character varying(255),
    realm_id character varying(255),
    session_id character varying(255),
    event_time bigint,
    type character varying(255),
    user_id character varying(255),
    details_json_long_value text
);


ALTER TABLE public.event_entity OWNER TO dbusr;

--
-- Name: fed_user_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_attribute (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    value character varying(2024),
    long_value_hash bytea,
    long_value_hash_lower_case bytea,
    long_value text
);


ALTER TABLE public.fed_user_attribute OWNER TO dbusr;

--
-- Name: fed_user_consent; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.fed_user_consent OWNER TO dbusr;

--
-- Name: fed_user_consent_cl_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_consent_cl_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.fed_user_consent_cl_scope OWNER TO dbusr;

--
-- Name: fed_user_credential; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    created_date bigint,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.fed_user_credential OWNER TO dbusr;

--
-- Name: fed_user_group_membership; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_group_membership OWNER TO dbusr;

--
-- Name: fed_user_required_action; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_required_action (
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_required_action OWNER TO dbusr;

--
-- Name: fed_user_role_mapping; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.fed_user_role_mapping (
    role_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_role_mapping OWNER TO dbusr;

--
-- Name: federated_identity; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.federated_identity (
    identity_provider character varying(255) NOT NULL,
    realm_id character varying(36),
    federated_user_id character varying(255),
    federated_username character varying(255),
    token text,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_identity OWNER TO dbusr;

--
-- Name: federated_user; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.federated_user (
    id character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_user OWNER TO dbusr;

--
-- Name: group_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.group_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_attribute OWNER TO dbusr;

--
-- Name: group_role_mapping; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.group_role_mapping (
    role_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_role_mapping OWNER TO dbusr;

--
-- Name: identity_provider; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.identity_provider (
    internal_id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    provider_alias character varying(255),
    provider_id character varying(255),
    store_token boolean DEFAULT false NOT NULL,
    authenticate_by_default boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    add_token_role boolean DEFAULT true NOT NULL,
    trust_email boolean DEFAULT false NOT NULL,
    first_broker_login_flow_id character varying(36),
    post_broker_login_flow_id character varying(36),
    provider_display_name character varying(255),
    link_only boolean DEFAULT false NOT NULL,
    organization_id character varying(255),
    hide_on_login boolean DEFAULT false
);


ALTER TABLE public.identity_provider OWNER TO dbusr;

--
-- Name: identity_provider_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.identity_provider_config (
    identity_provider_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.identity_provider_config OWNER TO dbusr;

--
-- Name: identity_provider_mapper; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.identity_provider_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    idp_alias character varying(255) NOT NULL,
    idp_mapper_name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.identity_provider_mapper OWNER TO dbusr;

--
-- Name: idp_mapper_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.idp_mapper_config (
    idp_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.idp_mapper_config OWNER TO dbusr;

--
-- Name: keycloak_group; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.keycloak_group (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_group character varying(36) NOT NULL,
    realm_id character varying(36),
    type integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.keycloak_group OWNER TO dbusr;

--
-- Name: keycloak_role; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.keycloak_role (
    id character varying(36) NOT NULL,
    client_realm_constraint character varying(255),
    client_role boolean DEFAULT false NOT NULL,
    description character varying(255),
    name character varying(255),
    realm_id character varying(255),
    client character varying(36),
    realm character varying(36)
);


ALTER TABLE public.keycloak_role OWNER TO dbusr;

--
-- Name: migration_model; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.migration_model (
    id character varying(36) NOT NULL,
    version character varying(36),
    update_time bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.migration_model OWNER TO dbusr;

--
-- Name: offline_client_session; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.offline_client_session (
    user_session_id character varying(36) NOT NULL,
    client_id character varying(255) NOT NULL,
    offline_flag character varying(4) NOT NULL,
    "timestamp" integer,
    data text,
    client_storage_provider character varying(36) DEFAULT 'local'::character varying NOT NULL,
    external_client_id character varying(255) DEFAULT 'local'::character varying NOT NULL,
    version integer DEFAULT 0
);


ALTER TABLE public.offline_client_session OWNER TO dbusr;

--
-- Name: offline_user_session; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.offline_user_session (
    user_session_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    created_on integer NOT NULL,
    offline_flag character varying(4) NOT NULL,
    data text,
    last_session_refresh integer DEFAULT 0 NOT NULL,
    broker_session_id character varying(1024),
    version integer DEFAULT 0
);


ALTER TABLE public.offline_user_session OWNER TO dbusr;

--
-- Name: org; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.org (
    id character varying(255) NOT NULL,
    enabled boolean NOT NULL,
    realm_id character varying(255) NOT NULL,
    group_id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(4000),
    alias character varying(255) NOT NULL,
    redirect_url character varying(2048)
);


ALTER TABLE public.org OWNER TO dbusr;

--
-- Name: org_domain; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.org_domain (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    verified boolean NOT NULL,
    org_id character varying(255) NOT NULL
);


ALTER TABLE public.org_domain OWNER TO dbusr;

--
-- Name: policy_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.policy_config (
    policy_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.policy_config OWNER TO dbusr;

--
-- Name: protocol_mapper; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.protocol_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    protocol character varying(255) NOT NULL,
    protocol_mapper_name character varying(255) NOT NULL,
    client_id character varying(36),
    client_scope_id character varying(36)
);


ALTER TABLE public.protocol_mapper OWNER TO dbusr;

--
-- Name: protocol_mapper_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.protocol_mapper_config (
    protocol_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.protocol_mapper_config OWNER TO dbusr;

--
-- Name: realm; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm (
    id character varying(36) NOT NULL,
    access_code_lifespan integer,
    user_action_lifespan integer,
    access_token_lifespan integer,
    account_theme character varying(255),
    admin_theme character varying(255),
    email_theme character varying(255),
    enabled boolean DEFAULT false NOT NULL,
    events_enabled boolean DEFAULT false NOT NULL,
    events_expiration bigint,
    login_theme character varying(255),
    name character varying(255),
    not_before integer,
    password_policy character varying(2550),
    registration_allowed boolean DEFAULT false NOT NULL,
    remember_me boolean DEFAULT false NOT NULL,
    reset_password_allowed boolean DEFAULT false NOT NULL,
    social boolean DEFAULT false NOT NULL,
    ssl_required character varying(255),
    sso_idle_timeout integer,
    sso_max_lifespan integer,
    update_profile_on_soc_login boolean DEFAULT false NOT NULL,
    verify_email boolean DEFAULT false NOT NULL,
    master_admin_client character varying(36),
    login_lifespan integer,
    internationalization_enabled boolean DEFAULT false NOT NULL,
    default_locale character varying(255),
    reg_email_as_username boolean DEFAULT false NOT NULL,
    admin_events_enabled boolean DEFAULT false NOT NULL,
    admin_events_details_enabled boolean DEFAULT false NOT NULL,
    edit_username_allowed boolean DEFAULT false NOT NULL,
    otp_policy_counter integer DEFAULT 0,
    otp_policy_window integer DEFAULT 1,
    otp_policy_period integer DEFAULT 30,
    otp_policy_digits integer DEFAULT 6,
    otp_policy_alg character varying(36) DEFAULT 'HmacSHA1'::character varying,
    otp_policy_type character varying(36) DEFAULT 'totp'::character varying,
    browser_flow character varying(36),
    registration_flow character varying(36),
    direct_grant_flow character varying(36),
    reset_credentials_flow character varying(36),
    client_auth_flow character varying(36),
    offline_session_idle_timeout integer DEFAULT 0,
    revoke_refresh_token boolean DEFAULT false NOT NULL,
    access_token_life_implicit integer DEFAULT 0,
    login_with_email_allowed boolean DEFAULT true NOT NULL,
    duplicate_emails_allowed boolean DEFAULT false NOT NULL,
    docker_auth_flow character varying(36),
    refresh_token_max_reuse integer DEFAULT 0,
    allow_user_managed_access boolean DEFAULT false NOT NULL,
    sso_max_lifespan_remember_me integer DEFAULT 0 NOT NULL,
    sso_idle_timeout_remember_me integer DEFAULT 0 NOT NULL,
    default_role character varying(255)
);


ALTER TABLE public.realm OWNER TO dbusr;

--
-- Name: realm_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_attribute (
    name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    value text
);


ALTER TABLE public.realm_attribute OWNER TO dbusr;

--
-- Name: realm_default_groups; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_default_groups (
    realm_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_default_groups OWNER TO dbusr;

--
-- Name: realm_enabled_event_types; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_enabled_event_types (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_enabled_event_types OWNER TO dbusr;

--
-- Name: realm_events_listeners; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_events_listeners (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_events_listeners OWNER TO dbusr;

--
-- Name: realm_localizations; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_localizations (
    realm_id character varying(255) NOT NULL,
    locale character varying(255) NOT NULL,
    texts text NOT NULL
);


ALTER TABLE public.realm_localizations OWNER TO dbusr;

--
-- Name: realm_required_credential; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_required_credential (
    type character varying(255) NOT NULL,
    form_label character varying(255),
    input boolean DEFAULT false NOT NULL,
    secret boolean DEFAULT false NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_required_credential OWNER TO dbusr;

--
-- Name: realm_smtp_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_smtp_config (
    realm_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.realm_smtp_config OWNER TO dbusr;

--
-- Name: realm_supported_locales; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.realm_supported_locales (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_supported_locales OWNER TO dbusr;

--
-- Name: redirect_uris; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.redirect_uris (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.redirect_uris OWNER TO dbusr;

--
-- Name: required_action_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.required_action_config (
    required_action_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.required_action_config OWNER TO dbusr;

--
-- Name: required_action_provider; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.required_action_provider (
    id character varying(36) NOT NULL,
    alias character varying(255),
    name character varying(255),
    realm_id character varying(36),
    enabled boolean DEFAULT false NOT NULL,
    default_action boolean DEFAULT false NOT NULL,
    provider_id character varying(255),
    priority integer
);


ALTER TABLE public.required_action_provider OWNER TO dbusr;

--
-- Name: resource_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    resource_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_attribute OWNER TO dbusr;

--
-- Name: resource_policy; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_policy (
    resource_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_policy OWNER TO dbusr;

--
-- Name: resource_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_scope (
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_scope OWNER TO dbusr;

--
-- Name: resource_server; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_server (
    id character varying(36) NOT NULL,
    allow_rs_remote_mgmt boolean DEFAULT false NOT NULL,
    policy_enforce_mode smallint NOT NULL,
    decision_strategy smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.resource_server OWNER TO dbusr;

--
-- Name: resource_server_perm_ticket; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_server_perm_ticket (
    id character varying(36) NOT NULL,
    owner character varying(255) NOT NULL,
    requester character varying(255) NOT NULL,
    created_timestamp bigint NOT NULL,
    granted_timestamp bigint,
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36),
    resource_server_id character varying(36) NOT NULL,
    policy_id character varying(36)
);


ALTER TABLE public.resource_server_perm_ticket OWNER TO dbusr;

--
-- Name: resource_server_policy; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_server_policy (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    type character varying(255) NOT NULL,
    decision_strategy smallint,
    logic smallint,
    resource_server_id character varying(36) NOT NULL,
    owner character varying(255)
);


ALTER TABLE public.resource_server_policy OWNER TO dbusr;

--
-- Name: resource_server_resource; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_server_resource (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255),
    icon_uri character varying(255),
    owner character varying(255) NOT NULL,
    resource_server_id character varying(36) NOT NULL,
    owner_managed_access boolean DEFAULT false NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_resource OWNER TO dbusr;

--
-- Name: resource_server_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_server_scope (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    icon_uri character varying(255),
    resource_server_id character varying(36) NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_scope OWNER TO dbusr;

--
-- Name: resource_uris; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.resource_uris (
    resource_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.resource_uris OWNER TO dbusr;

--
-- Name: revoked_token; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.revoked_token (
    id character varying(255) NOT NULL,
    expire bigint NOT NULL
);


ALTER TABLE public.revoked_token OWNER TO dbusr;

--
-- Name: role_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.role_attribute (
    id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255)
);


ALTER TABLE public.role_attribute OWNER TO dbusr;

--
-- Name: scope_mapping; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.scope_mapping (
    client_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_mapping OWNER TO dbusr;

--
-- Name: scope_policy; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.scope_policy (
    scope_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_policy OWNER TO dbusr;

--
-- Name: user_attribute; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_attribute (
    name character varying(255) NOT NULL,
    value character varying(255),
    user_id character varying(36) NOT NULL,
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    long_value_hash bytea,
    long_value_hash_lower_case bytea,
    long_value text
);


ALTER TABLE public.user_attribute OWNER TO dbusr;

--
-- Name: user_consent; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(36) NOT NULL,
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.user_consent OWNER TO dbusr;

--
-- Name: user_consent_client_scope; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_consent_client_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.user_consent_client_scope OWNER TO dbusr;

--
-- Name: user_entity; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_entity (
    id character varying(36) NOT NULL,
    email character varying(255),
    email_constraint character varying(255),
    email_verified boolean DEFAULT false NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    federation_link character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    realm_id character varying(255),
    username character varying(255),
    created_timestamp bigint,
    service_account_client_link character varying(255),
    not_before integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.user_entity OWNER TO dbusr;

--
-- Name: user_federation_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_federation_config (
    user_federation_provider_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_config OWNER TO dbusr;

--
-- Name: user_federation_mapper; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_federation_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    federation_provider_id character varying(36) NOT NULL,
    federation_mapper_type character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.user_federation_mapper OWNER TO dbusr;

--
-- Name: user_federation_mapper_config; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_federation_mapper_config (
    user_federation_mapper_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_mapper_config OWNER TO dbusr;

--
-- Name: user_federation_provider; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_federation_provider (
    id character varying(36) NOT NULL,
    changed_sync_period integer,
    display_name character varying(255),
    full_sync_period integer,
    last_sync integer,
    priority integer,
    provider_name character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.user_federation_provider OWNER TO dbusr;

--
-- Name: user_group_membership; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(36) NOT NULL,
    membership_type character varying(255) NOT NULL
);


ALTER TABLE public.user_group_membership OWNER TO dbusr;

--
-- Name: user_required_action; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_required_action (
    user_id character varying(36) NOT NULL,
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL
);


ALTER TABLE public.user_required_action OWNER TO dbusr;

--
-- Name: user_role_mapping; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.user_role_mapping (
    role_id character varying(255) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_role_mapping OWNER TO dbusr;

--
-- Name: username_login_failure; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.username_login_failure (
    realm_id character varying(36) NOT NULL,
    username character varying(255) NOT NULL,
    failed_login_not_before integer,
    last_failure bigint,
    last_ip_failure character varying(255),
    num_failures integer
);


ALTER TABLE public.username_login_failure OWNER TO dbusr;

--
-- Name: web_origins; Type: TABLE; Schema: public; Owner: dbusr
--

CREATE TABLE public.web_origins (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.web_origins OWNER TO dbusr;

--
-- Data for Name: admin_event_entity; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.admin_event_entity (id, admin_event_time, realm_id, operation_type, auth_realm_id, auth_client_id, auth_user_id, ip_address, resource_path, representation, error, resource_type, details_json) FROM stdin;
cf78409c-c460-4a2c-bbb5-a879759c7f6f	1746189820067	47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	544abcfa-f87c-4ad9-ba62-574688af360b	5ff08df0-6490-4b95-95f8-23f9ddbc1780	172.240.11.1	events/config	{"eventsEnabled":true,"eventsExpiration":86400,"eventsListeners":["kafka","jboss-logging"],"enabledEventTypes":["UPDATE_CONSENT_ERROR","SEND_RESET_PASSWORD","GRANT_CONSENT","VERIFY_PROFILE_ERROR","UPDATE_TOTP","REMOVE_TOTP","REVOKE_GRANT","LOGIN_ERROR","CLIENT_LOGIN","RESET_PASSWORD_ERROR","UPDATE_CREDENTIAL","IMPERSONATE_ERROR","CODE_TO_TOKEN_ERROR","CUSTOM_REQUIRED_ACTION","OAUTH2_DEVICE_CODE_TO_TOKEN_ERROR","RESTART_AUTHENTICATION","UPDATE_PROFILE_ERROR","IMPERSONATE","LOGIN","UPDATE_PASSWORD_ERROR","OAUTH2_DEVICE_VERIFY_USER_CODE","CLIENT_INITIATED_ACCOUNT_LINKING","USER_DISABLED_BY_PERMANENT_LOCKOUT","OAUTH2_EXTENSION_GRANT","REMOVE_CREDENTIAL_ERROR","TOKEN_EXCHANGE","REGISTER","LOGOUT","AUTHREQID_TO_TOKEN","DELETE_ACCOUNT_ERROR","CLIENT_REGISTER","IDENTITY_PROVIDER_LINK_ACCOUNT","USER_DISABLED_BY_TEMPORARY_LOCKOUT","UPDATE_PASSWORD","DELETE_ACCOUNT","FEDERATED_IDENTITY_LINK_ERROR","CLIENT_DELETE","IDENTITY_PROVIDER_FIRST_LOGIN","VERIFY_EMAIL","CLIENT_DELETE_ERROR","CLIENT_LOGIN_ERROR","RESTART_AUTHENTICATION_ERROR","REMOVE_FEDERATED_IDENTITY_ERROR","EXECUTE_ACTIONS","TOKEN_EXCHANGE_ERROR","PERMISSION_TOKEN","FEDERATED_IDENTITY_OVERRIDE_LINK","SEND_IDENTITY_PROVIDER_LINK_ERROR","UPDATE_CREDENTIAL_ERROR","EXECUTE_ACTION_TOKEN_ERROR","SEND_VERIFY_EMAIL","OAUTH2_EXTENSION_GRANT_ERROR","OAUTH2_DEVICE_AUTH","EXECUTE_ACTIONS_ERROR","REMOVE_FEDERATED_IDENTITY","OAUTH2_DEVICE_CODE_TO_TOKEN","IDENTITY_PROVIDER_POST_LOGIN","IDENTITY_PROVIDER_LINK_ACCOUNT_ERROR","FEDERATED_IDENTITY_OVERRIDE_LINK_ERROR","UPDATE_EMAIL","OAUTH2_DEVICE_VERIFY_USER_CODE_ERROR","REGISTER_ERROR","REVOKE_GRANT_ERROR","LOGOUT_ERROR","UPDATE_EMAIL_ERROR","EXECUTE_ACTION_TOKEN","CLIENT_UPDATE_ERROR","UPDATE_PROFILE","AUTHREQID_TO_TOKEN_ERROR","INVITE_ORG_ERROR","FEDERATED_IDENTITY_LINK","CLIENT_REGISTER_ERROR","INVITE_ORG","SEND_VERIFY_EMAIL_ERROR","SEND_IDENTITY_PROVIDER_LINK","RESET_PASSWORD","CLIENT_INITIATED_ACCOUNT_LINKING_ERROR","OAUTH2_DEVICE_AUTH_ERROR","REMOVE_CREDENTIAL","UPDATE_CONSENT","REMOVE_TOTP_ERROR","VERIFY_EMAIL_ERROR","SEND_RESET_PASSWORD_ERROR","CLIENT_UPDATE","IDENTITY_PROVIDER_POST_LOGIN_ERROR","CUSTOM_REQUIRED_ACTION_ERROR","UPDATE_TOTP_ERROR","CODE_TO_TOKEN","VERIFY_PROFILE","GRANT_CONSENT_ERROR","IDENTITY_PROVIDER_FIRST_LOGIN_ERROR"],"adminEventsEnabled":true,"adminEventsDetailsEnabled":true}	\N	REALM	\N
\.


--
-- Data for Name: associated_policy; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.associated_policy (policy_id, associated_policy_id) FROM stdin;
c0d780c9-86e2-4a89-b95f-7587c20dd4bc	0a206b3c-43ba-4a12-89a8-7293335de2d9
73f50b51-ed5f-49dc-8509-1b463208f2ce	903ca00c-423f-4fd5-a01c-53da52089601
73f50b51-ed5f-49dc-8509-1b463208f2ce	7eed1ab9-6e12-4032-8c2b-1bafe1564a7a
d459e42c-73af-420a-8e95-e2f25bba1a9b	7eed1ab9-6e12-4032-8c2b-1bafe1564a7a
ee8e8795-eada-438c-8185-42efb77d5a73	7db207ce-520d-411f-859f-a48b9cb6a974
ee8e8795-eada-438c-8185-42efb77d5a73	7eed1ab9-6e12-4032-8c2b-1bafe1564a7a
\.


--
-- Data for Name: authentication_execution; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) FROM stdin;
e47d3efb-312d-423e-ad99-d104b2823e95	\N	auth-cookie	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	45122d0f-be8b-416e-b5fe-be00be5a3951	2	10	f	\N	\N
513b42cb-72ac-41de-91c0-116cd0111585	\N	auth-spnego	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	45122d0f-be8b-416e-b5fe-be00be5a3951	3	20	f	\N	\N
30fe6fc5-da3a-4a0d-875b-b07a121d2597	\N	identity-provider-redirector	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	45122d0f-be8b-416e-b5fe-be00be5a3951	2	25	f	\N	\N
3d2bd30d-0c25-4f77-8643-316c0783c46e	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	45122d0f-be8b-416e-b5fe-be00be5a3951	2	30	t	bd46f8fc-4f6d-428f-a8b0-e793dd5d0c11	\N
62b95917-7f13-41ad-863b-b20c06de5152	\N	auth-username-password-form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	bd46f8fc-4f6d-428f-a8b0-e793dd5d0c11	0	10	f	\N	\N
e2dd18a9-3e76-499e-9c98-0b32ac543aed	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	bd46f8fc-4f6d-428f-a8b0-e793dd5d0c11	1	20	t	53e66de1-6a13-4d5a-821c-960a0a43888f	\N
fa222d63-a464-4de1-a240-0fb87e93ae7d	\N	conditional-user-configured	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	53e66de1-6a13-4d5a-821c-960a0a43888f	0	10	f	\N	\N
54718036-7c9c-4118-a0ff-c36122c591f5	\N	auth-otp-form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	53e66de1-6a13-4d5a-821c-960a0a43888f	0	20	f	\N	\N
0f3e13d5-f9f5-49d4-ab1c-228425b48902	\N	direct-grant-validate-username	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	eeedf0bc-7aac-4740-9362-e833475f0e80	0	10	f	\N	\N
6d396f67-6fdd-4734-826e-0f18664e92c1	\N	direct-grant-validate-password	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	eeedf0bc-7aac-4740-9362-e833475f0e80	0	20	f	\N	\N
4f5f26e7-c421-4895-9fdb-626ba8e4aea7	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	eeedf0bc-7aac-4740-9362-e833475f0e80	1	30	t	6712e536-9191-4177-aed8-72dadf93bab3	\N
0045514b-c72b-4a95-acc7-6253ec0efa7c	\N	conditional-user-configured	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6712e536-9191-4177-aed8-72dadf93bab3	0	10	f	\N	\N
fbceb894-8500-48b0-8b80-a84e65f97069	\N	direct-grant-validate-otp	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6712e536-9191-4177-aed8-72dadf93bab3	0	20	f	\N	\N
22cfc28f-c7c6-4051-a3bf-3f9a77abd52a	\N	registration-page-form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	c968714d-ace1-4f1c-9572-fd0ca8c72015	0	10	t	64d67098-6340-4b89-b017-91942e239de7	\N
23daca9d-a8f0-4d5e-8de2-d6e46c20a06b	\N	registration-user-creation	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	64d67098-6340-4b89-b017-91942e239de7	0	20	f	\N	\N
a61f6fc5-816f-4b57-bad4-b4acf6c47289	\N	registration-password-action	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	64d67098-6340-4b89-b017-91942e239de7	0	50	f	\N	\N
363d7f62-2d82-4f0e-b541-57e45fc79c52	\N	registration-recaptcha-action	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	64d67098-6340-4b89-b017-91942e239de7	3	60	f	\N	\N
9e02eda0-6d48-4b01-8ce9-0ce9f5c59cf8	\N	registration-terms-and-conditions	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	64d67098-6340-4b89-b017-91942e239de7	3	70	f	\N	\N
74e6e834-2b39-4f05-874f-6efe08355859	\N	reset-credentials-choose-user	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	331df917-92c1-41ca-8c78-bc24ada19f1e	0	10	f	\N	\N
ffda341b-8284-4989-adec-5dbdfde4ee76	\N	reset-credential-email	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	331df917-92c1-41ca-8c78-bc24ada19f1e	0	20	f	\N	\N
0b247a5b-467f-4edf-8ed5-10f74f9f5833	\N	reset-password	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	331df917-92c1-41ca-8c78-bc24ada19f1e	0	30	f	\N	\N
f9ae0b2d-64ed-4e89-bc51-60868559eefb	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	331df917-92c1-41ca-8c78-bc24ada19f1e	1	40	t	6673ad8e-1219-4e10-a647-55ccc7caabad	\N
fce78ab9-364d-450d-b8a6-6768fa8bf0e4	\N	conditional-user-configured	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6673ad8e-1219-4e10-a647-55ccc7caabad	0	10	f	\N	\N
9b60f1f1-a9fe-46f2-9900-2fc28b830aa5	\N	reset-otp	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6673ad8e-1219-4e10-a647-55ccc7caabad	0	20	f	\N	\N
5abcad9e-8881-4820-bafa-0572f90d31cc	\N	client-secret	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	39fa8bbf-c894-42e3-ae45-51500a626b0f	2	10	f	\N	\N
d4a090ef-6715-4f8d-8012-0789c06ad57f	\N	client-jwt	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	39fa8bbf-c894-42e3-ae45-51500a626b0f	2	20	f	\N	\N
dd2cd0d7-ee02-43b1-9584-29e7bb61ba77	\N	client-secret-jwt	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	39fa8bbf-c894-42e3-ae45-51500a626b0f	2	30	f	\N	\N
8a652cc6-f761-447d-a560-4f23e5c5722f	\N	client-x509	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	39fa8bbf-c894-42e3-ae45-51500a626b0f	2	40	f	\N	\N
2587cb3d-8282-4470-b546-9977d22cf7b4	\N	idp-review-profile	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	3dba8935-8e54-47be-996c-e42a48d414c6	0	10	f	\N	daaf0bbb-d934-4fe4-9365-605af8e6db61
a3443a08-0994-46f3-9f40-2d01d2962dc2	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	3dba8935-8e54-47be-996c-e42a48d414c6	0	20	t	6bc8db61-cda5-4f2a-984c-c1b4540c6c8f	\N
e0e20bd8-a6af-4171-b5f5-82762eafdb04	\N	idp-create-user-if-unique	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6bc8db61-cda5-4f2a-984c-c1b4540c6c8f	2	10	f	\N	61a65860-3782-4623-a1b1-e700b76aef0e
c5bbb0ed-4073-46d6-abb9-5cc3d139c814	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	6bc8db61-cda5-4f2a-984c-c1b4540c6c8f	2	20	t	f4ce1519-294e-4eb2-8a7c-693985ba6921	\N
f0e992fc-4737-41ad-b684-4fe75a52d4f1	\N	idp-confirm-link	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f4ce1519-294e-4eb2-8a7c-693985ba6921	0	10	f	\N	\N
9513b901-7708-4109-961d-03ed16d2b3f5	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f4ce1519-294e-4eb2-8a7c-693985ba6921	0	20	t	bacb8ecf-594f-4203-97d2-77dfd9476b5a	\N
88f95e73-43ed-459b-b345-8a280b391414	\N	idp-email-verification	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	bacb8ecf-594f-4203-97d2-77dfd9476b5a	2	10	f	\N	\N
a9dc0a99-a28e-4c09-80f8-2d28d74a608d	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	bacb8ecf-594f-4203-97d2-77dfd9476b5a	2	20	t	083dddd3-07ef-4b1d-8e5f-927a3ed96d74	\N
fdae2439-d44e-443a-8e09-a7d4254f615b	\N	idp-username-password-form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	083dddd3-07ef-4b1d-8e5f-927a3ed96d74	0	10	f	\N	\N
8bfbb775-e4e9-48df-bbac-fc50167e8440	\N	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	083dddd3-07ef-4b1d-8e5f-927a3ed96d74	1	20	t	68b298ac-c452-4ac6-a6e6-83673466e90d	\N
556eea0d-86e9-4cb9-a35a-3edbc66e1a36	\N	conditional-user-configured	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	68b298ac-c452-4ac6-a6e6-83673466e90d	0	10	f	\N	\N
e4c7ae78-c0b7-4269-a0f8-cb4c2e081b20	\N	auth-otp-form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	68b298ac-c452-4ac6-a6e6-83673466e90d	0	20	f	\N	\N
8e848aea-6583-4549-92c1-a602dc2d60fa	\N	http-basic-authenticator	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	c6a8bc72-4f82-4a2c-b8dd-c5ccec4fdfa3	0	10	f	\N	\N
27095d06-efff-46ea-aa18-3b4ca6518061	\N	docker-http-basic-authenticator	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	60587040-2393-409c-85db-12680c541b35	0	10	f	\N	\N
1baac671-c100-44a6-957f-6f337dcdc80e	\N	auth-cookie	47b2165f-b44e-42c2-a3c2-55675da0581f	98e9c75c-acf0-441b-9a4b-dcdeca372327	2	10	f	\N	\N
f8677018-3eb7-4280-a0f8-84afe0df0d90	\N	auth-spnego	47b2165f-b44e-42c2-a3c2-55675da0581f	98e9c75c-acf0-441b-9a4b-dcdeca372327	3	20	f	\N	\N
fa51e7eb-25bd-4a4c-a3fd-6a2d96e7f091	\N	identity-provider-redirector	47b2165f-b44e-42c2-a3c2-55675da0581f	98e9c75c-acf0-441b-9a4b-dcdeca372327	2	25	f	\N	\N
70f8a8ae-dde8-4b81-915e-9862a50cc365	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	98e9c75c-acf0-441b-9a4b-dcdeca372327	2	30	t	d24c0306-abe7-4133-8cc4-7029a91ade2d	\N
1c480214-ea96-4fc9-9cc0-0f3cd8934d1f	\N	auth-username-password-form	47b2165f-b44e-42c2-a3c2-55675da0581f	d24c0306-abe7-4133-8cc4-7029a91ade2d	0	10	f	\N	\N
1ef1131a-a638-4d87-b345-a8f1cde27525	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	d24c0306-abe7-4133-8cc4-7029a91ade2d	1	20	t	334654aa-350c-4780-b96c-da609f35f779	\N
6a5f115d-052f-4ac8-8116-fb62c5da7548	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	334654aa-350c-4780-b96c-da609f35f779	0	10	f	\N	\N
a7b137e1-e7de-4f64-a285-ec506b0e4e4b	\N	auth-otp-form	47b2165f-b44e-42c2-a3c2-55675da0581f	334654aa-350c-4780-b96c-da609f35f779	0	20	f	\N	\N
b7fc9ad7-9824-4a80-be7a-9a56d5930b35	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	98e9c75c-acf0-441b-9a4b-dcdeca372327	2	26	t	ea4bc8c4-3984-4962-b921-f2a8767f596e	\N
a96f94b1-92c1-403e-a3a9-8dc25a946ca4	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	ea4bc8c4-3984-4962-b921-f2a8767f596e	1	10	t	5433bfec-439e-4a88-882e-3ee02b980cb0	\N
ebcd3f55-fc55-45d9-978b-63dc4e788e65	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	5433bfec-439e-4a88-882e-3ee02b980cb0	0	10	f	\N	\N
2a839ff5-ee55-461b-b5ab-35d846e38997	\N	organization	47b2165f-b44e-42c2-a3c2-55675da0581f	5433bfec-439e-4a88-882e-3ee02b980cb0	2	20	f	\N	\N
5caadd1a-cb7f-48f9-a0c6-3624b1f6db4b	\N	direct-grant-validate-username	47b2165f-b44e-42c2-a3c2-55675da0581f	a5d68e5a-4ca4-4f38-a92a-85e6074d8f5a	0	10	f	\N	\N
f80bc820-ac00-465f-b367-d62bae47a7ad	\N	direct-grant-validate-password	47b2165f-b44e-42c2-a3c2-55675da0581f	a5d68e5a-4ca4-4f38-a92a-85e6074d8f5a	0	20	f	\N	\N
c5a08c78-002c-4fd9-b62f-4f27757c6bc1	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	a5d68e5a-4ca4-4f38-a92a-85e6074d8f5a	1	30	t	4d93232d-ea21-4987-9571-d8542a047f24	\N
e60e614b-a9e8-41cf-9923-1b8b54098f0a	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	4d93232d-ea21-4987-9571-d8542a047f24	0	10	f	\N	\N
dc7214d6-bb83-4b4a-9d47-0a79299ffb5b	\N	direct-grant-validate-otp	47b2165f-b44e-42c2-a3c2-55675da0581f	4d93232d-ea21-4987-9571-d8542a047f24	0	20	f	\N	\N
827f67cd-c5c3-4f9a-b47f-9d31f43b9ca1	\N	registration-page-form	47b2165f-b44e-42c2-a3c2-55675da0581f	b1e52df2-8903-4dfd-995f-69e83ebd170b	0	10	t	6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	\N
bcd729db-900a-4906-b156-f50604ad882f	\N	registration-user-creation	47b2165f-b44e-42c2-a3c2-55675da0581f	6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	0	20	f	\N	\N
910a572e-8374-4426-b33d-7dc48016648e	\N	registration-password-action	47b2165f-b44e-42c2-a3c2-55675da0581f	6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	0	50	f	\N	\N
61ac2ff8-59ff-4913-ad55-de4e265189f4	\N	registration-recaptcha-action	47b2165f-b44e-42c2-a3c2-55675da0581f	6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	3	60	f	\N	\N
fc065c66-992c-465c-b467-d6adcbc7b80d	\N	registration-terms-and-conditions	47b2165f-b44e-42c2-a3c2-55675da0581f	6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	3	70	f	\N	\N
e65b3ad0-a13a-4884-bc34-e3ea5fe4cf34	\N	reset-credentials-choose-user	47b2165f-b44e-42c2-a3c2-55675da0581f	2c922e3b-ec24-4554-bf20-b93860e191ec	0	10	f	\N	\N
d7d9fe5c-ea7b-4980-84a2-2628f84d6cd0	\N	reset-credential-email	47b2165f-b44e-42c2-a3c2-55675da0581f	2c922e3b-ec24-4554-bf20-b93860e191ec	0	20	f	\N	\N
805ee9a1-4c38-4500-9cfa-9810e208c62b	\N	reset-password	47b2165f-b44e-42c2-a3c2-55675da0581f	2c922e3b-ec24-4554-bf20-b93860e191ec	0	30	f	\N	\N
bc41ed2a-a1f0-44f1-800b-7f28a907c6d2	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	2c922e3b-ec24-4554-bf20-b93860e191ec	1	40	t	63e22769-db09-42b4-926b-80937283aabd	\N
9b620037-6a1c-4577-8d5b-1105f7c13500	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	63e22769-db09-42b4-926b-80937283aabd	0	10	f	\N	\N
625e68a0-f244-40fb-b9e5-c0f0faf73ad5	\N	reset-otp	47b2165f-b44e-42c2-a3c2-55675da0581f	63e22769-db09-42b4-926b-80937283aabd	0	20	f	\N	\N
95fd910f-ba93-4be7-9fe0-6fd0f53127a8	\N	client-secret	47b2165f-b44e-42c2-a3c2-55675da0581f	ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	2	10	f	\N	\N
220708ff-27c4-46ea-91f7-eefca90264ad	\N	client-jwt	47b2165f-b44e-42c2-a3c2-55675da0581f	ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	2	20	f	\N	\N
07c57d96-0e77-4be5-86d2-657f3d7bf34d	\N	client-secret-jwt	47b2165f-b44e-42c2-a3c2-55675da0581f	ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	2	30	f	\N	\N
bdd729a3-7d30-4c50-97ed-e0bcbb1abec4	\N	client-x509	47b2165f-b44e-42c2-a3c2-55675da0581f	ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	2	40	f	\N	\N
308cb681-1f4f-4326-b7d8-e333aec3bafe	\N	idp-review-profile	47b2165f-b44e-42c2-a3c2-55675da0581f	30bdbd08-5994-484d-8f35-e3bf0639feef	0	10	f	\N	319b2e71-7e34-4f4c-8a4f-7e89dd77f500
978355c1-31ed-4243-867b-fadaa0057bc9	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	30bdbd08-5994-484d-8f35-e3bf0639feef	0	20	t	866b2946-98b5-4cf3-b624-24ab9271f48a	\N
99fc88ba-d52d-4dd5-896e-f9d1a4f7813d	\N	idp-create-user-if-unique	47b2165f-b44e-42c2-a3c2-55675da0581f	866b2946-98b5-4cf3-b624-24ab9271f48a	2	10	f	\N	21d7efa1-8202-4a87-99f6-648cc785c422
72f28221-847e-410e-ac67-8deeaee0fada	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	866b2946-98b5-4cf3-b624-24ab9271f48a	2	20	t	ba1b50d2-b98e-4b11-9a96-cd3900bad8fa	\N
96466e14-617a-489b-b4e0-333a82c13d47	\N	idp-confirm-link	47b2165f-b44e-42c2-a3c2-55675da0581f	ba1b50d2-b98e-4b11-9a96-cd3900bad8fa	0	10	f	\N	\N
38d95ff8-d15c-4f5c-918f-4e5435565e10	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	ba1b50d2-b98e-4b11-9a96-cd3900bad8fa	0	20	t	ceb77c9d-f4d5-43db-88e0-116fb2a535a7	\N
e8371878-ad39-44b4-9c75-e67e30c0ed79	\N	idp-email-verification	47b2165f-b44e-42c2-a3c2-55675da0581f	ceb77c9d-f4d5-43db-88e0-116fb2a535a7	2	10	f	\N	\N
009489f4-d89e-47ac-9183-d98a485b7a43	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	ceb77c9d-f4d5-43db-88e0-116fb2a535a7	2	20	t	7a9f4b9c-fb15-4a94-8e0f-55d56c0794d1	\N
61bd9aab-7a2c-4092-8cea-98b3ba73f35f	\N	idp-username-password-form	47b2165f-b44e-42c2-a3c2-55675da0581f	7a9f4b9c-fb15-4a94-8e0f-55d56c0794d1	0	10	f	\N	\N
9670f81e-bd7a-4d8a-aaa4-3df453e61565	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	7a9f4b9c-fb15-4a94-8e0f-55d56c0794d1	1	20	t	50f5bfe5-88d8-4f37-988f-f39da5fbefb1	\N
10cc8c19-d405-4926-8e8f-10219c408de6	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	50f5bfe5-88d8-4f37-988f-f39da5fbefb1	0	10	f	\N	\N
b650c495-be31-4196-95a9-17e6f1638c00	\N	auth-otp-form	47b2165f-b44e-42c2-a3c2-55675da0581f	50f5bfe5-88d8-4f37-988f-f39da5fbefb1	0	20	f	\N	\N
e4592c7d-3225-4af7-a61b-22ef52d053b6	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	30bdbd08-5994-484d-8f35-e3bf0639feef	1	50	t	09478a7a-e528-43c1-acee-0bf252ed56a8	\N
cc9dd93c-7b6f-4ca1-8497-be52cf1e348f	\N	conditional-user-configured	47b2165f-b44e-42c2-a3c2-55675da0581f	09478a7a-e528-43c1-acee-0bf252ed56a8	0	10	f	\N	\N
95813749-59c6-41d5-b4b8-496873f5fba9	\N	idp-add-organization-member	47b2165f-b44e-42c2-a3c2-55675da0581f	09478a7a-e528-43c1-acee-0bf252ed56a8	0	20	f	\N	\N
a0153bfa-73b0-4e6b-9cc6-f8db38748880	\N	http-basic-authenticator	47b2165f-b44e-42c2-a3c2-55675da0581f	35dc2ff5-bcbd-4278-92a4-83e2735dd5a6	0	10	f	\N	\N
ac19f1c2-25cf-48d1-a4fb-9885a3acf14b	\N	docker-http-basic-authenticator	47b2165f-b44e-42c2-a3c2-55675da0581f	76e45270-092d-4968-b059-988883f881bd	0	10	f	\N	\N
\.


--
-- Data for Name: authentication_flow; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) FROM stdin;
45122d0f-be8b-416e-b5fe-be00be5a3951	browser	Browser based authentication	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
bd46f8fc-4f6d-428f-a8b0-e793dd5d0c11	forms	Username, password, otp and other auth forms.	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
53e66de1-6a13-4d5a-821c-960a0a43888f	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
eeedf0bc-7aac-4740-9362-e833475f0e80	direct grant	OpenID Connect Resource Owner Grant	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
6712e536-9191-4177-aed8-72dadf93bab3	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
c968714d-ace1-4f1c-9572-fd0ca8c72015	registration	Registration flow	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
64d67098-6340-4b89-b017-91942e239de7	registration form	Registration form	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	form-flow	f	t
331df917-92c1-41ca-8c78-bc24ada19f1e	reset credentials	Reset credentials for a user if they forgot their password or something	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
6673ad8e-1219-4e10-a647-55ccc7caabad	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
39fa8bbf-c894-42e3-ae45-51500a626b0f	clients	Base authentication for clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	client-flow	t	t
3dba8935-8e54-47be-996c-e42a48d414c6	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
6bc8db61-cda5-4f2a-984c-c1b4540c6c8f	User creation or linking	Flow for the existing/non-existing user alternatives	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
f4ce1519-294e-4eb2-8a7c-693985ba6921	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
bacb8ecf-594f-4203-97d2-77dfd9476b5a	Account verification options	Method with which to verity the existing account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
083dddd3-07ef-4b1d-8e5f-927a3ed96d74	Verify Existing Account by Re-authentication	Reauthentication of existing account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
68b298ac-c452-4ac6-a6e6-83673466e90d	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	f	t
c6a8bc72-4f82-4a2c-b8dd-c5ccec4fdfa3	saml ecp	SAML ECP Profile Authentication Flow	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
60587040-2393-409c-85db-12680c541b35	docker auth	Used by Docker clients to authenticate against the IDP	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	basic-flow	t	t
98e9c75c-acf0-441b-9a4b-dcdeca372327	browser	Browser based authentication	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
d24c0306-abe7-4133-8cc4-7029a91ade2d	forms	Username, password, otp and other auth forms.	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
334654aa-350c-4780-b96c-da609f35f779	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
ea4bc8c4-3984-4962-b921-f2a8767f596e	Organization	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
5433bfec-439e-4a88-882e-3ee02b980cb0	Browser - Conditional Organization	Flow to determine if the organization identity-first login is to be used	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
a5d68e5a-4ca4-4f38-a92a-85e6074d8f5a	direct grant	OpenID Connect Resource Owner Grant	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
4d93232d-ea21-4987-9571-d8542a047f24	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
b1e52df2-8903-4dfd-995f-69e83ebd170b	registration	Registration flow	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
6e49bf48-0a91-44eb-b3e6-d7618a9a8db3	registration form	Registration form	47b2165f-b44e-42c2-a3c2-55675da0581f	form-flow	f	t
2c922e3b-ec24-4554-bf20-b93860e191ec	reset credentials	Reset credentials for a user if they forgot their password or something	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
63e22769-db09-42b4-926b-80937283aabd	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	clients	Base authentication for clients	47b2165f-b44e-42c2-a3c2-55675da0581f	client-flow	t	t
30bdbd08-5994-484d-8f35-e3bf0639feef	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
866b2946-98b5-4cf3-b624-24ab9271f48a	User creation or linking	Flow for the existing/non-existing user alternatives	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
ba1b50d2-b98e-4b11-9a96-cd3900bad8fa	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
ceb77c9d-f4d5-43db-88e0-116fb2a535a7	Account verification options	Method with which to verity the existing account	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
7a9f4b9c-fb15-4a94-8e0f-55d56c0794d1	Verify Existing Account by Re-authentication	Reauthentication of existing account	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
50f5bfe5-88d8-4f37-988f-f39da5fbefb1	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
09478a7a-e528-43c1-acee-0bf252ed56a8	First Broker Login - Conditional Organization	Flow to determine if the authenticator that adds organization members is to be used	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	f	t
35dc2ff5-bcbd-4278-92a4-83e2735dd5a6	saml ecp	SAML ECP Profile Authentication Flow	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
76e45270-092d-4968-b059-988883f881bd	docker auth	Used by Docker clients to authenticate against the IDP	47b2165f-b44e-42c2-a3c2-55675da0581f	basic-flow	t	t
\.


--
-- Data for Name: authenticator_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.authenticator_config (id, alias, realm_id) FROM stdin;
daaf0bbb-d934-4fe4-9365-605af8e6db61	review profile config	6dbaf642-093e-4b01-8d5f-2e00a1c4874d
61a65860-3782-4623-a1b1-e700b76aef0e	create unique user config	6dbaf642-093e-4b01-8d5f-2e00a1c4874d
319b2e71-7e34-4f4c-8a4f-7e89dd77f500	review profile config	47b2165f-b44e-42c2-a3c2-55675da0581f
21d7efa1-8202-4a87-99f6-648cc785c422	create unique user config	47b2165f-b44e-42c2-a3c2-55675da0581f
\.


--
-- Data for Name: authenticator_config_entry; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.authenticator_config_entry (authenticator_id, value, name) FROM stdin;
61a65860-3782-4623-a1b1-e700b76aef0e	false	require.password.update.after.registration
daaf0bbb-d934-4fe4-9365-605af8e6db61	missing	update.profile.on.first.login
21d7efa1-8202-4a87-99f6-648cc785c422	false	require.password.update.after.registration
319b2e71-7e34-4f4c-8a4f-7e89dd77f500	missing	update.profile.on.first.login
\.


--
-- Data for Name: broker_link; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.broker_link (identity_provider, storage_provider_id, realm_id, broker_user_id, broker_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) FROM stdin;
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	f	master-realm	0	f	\N	\N	t	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	0	f	f	master Realm	f	client-secret	\N	\N	\N	t	f	f	f
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	f	account	0	t	\N	/realms/master/account/	f	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
406b9adf-7c81-427c-a025-861328fed477	t	f	account-console	0	t	\N	/realms/master/account/	f	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
f07510d9-c621-41d0-9328-539e4e3d9de2	t	f	broker	0	f	\N	\N	t	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
544abcfa-f87c-4ad9-ba62-574688af360b	t	t	security-admin-console	0	t	\N	/admin/master/console/	f	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
20943cbc-6e23-475a-af94-abd71c3f1a76	t	t	admin-cli	0	t	\N	\N	f	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
7870c868-f25c-475d-bb21-83e53483451e	t	f	kuwa-realm	0	f	\N	\N	t	\N	f	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	0	f	f	kuwa Realm	f	client-secret	\N	\N	\N	t	f	f	f
78ee01b9-c830-445d-8a0c-525cac2bc142	t	f	realm-management	0	f	\N	\N	t	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_realm-management}	f	client-secret	\N	\N	\N	t	f	f	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	f	account	0	t	\N	/realms/kuwa/account/	f	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	t	f	account-console	0	t	\N	/realms/kuwa/account/	f	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
e361f08d-1137-4af3-9ae4-812edbd061f5	t	f	broker	0	f	\N	\N	t	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	t	t	security-admin-console	0	t	\N	/admin/kuwa/console/	f	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
f8954cad-f623-4618-9cef-760271c840f4	t	t	admin-cli	0	t	\N	\N	f	\N	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	t	t	kuwa-businesspartner-api	0	f	Qdys62nWEkSnEHmlQBF6c2jEOr2xkOD4	http://localhost:8282	f	http://localhost:8282	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	-1	t	f	kuwa-businesspartner-api	t	client-secret	http://localhost:8282		\N	t	f	t	f
f1786a22-b890-403f-a72f-2aca5797bdb3	t	t	kuwa-product-api	0	f	KJgmU0BMR5YbXEt2mXAcZL8z3msgxHpE	http://localhost:8283	f	http://localhost:8283	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	-1	t	f	kuwa-product-api	t	client-secret	http://localhost:8283		\N	t	f	t	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	t	t	kuwa-businesspartner-frontend	0	t	\N	http://localhost:3004	f	http://localhost:3004	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	-1	t	f	kuwa-businesspartner-frontend	f	client-secret	http://localhost:3004		\N	t	f	t	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	t	t	kuwa-datasync-api	0	f	xzIfaDuqnOrFi3rIn06NQPAKAQdOP6P8	http://localhost:8284	f	http://localhost:8284	f	47b2165f-b44e-42c2-a3c2-55675da0581f	openid-connect	-1	t	f	kuwa-datasync-api	t	client-secret	http://localhost:8284		\N	t	f	t	f
\.


--
-- Data for Name: client_attributes; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_attributes (client_id, name, value) FROM stdin;
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	post.logout.redirect.uris	+
406b9adf-7c81-427c-a025-861328fed477	post.logout.redirect.uris	+
406b9adf-7c81-427c-a025-861328fed477	pkce.code.challenge.method	S256
544abcfa-f87c-4ad9-ba62-574688af360b	post.logout.redirect.uris	+
544abcfa-f87c-4ad9-ba62-574688af360b	pkce.code.challenge.method	S256
544abcfa-f87c-4ad9-ba62-574688af360b	client.use.lightweight.access.token.enabled	true
20943cbc-6e23-475a-af94-abd71c3f1a76	client.use.lightweight.access.token.enabled	true
2257179d-57bb-4a8c-b28b-e33906b8d0fc	post.logout.redirect.uris	+
8c670cd7-52f4-4c7a-81c3-73ca46197d83	post.logout.redirect.uris	+
8c670cd7-52f4-4c7a-81c3-73ca46197d83	pkce.code.challenge.method	S256
b7d7d181-ec17-47ff-8986-ccee85f0b3db	post.logout.redirect.uris	+
b7d7d181-ec17-47ff-8986-ccee85f0b3db	pkce.code.challenge.method	S256
b7d7d181-ec17-47ff-8986-ccee85f0b3db	client.use.lightweight.access.token.enabled	true
f8954cad-f623-4618-9cef-760271c840f4	client.use.lightweight.access.token.enabled	true
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	oauth2.device.authorization.grant.enabled	false
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	oidc.ciba.grant.enabled	false
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	post.logout.redirect.uris	http://localhost:3004/*##http://localhost/*
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	backchannel.logout.session.required	true
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	backchannel.logout.revoke.offline.tokens	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	oauth2.device.authorization.grant.enabled	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	backchannel.logout.session.required	true
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	backchannel.logout.revoke.offline.tokens	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	realm_client	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	display.on.consent.screen	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	client.secret.creation.time	1741684975
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	oidc.ciba.grant.enabled	false
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	realm_client	false
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	display.on.consent.screen	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	use.refresh.tokens	true
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	client_credentials.use_refresh_token	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	token.response.type.bearer.lower-case	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	tls.client.certificate.bound.access.tokens	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	require.pushed.authorization.requests	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	client.use.lightweight.access.token.enabled	false
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	acr.loa.map	{}
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	client.introspection.response.allow.jwt.claim.enabled	false
f1786a22-b890-403f-a72f-2aca5797bdb3	client.secret.creation.time	1744727933
f1786a22-b890-403f-a72f-2aca5797bdb3	oauth2.device.authorization.grant.enabled	false
f1786a22-b890-403f-a72f-2aca5797bdb3	oidc.ciba.grant.enabled	false
f1786a22-b890-403f-a72f-2aca5797bdb3	backchannel.logout.session.required	true
f1786a22-b890-403f-a72f-2aca5797bdb3	backchannel.logout.revoke.offline.tokens	false
f1786a22-b890-403f-a72f-2aca5797bdb3	realm_client	false
f1786a22-b890-403f-a72f-2aca5797bdb3	display.on.consent.screen	false
007dd8a8-13b3-4b14-a143-e6f2c352e272	client.secret.creation.time	1744800661
007dd8a8-13b3-4b14-a143-e6f2c352e272	oauth2.device.authorization.grant.enabled	false
007dd8a8-13b3-4b14-a143-e6f2c352e272	oidc.ciba.grant.enabled	false
007dd8a8-13b3-4b14-a143-e6f2c352e272	backchannel.logout.session.required	true
007dd8a8-13b3-4b14-a143-e6f2c352e272	backchannel.logout.revoke.offline.tokens	false
007dd8a8-13b3-4b14-a143-e6f2c352e272	realm_client	false
007dd8a8-13b3-4b14-a143-e6f2c352e272	display.on.consent.screen	false
\.


--
-- Data for Name: client_auth_flow_bindings; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_auth_flow_bindings (client_id, flow_id, binding_name) FROM stdin;
\.


--
-- Data for Name: client_initial_access; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_initial_access (id, realm_id, "timestamp", expiration, count, remaining_count) FROM stdin;
\.


--
-- Data for Name: client_node_registrations; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_node_registrations (client_id, value, name) FROM stdin;
\.


--
-- Data for Name: client_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_scope (id, name, realm_id, description, protocol) FROM stdin;
88e1659b-3e91-45af-b631-c32a8130fafd	offline_access	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect built-in scope: offline_access	openid-connect
c1e161ab-b26c-428d-ac44-2100f7211620	role_list	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	SAML role list	saml
b5b0b838-2ef9-4f55-a718-08a14b3e567a	saml_organization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	Organization Membership	saml
4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	profile	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect built-in scope: profile	openid-connect
62dccc46-9ccc-4310-95d8-9e40f4940224	email	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect built-in scope: email	openid-connect
48f49c61-dd06-457b-a396-261d6e711b70	address	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect built-in scope: address	openid-connect
b05ef4c0-823e-472f-817a-8d57d51b71d9	phone	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect built-in scope: phone	openid-connect
277a08b5-4929-4b27-acb8-410d515de36e	roles	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect scope for add user roles to the access token	openid-connect
2ab26d80-1b15-4a76-9595-e51ba1db2c7a	web-origins	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect scope for add allowed web origins to the access token	openid-connect
70a48ea3-7815-4e30-8c48-42688b189731	microprofile-jwt	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	Microprofile - JWT built-in scope	openid-connect
1247eef9-7066-4540-a602-ea03ed9769c1	acr	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
89b873d6-c13e-4842-b199-991791c6e992	basic	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	OpenID Connect scope for add all basic claims to the token	openid-connect
771521a7-34b9-4952-8161-ac9a845ca4e4	organization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	Additional claims about the organization a subject belongs to	openid-connect
f74f17d9-3359-4fea-97f9-eb03e9b5fd11	offline_access	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect built-in scope: offline_access	openid-connect
44a02ee2-82a1-4f92-b392-bdce4e868ed7	role_list	47b2165f-b44e-42c2-a3c2-55675da0581f	SAML role list	saml
b9656cba-f5e6-4507-8fbc-d9d9d9dae8dc	saml_organization	47b2165f-b44e-42c2-a3c2-55675da0581f	Organization Membership	saml
c1ced35e-ee34-45c8-be5b-870453d2f633	profile	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect built-in scope: profile	openid-connect
94f91570-6a39-4cd0-8654-c68fdbf6de37	email	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect built-in scope: email	openid-connect
0292639b-122c-4f83-96dc-a93a654c47fb	address	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect built-in scope: address	openid-connect
dbc94743-c1fa-48b9-abf5-f48298da88d3	phone	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect built-in scope: phone	openid-connect
6b227447-b712-46c2-9fe1-9fc62d73e832	roles	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect scope for add user roles to the access token	openid-connect
0f8d483e-ecaa-40f2-b36e-298ac2ff9084	web-origins	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect scope for add allowed web origins to the access token	openid-connect
41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	microprofile-jwt	47b2165f-b44e-42c2-a3c2-55675da0581f	Microprofile - JWT built-in scope	openid-connect
1c3398c9-f22a-4a69-9859-979f45130838	acr	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
edde2ec9-0119-4117-908b-4b4125f5dd43	basic	47b2165f-b44e-42c2-a3c2-55675da0581f	OpenID Connect scope for add all basic claims to the token	openid-connect
b24ce10b-d2e0-4ddf-808e-487ec98c4de1	organization	47b2165f-b44e-42c2-a3c2-55675da0581f	Additional claims about the organization a subject belongs to	openid-connect
\.


--
-- Data for Name: client_scope_attributes; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_scope_attributes (scope_id, value, name) FROM stdin;
88e1659b-3e91-45af-b631-c32a8130fafd	true	display.on.consent.screen
88e1659b-3e91-45af-b631-c32a8130fafd	${offlineAccessScopeConsentText}	consent.screen.text
c1e161ab-b26c-428d-ac44-2100f7211620	true	display.on.consent.screen
c1e161ab-b26c-428d-ac44-2100f7211620	${samlRoleListScopeConsentText}	consent.screen.text
b5b0b838-2ef9-4f55-a718-08a14b3e567a	false	display.on.consent.screen
4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	true	display.on.consent.screen
4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	${profileScopeConsentText}	consent.screen.text
4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	true	include.in.token.scope
62dccc46-9ccc-4310-95d8-9e40f4940224	true	display.on.consent.screen
62dccc46-9ccc-4310-95d8-9e40f4940224	${emailScopeConsentText}	consent.screen.text
62dccc46-9ccc-4310-95d8-9e40f4940224	true	include.in.token.scope
48f49c61-dd06-457b-a396-261d6e711b70	true	display.on.consent.screen
48f49c61-dd06-457b-a396-261d6e711b70	${addressScopeConsentText}	consent.screen.text
48f49c61-dd06-457b-a396-261d6e711b70	true	include.in.token.scope
b05ef4c0-823e-472f-817a-8d57d51b71d9	true	display.on.consent.screen
b05ef4c0-823e-472f-817a-8d57d51b71d9	${phoneScopeConsentText}	consent.screen.text
b05ef4c0-823e-472f-817a-8d57d51b71d9	true	include.in.token.scope
277a08b5-4929-4b27-acb8-410d515de36e	true	display.on.consent.screen
277a08b5-4929-4b27-acb8-410d515de36e	${rolesScopeConsentText}	consent.screen.text
277a08b5-4929-4b27-acb8-410d515de36e	false	include.in.token.scope
2ab26d80-1b15-4a76-9595-e51ba1db2c7a	false	display.on.consent.screen
2ab26d80-1b15-4a76-9595-e51ba1db2c7a		consent.screen.text
2ab26d80-1b15-4a76-9595-e51ba1db2c7a	false	include.in.token.scope
70a48ea3-7815-4e30-8c48-42688b189731	false	display.on.consent.screen
70a48ea3-7815-4e30-8c48-42688b189731	true	include.in.token.scope
1247eef9-7066-4540-a602-ea03ed9769c1	false	display.on.consent.screen
1247eef9-7066-4540-a602-ea03ed9769c1	false	include.in.token.scope
89b873d6-c13e-4842-b199-991791c6e992	false	display.on.consent.screen
89b873d6-c13e-4842-b199-991791c6e992	false	include.in.token.scope
771521a7-34b9-4952-8161-ac9a845ca4e4	true	display.on.consent.screen
771521a7-34b9-4952-8161-ac9a845ca4e4	${organizationScopeConsentText}	consent.screen.text
771521a7-34b9-4952-8161-ac9a845ca4e4	true	include.in.token.scope
f74f17d9-3359-4fea-97f9-eb03e9b5fd11	true	display.on.consent.screen
f74f17d9-3359-4fea-97f9-eb03e9b5fd11	${offlineAccessScopeConsentText}	consent.screen.text
44a02ee2-82a1-4f92-b392-bdce4e868ed7	true	display.on.consent.screen
44a02ee2-82a1-4f92-b392-bdce4e868ed7	${samlRoleListScopeConsentText}	consent.screen.text
b9656cba-f5e6-4507-8fbc-d9d9d9dae8dc	false	display.on.consent.screen
c1ced35e-ee34-45c8-be5b-870453d2f633	true	display.on.consent.screen
c1ced35e-ee34-45c8-be5b-870453d2f633	${profileScopeConsentText}	consent.screen.text
c1ced35e-ee34-45c8-be5b-870453d2f633	true	include.in.token.scope
94f91570-6a39-4cd0-8654-c68fdbf6de37	true	display.on.consent.screen
94f91570-6a39-4cd0-8654-c68fdbf6de37	${emailScopeConsentText}	consent.screen.text
94f91570-6a39-4cd0-8654-c68fdbf6de37	true	include.in.token.scope
0292639b-122c-4f83-96dc-a93a654c47fb	true	display.on.consent.screen
0292639b-122c-4f83-96dc-a93a654c47fb	${addressScopeConsentText}	consent.screen.text
0292639b-122c-4f83-96dc-a93a654c47fb	true	include.in.token.scope
dbc94743-c1fa-48b9-abf5-f48298da88d3	true	display.on.consent.screen
dbc94743-c1fa-48b9-abf5-f48298da88d3	${phoneScopeConsentText}	consent.screen.text
dbc94743-c1fa-48b9-abf5-f48298da88d3	true	include.in.token.scope
6b227447-b712-46c2-9fe1-9fc62d73e832	true	display.on.consent.screen
6b227447-b712-46c2-9fe1-9fc62d73e832	${rolesScopeConsentText}	consent.screen.text
6b227447-b712-46c2-9fe1-9fc62d73e832	false	include.in.token.scope
0f8d483e-ecaa-40f2-b36e-298ac2ff9084	false	display.on.consent.screen
0f8d483e-ecaa-40f2-b36e-298ac2ff9084		consent.screen.text
0f8d483e-ecaa-40f2-b36e-298ac2ff9084	false	include.in.token.scope
41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	false	display.on.consent.screen
41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	true	include.in.token.scope
1c3398c9-f22a-4a69-9859-979f45130838	false	display.on.consent.screen
1c3398c9-f22a-4a69-9859-979f45130838	false	include.in.token.scope
edde2ec9-0119-4117-908b-4b4125f5dd43	false	display.on.consent.screen
edde2ec9-0119-4117-908b-4b4125f5dd43	false	include.in.token.scope
b24ce10b-d2e0-4ddf-808e-487ec98c4de1	true	display.on.consent.screen
b24ce10b-d2e0-4ddf-808e-487ec98c4de1	${organizationScopeConsentText}	consent.screen.text
b24ce10b-d2e0-4ddf-808e-487ec98c4de1	true	include.in.token.scope
\.


--
-- Data for Name: client_scope_client; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_scope_client (client_id, scope_id, default_scope) FROM stdin;
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	277a08b5-4929-4b27-acb8-410d515de36e	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	1247eef9-7066-4540-a602-ea03ed9769c1	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	89b873d6-c13e-4842-b199-991791c6e992	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	62dccc46-9ccc-4310-95d8-9e40f4940224	t
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	48f49c61-dd06-457b-a396-261d6e711b70	f
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	771521a7-34b9-4952-8161-ac9a845ca4e4	f
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	70a48ea3-7815-4e30-8c48-42688b189731	f
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	88e1659b-3e91-45af-b631-c32a8130fafd	f
406b9adf-7c81-427c-a025-861328fed477	277a08b5-4929-4b27-acb8-410d515de36e	t
406b9adf-7c81-427c-a025-861328fed477	1247eef9-7066-4540-a602-ea03ed9769c1	t
406b9adf-7c81-427c-a025-861328fed477	89b873d6-c13e-4842-b199-991791c6e992	t
406b9adf-7c81-427c-a025-861328fed477	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
406b9adf-7c81-427c-a025-861328fed477	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
406b9adf-7c81-427c-a025-861328fed477	62dccc46-9ccc-4310-95d8-9e40f4940224	t
406b9adf-7c81-427c-a025-861328fed477	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
406b9adf-7c81-427c-a025-861328fed477	48f49c61-dd06-457b-a396-261d6e711b70	f
406b9adf-7c81-427c-a025-861328fed477	771521a7-34b9-4952-8161-ac9a845ca4e4	f
406b9adf-7c81-427c-a025-861328fed477	70a48ea3-7815-4e30-8c48-42688b189731	f
406b9adf-7c81-427c-a025-861328fed477	88e1659b-3e91-45af-b631-c32a8130fafd	f
20943cbc-6e23-475a-af94-abd71c3f1a76	277a08b5-4929-4b27-acb8-410d515de36e	t
20943cbc-6e23-475a-af94-abd71c3f1a76	1247eef9-7066-4540-a602-ea03ed9769c1	t
20943cbc-6e23-475a-af94-abd71c3f1a76	89b873d6-c13e-4842-b199-991791c6e992	t
20943cbc-6e23-475a-af94-abd71c3f1a76	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
20943cbc-6e23-475a-af94-abd71c3f1a76	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
20943cbc-6e23-475a-af94-abd71c3f1a76	62dccc46-9ccc-4310-95d8-9e40f4940224	t
20943cbc-6e23-475a-af94-abd71c3f1a76	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
20943cbc-6e23-475a-af94-abd71c3f1a76	48f49c61-dd06-457b-a396-261d6e711b70	f
20943cbc-6e23-475a-af94-abd71c3f1a76	771521a7-34b9-4952-8161-ac9a845ca4e4	f
20943cbc-6e23-475a-af94-abd71c3f1a76	70a48ea3-7815-4e30-8c48-42688b189731	f
20943cbc-6e23-475a-af94-abd71c3f1a76	88e1659b-3e91-45af-b631-c32a8130fafd	f
f07510d9-c621-41d0-9328-539e4e3d9de2	277a08b5-4929-4b27-acb8-410d515de36e	t
f07510d9-c621-41d0-9328-539e4e3d9de2	1247eef9-7066-4540-a602-ea03ed9769c1	t
f07510d9-c621-41d0-9328-539e4e3d9de2	89b873d6-c13e-4842-b199-991791c6e992	t
f07510d9-c621-41d0-9328-539e4e3d9de2	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
f07510d9-c621-41d0-9328-539e4e3d9de2	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
f07510d9-c621-41d0-9328-539e4e3d9de2	62dccc46-9ccc-4310-95d8-9e40f4940224	t
f07510d9-c621-41d0-9328-539e4e3d9de2	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
f07510d9-c621-41d0-9328-539e4e3d9de2	48f49c61-dd06-457b-a396-261d6e711b70	f
f07510d9-c621-41d0-9328-539e4e3d9de2	771521a7-34b9-4952-8161-ac9a845ca4e4	f
f07510d9-c621-41d0-9328-539e4e3d9de2	70a48ea3-7815-4e30-8c48-42688b189731	f
f07510d9-c621-41d0-9328-539e4e3d9de2	88e1659b-3e91-45af-b631-c32a8130fafd	f
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	277a08b5-4929-4b27-acb8-410d515de36e	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	1247eef9-7066-4540-a602-ea03ed9769c1	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	89b873d6-c13e-4842-b199-991791c6e992	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	62dccc46-9ccc-4310-95d8-9e40f4940224	t
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	48f49c61-dd06-457b-a396-261d6e711b70	f
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	771521a7-34b9-4952-8161-ac9a845ca4e4	f
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	70a48ea3-7815-4e30-8c48-42688b189731	f
2c5ef2f2-2744-45a4-84d4-3f415fdffb66	88e1659b-3e91-45af-b631-c32a8130fafd	f
544abcfa-f87c-4ad9-ba62-574688af360b	277a08b5-4929-4b27-acb8-410d515de36e	t
544abcfa-f87c-4ad9-ba62-574688af360b	1247eef9-7066-4540-a602-ea03ed9769c1	t
544abcfa-f87c-4ad9-ba62-574688af360b	89b873d6-c13e-4842-b199-991791c6e992	t
544abcfa-f87c-4ad9-ba62-574688af360b	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
544abcfa-f87c-4ad9-ba62-574688af360b	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
544abcfa-f87c-4ad9-ba62-574688af360b	62dccc46-9ccc-4310-95d8-9e40f4940224	t
544abcfa-f87c-4ad9-ba62-574688af360b	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
544abcfa-f87c-4ad9-ba62-574688af360b	48f49c61-dd06-457b-a396-261d6e711b70	f
544abcfa-f87c-4ad9-ba62-574688af360b	771521a7-34b9-4952-8161-ac9a845ca4e4	f
544abcfa-f87c-4ad9-ba62-574688af360b	70a48ea3-7815-4e30-8c48-42688b189731	f
544abcfa-f87c-4ad9-ba62-574688af360b	88e1659b-3e91-45af-b631-c32a8130fafd	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	c1ced35e-ee34-45c8-be5b-870453d2f633	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	1c3398c9-f22a-4a69-9859-979f45130838	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	edde2ec9-0119-4117-908b-4b4125f5dd43	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	6b227447-b712-46c2-9fe1-9fc62d73e832	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
2257179d-57bb-4a8c-b28b-e33906b8d0fc	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	0292639b-122c-4f83-96dc-a93a654c47fb	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
2257179d-57bb-4a8c-b28b-e33906b8d0fc	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	c1ced35e-ee34-45c8-be5b-870453d2f633	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	1c3398c9-f22a-4a69-9859-979f45130838	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	edde2ec9-0119-4117-908b-4b4125f5dd43	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	6b227447-b712-46c2-9fe1-9fc62d73e832	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
8c670cd7-52f4-4c7a-81c3-73ca46197d83	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	0292639b-122c-4f83-96dc-a93a654c47fb	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
8c670cd7-52f4-4c7a-81c3-73ca46197d83	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
f8954cad-f623-4618-9cef-760271c840f4	c1ced35e-ee34-45c8-be5b-870453d2f633	t
f8954cad-f623-4618-9cef-760271c840f4	1c3398c9-f22a-4a69-9859-979f45130838	t
f8954cad-f623-4618-9cef-760271c840f4	edde2ec9-0119-4117-908b-4b4125f5dd43	t
f8954cad-f623-4618-9cef-760271c840f4	6b227447-b712-46c2-9fe1-9fc62d73e832	t
f8954cad-f623-4618-9cef-760271c840f4	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
f8954cad-f623-4618-9cef-760271c840f4	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
f8954cad-f623-4618-9cef-760271c840f4	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
f8954cad-f623-4618-9cef-760271c840f4	0292639b-122c-4f83-96dc-a93a654c47fb	f
f8954cad-f623-4618-9cef-760271c840f4	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
f8954cad-f623-4618-9cef-760271c840f4	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
f8954cad-f623-4618-9cef-760271c840f4	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
e361f08d-1137-4af3-9ae4-812edbd061f5	c1ced35e-ee34-45c8-be5b-870453d2f633	t
e361f08d-1137-4af3-9ae4-812edbd061f5	1c3398c9-f22a-4a69-9859-979f45130838	t
e361f08d-1137-4af3-9ae4-812edbd061f5	edde2ec9-0119-4117-908b-4b4125f5dd43	t
e361f08d-1137-4af3-9ae4-812edbd061f5	6b227447-b712-46c2-9fe1-9fc62d73e832	t
e361f08d-1137-4af3-9ae4-812edbd061f5	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
e361f08d-1137-4af3-9ae4-812edbd061f5	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
e361f08d-1137-4af3-9ae4-812edbd061f5	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
e361f08d-1137-4af3-9ae4-812edbd061f5	0292639b-122c-4f83-96dc-a93a654c47fb	f
e361f08d-1137-4af3-9ae4-812edbd061f5	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
e361f08d-1137-4af3-9ae4-812edbd061f5	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
e361f08d-1137-4af3-9ae4-812edbd061f5	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
78ee01b9-c830-445d-8a0c-525cac2bc142	c1ced35e-ee34-45c8-be5b-870453d2f633	t
78ee01b9-c830-445d-8a0c-525cac2bc142	1c3398c9-f22a-4a69-9859-979f45130838	t
78ee01b9-c830-445d-8a0c-525cac2bc142	edde2ec9-0119-4117-908b-4b4125f5dd43	t
78ee01b9-c830-445d-8a0c-525cac2bc142	6b227447-b712-46c2-9fe1-9fc62d73e832	t
78ee01b9-c830-445d-8a0c-525cac2bc142	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
78ee01b9-c830-445d-8a0c-525cac2bc142	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
78ee01b9-c830-445d-8a0c-525cac2bc142	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
78ee01b9-c830-445d-8a0c-525cac2bc142	0292639b-122c-4f83-96dc-a93a654c47fb	f
78ee01b9-c830-445d-8a0c-525cac2bc142	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
78ee01b9-c830-445d-8a0c-525cac2bc142	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
78ee01b9-c830-445d-8a0c-525cac2bc142	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	c1ced35e-ee34-45c8-be5b-870453d2f633	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	1c3398c9-f22a-4a69-9859-979f45130838	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	edde2ec9-0119-4117-908b-4b4125f5dd43	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	6b227447-b712-46c2-9fe1-9fc62d73e832	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
b7d7d181-ec17-47ff-8986-ccee85f0b3db	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	0292639b-122c-4f83-96dc-a93a654c47fb	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
b7d7d181-ec17-47ff-8986-ccee85f0b3db	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	c1ced35e-ee34-45c8-be5b-870453d2f633	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	1c3398c9-f22a-4a69-9859-979f45130838	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	edde2ec9-0119-4117-908b-4b4125f5dd43	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	6b227447-b712-46c2-9fe1-9fc62d73e832	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	0292639b-122c-4f83-96dc-a93a654c47fb	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	c1ced35e-ee34-45c8-be5b-870453d2f633	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	1c3398c9-f22a-4a69-9859-979f45130838	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	edde2ec9-0119-4117-908b-4b4125f5dd43	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	6b227447-b712-46c2-9fe1-9fc62d73e832	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	0292639b-122c-4f83-96dc-a93a654c47fb	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
f1786a22-b890-403f-a72f-2aca5797bdb3	c1ced35e-ee34-45c8-be5b-870453d2f633	t
f1786a22-b890-403f-a72f-2aca5797bdb3	1c3398c9-f22a-4a69-9859-979f45130838	t
f1786a22-b890-403f-a72f-2aca5797bdb3	edde2ec9-0119-4117-908b-4b4125f5dd43	t
f1786a22-b890-403f-a72f-2aca5797bdb3	6b227447-b712-46c2-9fe1-9fc62d73e832	t
f1786a22-b890-403f-a72f-2aca5797bdb3	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
f1786a22-b890-403f-a72f-2aca5797bdb3	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
f1786a22-b890-403f-a72f-2aca5797bdb3	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
f1786a22-b890-403f-a72f-2aca5797bdb3	0292639b-122c-4f83-96dc-a93a654c47fb	f
f1786a22-b890-403f-a72f-2aca5797bdb3	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
f1786a22-b890-403f-a72f-2aca5797bdb3	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
f1786a22-b890-403f-a72f-2aca5797bdb3	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	c1ced35e-ee34-45c8-be5b-870453d2f633	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	1c3398c9-f22a-4a69-9859-979f45130838	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	edde2ec9-0119-4117-908b-4b4125f5dd43	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	6b227447-b712-46c2-9fe1-9fc62d73e832	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
007dd8a8-13b3-4b14-a143-e6f2c352e272	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	0292639b-122c-4f83-96dc-a93a654c47fb	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
007dd8a8-13b3-4b14-a143-e6f2c352e272	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
\.


--
-- Data for Name: client_scope_role_mapping; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.client_scope_role_mapping (scope_id, role_id) FROM stdin;
88e1659b-3e91-45af-b631-c32a8130fafd	a2fc420b-e62f-4a50-b8d5-cc6c8570294e
f74f17d9-3359-4fea-97f9-eb03e9b5fd11	5d104cc9-c79b-4e71-adfe-b430fa90f275
\.


--
-- Data for Name: component; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) FROM stdin;
7e124491-1542-4a7e-8ef4-aa2662709378	Trusted Hosts	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
7296173b-e485-4dc5-bdfe-e748b3616e02	Consent Required	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
07c12265-b20b-40dc-ad59-61af3f38d7f7	Full Scope Disabled	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
e3dba6ce-263e-495a-ab2b-ec39699150fe	Max Clients Limit	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
545f741f-47ee-4d60-b60d-ba6b03a3b698	Allowed Protocol Mapper Types	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
20bf2994-51a7-4bdb-83de-ebe97f9a8289	Allowed Client Scopes	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	anonymous
143d539a-7e04-4085-91ff-fbc3c3387839	Allowed Protocol Mapper Types	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	authenticated
af8d08f0-b671-4dcd-a172-d1143a64324b	Allowed Client Scopes	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	authenticated
ea595b7b-cd2b-4d18-94f3-dadfff9be23d	rsa-generated	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	rsa-generated	org.keycloak.keys.KeyProvider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N
03e83c83-5dec-4052-9bf3-9a7634ff7c0c	rsa-enc-generated	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	rsa-enc-generated	org.keycloak.keys.KeyProvider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N
21955634-a54e-4a5f-9438-505bedc777dd	hmac-generated-hs512	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	hmac-generated	org.keycloak.keys.KeyProvider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N
836389c9-15a8-4709-be7f-237d552dacfb	aes-generated	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	aes-generated	org.keycloak.keys.KeyProvider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N
63a67a31-312c-40a1-bf1a-637a4ff0e29e	\N	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	declarative-user-profile	org.keycloak.userprofile.UserProfileProvider	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N
6840563b-fe88-4209-8288-3cc574d8e879	rsa-generated	47b2165f-b44e-42c2-a3c2-55675da0581f	rsa-generated	org.keycloak.keys.KeyProvider	47b2165f-b44e-42c2-a3c2-55675da0581f	\N
29154c29-8195-4909-be89-950e6c7117e2	rsa-enc-generated	47b2165f-b44e-42c2-a3c2-55675da0581f	rsa-enc-generated	org.keycloak.keys.KeyProvider	47b2165f-b44e-42c2-a3c2-55675da0581f	\N
fa0417db-bd9d-4a8e-b19e-22e16eb44b27	hmac-generated-hs512	47b2165f-b44e-42c2-a3c2-55675da0581f	hmac-generated	org.keycloak.keys.KeyProvider	47b2165f-b44e-42c2-a3c2-55675da0581f	\N
efa400f0-c1d8-4d51-908a-2f1c4f4bf240	aes-generated	47b2165f-b44e-42c2-a3c2-55675da0581f	aes-generated	org.keycloak.keys.KeyProvider	47b2165f-b44e-42c2-a3c2-55675da0581f	\N
3c00ee42-ade4-4543-82eb-841e38031f6d	Trusted Hosts	47b2165f-b44e-42c2-a3c2-55675da0581f	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
8133f4b4-8c20-4532-8a7a-e159c28c348b	Consent Required	47b2165f-b44e-42c2-a3c2-55675da0581f	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
61cd9b37-42a6-4d13-ad45-8b473f9d96dd	Full Scope Disabled	47b2165f-b44e-42c2-a3c2-55675da0581f	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
bc3e37ff-5c68-4023-bdb9-a4c8e71d5734	Max Clients Limit	47b2165f-b44e-42c2-a3c2-55675da0581f	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	Allowed Protocol Mapper Types	47b2165f-b44e-42c2-a3c2-55675da0581f	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
4782bfed-0e09-4ba7-9e93-8c59c43b8633	Allowed Client Scopes	47b2165f-b44e-42c2-a3c2-55675da0581f	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	anonymous
9acd9634-5d29-4900-b94d-937850fea5f9	Allowed Protocol Mapper Types	47b2165f-b44e-42c2-a3c2-55675da0581f	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	authenticated
66765ec4-3dff-491c-8216-0fbab8a877f6	Allowed Client Scopes	47b2165f-b44e-42c2-a3c2-55675da0581f	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	authenticated
\.


--
-- Data for Name: component_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.component_config (id, component_id, name, value) FROM stdin;
f323d4a3-905f-48d8-a9f1-fd92e58a9d83	af8d08f0-b671-4dcd-a172-d1143a64324b	allow-default-scopes	true
1603754c-287c-4865-89ba-600d64c6ee44	20bf2994-51a7-4bdb-83de-ebe97f9a8289	allow-default-scopes	true
1b9cc6a1-9f5f-49a3-839d-06ad53b30a71	7e124491-1542-4a7e-8ef4-aa2662709378	host-sending-registration-request-must-match	true
4804d2b1-633c-4a0c-9813-b69f8b7e3164	7e124491-1542-4a7e-8ef4-aa2662709378	client-uris-must-match	true
2136c583-1c40-456e-9286-cfa68393952b	e3dba6ce-263e-495a-ab2b-ec39699150fe	max-clients	200
bfb674c1-f980-4fb9-975a-283186ce1d4c	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
59a04cc5-6029-450f-8240-e011bdc2eaaa	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
0d57d05c-f749-44f2-b224-11fece673809	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
97f8a796-eb2a-4912-b199-ec9a29a89ecd	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	saml-role-list-mapper
5081067e-6d07-4577-83fd-8d0911568087	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	saml-user-property-mapper
4b0b412c-1026-43e8-9e45-14d6fa51c402	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	oidc-address-mapper
4d318cd7-fc15-49e8-8495-b2823c083936	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	oidc-full-name-mapper
39d3bf4e-e2e9-4899-9dfb-871aac9c6140	143d539a-7e04-4085-91ff-fbc3c3387839	allowed-protocol-mapper-types	saml-user-attribute-mapper
7df3e3c9-3627-492f-bb17-bbd8079a119a	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	oidc-full-name-mapper
6feff21f-c215-4bdb-abf8-df69e7e8ec72	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	saml-user-property-mapper
179d73ea-c206-4dc3-884e-8162fb4eb3f9	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	saml-role-list-mapper
006da74d-97d4-48e0-9821-cdde7f38fe9c	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
0b07b234-ef5d-4e07-8cca-46fb99ef7d36	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
0584cc03-33be-4345-a3cc-f8604da1d068	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	saml-user-attribute-mapper
7e1f6ba7-6d90-4d7e-acdd-379069f49b20	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	oidc-address-mapper
ba9cbe58-c04d-4b71-a30d-5b552cd53a31	545f741f-47ee-4d60-b60d-ba6b03a3b698	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
e78a755b-bd6a-476a-8ee4-501d1a264292	836389c9-15a8-4709-be7f-237d552dacfb	kid	40b73721-fbca-447f-ba3a-331af7fc19a2
59eb051e-3064-4569-9624-3444a3d32435	836389c9-15a8-4709-be7f-237d552dacfb	secret	LPqy6qbh4M2F2WuQV-KlZg
cecbb0f1-0e67-41dd-920a-efc6ff865f7a	836389c9-15a8-4709-be7f-237d552dacfb	priority	100
ca538567-3a72-4090-adea-6a258a5e1b29	63a67a31-312c-40a1-bf1a-637a4ff0e29e	kc.user.profile.config	{"attributes":[{"name":"username","displayName":"${username}","validations":{"length":{"min":3,"max":255},"username-prohibited-characters":{},"up-username-not-idn-homograph":{}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"email","displayName":"${email}","validations":{"email":{},"length":{"max":255}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"firstName","displayName":"${firstName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"lastName","displayName":"${lastName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false}],"groups":[{"name":"user-metadata","displayHeader":"User metadata","displayDescription":"Attributes, which refer to user metadata"}]}
52a7e571-e63d-4f11-8077-30168086c0ef	21955634-a54e-4a5f-9438-505bedc777dd	kid	51604527-8018-47a7-8dc3-f0a10b7b6da4
1e57732d-731e-426a-9b56-ae4db50c3fb3	21955634-a54e-4a5f-9438-505bedc777dd	algorithm	HS512
c365f5e7-862f-4d61-b486-4d2302deae74	21955634-a54e-4a5f-9438-505bedc777dd	priority	100
f120a1a6-1d95-43e0-ac3f-c7237b871995	21955634-a54e-4a5f-9438-505bedc777dd	secret	vFOWmPvbCHo-QxWQp8lEmZAETCRtwzz7WUMCrkTR2owtC6uQ2u6SEbNu2jufYJUeuJI3yiy4T96Qxggs4WMG2IoPKclQ4T38iaPNJ2b2yXS7-3rgovv_QAvi5QlF6T0qmusBWaZMHoRKIIo1ogPnWY6-B_OWwYlyhTiMjmqQX0w
9fc961e8-61c6-4eff-ba0b-7bdebc63cc4a	03e83c83-5dec-4052-9bf3-9a7634ff7c0c	certificate	MIICmzCCAYMCBgGVauYFdjANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjUwMzA2MDk1ODM0WhcNMzUwMzA2MTAwMDE0WjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC2ijSr+w1GCQ7J+L9FMY+V2Rnv4TmcmNSjOMsZ7/BD3iAhOL+V0f9GsvG1fqBFnGTy26mZeOnkVwX0iBVKJhjqC5UNzoY0Oi354ZjHUo5M4h7C4cWx4bOiD36hdoEMdvxwvoF3VTSuR4JowzS4/BQAFZas4ulIpLD+aC2Gz3Azhbwd7jHDduqCrYPEBEHbu6Ut8NEMNMHzz8ZvGpuToMKVO0wNMYDfjl0/BuobCDFRv5UQ6aKsXp1q8fpLMVTh1uVOzioDfTQITFCZQJbOY9+KuFLOcp1vck452JRm5bhZiX+SKL4aBGBdQOiTXfQ16I/JutWTweMjUPWk6PsNycRdAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAIPuZ9li8kLmebsIOZ4TG7ahRsdRZrH/8QqfQfIBLIHpPm1TxHXwRZ7PkRe2E2rwNnJhM8Ez5bhbn/8IEOHdWXbSQCnoFiT38BasloJgE7W2xiuUwOGe3aO36CdNthfC7RuAM0ips5D2/LSn2g3Ve1QUuJgMIaxSKL9Lmc2+99d6XVdDVH8BArZXF4bu/88f8Oi+nf+Uyvv/6VEShG+iX/kxlIPd3SdUvoLRwf3SdetLU3YsiuOvYft1O+nmW/ZIVaWPsQDfF7wFIBznqX6v1k7mkFkzPMVyTsFwaiz5jQ/GWKpSES5cO93q9MBTO9o7MEZNChjCZH360ZNU2vUfiUw=
b9215af3-0a11-4a89-a1cd-321665bb4297	03e83c83-5dec-4052-9bf3-9a7634ff7c0c	priority	100
d1c850fd-4940-4f14-8856-10d943a8f815	03e83c83-5dec-4052-9bf3-9a7634ff7c0c	algorithm	RSA-OAEP
96081e09-e24b-45df-bcc0-7cbbef459e25	03e83c83-5dec-4052-9bf3-9a7634ff7c0c	privateKey	MIIEowIBAAKCAQEAtoo0q/sNRgkOyfi/RTGPldkZ7+E5nJjUozjLGe/wQ94gITi/ldH/RrLxtX6gRZxk8tupmXjp5FcF9IgVSiYY6guVDc6GNDot+eGYx1KOTOIewuHFseGzog9+oXaBDHb8cL6Bd1U0rkeCaMM0uPwUABWWrOLpSKSw/mgths9wM4W8He4xw3bqgq2DxARB27ulLfDRDDTB88/Gbxqbk6DClTtMDTGA345dPwbqGwgxUb+VEOmirF6davH6SzFU4dblTs4qA300CExQmUCWzmPfirhSznKdb3JOOdiUZuW4WYl/kii+GgRgXUDok130NeiPybrVk8HjI1D1pOj7DcnEXQIDAQABAoIBAFYTpfLTV9cGvmqPWeKPFF5dGdX8JuapStwNE/kPJAVc4VnJIM7NT8tO5pvnMjyhGxlKbBdq5SA/yRcedKuae3UiMQ9pq+9E4BlNQHX9gAzRNCBBxq+y9rodBGGvN/tgwHmJ3BMhos3r+prcMiho9iV0CLFN7yPKRYwyJAXGG+qvAUsWNe+cXYP0g7uePEwugyRD8f5JrcRZiC9UcfkvTjnDyP6zqSepvVqm+V8ZCZbMmF9FQCKpdBgDjgdn3dZ+CdnflsXAkhq2rtPf4skwDv0TsrkSEcLNI/jpo4FhGBn77Wdvj6/93kPJj9NdL2rIBzFVaBk2RRZM2Mt3qeYPISECgYEA5wTamX7u/kwBq9iZj3DG1xag3CKwgHct+syvw17I8XdnMipHvWqh2lmW8rWnFdE/G9lToFvrvh58v/qrTorlRoMm1/DYMIkg4aa00XBOVr7AjlpuGxp1e7phlDErJBej1N5gZLbpbqnUc1NshelvfA5eXvjqQpklpqSJ+Zw0Og8CgYEAykdWQPE1+Il92tWZBSsudx9FswWEr6S7I6IuIXRAqRSqqOA5SdMAv5Acw7i6CSWHTl/2xI00dNt4jre5E0ab/zf+IOw2rPzPgSaDGclI9U3VkukCoU5Nrnaav/gxQYb7rGW987upcEMqBprS24LzhvazZbeu4qOZyaoEkbtVdtMCgYBtpUcfbTh/Z5Gvf0k65FrrgSjt8mT1RBuFmpqdTqJuwK4xCBIum6qgGL9lCMR5vWuHizl+tcII5S1ubMnbqF6zfdH00bG6L4t0rgvKD9SOpVB8//ycTo2OIOLpVADWy4WNpdH4WzwlsuNLrT+nuyiXp7Ywu1FsNIXDNvrphrLfDwKBgHK5dxAqPoQR5xGgp8MotJfXYr6gWJsOAR26tBNBThMXp5tUYOmgBQKhB89yDAF4CX/IKbtcou3MNFotlYh7OarM5RNjJbeDQ2VqpFyRrxGB7an/AgDe2mwi1K4gZD9YAZHLuqpsOzNyxHkugn0BjoFzllgQj933EBgyl5jX+ScFAoGBAJf+8V++qfPWRPivnSiSUtbVQzwjCbYvcwdgWxnymqD3mPNeaC52BsRb351JL4wnsUIR5JPD1T53kydrb/FbVtPHv5VFAHf4WMN/f+V8Y+3iew1gFCrUPIplKqRu4m/ZEda9Ab8fGLgM7hV5Tv/e1FwcfFAz7cwQ99I1jd88pZzd
3ed00cb8-07d5-4820-8c3a-f7a97ecf6734	03e83c83-5dec-4052-9bf3-9a7634ff7c0c	keyUse	ENC
bad73598-d2df-4fe2-825a-fc778a72db08	ea595b7b-cd2b-4d18-94f3-dadfff9be23d	privateKey	MIIEogIBAAKCAQEAxKJXtgxMOVpgKJwu1BGe6evRhyIuDGGOfpPTZ45m//3Q8mOp6lQgy17VRkq4uzq4DwFUn9+pTC8f/kC+VnG5BUV1yUts2VBL9EzOYvfY/82YAkC+2lJB8n2Ri0krIna0fwtufs3tLF0xuEde0nQDYIzvp9sKPDlZTbXGb+bZ8QYJIPul/waB0U/b+yMN/mVoTrm8wTrylqjU7SxiI6WlaOavFIBoG2wTGVQLuhXGTX98ziT6LgHi3w9C72v+daRA6c81UJdKNoS4xP3SYJVlv6gJZEn6N73eBRNADDG90Wk9tghM+RdLyoK2KjFrY/GOzWQ4BH5U9ZQDmpK58+WbFwIDAQABAoIBAAqJBYNe0U6usEGSF1LhcXmTBZzkkJcKkGSTwwXks/wPO1IL/knsdqgEIrqAvQ5lrQA7eq8+KodHFxhmRkxst2m4OQFZ+zEBg7BJKohUQy92x9LcaTKv/uc2dxqBXGrySpAWqrWR5Efg47hoioS4Fojmbt4Ndv+XCwPbiLrszCHaWq+IV4ffn2IHYiwemwmu+SfTfuNSPmcDNb4mqSyDp5PYkRQd2nuYQm8xXTN193ktR8B0CfkXwJXJvAmikSUoUfH17+pDt8IlcVWCM0IOF6Ya/uks5D4ssYJyZmpdgVnNU1p2q7+3bzeEyIYB9rRNByXMNsYXUICDyyjyY6hwuMECgYEA/6l5h/fzOg5h1UftEg8s4V+3NOQkbYq4I6AG8VZmdkUD61a0+d3lYqF9dFmV+aPfbQntkrKy/vCC+cdFzkWlr4zmDj8v1o/SkvsDL8EArva1cLaRkNGzD/SKflrY8oNupJ4XE3RGIA05wPeKCxJsAWErvMpzYOfbmArWrAGGIKcCgYEAxOTkBsdqoNSQ4p+Elyf9dcQ9MWKeiQmvHl4tUK+Jo7rwKSETB60qSj5/5pc9b06hmQuI1ZXqNI0368jv/GUoe1MZ6Xiqt/+/vwStvFEI5oAK34gQ9oRaDadDbqtG7at+R9eWj8/sB5r4XlIETgYbZEquc5LWOQktugD3pevVEBECgYAvCeV8aNhthBvn+/XYbsZZKR0yNA+nv/AlTdo5KSZs+EHCWQ+vMW50+TV15M29QrNnAn6dkRdx5JqUjl9/ljzn0cq6MFIC7i9WL6zkamRPzMCRXmXl+U8yzlF08g4cgKYoz5V7VNdaKlTH9kOFyfvpPRGpCK6107MJhGT+/MDK3QKBgHWtG3/VtavT/5gCoNs6omi9VZlriLb8m7Y5sTm1AD1kH99lDhubalgfTJADuksJItn2o9yLkgPAlziLyqr9xpkWjLkWTmpUJ0TCRhf0Eq64vkbk6sZ7Sds5Kbs+ENFBmuLTPgBL05SkEWdF+56qVbq2S9d1XiWOj87IfzqiXaARAoGAX3Dft0YVIpe/kJYjsfd7n/rgdLe0mUANdNJ01Se9SC5BGcV1oop1zMUgwTnb2bcziTfln63rG9rpwDJWkoynDB0jVg/D2c4+Qzhxbj5phOkEtCuD1iVMlxFzb81TNV/UOij8w8jVuDeHcrvtJgW+Uz8MatXTLrQK4FBqQNfc/6g=
bde24f9f-1d7b-44c3-b2ff-55777cc2ca05	ea595b7b-cd2b-4d18-94f3-dadfff9be23d	keyUse	SIG
e952bef4-7d45-4f5d-85b0-dbd836b9c640	ea595b7b-cd2b-4d18-94f3-dadfff9be23d	certificate	MIICmzCCAYMCBgGVauYEgDANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjUwMzA2MDk1ODM0WhcNMzUwMzA2MTAwMDE0WjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDEole2DEw5WmAonC7UEZ7p69GHIi4MYY5+k9Nnjmb//dDyY6nqVCDLXtVGSri7OrgPAVSf36lMLx/+QL5WcbkFRXXJS2zZUEv0TM5i99j/zZgCQL7aUkHyfZGLSSsidrR/C25+ze0sXTG4R17SdANgjO+n2wo8OVlNtcZv5tnxBgkg+6X/BoHRT9v7Iw3+ZWhOubzBOvKWqNTtLGIjpaVo5q8UgGgbbBMZVAu6FcZNf3zOJPouAeLfD0Lva/51pEDpzzVQl0o2hLjE/dJglWW/qAlkSfo3vd4FE0AMMb3RaT22CEz5F0vKgrYqMWtj8Y7NZDgEflT1lAOakrnz5ZsXAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAA3we6Jd1mRic+W+z/U2XQUD/G9iJ87tnv1OcMVsw6FEFlgNi3SkXljvSgWDamlxi4y5oYqT1FpygfEeGkvKz1Ol4wIfCXp5NLS85s11TVO9yZlRzmCBzCrJwC4Z0dICQGD38Z5JPZ7rDHtlanRIsmpKjk5H3QvxVg/EAkoG0+S/8L5eN5G+RaFeRMbgke8qkPGHJZEAmBQkqoyzRE/pxghd8wtHCoUoh/vO+K3fr+I0X/lv8HaU0lsbDzR5tCKkzqDKFM1li8bEETVdHU3kUjIylFu1yDjw14UxtkSG0JW1nexVa5V831teriafm3aNN521Z5eiHVUGwGdpcahj7cg=
2554b971-0e84-4230-8d61-bbe085acee12	ea595b7b-cd2b-4d18-94f3-dadfff9be23d	priority	100
493e7ee9-5735-4746-b1e1-801a0a447285	29154c29-8195-4909-be89-950e6c7117e2	algorithm	RSA-OAEP
eeb5a4aa-99cb-4acb-b6b6-be535f9b8d41	29154c29-8195-4909-be89-950e6c7117e2	priority	100
0a7f1664-72dc-4e30-bf2c-f6b5ee3b33e5	29154c29-8195-4909-be89-950e6c7117e2	certificate	MIICkzCCAXsCBgGVhGZk4DANBgkqhkiG9w0BAQsFADANMQswCQYDVQQDDAJ0MzAeFw0yNTAzMTEwODQ5MTdaFw0zNTAzMTEwODUwNTdaMA0xCzAJBgNVBAMMAnQzMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA2pwwk8f73X/oyM38d/aXAFv3QI6SPIv3JugeBeJ9OTSb7/1Mm9Qj06fM/v4Gsc/EA/v3MoCF33thOpzpm1oVlRJ2H6Dnaak3Q74HrQdMc6Gbkt+Q4ui8CCRleaZmW1LqXYdavupMT9Gnw3F8FLc4vJfRv9PRd077yLrctPCC17j6x69hJcXUTp1di/9Ash5kGWzkPfErkCTj/8UZMXXSgV1MpU/kBFfG900hqRX/PXdQ/JslNI1YuIY/DfmQzLAwF2aMwoOEs8gOF1j6+nMaguAC4MaX/SUJTVCdliwLi+diKVtEldXOcxWopDx+9dDCuPpfFp8bkBM04Ja3g/ufuQIDAQABMA0GCSqGSIb3DQEBCwUAA4IBAQAGCrKe/QjZY/70m4untEohNYKTBgn1LHYrwEFq5lfyXHt0wQ4nXTmz8hZpXd3/3PpsqW3azEqBtYX2vNeIoundCamqZyLRRVFdGSLZeJRy4jLaWWNAxIpii1jJxb3rUPF23luEiaOAeDVJGCUKLIRZJID7Y3UD+i/XPyqfIoQ0JaJHTm+mgv8pMUy7AuOhzeqtYVO/i9CIR+iLdFsiuFkp6nuCMHH+mXP9PLzdyusUDK1nwBLQp2Tyma/l+Qj1rA+hnJYjkWRc0kvICaic50eui4Wm0qcEsnkMcl4sxY9+E5kcEsK1P3GH1fabIFnqjWet0Ui/h0ipdza9Si8u4sWD
947a8bcb-0313-4aa7-9dab-5b4bee62806e	29154c29-8195-4909-be89-950e6c7117e2	privateKey	MIIEowIBAAKCAQEA2pwwk8f73X/oyM38d/aXAFv3QI6SPIv3JugeBeJ9OTSb7/1Mm9Qj06fM/v4Gsc/EA/v3MoCF33thOpzpm1oVlRJ2H6Dnaak3Q74HrQdMc6Gbkt+Q4ui8CCRleaZmW1LqXYdavupMT9Gnw3F8FLc4vJfRv9PRd077yLrctPCC17j6x69hJcXUTp1di/9Ash5kGWzkPfErkCTj/8UZMXXSgV1MpU/kBFfG900hqRX/PXdQ/JslNI1YuIY/DfmQzLAwF2aMwoOEs8gOF1j6+nMaguAC4MaX/SUJTVCdliwLi+diKVtEldXOcxWopDx+9dDCuPpfFp8bkBM04Ja3g/ufuQIDAQABAoIBAAERzrPkrjtIjmymzMbrem/Lp/bQ0p0N766yHr976I2mT75uM+at2PUGpMoLctcUTKZIoGCiO+oDyQURCVNF5cXZTH0UsqrdCAKLn679iV2Tv+jk1h/+FMu3ZwNpI+99vAEYtoIEwigb0UXO4R5Rr3Qp52uYWH7McKEQt0Rvpany81qLEjGEywsfQ+ryBxbnJ1FVbDdFk0S6UFfETB/43gmlLGaaqrLizcumQh2QuoRVv5apPNCMUcT1VdJaP+dQ0BZI5bWvXHSVGRD5AqEI7W2LX/F2Bvxikb2q5cDEhtrrgUa20IqiDK6MIobR5cBwb/jCynATRD3fOf9x9qeCCe8CgYEA7XC3Ocgyhah0sRko6mDUbul2XkPrxu0cu2u8xxV5I7K44y8XmAZEAVzrgaJlTi7ztDAw1CR7PRo+e0T/foSfDNJuFCesSsoFGkiyIMVS0Zdu6i//5Ab8ibkaJuAanojKetpeARVoJGjCjv1d/BIaUnZnzjKJuHSkxie+FC+6cOsCgYEA67KshDFjo5Mmau0JEINk0CEOxx5mmB6afmYDRlFB9uGFaKt8xil5QF19Pk5xNeHDX8sg4jMmcQ2StFn/+A2rE+htGTAVj2L2C4gaieAqdzEsgFP1KpfnRYGRbiOfyNAvKsToh4VuYeERg/0Zenc1Oftc25dGPEY6WwY1HZBD6OsCgYBBYIDCwzHOBYUj4jaW2lSDuXqjF/aKjm0T2eVft7TkNGid/TB05nzBF1GtHwbf0SO/IGnBb84TE+/SRzxGHMQiZqpymD3jVd6zzwJk7ZARL64Vg2Pk6FuOnE3sGFacAjQmQYwSpk9HfyTa9D51kpJ21C1e5CFxjYR1HypCKqYeQwKBgB4wMlx0HvjyffcwCPsueRkXQtdKE4XkVZFe64h0G+jNFdNEM6UF5tvRnZr/XQyzr9xzHfEa8A+G14V2CYzx4zmXiXGycPB+klkDw7JpHcdKaxK8rigYcKy8Xa4nre2AjKoDsmy5MFwlAaNQJZVD83NLuKb/hyVtMUg7UU5KDgilAoGBAIcwd9UgvpO7TiKAbb4Z4xHU5Qnd+VGY2dL3H0BNfwh1p2VdXQkJv5kgqilTUTPr68akl4p3HpHj8TpcpZLll/NStw866KL++ApXSszPfkcroVLo4GjT/ULOeHl+KHEULGVEIghdJ7dJi1W7guevLuVydnfHduXRxCL0yrVuDBjV
d6cffaa2-8d75-4ba3-b927-e14044844441	29154c29-8195-4909-be89-950e6c7117e2	keyUse	ENC
fa96cb5d-6249-46ed-be65-2b15c29791dc	6840563b-fe88-4209-8288-3cc574d8e879	privateKey	MIIEowIBAAKCAQEAqmv1rL19rUpDrjB6c42dQGjWvXcokgpwoJw0jvjzFiIXdnuoQBE56rHG3pSw/wZ8x9kvx8KXdlnamzwkuleHOP2AdBFW1Gkapo4wPzybs7vG55Kn45/ea2ykboRPfSlz/i3WNBqD6VtsHGCn6CJLP8DcIPNxQZoNZ+wSdvkT97qh8Gpi9++R9/rB21+fd/jGhO1XiP9kAMoeoxlsdrndw7Sru74tIwVRAHyGhL1nID6aI7gJMGw69NvmF0xpyVdBiVsGkkeENNXMEEd084/fEVqtDuKOFBm3fU1ZDcn51kKNHJdFWP7KEoV3aDY0WhczegbtZMLjWWlOSPU0p33klQIDAQABAoIBAEdpxwCURSJFIPhQwzdBy/fuFrI9SQhtjIWY/2M8Ce0n6woQxk/WiB0DUxD5YPP0/XvnVGDSd5K2E2eCe+eD/xuQCvBYRbjrtCnAIpKVLK/Ty4VFjMnTN6pvU7YmBoMtyDfmcEDULZuvXi3ECQg6uqqj//pk2PxC+EQohhJJzKa9ZME5omLUSHN4V5S7zaNuSS6Wql2le3Xxkszszs85FhK3yF6LBSvBXXQkg1hx288XE67y8tibWJQdeiR+6mg47DrmZd/bxuGBW5gCrMXIr3l0Z+Ny4xh5h4LAbJP+EOFz6ispTxtf0fhlTK98Rz2h1zh1G9C8vdH1D6V7qGYAC88CgYEA1QBbMrc27wPk5Uo3h369GS5nP2itIqGn5vZ9fs6Lq3mpw+AZNx3Zg6kVdbLKzdZ/Z+wwrFNxln48Q8DLmpLKb16Kzv9cC3RXKayaZ0f9AWhnu1iG9Ad4PwFubX2b0/Qep1fbASKJYg7I12VzhV+oZQOIihLS9G8fbHGHot5t34MCgYEAzNMjtGm7HkFXfcN6DomoELgJM38voObyhSvLdUGatEFwnqadGcpAl6qZmWwU7bm2S8NYYf1bR6MhR4QNuS4CG7tdh0StBJ5IC4DT0fSDNR2lJVjfHjSwpYwpRvDiIA1p9+hzvYZjm5cR7sljyRNSQCKCsS1c1HxsRiX64TltmAcCgYBpgSmrL1FIhvdEE8T5mm90H6YIpILN2qDeKE31F73bDAJpAYG76U8qhgAZMpx95Ldq9HUPhq2Gy7RyIvc282rOS1gaPCaNjez2uYYpjmDl558qDymZinGnU8As/8DF9e+RGFVkdIT0Szp0Zs4XzFAO6Pci3Twc00YPYxS6Oc7WnQKBgQCxCZaE7BaGMigzVfB7/FO+D7Q0RKygQL5CiPYU5Z2YTC/RkWWc0wo9jYGx8I+uYqTEm5YbLGfnZYLwU52g/7lmyu4uaxe5NC5FcxajFNsL4BHMVCKV8yj0Dk/nN3HcDnwXgV345N3XsB4Z7QxI0mB3etzH09O2/cyAXXeZkI+/pQKBgGd4fRfTpSut61uf0N43/w3eCqhsrUsgKvdmiWCneMBMCt4GGoQglr8sAzmghD2I5hoJFd6lpg6HThjFo/fY7v9xeM0LYBrpbDKakO24yrezv0/rCHtryWy851GWAJRRqy04VrGwPDsWFO/B82H74XorsTlRIOeEV2hnpdwSHMdp
6366d623-4330-4c32-9f2f-3617ab51853c	6840563b-fe88-4209-8288-3cc574d8e879	keyUse	SIG
b377c5c7-8ea5-44d2-b93d-44bebb9d4e6a	6840563b-fe88-4209-8288-3cc574d8e879	priority	100
0431840b-d0fd-4c8a-a1b6-371c5115ddc5	6840563b-fe88-4209-8288-3cc574d8e879	certificate	MIICkzCCAXsCBgGVhGZkZTANBgkqhkiG9w0BAQsFADANMQswCQYDVQQDDAJ0MzAeFw0yNTAzMTEwODQ5MTdaFw0zNTAzMTEwODUwNTdaMA0xCzAJBgNVBAMMAnQzMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAqmv1rL19rUpDrjB6c42dQGjWvXcokgpwoJw0jvjzFiIXdnuoQBE56rHG3pSw/wZ8x9kvx8KXdlnamzwkuleHOP2AdBFW1Gkapo4wPzybs7vG55Kn45/ea2ykboRPfSlz/i3WNBqD6VtsHGCn6CJLP8DcIPNxQZoNZ+wSdvkT97qh8Gpi9++R9/rB21+fd/jGhO1XiP9kAMoeoxlsdrndw7Sru74tIwVRAHyGhL1nID6aI7gJMGw69NvmF0xpyVdBiVsGkkeENNXMEEd084/fEVqtDuKOFBm3fU1ZDcn51kKNHJdFWP7KEoV3aDY0WhczegbtZMLjWWlOSPU0p33klQIDAQABMA0GCSqGSIb3DQEBCwUAA4IBAQCULQFF3KAHPiCtYGVDusc5KPMnt/LZmtYhV+nsXko1d3G7STdUblhC7+Yn2p2OEiJdoTGtB6UfRJRZQ6l/aOusMYb3N1iYqV6k03S87OMLWN/9qDBTMNITSCGYDFKg0eSm6hhQvmUaXEXjwSKpUziUSr2mvlZ10P42AOmG4qgz9b3/g23OnC0O/nWr5a16xfuSwYRgW5+DfHJ1a5RjxI2bdjD1pWNgP8/ep0uPZUIDNA6bI0oIGVztd0/xk1XsJfdWk6CdDFEFTZI4FxJfKS3to0TQxlmiN0hB1IlLb0VDG98B60CZkzrN/tIpZrdIyZBhAkLgcn9sQdXCr0ghF3Xt
c98714ad-7655-4c54-a855-35ff7c7d14f3	fa0417db-bd9d-4a8e-b19e-22e16eb44b27	secret	BRAVXYilc9BNa2wgaPRZhvCl176wDOljA33AIh6oQaW7mjunXVYhMZKTMUPg3cm4tkacoIk3rFivKjhc6mHvFvuzSCYo95K1eTpWnVE9lomFhO6qArgW2RhM-v56V0FHULe6KuoW8j3_3p2Gdce8eWODpC-FfiF1-k8LLHeVS9Q
f6694f57-ec19-4765-8041-f70b3a9c8b5f	fa0417db-bd9d-4a8e-b19e-22e16eb44b27	kid	d4dda4fc-72e0-4aaa-ab20-5ded9c37dd4a
df6949d5-6420-4d9a-acb2-ad71732343ab	fa0417db-bd9d-4a8e-b19e-22e16eb44b27	priority	100
5bca1f2e-cc4b-4a38-9087-5fde4b46a51e	fa0417db-bd9d-4a8e-b19e-22e16eb44b27	algorithm	HS512
1ac6513d-5d60-4eb5-abfc-39405b0f137b	efa400f0-c1d8-4d51-908a-2f1c4f4bf240	priority	100
bdb37d81-d614-4a9a-b562-36151d46c70d	efa400f0-c1d8-4d51-908a-2f1c4f4bf240	kid	05d0d1cf-49d5-4ed2-b672-7aeb8d57d8c6
cbab15fb-8742-4356-9b9e-d1364d96de76	efa400f0-c1d8-4d51-908a-2f1c4f4bf240	secret	5t8nQCV9IS9HwKJmL3d2ug
55797e43-e148-4db8-9bcb-aba23924060f	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
0f1e6439-f3a1-468a-86dc-8c36297ea58d	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	oidc-full-name-mapper
54a66476-05ad-47ad-8aed-ced238e477dc	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	saml-user-property-mapper
ad429876-ed22-4331-9c65-378ddfacde33	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
53756b1a-4c55-49ab-9397-69373653039e	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
dcff2a50-6eec-40d3-a17a-fe40b521cb0e	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	saml-role-list-mapper
e369a86a-868c-45e9-8798-f4448056bde1	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	oidc-address-mapper
051f6185-65f5-4ed9-ab6f-7074990ad700	9acd9634-5d29-4900-b94d-937850fea5f9	allowed-protocol-mapper-types	saml-user-attribute-mapper
90aad922-69f7-4462-a436-91ad5322afbf	3c00ee42-ade4-4543-82eb-841e38031f6d	client-uris-must-match	true
899597a1-3456-467f-b825-95a8c7d3dabb	3c00ee42-ade4-4543-82eb-841e38031f6d	host-sending-registration-request-must-match	true
2aaa3fdf-7176-45d2-a677-f0fa99aceb1f	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	oidc-full-name-mapper
8cef6bdf-4889-443b-8ab6-5f0f24f9a172	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	saml-role-list-mapper
51a96709-3786-4655-8d47-5595174c7938	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
21e209ae-a2fc-43be-9620-995b188cff89	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	saml-user-attribute-mapper
eb94b37e-4226-4e4e-b767-ecdf3fcf6009	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
0ff56b50-2b19-456b-8b94-7ae1b8212b2a	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
bed3e2af-419c-44da-8f95-8dfaee191af6	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	saml-user-property-mapper
f89d1f3f-eb1b-45e1-955b-019878c9aabc	229ad7c8-0d02-4b86-badb-9ad1f4fd4bf0	allowed-protocol-mapper-types	oidc-address-mapper
802f54df-365a-4e37-9bf8-7ef7143bf605	4782bfed-0e09-4ba7-9e93-8c59c43b8633	allow-default-scopes	true
f777106c-dba3-4683-95e4-f7817bb9e293	bc3e37ff-5c68-4023-bdb9-a4c8e71d5734	max-clients	200
4420e0fb-3ea4-4ece-9a3f-28d8dfb9323e	66765ec4-3dff-491c-8216-0fbab8a877f6	allow-default-scopes	true
\.


--
-- Data for Name: composite_role; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.composite_role (composite, child_role) FROM stdin;
b66b0192-16ae-4533-a633-03e2ec662fdd	b8312c3e-9c1a-4beb-bce0-f53997b6050d
b66b0192-16ae-4533-a633-03e2ec662fdd	c3d0d714-a028-4821-8c0e-8ab5568fa82e
b66b0192-16ae-4533-a633-03e2ec662fdd	d91f5101-63d8-4d35-b4f3-8b50d546f1b1
b66b0192-16ae-4533-a633-03e2ec662fdd	05acf864-9dbf-47f7-8502-6c3c16c1cc1e
b66b0192-16ae-4533-a633-03e2ec662fdd	8c62161e-7d84-42c7-ad1c-a17e08a3e559
b66b0192-16ae-4533-a633-03e2ec662fdd	234be2ad-f3f3-44a2-97bc-ba2f63be426d
b66b0192-16ae-4533-a633-03e2ec662fdd	0bd5fd3c-4cc0-4a7a-9c90-2b9d239b12c6
b66b0192-16ae-4533-a633-03e2ec662fdd	39b6ec5d-a3e6-4efa-9219-5e5f8bf63e7d
b66b0192-16ae-4533-a633-03e2ec662fdd	40f6fd04-0af8-4925-aadc-de3bc2c29094
b66b0192-16ae-4533-a633-03e2ec662fdd	017d3b49-99bb-4c40-b527-d706eb3bfdf5
b66b0192-16ae-4533-a633-03e2ec662fdd	d0738d97-3408-4823-862c-82d79f1b33d2
b66b0192-16ae-4533-a633-03e2ec662fdd	385b8c43-64e6-427b-97c1-a82274427ea5
b66b0192-16ae-4533-a633-03e2ec662fdd	49e0c8ea-795d-4fca-9dd3-20ebaee80108
b66b0192-16ae-4533-a633-03e2ec662fdd	5a2ea8b0-4252-405f-966b-c523352d149f
b66b0192-16ae-4533-a633-03e2ec662fdd	d0e88021-9e85-44d1-8eda-03aeb9863f6d
b66b0192-16ae-4533-a633-03e2ec662fdd	3bdae85f-4e69-42b1-9013-68fcc2b10519
b66b0192-16ae-4533-a633-03e2ec662fdd	83e51de4-d876-4a04-a177-ed1099a61e3e
b66b0192-16ae-4533-a633-03e2ec662fdd	7f3ff45c-8074-45bb-9dab-0268fe4a31fa
05acf864-9dbf-47f7-8502-6c3c16c1cc1e	7f3ff45c-8074-45bb-9dab-0268fe4a31fa
05acf864-9dbf-47f7-8502-6c3c16c1cc1e	d0e88021-9e85-44d1-8eda-03aeb9863f6d
8c62161e-7d84-42c7-ad1c-a17e08a3e559	3bdae85f-4e69-42b1-9013-68fcc2b10519
edd48af0-4b23-4321-b326-ed53d5a87848	4fdb4265-ccbb-42e9-95bf-9788840921f0
edd48af0-4b23-4321-b326-ed53d5a87848	b6cb8986-d405-45d1-8770-cb9356bb0478
b6cb8986-d405-45d1-8770-cb9356bb0478	29fc394f-d22f-45ab-ad19-70eabbbac06e
b89e3776-9d31-4cbf-a9a0-24e486dd1ff1	915ab1b9-508e-4add-b244-c6022e936789
b66b0192-16ae-4533-a633-03e2ec662fdd	7c4e6595-36a9-4be4-bbaf-a620272879f5
edd48af0-4b23-4321-b326-ed53d5a87848	a2fc420b-e62f-4a50-b8d5-cc6c8570294e
edd48af0-4b23-4321-b326-ed53d5a87848	e55a617a-9eb8-4784-a2ba-23a2daabc4b4
b66b0192-16ae-4533-a633-03e2ec662fdd	8c3a539b-8b18-4581-9d31-978971b236a6
b66b0192-16ae-4533-a633-03e2ec662fdd	9bd97303-8109-4166-9620-1286c64b6908
b66b0192-16ae-4533-a633-03e2ec662fdd	989dd1bf-3aea-4515-bdb1-87fd2be013b5
b66b0192-16ae-4533-a633-03e2ec662fdd	935563e9-8abb-4e6f-b1cf-0d74398226e1
b66b0192-16ae-4533-a633-03e2ec662fdd	9e18efbf-b53f-4eb7-8439-f0319491b11a
b66b0192-16ae-4533-a633-03e2ec662fdd	71466ab0-cc60-43b7-9d0c-e36f4634eb14
b66b0192-16ae-4533-a633-03e2ec662fdd	7efdec8d-7d0b-4acc-b934-785a4f49c510
b66b0192-16ae-4533-a633-03e2ec662fdd	543abff9-bce9-4657-b871-ade1615b9f2e
b66b0192-16ae-4533-a633-03e2ec662fdd	96827e26-71c6-403c-829a-1cc6e0b3dc27
b66b0192-16ae-4533-a633-03e2ec662fdd	7830fead-cdb9-4ab1-b8b2-e5fc13ad601d
b66b0192-16ae-4533-a633-03e2ec662fdd	56491b92-7c2f-4ef7-9efd-7ef277a5bb4e
b66b0192-16ae-4533-a633-03e2ec662fdd	88d6a471-c650-42f8-b5b2-144a716c3745
b66b0192-16ae-4533-a633-03e2ec662fdd	cc67c984-88f7-4bb7-a6fc-3d7b8f5f8e04
b66b0192-16ae-4533-a633-03e2ec662fdd	412fe9e6-f82f-4723-9663-4eef8b581f0d
b66b0192-16ae-4533-a633-03e2ec662fdd	92fa6b98-408f-4066-8515-229317a6f4ed
b66b0192-16ae-4533-a633-03e2ec662fdd	61ee2500-3e2b-41eb-83af-57a2aa02aa9a
b66b0192-16ae-4533-a633-03e2ec662fdd	2d38e93d-2b71-4ce5-ba99-accc736a758d
935563e9-8abb-4e6f-b1cf-0d74398226e1	92fa6b98-408f-4066-8515-229317a6f4ed
989dd1bf-3aea-4515-bdb1-87fd2be013b5	412fe9e6-f82f-4723-9663-4eef8b581f0d
989dd1bf-3aea-4515-bdb1-87fd2be013b5	2d38e93d-2b71-4ce5-ba99-accc736a758d
8148a4a2-d53e-4f50-b087-21a2dbf5a910	7882cac3-06da-4211-af7f-e11c8cdd564c
8148a4a2-d53e-4f50-b087-21a2dbf5a910	d38a98af-5430-4511-812d-59868e2fabd9
8148a4a2-d53e-4f50-b087-21a2dbf5a910	dc86ff70-fc71-4cbc-9088-c2ea3177d5e4
8148a4a2-d53e-4f50-b087-21a2dbf5a910	6be9cc7a-a243-4c6e-aba9-cb254c0ecdce
8148a4a2-d53e-4f50-b087-21a2dbf5a910	4c489e82-60f5-47e9-9ec5-269359c67e48
8148a4a2-d53e-4f50-b087-21a2dbf5a910	c7f73914-5fed-4195-b6e5-e91dda0c371e
8148a4a2-d53e-4f50-b087-21a2dbf5a910	7ebb053d-c9dc-4ea8-a793-6db6d4688fae
8148a4a2-d53e-4f50-b087-21a2dbf5a910	95edf3bc-65a3-4ed0-a232-ef1a6c614f31
8148a4a2-d53e-4f50-b087-21a2dbf5a910	506f6f56-5d17-4204-8ff4-ce5ccb688c78
8148a4a2-d53e-4f50-b087-21a2dbf5a910	7ef32bb1-79a6-483a-8f4f-a2a9e41e4f12
8148a4a2-d53e-4f50-b087-21a2dbf5a910	924a4abe-2b93-44d4-a5bf-7350de0a3fa8
8148a4a2-d53e-4f50-b087-21a2dbf5a910	81a44e16-8611-46d9-915d-c72fc3738603
8148a4a2-d53e-4f50-b087-21a2dbf5a910	e69de045-e24d-46fb-857b-a4b1ad146dd7
8148a4a2-d53e-4f50-b087-21a2dbf5a910	2e886e37-549b-4baf-92ed-912067e199dc
8148a4a2-d53e-4f50-b087-21a2dbf5a910	2ca6e0ff-295f-4656-b3ec-224964ce972c
8148a4a2-d53e-4f50-b087-21a2dbf5a910	3546fb27-a66a-43cb-9c55-1c2ed50e9643
8148a4a2-d53e-4f50-b087-21a2dbf5a910	e0969d28-f5ad-4360-9e9b-54764d3c994b
6be9cc7a-a243-4c6e-aba9-cb254c0ecdce	2ca6e0ff-295f-4656-b3ec-224964ce972c
dc86ff70-fc71-4cbc-9088-c2ea3177d5e4	2e886e37-549b-4baf-92ed-912067e199dc
dc86ff70-fc71-4cbc-9088-c2ea3177d5e4	e0969d28-f5ad-4360-9e9b-54764d3c994b
fab9ca51-709d-4d90-8473-ce8f2ba4a979	649c153b-6d4f-465a-ba77-be5828d49000
fab9ca51-709d-4d90-8473-ce8f2ba4a979	b8f79106-eee0-4a18-b8b7-9c96ee8125b0
b8f79106-eee0-4a18-b8b7-9c96ee8125b0	bb232b3a-11b7-4225-b1b7-1689e776d86d
1f89d539-d2cf-4d30-9894-e408156432be	5c828a35-ebed-484a-bf93-0f70daa882e8
b66b0192-16ae-4533-a633-03e2ec662fdd	c00d550a-5a8f-4f7d-adc3-7e8ee7465469
8148a4a2-d53e-4f50-b087-21a2dbf5a910	522e7377-42ad-41ed-93d0-488e8713bc6c
fab9ca51-709d-4d90-8473-ce8f2ba4a979	5d104cc9-c79b-4e71-adfe-b430fa90f275
fab9ca51-709d-4d90-8473-ce8f2ba4a979	daba15a7-5644-427e-a276-4b38c6662164
\.


--
-- Data for Name: credential; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) FROM stdin;
17f2b31a-1cf2-41af-b8b4-eb3899d786fd	\N	password	5ff08df0-6490-4b95-95f8-23f9ddbc1780	1741681423778	My password	{"value":"ZU5oIEPqY6Gp5TKoFvkh7GoNKNUtFL5eOz8vqDK2Mng=","salt":"9ifcrxVNM8v38IH6rB824A==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
e24d203b-5c61-44fb-88eb-07aa5d585c09	\N	password	61fffd31-d0f1-4627-8dc5-9f8bd1c74bb4	1741683094867	My password	{"value":"3Gl/K4eS2kHbb0ps4EdYCwjzAARFX7mSN2aw6pqkEBM=","salt":"SX2aPl812pIkbX6oQn6tBQ==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
d26722e3-3a82-48e6-ad43-a288cbba0e62	\N	password	82143eba-33b2-4afc-903b-1ea1985c948c	1742910518537	My password	{"value":"QU274AnZL1vSr7Evuypv+R92OPj1wPFna2jyfwNWUV8=","salt":"jt1Bh7AldE6leDBxzXA6ow==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
5697baba-3a27-4f7e-8b45-029a43a4fe5e	\N	password	2386d2e1-152b-495e-bcb4-9f3a59a38a67	1744717149648	My password	{"value":"XdLD1HcYg/fSZyao0lrGtMoEdRPcmOz5T/IcI2Oux6k=","salt":"WDZUkaUEKVm+5tC0ru3USg==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
095caf49-f444-4a4d-b8aa-b2378250354e	\N	password	2fc95093-d39c-4ce8-90e7-5f2bb400a81f	1746189241665	\N	{"value":"3QwGxjBlfLixCgApTqNvWC3gZd1ftatOJ1iQ+r3c8cI=","salt":"RGwcM7Up8sJ7ARRMhYjp8g==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
\.


--
-- Data for Name: databasechangelog; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) FROM stdin;
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/jpa-changelog-1.0.0.Final.xml	2025-03-06 10:00:09.135334	1	EXECUTED	9:6f1016664e21e16d26517a4418f5e3df	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.29.1	\N	\N	1255208876
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/db2-jpa-changelog-1.0.0.Final.xml	2025-03-06 10:00:09.144339	2	MARK_RAN	9:828775b1596a07d1200ba1d49e5e3941	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.29.1	\N	\N	1255208876
1.1.0.Beta1	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Beta1.xml	2025-03-06 10:00:09.174781	3	EXECUTED	9:5f090e44a7d595883c1fb61f4b41fd38	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=CLIENT_ATTRIBUTES; createTable tableName=CLIENT_SESSION_NOTE; createTable tableName=APP_NODE_REGISTRATIONS; addColumn table...		\N	4.29.1	\N	\N	1255208876
1.1.0.Final	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Final.xml	2025-03-06 10:00:09.179198	4	EXECUTED	9:c07e577387a3d2c04d1adc9aaad8730e	renameColumn newColumnName=EVENT_TIME, oldColumnName=TIME, tableName=EVENT_ENTITY		\N	4.29.1	\N	\N	1255208876
1.2.0.Beta1	psilva@redhat.com	META-INF/jpa-changelog-1.2.0.Beta1.xml	2025-03-06 10:00:09.223068	5	EXECUTED	9:b68ce996c655922dbcd2fe6b6ae72686	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.29.1	\N	\N	1255208876
1.2.0.Beta1	psilva@redhat.com	META-INF/db2-jpa-changelog-1.2.0.Beta1.xml	2025-03-06 10:00:09.228055	6	MARK_RAN	9:543b5c9989f024fe35c6f6c5a97de88e	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.29.1	\N	\N	1255208876
1.2.0.RC1	bburke@redhat.com	META-INF/jpa-changelog-1.2.0.CR1.xml	2025-03-06 10:00:09.272361	7	EXECUTED	9:765afebbe21cf5bbca048e632df38336	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.29.1	\N	\N	1255208876
1.2.0.RC1	bburke@redhat.com	META-INF/db2-jpa-changelog-1.2.0.CR1.xml	2025-03-06 10:00:09.277467	8	MARK_RAN	9:db4a145ba11a6fdaefb397f6dbf829a1	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.29.1	\N	\N	1255208876
1.2.0.Final	keycloak	META-INF/jpa-changelog-1.2.0.Final.xml	2025-03-06 10:00:09.282983	9	EXECUTED	9:9d05c7be10cdb873f8bcb41bc3a8ab23	update tableName=CLIENT; update tableName=CLIENT; update tableName=CLIENT		\N	4.29.1	\N	\N	1255208876
1.3.0	bburke@redhat.com	META-INF/jpa-changelog-1.3.0.xml	2025-03-06 10:00:09.334454	10	EXECUTED	9:18593702353128d53111f9b1ff0b82b8	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=ADMI...		\N	4.29.1	\N	\N	1255208876
1.4.0	bburke@redhat.com	META-INF/jpa-changelog-1.4.0.xml	2025-03-06 10:00:09.366761	11	EXECUTED	9:6122efe5f090e41a85c0f1c9e52cbb62	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.29.1	\N	\N	1255208876
1.4.0	bburke@redhat.com	META-INF/db2-jpa-changelog-1.4.0.xml	2025-03-06 10:00:09.370955	12	MARK_RAN	9:e1ff28bf7568451453f844c5d54bb0b5	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.29.1	\N	\N	1255208876
1.5.0	bburke@redhat.com	META-INF/jpa-changelog-1.5.0.xml	2025-03-06 10:00:09.382251	13	EXECUTED	9:7af32cd8957fbc069f796b61217483fd	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.29.1	\N	\N	1255208876
1.6.1_from15	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2025-03-06 10:00:09.39067	14	EXECUTED	9:6005e15e84714cd83226bf7879f54190	addColumn tableName=REALM; addColumn tableName=KEYCLOAK_ROLE; addColumn tableName=CLIENT; createTable tableName=OFFLINE_USER_SESSION; createTable tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_US_SES_PK2, tableName=...		\N	4.29.1	\N	\N	1255208876
1.6.1_from16-pre	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2025-03-06 10:00:09.392367	15	MARK_RAN	9:bf656f5a2b055d07f314431cae76f06c	delete tableName=OFFLINE_CLIENT_SESSION; delete tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
1.6.1_from16	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2025-03-06 10:00:09.395511	16	MARK_RAN	9:f8dadc9284440469dcf71e25ca6ab99b	dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_US_SES_PK, tableName=OFFLINE_USER_SESSION; dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_CL_SES_PK, tableName=OFFLINE_CLIENT_SESSION; addColumn tableName=OFFLINE_USER_SESSION; update tableName=OF...		\N	4.29.1	\N	\N	1255208876
1.6.1	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2025-03-06 10:00:09.397702	17	EXECUTED	9:d41d8cd98f00b204e9800998ecf8427e	empty		\N	4.29.1	\N	\N	1255208876
1.7.0	bburke@redhat.com	META-INF/jpa-changelog-1.7.0.xml	2025-03-06 10:00:09.415848	18	EXECUTED	9:3368ff0be4c2855ee2dd9ca813b38d8e	createTable tableName=KEYCLOAK_GROUP; createTable tableName=GROUP_ROLE_MAPPING; createTable tableName=GROUP_ATTRIBUTE; createTable tableName=USER_GROUP_MEMBERSHIP; createTable tableName=REALM_DEFAULT_GROUPS; addColumn tableName=IDENTITY_PROVIDER; ...		\N	4.29.1	\N	\N	1255208876
1.8.0	mposolda@redhat.com	META-INF/jpa-changelog-1.8.0.xml	2025-03-06 10:00:09.434671	19	EXECUTED	9:8ac2fb5dd030b24c0570a763ed75ed20	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.29.1	\N	\N	1255208876
1.8.0-2	keycloak	META-INF/jpa-changelog-1.8.0.xml	2025-03-06 10:00:09.438659	20	EXECUTED	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.29.1	\N	\N	1255208876
1.8.0	mposolda@redhat.com	META-INF/db2-jpa-changelog-1.8.0.xml	2025-03-06 10:00:09.442166	21	MARK_RAN	9:831e82914316dc8a57dc09d755f23c51	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.29.1	\N	\N	1255208876
1.8.0-2	keycloak	META-INF/db2-jpa-changelog-1.8.0.xml	2025-03-06 10:00:09.444308	22	MARK_RAN	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.29.1	\N	\N	1255208876
1.9.0	mposolda@redhat.com	META-INF/jpa-changelog-1.9.0.xml	2025-03-06 10:00:09.486519	23	EXECUTED	9:bc3d0f9e823a69dc21e23e94c7a94bb1	update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=REALM; update tableName=REALM; customChange; dr...		\N	4.29.1	\N	\N	1255208876
1.9.1	keycloak	META-INF/jpa-changelog-1.9.1.xml	2025-03-06 10:00:09.492318	24	EXECUTED	9:c9999da42f543575ab790e76439a2679	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=PUBLIC_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.29.1	\N	\N	1255208876
1.9.1	keycloak	META-INF/db2-jpa-changelog-1.9.1.xml	2025-03-06 10:00:09.493968	25	MARK_RAN	9:0d6c65c6f58732d81569e77b10ba301d	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.29.1	\N	\N	1255208876
1.9.2	keycloak	META-INF/jpa-changelog-1.9.2.xml	2025-03-06 10:00:09.776825	26	EXECUTED	9:fc576660fc016ae53d2d4778d84d86d0	createIndex indexName=IDX_USER_EMAIL, tableName=USER_ENTITY; createIndex indexName=IDX_USER_ROLE_MAPPING, tableName=USER_ROLE_MAPPING; createIndex indexName=IDX_USER_GROUP_MAPPING, tableName=USER_GROUP_MEMBERSHIP; createIndex indexName=IDX_USER_CO...		\N	4.29.1	\N	\N	1255208876
authz-2.0.0	psilva@redhat.com	META-INF/jpa-changelog-authz-2.0.0.xml	2025-03-06 10:00:09.80169	27	EXECUTED	9:43ed6b0da89ff77206289e87eaa9c024	createTable tableName=RESOURCE_SERVER; addPrimaryKey constraintName=CONSTRAINT_FARS, tableName=RESOURCE_SERVER; addUniqueConstraint constraintName=UK_AU8TT6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER; createTable tableName=RESOURCE_SERVER_RESOU...		\N	4.29.1	\N	\N	1255208876
authz-2.5.1	psilva@redhat.com	META-INF/jpa-changelog-authz-2.5.1.xml	2025-03-06 10:00:09.805472	28	EXECUTED	9:44bae577f551b3738740281eceb4ea70	update tableName=RESOURCE_SERVER_POLICY		\N	4.29.1	\N	\N	1255208876
2.1.0-KEYCLOAK-5461	bburke@redhat.com	META-INF/jpa-changelog-2.1.0.xml	2025-03-06 10:00:09.821483	29	EXECUTED	9:bd88e1f833df0420b01e114533aee5e8	createTable tableName=BROKER_LINK; createTable tableName=FED_USER_ATTRIBUTE; createTable tableName=FED_USER_CONSENT; createTable tableName=FED_USER_CONSENT_ROLE; createTable tableName=FED_USER_CONSENT_PROT_MAPPER; createTable tableName=FED_USER_CR...		\N	4.29.1	\N	\N	1255208876
2.2.0	bburke@redhat.com	META-INF/jpa-changelog-2.2.0.xml	2025-03-06 10:00:09.829665	30	EXECUTED	9:a7022af5267f019d020edfe316ef4371	addColumn tableName=ADMIN_EVENT_ENTITY; createTable tableName=CREDENTIAL_ATTRIBUTE; createTable tableName=FED_CREDENTIAL_ATTRIBUTE; modifyDataType columnName=VALUE, tableName=CREDENTIAL; addForeignKeyConstraint baseTableName=FED_CREDENTIAL_ATTRIBU...		\N	4.29.1	\N	\N	1255208876
2.3.0	bburke@redhat.com	META-INF/jpa-changelog-2.3.0.xml	2025-03-06 10:00:09.842537	31	EXECUTED	9:fc155c394040654d6a79227e56f5e25a	createTable tableName=FEDERATED_USER; addPrimaryKey constraintName=CONSTR_FEDERATED_USER, tableName=FEDERATED_USER; dropDefaultValue columnName=TOTP, tableName=USER_ENTITY; dropColumn columnName=TOTP, tableName=USER_ENTITY; addColumn tableName=IDE...		\N	4.29.1	\N	\N	1255208876
2.4.0	bburke@redhat.com	META-INF/jpa-changelog-2.4.0.xml	2025-03-06 10:00:09.84638	32	EXECUTED	9:eac4ffb2a14795e5dc7b426063e54d88	customChange		\N	4.29.1	\N	\N	1255208876
2.5.0	bburke@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2025-03-06 10:00:09.851957	33	EXECUTED	9:54937c05672568c4c64fc9524c1e9462	customChange; modifyDataType columnName=USER_ID, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
2.5.0-unicode-oracle	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2025-03-06 10:00:09.853698	34	MARK_RAN	9:3a32bace77c84d7678d035a7f5a8084e	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.29.1	\N	\N	1255208876
2.5.0-unicode-other-dbs	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2025-03-06 10:00:09.863741	35	EXECUTED	9:33d72168746f81f98ae3a1e8e0ca3554	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.29.1	\N	\N	1255208876
2.5.0-duplicate-email-support	slawomir@dabek.name	META-INF/jpa-changelog-2.5.0.xml	2025-03-06 10:00:09.867615	36	EXECUTED	9:61b6d3d7a4c0e0024b0c839da283da0c	addColumn tableName=REALM		\N	4.29.1	\N	\N	1255208876
2.5.0-unique-group-names	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2025-03-06 10:00:09.872245	37	EXECUTED	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.29.1	\N	\N	1255208876
2.5.1	bburke@redhat.com	META-INF/jpa-changelog-2.5.1.xml	2025-03-06 10:00:09.875374	38	EXECUTED	9:a2b870802540cb3faa72098db5388af3	addColumn tableName=FED_USER_CONSENT		\N	4.29.1	\N	\N	1255208876
3.0.0	bburke@redhat.com	META-INF/jpa-changelog-3.0.0.xml	2025-03-06 10:00:09.879311	39	EXECUTED	9:132a67499ba24bcc54fb5cbdcfe7e4c0	addColumn tableName=IDENTITY_PROVIDER		\N	4.29.1	\N	\N	1255208876
3.2.0-fix	keycloak	META-INF/jpa-changelog-3.2.0.xml	2025-03-06 10:00:09.880638	40	MARK_RAN	9:938f894c032f5430f2b0fafb1a243462	addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS		\N	4.29.1	\N	\N	1255208876
3.2.0-fix-with-keycloak-5416	keycloak	META-INF/jpa-changelog-3.2.0.xml	2025-03-06 10:00:09.882304	41	MARK_RAN	9:845c332ff1874dc5d35974b0babf3006	dropIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS; addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS; createIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS		\N	4.29.1	\N	\N	1255208876
3.2.0-fix-offline-sessions	hmlnarik	META-INF/jpa-changelog-3.2.0.xml	2025-03-06 10:00:09.885387	42	EXECUTED	9:fc86359c079781adc577c5a217e4d04c	customChange		\N	4.29.1	\N	\N	1255208876
3.2.0-fixed	keycloak	META-INF/jpa-changelog-3.2.0.xml	2025-03-06 10:00:10.883114	43	EXECUTED	9:59a64800e3c0d09b825f8a3b444fa8f4	addColumn tableName=REALM; dropPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_PK2, tableName=OFFLINE_CLIENT_SESSION; dropColumn columnName=CLIENT_SESSION_ID, tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_P...		\N	4.29.1	\N	\N	1255208876
3.3.0	keycloak	META-INF/jpa-changelog-3.3.0.xml	2025-03-06 10:00:10.886696	44	EXECUTED	9:d48d6da5c6ccf667807f633fe489ce88	addColumn tableName=USER_ENTITY		\N	4.29.1	\N	\N	1255208876
authz-3.4.0.CR1-resource-server-pk-change-part1	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2025-03-06 10:00:10.891093	45	EXECUTED	9:dde36f7973e80d71fceee683bc5d2951	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_RESOURCE; addColumn tableName=RESOURCE_SERVER_SCOPE		\N	4.29.1	\N	\N	1255208876
authz-3.4.0.CR1-resource-server-pk-change-part2-KEYCLOAK-6095	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2025-03-06 10:00:10.89398	46	EXECUTED	9:b855e9b0a406b34fa323235a0cf4f640	customChange		\N	4.29.1	\N	\N	1255208876
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2025-03-06 10:00:10.895401	47	MARK_RAN	9:51abbacd7b416c50c4421a8cabf7927e	dropIndex indexName=IDX_RES_SERV_POL_RES_SERV, tableName=RESOURCE_SERVER_POLICY; dropIndex indexName=IDX_RES_SRV_RES_RES_SRV, tableName=RESOURCE_SERVER_RESOURCE; dropIndex indexName=IDX_RES_SRV_SCOPE_RES_SRV, tableName=RESOURCE_SERVER_SCOPE		\N	4.29.1	\N	\N	1255208876
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed-nodropindex	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2025-03-06 10:00:10.965088	48	EXECUTED	9:bdc99e567b3398bac83263d375aad143	addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_POLICY; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_RESOURCE; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, ...		\N	4.29.1	\N	\N	1255208876
authn-3.4.0.CR1-refresh-token-max-reuse	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2025-03-06 10:00:10.969263	49	EXECUTED	9:d198654156881c46bfba39abd7769e69	addColumn tableName=REALM		\N	4.29.1	\N	\N	1255208876
3.4.0	keycloak	META-INF/jpa-changelog-3.4.0.xml	2025-03-06 10:00:10.979942	50	EXECUTED	9:cfdd8736332ccdd72c5256ccb42335db	addPrimaryKey constraintName=CONSTRAINT_REALM_DEFAULT_ROLES, tableName=REALM_DEFAULT_ROLES; addPrimaryKey constraintName=CONSTRAINT_COMPOSITE_ROLE, tableName=COMPOSITE_ROLE; addPrimaryKey constraintName=CONSTR_REALM_DEFAULT_GROUPS, tableName=REALM...		\N	4.29.1	\N	\N	1255208876
3.4.0-KEYCLOAK-5230	hmlnarik@redhat.com	META-INF/jpa-changelog-3.4.0.xml	2025-03-06 10:00:11.210421	51	EXECUTED	9:7c84de3d9bd84d7f077607c1a4dcb714	createIndex indexName=IDX_FU_ATTRIBUTE, tableName=FED_USER_ATTRIBUTE; createIndex indexName=IDX_FU_CONSENT, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CONSENT_RU, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CREDENTIAL, t...		\N	4.29.1	\N	\N	1255208876
3.4.1	psilva@redhat.com	META-INF/jpa-changelog-3.4.1.xml	2025-03-06 10:00:11.214109	52	EXECUTED	9:5a6bb36cbefb6a9d6928452c0852af2d	modifyDataType columnName=VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
3.4.2	keycloak	META-INF/jpa-changelog-3.4.2.xml	2025-03-06 10:00:11.217642	53	EXECUTED	9:8f23e334dbc59f82e0a328373ca6ced0	update tableName=REALM		\N	4.29.1	\N	\N	1255208876
3.4.2-KEYCLOAK-5172	mkanis@redhat.com	META-INF/jpa-changelog-3.4.2.xml	2025-03-06 10:00:11.221466	54	EXECUTED	9:9156214268f09d970cdf0e1564d866af	update tableName=CLIENT		\N	4.29.1	\N	\N	1255208876
4.0.0-KEYCLOAK-6335	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2025-03-06 10:00:11.227987	55	EXECUTED	9:db806613b1ed154826c02610b7dbdf74	createTable tableName=CLIENT_AUTH_FLOW_BINDINGS; addPrimaryKey constraintName=C_CLI_FLOW_BIND, tableName=CLIENT_AUTH_FLOW_BINDINGS		\N	4.29.1	\N	\N	1255208876
4.0.0-CLEANUP-UNUSED-TABLE	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2025-03-06 10:00:11.232636	56	EXECUTED	9:229a041fb72d5beac76bb94a5fa709de	dropTable tableName=CLIENT_IDENTITY_PROV_MAPPING		\N	4.29.1	\N	\N	1255208876
4.0.0-KEYCLOAK-6228	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2025-03-06 10:00:11.262752	57	EXECUTED	9:079899dade9c1e683f26b2aa9ca6ff04	dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; dropNotNullConstraint columnName=CLIENT_ID, tableName=USER_CONSENT; addColumn tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHO...		\N	4.29.1	\N	\N	1255208876
4.0.0-KEYCLOAK-5579-fixed	mposolda@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2025-03-06 10:00:11.486622	58	EXECUTED	9:139b79bcbbfe903bb1c2d2a4dbf001d9	dropForeignKeyConstraint baseTableName=CLIENT_TEMPLATE_ATTRIBUTES, constraintName=FK_CL_TEMPL_ATTR_TEMPL; renameTable newTableName=CLIENT_SCOPE_ATTRIBUTES, oldTableName=CLIENT_TEMPLATE_ATTRIBUTES; renameColumn newColumnName=SCOPE_ID, oldColumnName...		\N	4.29.1	\N	\N	1255208876
authz-4.0.0.CR1	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.CR1.xml	2025-03-06 10:00:11.49811	59	EXECUTED	9:b55738ad889860c625ba2bf483495a04	createTable tableName=RESOURCE_SERVER_PERM_TICKET; addPrimaryKey constraintName=CONSTRAINT_FAPMT, tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRHO213XCX4WNKOG82SSPMT...		\N	4.29.1	\N	\N	1255208876
authz-4.0.0.Beta3	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.Beta3.xml	2025-03-06 10:00:11.5024	60	EXECUTED	9:e0057eac39aa8fc8e09ac6cfa4ae15fe	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRPO2128CX4WNKOG82SSRFY, referencedTableName=RESOURCE_SERVER_POLICY		\N	4.29.1	\N	\N	1255208876
authz-4.2.0.Final	mhajas@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2025-03-06 10:00:11.509279	61	EXECUTED	9:42a33806f3a0443fe0e7feeec821326c	createTable tableName=RESOURCE_URIS; addForeignKeyConstraint baseTableName=RESOURCE_URIS, constraintName=FK_RESOURCE_SERVER_URIS, referencedTableName=RESOURCE_SERVER_RESOURCE; customChange; dropColumn columnName=URI, tableName=RESOURCE_SERVER_RESO...		\N	4.29.1	\N	\N	1255208876
authz-4.2.0.Final-KEYCLOAK-9944	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2025-03-06 10:00:11.512849	62	EXECUTED	9:9968206fca46eecc1f51db9c024bfe56	addPrimaryKey constraintName=CONSTRAINT_RESOUR_URIS_PK, tableName=RESOURCE_URIS		\N	4.29.1	\N	\N	1255208876
4.2.0-KEYCLOAK-6313	wadahiro@gmail.com	META-INF/jpa-changelog-4.2.0.xml	2025-03-06 10:00:11.517286	63	EXECUTED	9:92143a6daea0a3f3b8f598c97ce55c3d	addColumn tableName=REQUIRED_ACTION_PROVIDER		\N	4.29.1	\N	\N	1255208876
4.3.0-KEYCLOAK-7984	wadahiro@gmail.com	META-INF/jpa-changelog-4.3.0.xml	2025-03-06 10:00:11.519799	64	EXECUTED	9:82bab26a27195d889fb0429003b18f40	update tableName=REQUIRED_ACTION_PROVIDER		\N	4.29.1	\N	\N	1255208876
4.6.0-KEYCLOAK-7950	psilva@redhat.com	META-INF/jpa-changelog-4.6.0.xml	2025-03-06 10:00:11.521817	65	EXECUTED	9:e590c88ddc0b38b0ae4249bbfcb5abc3	update tableName=RESOURCE_SERVER_RESOURCE		\N	4.29.1	\N	\N	1255208876
4.6.0-KEYCLOAK-8377	keycloak	META-INF/jpa-changelog-4.6.0.xml	2025-03-06 10:00:11.545764	66	EXECUTED	9:5c1f475536118dbdc38d5d7977950cc0	createTable tableName=ROLE_ATTRIBUTE; addPrimaryKey constraintName=CONSTRAINT_ROLE_ATTRIBUTE_PK, tableName=ROLE_ATTRIBUTE; addForeignKeyConstraint baseTableName=ROLE_ATTRIBUTE, constraintName=FK_ROLE_ATTRIBUTE_ID, referencedTableName=KEYCLOAK_ROLE...		\N	4.29.1	\N	\N	1255208876
4.6.0-KEYCLOAK-8555	gideonray@gmail.com	META-INF/jpa-changelog-4.6.0.xml	2025-03-06 10:00:11.580768	67	EXECUTED	9:e7c9f5f9c4d67ccbbcc215440c718a17	createIndex indexName=IDX_COMPONENT_PROVIDER_TYPE, tableName=COMPONENT		\N	4.29.1	\N	\N	1255208876
4.7.0-KEYCLOAK-1267	sguilhen@redhat.com	META-INF/jpa-changelog-4.7.0.xml	2025-03-06 10:00:11.586381	68	EXECUTED	9:88e0bfdda924690d6f4e430c53447dd5	addColumn tableName=REALM		\N	4.29.1	\N	\N	1255208876
4.7.0-KEYCLOAK-7275	keycloak	META-INF/jpa-changelog-4.7.0.xml	2025-03-06 10:00:11.612113	69	EXECUTED	9:f53177f137e1c46b6a88c59ec1cb5218	renameColumn newColumnName=CREATED_ON, oldColumnName=LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION; addNotNullConstraint columnName=CREATED_ON, tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_USER_SESSION; customChange; createIn...		\N	4.29.1	\N	\N	1255208876
4.8.0-KEYCLOAK-8835	sguilhen@redhat.com	META-INF/jpa-changelog-4.8.0.xml	2025-03-06 10:00:11.616974	70	EXECUTED	9:a74d33da4dc42a37ec27121580d1459f	addNotNullConstraint columnName=SSO_MAX_LIFESPAN_REMEMBER_ME, tableName=REALM; addNotNullConstraint columnName=SSO_IDLE_TIMEOUT_REMEMBER_ME, tableName=REALM		\N	4.29.1	\N	\N	1255208876
authz-7.0.0-KEYCLOAK-10443	psilva@redhat.com	META-INF/jpa-changelog-authz-7.0.0.xml	2025-03-06 10:00:11.620538	71	EXECUTED	9:fd4ade7b90c3b67fae0bfcfcb42dfb5f	addColumn tableName=RESOURCE_SERVER		\N	4.29.1	\N	\N	1255208876
8.0.0-adding-credential-columns	keycloak	META-INF/jpa-changelog-8.0.0.xml	2025-03-06 10:00:11.625834	72	EXECUTED	9:aa072ad090bbba210d8f18781b8cebf4	addColumn tableName=CREDENTIAL; addColumn tableName=FED_USER_CREDENTIAL		\N	4.29.1	\N	\N	1255208876
8.0.0-updating-credential-data-not-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2025-03-06 10:00:11.629423	73	EXECUTED	9:1ae6be29bab7c2aa376f6983b932be37	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.29.1	\N	\N	1255208876
8.0.0-updating-credential-data-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2025-03-06 10:00:11.631046	74	MARK_RAN	9:14706f286953fc9a25286dbd8fb30d97	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.29.1	\N	\N	1255208876
8.0.0-credential-cleanup-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2025-03-06 10:00:11.641617	75	EXECUTED	9:2b9cc12779be32c5b40e2e67711a218b	dropDefaultValue columnName=COUNTER, tableName=CREDENTIAL; dropDefaultValue columnName=DIGITS, tableName=CREDENTIAL; dropDefaultValue columnName=PERIOD, tableName=CREDENTIAL; dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; dropColumn ...		\N	4.29.1	\N	\N	1255208876
8.0.0-resource-tag-support	keycloak	META-INF/jpa-changelog-8.0.0.xml	2025-03-06 10:00:11.668992	76	EXECUTED	9:91fa186ce7a5af127a2d7a91ee083cc5	addColumn tableName=MIGRATION_MODEL; createIndex indexName=IDX_UPDATE_TIME, tableName=MIGRATION_MODEL		\N	4.29.1	\N	\N	1255208876
9.0.0-always-display-client	keycloak	META-INF/jpa-changelog-9.0.0.xml	2025-03-06 10:00:11.67346	77	EXECUTED	9:6335e5c94e83a2639ccd68dd24e2e5ad	addColumn tableName=CLIENT		\N	4.29.1	\N	\N	1255208876
9.0.0-drop-constraints-for-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2025-03-06 10:00:11.67536	78	MARK_RAN	9:6bdb5658951e028bfe16fa0a8228b530	dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5PMT, tableName=RESOURCE_SERVER_PERM_TICKET; dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER_RESOURCE; dropPrimaryKey constraintName=CONSTRAINT_O...		\N	4.29.1	\N	\N	1255208876
9.0.0-increase-column-size-federated-fk	keycloak	META-INF/jpa-changelog-9.0.0.xml	2025-03-06 10:00:11.68464	79	EXECUTED	9:d5bc15a64117ccad481ce8792d4c608f	modifyDataType columnName=CLIENT_ID, tableName=FED_USER_CONSENT; modifyDataType columnName=CLIENT_REALM_CONSTRAINT, tableName=KEYCLOAK_ROLE; modifyDataType columnName=OWNER, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=CLIENT_ID, ta...		\N	4.29.1	\N	\N	1255208876
9.0.0-recreate-constraints-after-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2025-03-06 10:00:11.686308	80	MARK_RAN	9:077cba51999515f4d3e7ad5619ab592c	addNotNullConstraint columnName=CLIENT_ID, tableName=OFFLINE_CLIENT_SESSION; addNotNullConstraint columnName=OWNER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNullConstraint columnName=REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNull...		\N	4.29.1	\N	\N	1255208876
9.0.1-add-index-to-client.client_id	keycloak	META-INF/jpa-changelog-9.0.1.xml	2025-03-06 10:00:11.710311	81	EXECUTED	9:be969f08a163bf47c6b9e9ead8ac2afb	createIndex indexName=IDX_CLIENT_ID, tableName=CLIENT		\N	4.29.1	\N	\N	1255208876
9.0.1-KEYCLOAK-12579-drop-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2025-03-06 10:00:11.711804	82	MARK_RAN	9:6d3bb4408ba5a72f39bd8a0b301ec6e3	dropUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.29.1	\N	\N	1255208876
9.0.1-KEYCLOAK-12579-add-not-null-constraint	keycloak	META-INF/jpa-changelog-9.0.1.xml	2025-03-06 10:00:11.71477	83	EXECUTED	9:966bda61e46bebf3cc39518fbed52fa7	addNotNullConstraint columnName=PARENT_GROUP, tableName=KEYCLOAK_GROUP		\N	4.29.1	\N	\N	1255208876
9.0.1-KEYCLOAK-12579-recreate-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2025-03-06 10:00:11.717006	84	MARK_RAN	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.29.1	\N	\N	1255208876
9.0.1-add-index-to-events	keycloak	META-INF/jpa-changelog-9.0.1.xml	2025-03-06 10:00:11.736923	85	EXECUTED	9:7d93d602352a30c0c317e6a609b56599	createIndex indexName=IDX_EVENT_TIME, tableName=EVENT_ENTITY		\N	4.29.1	\N	\N	1255208876
map-remove-ri	keycloak	META-INF/jpa-changelog-11.0.0.xml	2025-03-06 10:00:11.740891	86	EXECUTED	9:71c5969e6cdd8d7b6f47cebc86d37627	dropForeignKeyConstraint baseTableName=REALM, constraintName=FK_TRAF444KK6QRKMS7N56AIWQ5Y; dropForeignKeyConstraint baseTableName=KEYCLOAK_ROLE, constraintName=FK_KJHO5LE2C0RAL09FL8CM9WFW9		\N	4.29.1	\N	\N	1255208876
map-remove-ri	keycloak	META-INF/jpa-changelog-12.0.0.xml	2025-03-06 10:00:11.744657	87	EXECUTED	9:a9ba7d47f065f041b7da856a81762021	dropForeignKeyConstraint baseTableName=REALM_DEFAULT_GROUPS, constraintName=FK_DEF_GROUPS_GROUP; dropForeignKeyConstraint baseTableName=REALM_DEFAULT_ROLES, constraintName=FK_H4WPD7W4HSOOLNI3H0SW7BTJE; dropForeignKeyConstraint baseTableName=CLIENT...		\N	4.29.1	\N	\N	1255208876
12.1.0-add-realm-localization-table	keycloak	META-INF/jpa-changelog-12.0.0.xml	2025-03-06 10:00:11.749043	88	EXECUTED	9:fffabce2bc01e1a8f5110d5278500065	createTable tableName=REALM_LOCALIZATIONS; addPrimaryKey tableName=REALM_LOCALIZATIONS		\N	4.29.1	\N	\N	1255208876
default-roles	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.752963	89	EXECUTED	9:fa8a5b5445e3857f4b010bafb5009957	addColumn tableName=REALM; customChange		\N	4.29.1	\N	\N	1255208876
default-roles-cleanup	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.75734	90	EXECUTED	9:67ac3241df9a8582d591c5ed87125f39	dropTable tableName=REALM_DEFAULT_ROLES; dropTable tableName=CLIENT_DEFAULT_ROLES		\N	4.29.1	\N	\N	1255208876
13.0.0-KEYCLOAK-16844	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.776214	91	EXECUTED	9:ad1194d66c937e3ffc82386c050ba089	createIndex indexName=IDX_OFFLINE_USS_PRELOAD, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
map-remove-ri-13.0.0	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.781075	92	EXECUTED	9:d9be619d94af5a2f5d07b9f003543b91	dropForeignKeyConstraint baseTableName=DEFAULT_CLIENT_SCOPE, constraintName=FK_R_DEF_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SCOPE_CLIENT, constraintName=FK_C_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SC...		\N	4.29.1	\N	\N	1255208876
13.0.0-KEYCLOAK-17992-drop-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.78232	93	MARK_RAN	9:544d201116a0fcc5a5da0925fbbc3bde	dropPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CLSCOPE_CL, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CL_CLSCOPE, tableName=CLIENT_SCOPE_CLIENT		\N	4.29.1	\N	\N	1255208876
13.0.0-increase-column-size-federated	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.786169	94	EXECUTED	9:43c0c1055b6761b4b3e89de76d612ccf	modifyDataType columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; modifyDataType columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT		\N	4.29.1	\N	\N	1255208876
13.0.0-KEYCLOAK-17992-recreate-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.788499	95	MARK_RAN	9:8bd711fd0330f4fe980494ca43ab1139	addNotNullConstraint columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; addNotNullConstraint columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT; addPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; createIndex indexName=...		\N	4.29.1	\N	\N	1255208876
json-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-13.0.0.xml	2025-03-06 10:00:11.7924	96	EXECUTED	9:e07d2bc0970c348bb06fb63b1f82ddbf	addColumn tableName=REALM_ATTRIBUTE; update tableName=REALM_ATTRIBUTE; dropColumn columnName=VALUE, tableName=REALM_ATTRIBUTE; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=REALM_ATTRIBUTE		\N	4.29.1	\N	\N	1255208876
14.0.0-KEYCLOAK-11019	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.85627	97	EXECUTED	9:24fb8611e97f29989bea412aa38d12b7	createIndex indexName=IDX_OFFLINE_CSS_PRELOAD, tableName=OFFLINE_CLIENT_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USER, tableName=OFFLINE_USER_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USERSESS, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
14.0.0-KEYCLOAK-18286	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.86089	98	MARK_RAN	9:259f89014ce2506ee84740cbf7163aa7	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
14.0.0-KEYCLOAK-18286-revert	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.869462	99	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
14.0.0-KEYCLOAK-18286-supported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.893535	100	EXECUTED	9:60ca84a0f8c94ec8c3504a5a3bc88ee8	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
14.0.0-KEYCLOAK-18286-unsupported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.895471	101	MARK_RAN	9:d3d977031d431db16e2c181ce49d73e9	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
KEYCLOAK-17267-add-index-to-user-attributes	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.928295	102	EXECUTED	9:0b305d8d1277f3a89a0a53a659ad274c	createIndex indexName=IDX_USER_ATTRIBUTE_NAME, tableName=USER_ATTRIBUTE		\N	4.29.1	\N	\N	1255208876
KEYCLOAK-18146-add-saml-art-binding-identifier	keycloak	META-INF/jpa-changelog-14.0.0.xml	2025-03-06 10:00:11.933226	103	EXECUTED	9:2c374ad2cdfe20e2905a84c8fac48460	customChange		\N	4.29.1	\N	\N	1255208876
15.0.0-KEYCLOAK-18467	keycloak	META-INF/jpa-changelog-15.0.0.xml	2025-03-06 10:00:11.941466	104	EXECUTED	9:47a760639ac597360a8219f5b768b4de	addColumn tableName=REALM_LOCALIZATIONS; update tableName=REALM_LOCALIZATIONS; dropColumn columnName=TEXTS, tableName=REALM_LOCALIZATIONS; renameColumn newColumnName=TEXTS, oldColumnName=TEXTS_NEW, tableName=REALM_LOCALIZATIONS; addNotNullConstrai...		\N	4.29.1	\N	\N	1255208876
17.0.0-9562	keycloak	META-INF/jpa-changelog-17.0.0.xml	2025-03-06 10:00:11.980789	105	EXECUTED	9:a6272f0576727dd8cad2522335f5d99e	createIndex indexName=IDX_USER_SERVICE_ACCOUNT, tableName=USER_ENTITY		\N	4.29.1	\N	\N	1255208876
18.0.0-10625-IDX_ADMIN_EVENT_TIME	keycloak	META-INF/jpa-changelog-18.0.0.xml	2025-03-06 10:00:12.02014	106	EXECUTED	9:015479dbd691d9cc8669282f4828c41d	createIndex indexName=IDX_ADMIN_EVENT_TIME, tableName=ADMIN_EVENT_ENTITY		\N	4.29.1	\N	\N	1255208876
18.0.15-30992-index-consent	keycloak	META-INF/jpa-changelog-18.0.15.xml	2025-03-06 10:00:12.062687	107	EXECUTED	9:80071ede7a05604b1f4906f3bf3b00f0	createIndex indexName=IDX_USCONSENT_SCOPE_ID, tableName=USER_CONSENT_CLIENT_SCOPE		\N	4.29.1	\N	\N	1255208876
19.0.0-10135	keycloak	META-INF/jpa-changelog-19.0.0.xml	2025-03-06 10:00:12.068183	108	EXECUTED	9:9518e495fdd22f78ad6425cc30630221	customChange		\N	4.29.1	\N	\N	1255208876
20.0.0-12964-supported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2025-03-06 10:00:12.109199	109	EXECUTED	9:e5f243877199fd96bcc842f27a1656ac	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.29.1	\N	\N	1255208876
20.0.0-12964-unsupported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2025-03-06 10:00:12.111467	110	MARK_RAN	9:1a6fcaa85e20bdeae0a9ce49b41946a5	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.29.1	\N	\N	1255208876
client-attributes-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-20.0.0.xml	2025-03-06 10:00:12.118765	111	EXECUTED	9:3f332e13e90739ed0c35b0b25b7822ca	addColumn tableName=CLIENT_ATTRIBUTES; update tableName=CLIENT_ATTRIBUTES; dropColumn columnName=VALUE, tableName=CLIENT_ATTRIBUTES; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
21.0.2-17277	keycloak	META-INF/jpa-changelog-21.0.2.xml	2025-03-06 10:00:12.123355	112	EXECUTED	9:7ee1f7a3fb8f5588f171fb9a6ab623c0	customChange		\N	4.29.1	\N	\N	1255208876
21.1.0-19404	keycloak	META-INF/jpa-changelog-21.1.0.xml	2025-03-06 10:00:12.132708	113	EXECUTED	9:3d7e830b52f33676b9d64f7f2b2ea634	modifyDataType columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=LOGIC, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=POLICY_ENFORCE_MODE, tableName=RESOURCE_SERVER		\N	4.29.1	\N	\N	1255208876
21.1.0-19404-2	keycloak	META-INF/jpa-changelog-21.1.0.xml	2025-03-06 10:00:12.135057	114	MARK_RAN	9:627d032e3ef2c06c0e1f73d2ae25c26c	addColumn tableName=RESOURCE_SERVER_POLICY; update tableName=RESOURCE_SERVER_POLICY; dropColumn columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; renameColumn newColumnName=DECISION_STRATEGY, oldColumnName=DECISION_STRATEGY_NEW, tabl...		\N	4.29.1	\N	\N	1255208876
22.0.0-17484-updated	keycloak	META-INF/jpa-changelog-22.0.0.xml	2025-03-06 10:00:12.139346	115	EXECUTED	9:90af0bfd30cafc17b9f4d6eccd92b8b3	customChange		\N	4.29.1	\N	\N	1255208876
22.0.5-24031	keycloak	META-INF/jpa-changelog-22.0.0.xml	2025-03-06 10:00:12.140867	116	MARK_RAN	9:a60d2d7b315ec2d3eba9e2f145f9df28	customChange		\N	4.29.1	\N	\N	1255208876
23.0.0-12062	keycloak	META-INF/jpa-changelog-23.0.0.xml	2025-03-06 10:00:12.146498	117	EXECUTED	9:2168fbe728fec46ae9baf15bf80927b8	addColumn tableName=COMPONENT_CONFIG; update tableName=COMPONENT_CONFIG; dropColumn columnName=VALUE, tableName=COMPONENT_CONFIG; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=COMPONENT_CONFIG		\N	4.29.1	\N	\N	1255208876
23.0.0-17258	keycloak	META-INF/jpa-changelog-23.0.0.xml	2025-03-06 10:00:12.149548	118	EXECUTED	9:36506d679a83bbfda85a27ea1864dca8	addColumn tableName=EVENT_ENTITY		\N	4.29.1	\N	\N	1255208876
24.0.0-9758	keycloak	META-INF/jpa-changelog-24.0.0.xml	2025-03-06 10:00:12.26735	119	EXECUTED	9:502c557a5189f600f0f445a9b49ebbce	addColumn tableName=USER_ATTRIBUTE; addColumn tableName=FED_USER_ATTRIBUTE; createIndex indexName=USER_ATTR_LONG_VALUES, tableName=USER_ATTRIBUTE; createIndex indexName=FED_USER_ATTR_LONG_VALUES, tableName=FED_USER_ATTRIBUTE; createIndex indexName...		\N	4.29.1	\N	\N	1255208876
24.0.0-9758-2	keycloak	META-INF/jpa-changelog-24.0.0.xml	2025-03-06 10:00:12.273144	120	EXECUTED	9:bf0fdee10afdf597a987adbf291db7b2	customChange		\N	4.29.1	\N	\N	1255208876
24.0.0-26618-drop-index-if-present	keycloak	META-INF/jpa-changelog-24.0.0.xml	2025-03-06 10:00:12.279868	121	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
24.0.0-26618-reindex	keycloak	META-INF/jpa-changelog-24.0.0.xml	2025-03-06 10:00:12.311155	122	EXECUTED	9:08707c0f0db1cef6b352db03a60edc7f	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
24.0.2-27228	keycloak	META-INF/jpa-changelog-24.0.2.xml	2025-03-06 10:00:12.316338	123	EXECUTED	9:eaee11f6b8aa25d2cc6a84fb86fc6238	customChange		\N	4.29.1	\N	\N	1255208876
24.0.2-27967-drop-index-if-present	keycloak	META-INF/jpa-changelog-24.0.2.xml	2025-03-06 10:00:12.319087	124	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
24.0.2-27967-reindex	keycloak	META-INF/jpa-changelog-24.0.2.xml	2025-03-06 10:00:12.321424	125	MARK_RAN	9:d3d977031d431db16e2c181ce49d73e9	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-tables	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.327824	126	EXECUTED	9:deda2df035df23388af95bbd36c17cef	addColumn tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-creation	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.357449	127	EXECUTED	9:3e96709818458ae49f3c679ae58d263a	createIndex indexName=IDX_OFFLINE_USS_BY_LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-cleanup-uss-createdon	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.401822	128	EXECUTED	9:78ab4fc129ed5e8265dbcc3485fba92f	dropIndex indexName=IDX_OFFLINE_USS_CREATEDON, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-cleanup-uss-preload	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.447952	129	EXECUTED	9:de5f7c1f7e10994ed8b62e621d20eaab	dropIndex indexName=IDX_OFFLINE_USS_PRELOAD, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-cleanup-uss-by-usersess	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.490961	130	EXECUTED	9:6eee220d024e38e89c799417ec33667f	dropIndex indexName=IDX_OFFLINE_USS_BY_USERSESS, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-cleanup-css-preload	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.53249	131	EXECUTED	9:5411d2fb2891d3e8d63ddb55dfa3c0c9	dropIndex indexName=IDX_OFFLINE_CSS_PRELOAD, tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-2-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.534555	132	MARK_RAN	9:b7ef76036d3126bb83c2423bf4d449d6	createIndex indexName=IDX_OFFLINE_USS_BY_BROKER_SESSION_ID, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-28265-index-2-not-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.57676	133	EXECUTED	9:23396cf51ab8bc1ae6f0cac7f9f6fcf7	createIndex indexName=IDX_OFFLINE_USS_BY_BROKER_SESSION_ID, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	1255208876
25.0.0-org	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.585558	134	EXECUTED	9:5c859965c2c9b9c72136c360649af157	createTable tableName=ORG; addUniqueConstraint constraintName=UK_ORG_NAME, tableName=ORG; addUniqueConstraint constraintName=UK_ORG_GROUP, tableName=ORG; createTable tableName=ORG_DOMAIN		\N	4.29.1	\N	\N	1255208876
unique-consentuser	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.594788	135	EXECUTED	9:5857626a2ea8767e9a6c66bf3a2cb32f	customChange; dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_LOCAL_CONSENT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_EXTERNAL_CONSENT, tableName=...		\N	4.29.1	\N	\N	1255208876
unique-consentuser-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.596654	136	MARK_RAN	9:b79478aad5adaa1bc428e31563f55e8e	customChange; dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_LOCAL_CONSENT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_EXTERNAL_CONSENT, tableName=...		\N	4.29.1	\N	\N	1255208876
25.0.0-28861-index-creation	keycloak	META-INF/jpa-changelog-25.0.0.xml	2025-03-06 10:00:12.663908	137	EXECUTED	9:b9acb58ac958d9ada0fe12a5d4794ab1	createIndex indexName=IDX_PERM_TICKET_REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; createIndex indexName=IDX_PERM_TICKET_OWNER, tableName=RESOURCE_SERVER_PERM_TICKET		\N	4.29.1	\N	\N	1255208876
26.0.0-org-alias	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.670393	138	EXECUTED	9:6ef7d63e4412b3c2d66ed179159886a4	addColumn tableName=ORG; update tableName=ORG; addNotNullConstraint columnName=ALIAS, tableName=ORG; addUniqueConstraint constraintName=UK_ORG_ALIAS, tableName=ORG		\N	4.29.1	\N	\N	1255208876
26.0.0-org-group	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.67867	139	EXECUTED	9:da8e8087d80ef2ace4f89d8c5b9ca223	addColumn tableName=KEYCLOAK_GROUP; update tableName=KEYCLOAK_GROUP; addNotNullConstraint columnName=TYPE, tableName=KEYCLOAK_GROUP; customChange		\N	4.29.1	\N	\N	1255208876
26.0.0-org-indexes	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.710944	140	EXECUTED	9:79b05dcd610a8c7f25ec05135eec0857	createIndex indexName=IDX_ORG_DOMAIN_ORG_ID, tableName=ORG_DOMAIN		\N	4.29.1	\N	\N	1255208876
26.0.0-org-group-membership	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.71594	141	EXECUTED	9:a6ace2ce583a421d89b01ba2a28dc2d4	addColumn tableName=USER_GROUP_MEMBERSHIP; update tableName=USER_GROUP_MEMBERSHIP; addNotNullConstraint columnName=MEMBERSHIP_TYPE, tableName=USER_GROUP_MEMBERSHIP		\N	4.29.1	\N	\N	1255208876
31296-persist-revoked-access-tokens	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.719813	142	EXECUTED	9:64ef94489d42a358e8304b0e245f0ed4	createTable tableName=REVOKED_TOKEN; addPrimaryKey constraintName=CONSTRAINT_RT, tableName=REVOKED_TOKEN		\N	4.29.1	\N	\N	1255208876
31725-index-persist-revoked-access-tokens	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.749329	143	EXECUTED	9:b994246ec2bf7c94da881e1d28782c7b	createIndex indexName=IDX_REV_TOKEN_ON_EXPIRE, tableName=REVOKED_TOKEN		\N	4.29.1	\N	\N	1255208876
26.0.0-idps-for-login	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.819636	144	EXECUTED	9:51f5fffadf986983d4bd59582c6c1604	addColumn tableName=IDENTITY_PROVIDER; createIndex indexName=IDX_IDP_REALM_ORG, tableName=IDENTITY_PROVIDER; createIndex indexName=IDX_IDP_FOR_LOGIN, tableName=IDENTITY_PROVIDER; customChange		\N	4.29.1	\N	\N	1255208876
26.0.0-32583-drop-redundant-index-on-client-session	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.859397	145	EXECUTED	9:24972d83bf27317a055d234187bb4af9	dropIndex indexName=IDX_US_SESS_ID_ON_CL_SESS, tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	1255208876
26.0.0.32582-remove-tables-user-session-user-session-note-and-client-session	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.870373	146	EXECUTED	9:febdc0f47f2ed241c59e60f58c3ceea5	dropTable tableName=CLIENT_SESSION_ROLE; dropTable tableName=CLIENT_SESSION_NOTE; dropTable tableName=CLIENT_SESSION_PROT_MAPPER; dropTable tableName=CLIENT_SESSION_AUTH_STATUS; dropTable tableName=CLIENT_USER_SESSION_NOTE; dropTable tableName=CLI...		\N	4.29.1	\N	\N	1255208876
26.0.0-33201-org-redirect-url	keycloak	META-INF/jpa-changelog-26.0.0.xml	2025-03-06 10:00:12.873579	147	EXECUTED	9:4d0e22b0ac68ebe9794fa9cb752ea660	addColumn tableName=ORG		\N	4.29.1	\N	\N	1255208876
26.0.6-34013	keycloak	META-INF/jpa-changelog-26.0.6.xml	2025-03-06 10:00:12.87941	148	EXECUTED	9:e6b686a15759aef99a6d758a5c4c6a26	addColumn tableName=ADMIN_EVENT_ENTITY		\N	4.29.1	\N	\N	1255208876
\.


--
-- Data for Name: databasechangeloglock; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.databasechangeloglock (id, locked, lockgranted, lockedby) FROM stdin;
1	f	\N	\N
1000	f	\N	\N
\.


--
-- Data for Name: default_client_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.default_client_scope (realm_id, scope_id, default_scope) FROM stdin;
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	88e1659b-3e91-45af-b631-c32a8130fafd	f
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	c1e161ab-b26c-428d-ac44-2100f7211620	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	b5b0b838-2ef9-4f55-a718-08a14b3e567a	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	62dccc46-9ccc-4310-95d8-9e40f4940224	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	48f49c61-dd06-457b-a396-261d6e711b70	f
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	b05ef4c0-823e-472f-817a-8d57d51b71d9	f
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	277a08b5-4929-4b27-acb8-410d515de36e	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2ab26d80-1b15-4a76-9595-e51ba1db2c7a	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	70a48ea3-7815-4e30-8c48-42688b189731	f
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	1247eef9-7066-4540-a602-ea03ed9769c1	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	89b873d6-c13e-4842-b199-991791c6e992	t
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	771521a7-34b9-4952-8161-ac9a845ca4e4	f
47b2165f-b44e-42c2-a3c2-55675da0581f	f74f17d9-3359-4fea-97f9-eb03e9b5fd11	f
47b2165f-b44e-42c2-a3c2-55675da0581f	44a02ee2-82a1-4f92-b392-bdce4e868ed7	t
47b2165f-b44e-42c2-a3c2-55675da0581f	b9656cba-f5e6-4507-8fbc-d9d9d9dae8dc	t
47b2165f-b44e-42c2-a3c2-55675da0581f	c1ced35e-ee34-45c8-be5b-870453d2f633	t
47b2165f-b44e-42c2-a3c2-55675da0581f	94f91570-6a39-4cd0-8654-c68fdbf6de37	t
47b2165f-b44e-42c2-a3c2-55675da0581f	0292639b-122c-4f83-96dc-a93a654c47fb	f
47b2165f-b44e-42c2-a3c2-55675da0581f	dbc94743-c1fa-48b9-abf5-f48298da88d3	f
47b2165f-b44e-42c2-a3c2-55675da0581f	6b227447-b712-46c2-9fe1-9fc62d73e832	t
47b2165f-b44e-42c2-a3c2-55675da0581f	0f8d483e-ecaa-40f2-b36e-298ac2ff9084	t
47b2165f-b44e-42c2-a3c2-55675da0581f	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c	f
47b2165f-b44e-42c2-a3c2-55675da0581f	1c3398c9-f22a-4a69-9859-979f45130838	t
47b2165f-b44e-42c2-a3c2-55675da0581f	edde2ec9-0119-4117-908b-4b4125f5dd43	t
47b2165f-b44e-42c2-a3c2-55675da0581f	b24ce10b-d2e0-4ddf-808e-487ec98c4de1	f
\.


--
-- Data for Name: event_entity; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.event_entity (id, client_id, details_json, error, ip_address, realm_id, session_id, event_time, type, user_id, details_json_long_value) FROM stdin;
83e4f556-d889-4623-89bf-f4cb73819c59	kuwa-businesspartner-frontend	\N	\N	172.240.11.1	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	1746189860072	PERMISSION_TOKEN	2fc95093-d39c-4ce8-90e7-5f2bb400a81f	{"auth_method":"oauth_credentials","audience":"kuwa-businesspartner-api","grant_type":"urn:ietf:params:oauth:grant-type:uma-ticket"}
\.


--
-- Data for Name: fed_user_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_attribute (id, name, user_id, realm_id, storage_provider_id, value, long_value_hash, long_value_hash_lower_case, long_value) FROM stdin;
\.


--
-- Data for Name: fed_user_consent; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_consent (id, client_id, user_id, realm_id, storage_provider_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: fed_user_consent_cl_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_consent_cl_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: fed_user_credential; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_credential (id, salt, type, created_date, user_id, realm_id, storage_provider_id, user_label, secret_data, credential_data, priority) FROM stdin;
\.


--
-- Data for Name: fed_user_group_membership; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_group_membership (group_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_required_action; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_required_action (required_action, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_role_mapping; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.fed_user_role_mapping (role_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: federated_identity; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.federated_identity (identity_provider, realm_id, federated_user_id, federated_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: federated_user; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.federated_user (id, storage_provider_id, realm_id) FROM stdin;
\.


--
-- Data for Name: group_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.group_attribute (id, name, value, group_id) FROM stdin;
\.


--
-- Data for Name: group_role_mapping; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.group_role_mapping (role_id, group_id) FROM stdin;
\.


--
-- Data for Name: identity_provider; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.identity_provider (internal_id, enabled, provider_alias, provider_id, store_token, authenticate_by_default, realm_id, add_token_role, trust_email, first_broker_login_flow_id, post_broker_login_flow_id, provider_display_name, link_only, organization_id, hide_on_login) FROM stdin;
\.


--
-- Data for Name: identity_provider_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.identity_provider_config (identity_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: identity_provider_mapper; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.identity_provider_mapper (id, name, idp_alias, idp_mapper_name, realm_id) FROM stdin;
\.


--
-- Data for Name: idp_mapper_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.idp_mapper_config (idp_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: keycloak_group; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.keycloak_group (id, name, parent_group, realm_id, type) FROM stdin;
\.


--
-- Data for Name: keycloak_role; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) FROM stdin;
edd48af0-4b23-4321-b326-ed53d5a87848	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	${role_default-roles}	default-roles-master	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	\N
b66b0192-16ae-4533-a633-03e2ec662fdd	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	${role_admin}	admin	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	\N
b8312c3e-9c1a-4beb-bce0-f53997b6050d	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	${role_create-realm}	create-realm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	\N
c3d0d714-a028-4821-8c0e-8ab5568fa82e	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_create-client}	create-client	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
d91f5101-63d8-4d35-b4f3-8b50d546f1b1	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-realm}	view-realm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
05acf864-9dbf-47f7-8502-6c3c16c1cc1e	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-users}	view-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
8c62161e-7d84-42c7-ad1c-a17e08a3e559	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-clients}	view-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
234be2ad-f3f3-44a2-97bc-ba2f63be426d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-events}	view-events	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
0bd5fd3c-4cc0-4a7a-9c90-2b9d239b12c6	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-identity-providers}	view-identity-providers	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
39b6ec5d-a3e6-4efa-9219-5e5f8bf63e7d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_view-authorization}	view-authorization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
40f6fd04-0af8-4925-aadc-de3bc2c29094	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-realm}	manage-realm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
017d3b49-99bb-4c40-b527-d706eb3bfdf5	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-users}	manage-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
d0738d97-3408-4823-862c-82d79f1b33d2	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-clients}	manage-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
385b8c43-64e6-427b-97c1-a82274427ea5	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-events}	manage-events	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
49e0c8ea-795d-4fca-9dd3-20ebaee80108	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-identity-providers}	manage-identity-providers	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
5a2ea8b0-4252-405f-966b-c523352d149f	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_manage-authorization}	manage-authorization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
d0e88021-9e85-44d1-8eda-03aeb9863f6d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_query-users}	query-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
3bdae85f-4e69-42b1-9013-68fcc2b10519	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_query-clients}	query-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
83e51de4-d876-4a04-a177-ed1099a61e3e	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_query-realms}	query-realms	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
7f3ff45c-8074-45bb-9dab-0268fe4a31fa	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_query-groups}	query-groups	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
4fdb4265-ccbb-42e9-95bf-9788840921f0	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_view-profile}	view-profile	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
b6cb8986-d405-45d1-8770-cb9356bb0478	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_manage-account}	manage-account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
29fc394f-d22f-45ab-ad19-70eabbbac06e	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_manage-account-links}	manage-account-links	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
7fc2c7a7-216b-48a9-8a53-5bac5a5ddb34	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_view-applications}	view-applications	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
915ab1b9-508e-4add-b244-c6022e936789	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_view-consent}	view-consent	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
b89e3776-9d31-4cbf-a9a0-24e486dd1ff1	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_manage-consent}	manage-consent	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
b3d37cc6-de8e-4a8a-b0fb-f6e9e95fcf2e	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_view-groups}	view-groups	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
6b14518e-b898-4a1f-b382-d563a144592d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	t	${role_delete-account}	delete-account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	8d562a52-8b1e-427a-bb06-5ce10ba76e9e	\N
3bf1a791-3881-46d1-ab7b-a75ba9f102ef	f07510d9-c621-41d0-9328-539e4e3d9de2	t	${role_read-token}	read-token	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f07510d9-c621-41d0-9328-539e4e3d9de2	\N
7c4e6595-36a9-4be4-bbaf-a620272879f5	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	t	${role_impersonation}	impersonation	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	\N
a2fc420b-e62f-4a50-b8d5-cc6c8570294e	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	${role_offline-access}	offline_access	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	\N
e55a617a-9eb8-4784-a2ba-23a2daabc4b4	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	${role_uma_authorization}	uma_authorization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	\N	\N
fab9ca51-709d-4d90-8473-ce8f2ba4a979	47b2165f-b44e-42c2-a3c2-55675da0581f	f	${role_default-roles}	default-roles-kuwa	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
8c3a539b-8b18-4581-9d31-978971b236a6	7870c868-f25c-475d-bb21-83e53483451e	t	${role_create-client}	create-client	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
9bd97303-8109-4166-9620-1286c64b6908	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-realm}	view-realm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
989dd1bf-3aea-4515-bdb1-87fd2be013b5	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-users}	view-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
935563e9-8abb-4e6f-b1cf-0d74398226e1	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-clients}	view-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
9e18efbf-b53f-4eb7-8439-f0319491b11a	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-events}	view-events	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
71466ab0-cc60-43b7-9d0c-e36f4634eb14	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-identity-providers}	view-identity-providers	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
7efdec8d-7d0b-4acc-b934-785a4f49c510	7870c868-f25c-475d-bb21-83e53483451e	t	${role_view-authorization}	view-authorization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
543abff9-bce9-4657-b871-ade1615b9f2e	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-realm}	manage-realm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
96827e26-71c6-403c-829a-1cc6e0b3dc27	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-users}	manage-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
7830fead-cdb9-4ab1-b8b2-e5fc13ad601d	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-clients}	manage-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
56491b92-7c2f-4ef7-9efd-7ef277a5bb4e	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-events}	manage-events	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
88d6a471-c650-42f8-b5b2-144a716c3745	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-identity-providers}	manage-identity-providers	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
cc67c984-88f7-4bb7-a6fc-3d7b8f5f8e04	7870c868-f25c-475d-bb21-83e53483451e	t	${role_manage-authorization}	manage-authorization	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
412fe9e6-f82f-4723-9663-4eef8b581f0d	7870c868-f25c-475d-bb21-83e53483451e	t	${role_query-users}	query-users	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
92fa6b98-408f-4066-8515-229317a6f4ed	7870c868-f25c-475d-bb21-83e53483451e	t	${role_query-clients}	query-clients	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
61ee2500-3e2b-41eb-83af-57a2aa02aa9a	7870c868-f25c-475d-bb21-83e53483451e	t	${role_query-realms}	query-realms	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
2d38e93d-2b71-4ce5-ba99-accc736a758d	7870c868-f25c-475d-bb21-83e53483451e	t	${role_query-groups}	query-groups	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
8148a4a2-d53e-4f50-b087-21a2dbf5a910	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_realm-admin}	realm-admin	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
7882cac3-06da-4211-af7f-e11c8cdd564c	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_create-client}	create-client	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
d38a98af-5430-4511-812d-59868e2fabd9	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-realm}	view-realm	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
dc86ff70-fc71-4cbc-9088-c2ea3177d5e4	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-users}	view-users	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
6be9cc7a-a243-4c6e-aba9-cb254c0ecdce	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-clients}	view-clients	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
4c489e82-60f5-47e9-9ec5-269359c67e48	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-events}	view-events	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
c7f73914-5fed-4195-b6e5-e91dda0c371e	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-identity-providers}	view-identity-providers	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
7ebb053d-c9dc-4ea8-a793-6db6d4688fae	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_view-authorization}	view-authorization	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
95edf3bc-65a3-4ed0-a232-ef1a6c614f31	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-realm}	manage-realm	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
506f6f56-5d17-4204-8ff4-ce5ccb688c78	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-users}	manage-users	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
7ef32bb1-79a6-483a-8f4f-a2a9e41e4f12	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-clients}	manage-clients	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
924a4abe-2b93-44d4-a5bf-7350de0a3fa8	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-events}	manage-events	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
81a44e16-8611-46d9-915d-c72fc3738603	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-identity-providers}	manage-identity-providers	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
e69de045-e24d-46fb-857b-a4b1ad146dd7	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_manage-authorization}	manage-authorization	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
2e886e37-549b-4baf-92ed-912067e199dc	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_query-users}	query-users	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
2ca6e0ff-295f-4656-b3ec-224964ce972c	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_query-clients}	query-clients	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
3546fb27-a66a-43cb-9c55-1c2ed50e9643	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_query-realms}	query-realms	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
e0969d28-f5ad-4360-9e9b-54764d3c994b	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_query-groups}	query-groups	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
649c153b-6d4f-465a-ba77-be5828d49000	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_view-profile}	view-profile	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
b8f79106-eee0-4a18-b8b7-9c96ee8125b0	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_manage-account}	manage-account	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
bb232b3a-11b7-4225-b1b7-1689e776d86d	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_manage-account-links}	manage-account-links	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
d6ac70fb-ddb1-4029-9d12-66abc440bff2	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_view-applications}	view-applications	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
5c828a35-ebed-484a-bf93-0f70daa882e8	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_view-consent}	view-consent	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
1f89d539-d2cf-4d30-9894-e408156432be	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_manage-consent}	manage-consent	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
9e2b42d4-62f8-4525-b984-f1d218de9e5b	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_view-groups}	view-groups	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
a5312b07-c346-4eca-a2d6-880f14d32815	2257179d-57bb-4a8c-b28b-e33906b8d0fc	t	${role_delete-account}	delete-account	47b2165f-b44e-42c2-a3c2-55675da0581f	2257179d-57bb-4a8c-b28b-e33906b8d0fc	\N
c00d550a-5a8f-4f7d-adc3-7e8ee7465469	7870c868-f25c-475d-bb21-83e53483451e	t	${role_impersonation}	impersonation	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	7870c868-f25c-475d-bb21-83e53483451e	\N
522e7377-42ad-41ed-93d0-488e8713bc6c	78ee01b9-c830-445d-8a0c-525cac2bc142	t	${role_impersonation}	impersonation	47b2165f-b44e-42c2-a3c2-55675da0581f	78ee01b9-c830-445d-8a0c-525cac2bc142	\N
8582f5d1-2d52-40e0-950d-c255a9cba8be	e361f08d-1137-4af3-9ae4-812edbd061f5	t	${role_read-token}	read-token	47b2165f-b44e-42c2-a3c2-55675da0581f	e361f08d-1137-4af3-9ae4-812edbd061f5	\N
5d104cc9-c79b-4e71-adfe-b430fa90f275	47b2165f-b44e-42c2-a3c2-55675da0581f	f	${role_offline-access}	offline_access	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
daba15a7-5644-427e-a276-4b38c6662164	47b2165f-b44e-42c2-a3c2-55675da0581f	f	${role_uma_authorization}	uma_authorization	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
00efd4a6-9320-4d33-a055-89166eea4692	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	t	\N	uma_protection	47b2165f-b44e-42c2-a3c2-55675da0581f	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
44837fa4-dbe2-4996-8928-5cb5c05dce1b	47b2165f-b44e-42c2-a3c2-55675da0581f	f		ROLE_ADMIN_USER	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
e4b59da8-c2c9-4d09-a319-1078c2fea58c	47b2165f-b44e-42c2-a3c2-55675da0581f	f		ROLE_SUPPORT_USER	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
d32711d0-65d0-4d21-ae7b-a0744b5fea2b	47b2165f-b44e-42c2-a3c2-55675da0581f	f	support users for all German business partners	ROLE_SUPPORT_DE	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
dda525a7-b3cf-46fb-a862-1e2047bdac0d	47b2165f-b44e-42c2-a3c2-55675da0581f	f	assigned to the service account of each client	ROLE_CLIENT_OPERATOR	47b2165f-b44e-42c2-a3c2-55675da0581f	\N	\N
\.


--
-- Data for Name: migration_model; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.migration_model (id, version, update_time) FROM stdin;
annev	26.0.8	1741255213
\.


--
-- Data for Name: offline_client_session; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id, version) FROM stdin;
2c604ce5-079d-49d5-b2fa-1c24933909d9	007dd8a8-13b3-4b14-a143-e6f2c352e272	0	1744800762	{"authMethod":"openid-connect","redirectUri":"http://localhost:8284/auth/connect-check/keycloak","notes":{"clientId":"007dd8a8-13b3-4b14-a143-e6f2c352e272","scope":"openid profile email roles","SSO_AUTH":"true","userSessionStartedAt":"1744800525","iss":"http://host.docker.internal:8080/realms/kuwa","startedAt":"1744800762","response_type":"code","level-of-authentication":"-1","client_request_param_approval_prompt":"auto","redirect_uri":"http://localhost:8284/auth/connect-check/keycloak","state":"b47339311ed1652b8699125602830a6b"}}	local	local	0
fe4d5375-76cf-46a5-9620-e7bc203f979f	a07a76a1-4ea1-4cae-9d80-68de6c8297f5	0	1746189860	{"authMethod":"openid-connect","redirectUri":"http://localhost:3004/api/auth/callback/keycloak","notes":{"clientId":"a07a76a1-4ea1-4cae-9d80-68de6c8297f5","iss":"http://host.docker.internal:8080/realms/kuwa","startedAt":"1746189241","response_type":"code","level-of-authentication":"-1","code_challenge_method":"S256","login_hint":"penongene-test-kafka","scope":"openid email profile","userSessionStartedAt":"1746189241","redirect_uri":"http://localhost:3004/api/auth/callback/keycloak","state":"w0sjkDq7g0KXuWh0m1vW3jDapZHIeT-BAjaHtYv8ADg","code_challenge":"XIUfcfxFhepLCnbyPVkmVQV1pet-Ty3TGr1VMn3OSn0"}}	local	local	1
fe4d5375-76cf-46a5-9620-e7bc203f979f	b7d7d181-ec17-47ff-8986-ccee85f0b3db	0	1746189553	{"authMethod":"openid-connect","redirectUri":"http://host.docker.internal:8080/admin/kuwa/console/","notes":{"clientId":"b7d7d181-ec17-47ff-8986-ccee85f0b3db","iss":"http://host.docker.internal:8080/realms/kuwa","startedAt":"1746189552","response_type":"code","level-of-authentication":"-1","code_challenge_method":"S256","nonce":"9eb36bb2-8e73-4a93-b87e-3d463bedde2f","response_mode":"query","scope":"openid","SSO_AUTH":"true","userSessionStartedAt":"1746189241","redirect_uri":"http://host.docker.internal:8080/admin/kuwa/console/","state":"c8de67cf-0191-431e-9606-aaa8e77351a2","prompt":"none","code_challenge":"nY6vpTgc9_uTS08YkmijwdIY7ub2MUShVqigpnzoHQg"}}	local	local	1
46d219e7-3c4f-4dbd-9c99-76a7a23b7429	544abcfa-f87c-4ad9-ba62-574688af360b	0	1746190973	{"authMethod":"openid-connect","redirectUri":"http://localhost:8080/admin/master/console/#/kuwa/realm-settings/events","notes":{"clientId":"544abcfa-f87c-4ad9-ba62-574688af360b","iss":"http://localhost:8080/realms/master","startedAt":"1746189587","response_type":"code","level-of-authentication":"-1","code_challenge_method":"S256","nonce":"7ae874a2-9216-4f48-8fa6-2ba87b00293b","response_mode":"query","scope":"openid","userSessionStartedAt":"1746189587","redirect_uri":"http://localhost:8080/admin/master/console/#/kuwa/realm-settings/events","state":"3cf87174-aaf3-4f93-bfea-46bfa3cd83f9","code_challenge":"tO5m6nkfre7DlPSE_JcdI0DutzHTGc73kx2XNEzLggw","prompt":"none","SSO_AUTH":"true"}}	local	local	5
\.


--
-- Data for Name: offline_user_session; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh, broker_session_id, version) FROM stdin;
fe4d5375-76cf-46a5-9620-e7bc203f979f	2fc95093-d39c-4ce8-90e7-5f2bb400a81f	47b2165f-b44e-42c2-a3c2-55675da0581f	1746189241	0	{"ipAddress":"172.240.11.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuMjQwLjExLjEiLCJvcyI6IkxpbnV4Iiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJDaHJvbWUvMTI4LjAuMCIsImRldmljZSI6Ik90aGVyIiwibGFzdEFjY2VzcyI6MCwibW9iaWxlIjpmYWxzZX0=","AUTH_TIME":"1746189241","authenticators-completed":"{\\"1baac671-c100-44a6-957f-6f337dcdc80e\\":1746189552}"},"state":"LOGGED_IN"}	1746189860	\N	3
46d219e7-3c4f-4dbd-9c99-76a7a23b7429	5ff08df0-6490-4b95-95f8-23f9ddbc1780	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	1746189587	0	{"ipAddress":"172.240.11.1","authMethod":"openid-connect","rememberMe":false,"started":0,"notes":{"KC_DEVICE_NOTE":"eyJpcEFkZHJlc3MiOiIxNzIuMjQwLjExLjEiLCJvcyI6IkxpbnV4Iiwib3NWZXJzaW9uIjoiVW5rbm93biIsImJyb3dzZXIiOiJDaHJvbWUvMTI4LjAuMCIsImRldmljZSI6Ik90aGVyIiwibGFzdEFjY2VzcyI6MCwibW9iaWxlIjpmYWxzZX0=","AUTH_TIME":"1746189587","authenticators-completed":"{\\"62b95917-7f13-41ad-863b-b20c06de5152\\":1746189587,\\"e47d3efb-312d-423e-ad99-d104b2823e95\\":1746189803}"},"state":"LOGGED_IN"}	1746190973	\N	5
\.


--
-- Data for Name: org; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.org (id, enabled, realm_id, group_id, name, description, alias, redirect_url) FROM stdin;
\.


--
-- Data for Name: org_domain; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.org_domain (id, name, verified, org_id) FROM stdin;
\.


--
-- Data for Name: policy_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.policy_config (policy_id, name, value) FROM stdin;
0a206b3c-43ba-4a12-89a8-7293335de2d9	fetchRoles	false
0a206b3c-43ba-4a12-89a8-7293335de2d9	roles	[{"id":"fab9ca51-709d-4d90-8473-ce8f2ba4a979","required":false}]
c0d780c9-86e2-4a89-b95f-7587c20dd4bc	defaultResourceType	
7eed1ab9-6e12-4032-8c2b-1bafe1564a7a	fetchRoles	false
903ca00c-423f-4fd5-a01c-53da52089601	fetchRoles	false
7eed1ab9-6e12-4032-8c2b-1bafe1564a7a	roles	[{"id":"44837fa4-dbe2-4996-8928-5cb5c05dce1b","required":false}]
903ca00c-423f-4fd5-a01c-53da52089601	roles	[{"id":"e4b59da8-c2c9-4d09-a319-1078c2fea58c","required":false}]
d459e42c-73af-420a-8e95-e2f25bba1a9b	defaultResourceType	
7db207ce-520d-411f-859f-a48b9cb6a974	fetchRoles	false
7db207ce-520d-411f-859f-a48b9cb6a974	roles	[{"id":"d32711d0-65d0-4d21-ae7b-a0744b5fea2b","required":false}]
\.


--
-- Data for Name: protocol_mapper; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) FROM stdin;
d51d9150-fa03-4885-b69c-958aabed0e0e	audience resolve	openid-connect	oidc-audience-resolve-mapper	406b9adf-7c81-427c-a025-861328fed477	\N
c282cd03-65dc-4157-8629-46da4e83eacf	locale	openid-connect	oidc-usermodel-attribute-mapper	544abcfa-f87c-4ad9-ba62-574688af360b	\N
ad08e5fb-eb34-4644-8cf7-6f4ccaaadf4a	role list	saml	saml-role-list-mapper	\N	c1e161ab-b26c-428d-ac44-2100f7211620
95e1fa19-1780-46a3-bd75-7ef2a6136a7b	organization	saml	saml-organization-membership-mapper	\N	b5b0b838-2ef9-4f55-a718-08a14b3e567a
b5ce6901-6c53-4d2c-90cb-666fd08484e3	full name	openid-connect	oidc-full-name-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
f05d23de-2a23-4201-8b09-7fa025685a0a	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
9da6e71f-f7e4-44cd-a123-43f7aae03f38	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
58c6614c-0cff-4d83-af0f-425fdfd0ce29	username	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
375573da-b642-4f75-beb8-2412e547ab5c	website	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
850bbdc3-af6d-485e-ac19-d9a369478844	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
2849d57f-59f3-4586-aa71-536312639fb9	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	4f162224-6fbb-4129-bf5b-6fa7bbd2a53f
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	email	openid-connect	oidc-usermodel-attribute-mapper	\N	62dccc46-9ccc-4310-95d8-9e40f4940224
9f8c621a-c542-48be-8df5-afccaf9fe825	email verified	openid-connect	oidc-usermodel-property-mapper	\N	62dccc46-9ccc-4310-95d8-9e40f4940224
dd816960-4cde-4d2e-aae5-17867d204936	address	openid-connect	oidc-address-mapper	\N	48f49c61-dd06-457b-a396-261d6e711b70
06d08456-6170-4dec-8860-ebf6e29af848	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	b05ef4c0-823e-472f-817a-8d57d51b71d9
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	b05ef4c0-823e-472f-817a-8d57d51b71d9
574d0867-0126-4ee7-9ca9-cca6f6000bba	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	277a08b5-4929-4b27-acb8-410d515de36e
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	277a08b5-4929-4b27-acb8-410d515de36e
a777fd5b-ed53-478c-9a41-f77f5e3e746a	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	277a08b5-4929-4b27-acb8-410d515de36e
f8730f9d-a5e1-4377-a5f5-c9c1d6c7ad44	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	2ab26d80-1b15-4a76-9595-e51ba1db2c7a
95be68e1-6e74-4cb3-96a3-d26a6c58496e	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	70a48ea3-7815-4e30-8c48-42688b189731
408b6f06-65c2-44ad-882f-4cdc221d3f9a	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	70a48ea3-7815-4e30-8c48-42688b189731
dd3e2ca2-9618-4dbd-ab35-e05812607dae	acr loa level	openid-connect	oidc-acr-mapper	\N	1247eef9-7066-4540-a602-ea03ed9769c1
352699af-d57a-411f-9463-fa02538cd0ec	auth_time	openid-connect	oidc-usersessionmodel-note-mapper	\N	89b873d6-c13e-4842-b199-991791c6e992
bdf1d828-bbeb-442e-b1fc-950577188833	sub	openid-connect	oidc-sub-mapper	\N	89b873d6-c13e-4842-b199-991791c6e992
ad6c1707-df22-4d3b-af45-e0d26575f84b	organization	openid-connect	oidc-organization-membership-mapper	\N	771521a7-34b9-4952-8161-ac9a845ca4e4
04c88e75-634c-4da8-b998-85bcd221175e	audience resolve	openid-connect	oidc-audience-resolve-mapper	8c670cd7-52f4-4c7a-81c3-73ca46197d83	\N
9102de19-d660-49be-8d33-5cd442989698	role list	saml	saml-role-list-mapper	\N	44a02ee2-82a1-4f92-b392-bdce4e868ed7
f15287d9-44f5-4cdc-925f-841c8e5ad982	organization	saml	saml-organization-membership-mapper	\N	b9656cba-f5e6-4507-8fbc-d9d9d9dae8dc
f92de98f-e76b-4631-ab30-65209362a85f	full name	openid-connect	oidc-full-name-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
b2179262-b662-451d-81c1-4d3f492a5e4b	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
56278ce5-a988-4409-8982-f528f59dd9dd	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
1c948a22-9493-42c8-a623-e186c4cb2865	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
92335ca8-f5ab-4531-b064-413b208063b5	username	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
afc68964-2329-4957-abcb-8bc87349c35d	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	website	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
cf34e986-9099-42dd-b431-42d99fb5b223	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
2f5f1856-5a7e-41c4-8428-882c3f7219f2	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
7fa33938-1886-4148-99c2-a672a8adba58	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
89763df2-fc6f-4248-9d64-307f3fb237b8	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	c1ced35e-ee34-45c8-be5b-870453d2f633
c2945119-919c-4410-a249-93c1f6a66dee	email	openid-connect	oidc-usermodel-attribute-mapper	\N	94f91570-6a39-4cd0-8654-c68fdbf6de37
96628b24-1cfd-4dff-ad00-894b4ef7753f	email verified	openid-connect	oidc-usermodel-property-mapper	\N	94f91570-6a39-4cd0-8654-c68fdbf6de37
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	address	openid-connect	oidc-address-mapper	\N	0292639b-122c-4f83-96dc-a93a654c47fb
3efcc167-1f99-4388-894a-c9ce8212614f	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	dbc94743-c1fa-48b9-abf5-f48298da88d3
866eddea-2159-4924-8ef2-627319d2493c	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	dbc94743-c1fa-48b9-abf5-f48298da88d3
742962bf-7835-47d3-99ff-25bc19e17e96	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	6b227447-b712-46c2-9fe1-9fc62d73e832
208b80da-e92d-40ed-9925-f64d477a1222	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	6b227447-b712-46c2-9fe1-9fc62d73e832
8ca5ba57-6dd1-4590-9199-54f5325dd9ef	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	6b227447-b712-46c2-9fe1-9fc62d73e832
88029615-c8d1-4157-a82b-1828a80a112b	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	0f8d483e-ecaa-40f2-b36e-298ac2ff9084
151e6424-f07a-46ad-8bc3-848248529871	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c
fd6b8cdd-205c-421d-bfb0-b837734b3e53	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	41ed1218-4da5-4bd6-a924-a29c7cb7bf8c
80e767ca-cd20-4277-92c2-849f1230f591	acr loa level	openid-connect	oidc-acr-mapper	\N	1c3398c9-f22a-4a69-9859-979f45130838
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	auth_time	openid-connect	oidc-usersessionmodel-note-mapper	\N	edde2ec9-0119-4117-908b-4b4125f5dd43
9ac31df8-9719-4c97-9cfa-9af8ae20c5b8	sub	openid-connect	oidc-sub-mapper	\N	edde2ec9-0119-4117-908b-4b4125f5dd43
847b440e-f527-46af-a1f4-96d422fd92e5	organization	openid-connect	oidc-organization-membership-mapper	\N	b24ce10b-d2e0-4ddf-808e-487ec98c4de1
5425d134-c2f9-4c07-b2e0-38f80f12eb12	locale	openid-connect	oidc-usermodel-attribute-mapper	b7d7d181-ec17-47ff-8986-ccee85f0b3db	\N
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	Client ID	openid-connect	oidc-usersessionmodel-note-mapper	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
dc016302-f0b1-4639-9aa1-7574fdcaefd9	Client Host	openid-connect	oidc-usersessionmodel-note-mapper	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
4cf10725-2778-4b21-89a0-28a2ddff565c	Client IP Address	openid-connect	oidc-usersessionmodel-note-mapper	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
0799d59d-8cf7-418e-ad5d-97ffe8da491b	Client ID	openid-connect	oidc-usersessionmodel-note-mapper	f1786a22-b890-403f-a72f-2aca5797bdb3	\N
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	Client Host	openid-connect	oidc-usersessionmodel-note-mapper	f1786a22-b890-403f-a72f-2aca5797bdb3	\N
745ad4fd-ef75-4af6-9369-f8317149965b	Client IP Address	openid-connect	oidc-usersessionmodel-note-mapper	f1786a22-b890-403f-a72f-2aca5797bdb3	\N
21f90fa8-f8ed-46c3-9c81-20770cf3f347	Client ID	openid-connect	oidc-usersessionmodel-note-mapper	007dd8a8-13b3-4b14-a143-e6f2c352e272	\N
1c70e903-5bd8-4517-ba32-9c5d9143c31b	Client Host	openid-connect	oidc-usersessionmodel-note-mapper	007dd8a8-13b3-4b14-a143-e6f2c352e272	\N
5359c5d2-aa87-4d63-939f-2b91cde7934c	Client IP Address	openid-connect	oidc-usersessionmodel-note-mapper	007dd8a8-13b3-4b14-a143-e6f2c352e272	\N
\.


--
-- Data for Name: protocol_mapper_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.protocol_mapper_config (protocol_mapper_id, value, name) FROM stdin;
c282cd03-65dc-4157-8629-46da4e83eacf	true	introspection.token.claim
c282cd03-65dc-4157-8629-46da4e83eacf	true	userinfo.token.claim
c282cd03-65dc-4157-8629-46da4e83eacf	locale	user.attribute
c282cd03-65dc-4157-8629-46da4e83eacf	true	id.token.claim
c282cd03-65dc-4157-8629-46da4e83eacf	true	access.token.claim
c282cd03-65dc-4157-8629-46da4e83eacf	locale	claim.name
c282cd03-65dc-4157-8629-46da4e83eacf	String	jsonType.label
ad08e5fb-eb34-4644-8cf7-6f4ccaaadf4a	false	single
ad08e5fb-eb34-4644-8cf7-6f4ccaaadf4a	Basic	attribute.nameformat
ad08e5fb-eb34-4644-8cf7-6f4ccaaadf4a	Role	attribute.name
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	true	introspection.token.claim
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	true	userinfo.token.claim
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	locale	user.attribute
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	true	id.token.claim
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	true	access.token.claim
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	locale	claim.name
0e47e48c-d500-4403-9c6c-0f8ca11ebbf7	String	jsonType.label
2849d57f-59f3-4586-aa71-536312639fb9	true	introspection.token.claim
2849d57f-59f3-4586-aa71-536312639fb9	true	userinfo.token.claim
2849d57f-59f3-4586-aa71-536312639fb9	birthdate	user.attribute
2849d57f-59f3-4586-aa71-536312639fb9	true	id.token.claim
2849d57f-59f3-4586-aa71-536312639fb9	true	access.token.claim
2849d57f-59f3-4586-aa71-536312639fb9	birthdate	claim.name
2849d57f-59f3-4586-aa71-536312639fb9	String	jsonType.label
375573da-b642-4f75-beb8-2412e547ab5c	true	introspection.token.claim
375573da-b642-4f75-beb8-2412e547ab5c	true	userinfo.token.claim
375573da-b642-4f75-beb8-2412e547ab5c	website	user.attribute
375573da-b642-4f75-beb8-2412e547ab5c	true	id.token.claim
375573da-b642-4f75-beb8-2412e547ab5c	true	access.token.claim
375573da-b642-4f75-beb8-2412e547ab5c	website	claim.name
375573da-b642-4f75-beb8-2412e547ab5c	String	jsonType.label
58c6614c-0cff-4d83-af0f-425fdfd0ce29	true	introspection.token.claim
58c6614c-0cff-4d83-af0f-425fdfd0ce29	true	userinfo.token.claim
58c6614c-0cff-4d83-af0f-425fdfd0ce29	username	user.attribute
58c6614c-0cff-4d83-af0f-425fdfd0ce29	true	id.token.claim
58c6614c-0cff-4d83-af0f-425fdfd0ce29	true	access.token.claim
58c6614c-0cff-4d83-af0f-425fdfd0ce29	preferred_username	claim.name
58c6614c-0cff-4d83-af0f-425fdfd0ce29	String	jsonType.label
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	true	introspection.token.claim
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	true	userinfo.token.claim
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	picture	user.attribute
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	true	id.token.claim
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	true	access.token.claim
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	picture	claim.name
6eb18883-a9a6-4d66-bbbf-b0cf77fa8c16	String	jsonType.label
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	true	introspection.token.claim
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	true	userinfo.token.claim
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	updatedAt	user.attribute
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	true	id.token.claim
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	true	access.token.claim
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	updated_at	claim.name
6fa66c5f-3d54-4029-bf3b-f1684b27ea06	long	jsonType.label
850bbdc3-af6d-485e-ac19-d9a369478844	true	introspection.token.claim
850bbdc3-af6d-485e-ac19-d9a369478844	true	userinfo.token.claim
850bbdc3-af6d-485e-ac19-d9a369478844	gender	user.attribute
850bbdc3-af6d-485e-ac19-d9a369478844	true	id.token.claim
850bbdc3-af6d-485e-ac19-d9a369478844	true	access.token.claim
850bbdc3-af6d-485e-ac19-d9a369478844	gender	claim.name
850bbdc3-af6d-485e-ac19-d9a369478844	String	jsonType.label
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	true	introspection.token.claim
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	true	userinfo.token.claim
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	nickname	user.attribute
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	true	id.token.claim
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	true	access.token.claim
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	nickname	claim.name
946a8b40-9c6a-4a0f-ba8f-c0ee2450ded0	String	jsonType.label
9da6e71f-f7e4-44cd-a123-43f7aae03f38	true	introspection.token.claim
9da6e71f-f7e4-44cd-a123-43f7aae03f38	true	userinfo.token.claim
9da6e71f-f7e4-44cd-a123-43f7aae03f38	firstName	user.attribute
9da6e71f-f7e4-44cd-a123-43f7aae03f38	true	id.token.claim
9da6e71f-f7e4-44cd-a123-43f7aae03f38	true	access.token.claim
9da6e71f-f7e4-44cd-a123-43f7aae03f38	given_name	claim.name
9da6e71f-f7e4-44cd-a123-43f7aae03f38	String	jsonType.label
b5ce6901-6c53-4d2c-90cb-666fd08484e3	true	introspection.token.claim
b5ce6901-6c53-4d2c-90cb-666fd08484e3	true	userinfo.token.claim
b5ce6901-6c53-4d2c-90cb-666fd08484e3	true	id.token.claim
b5ce6901-6c53-4d2c-90cb-666fd08484e3	true	access.token.claim
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	true	introspection.token.claim
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	true	userinfo.token.claim
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	middleName	user.attribute
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	true	id.token.claim
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	true	access.token.claim
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	middle_name	claim.name
b9c94ba9-3da4-4122-b35e-d38d04aa44ba	String	jsonType.label
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	true	introspection.token.claim
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	true	userinfo.token.claim
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	profile	user.attribute
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	true	id.token.claim
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	true	access.token.claim
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	profile	claim.name
e4973b66-7bdf-4dcf-a4d7-cdac936641e4	String	jsonType.label
f05d23de-2a23-4201-8b09-7fa025685a0a	true	introspection.token.claim
f05d23de-2a23-4201-8b09-7fa025685a0a	true	userinfo.token.claim
f05d23de-2a23-4201-8b09-7fa025685a0a	lastName	user.attribute
f05d23de-2a23-4201-8b09-7fa025685a0a	true	id.token.claim
f05d23de-2a23-4201-8b09-7fa025685a0a	true	access.token.claim
f05d23de-2a23-4201-8b09-7fa025685a0a	family_name	claim.name
f05d23de-2a23-4201-8b09-7fa025685a0a	String	jsonType.label
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	true	introspection.token.claim
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	true	userinfo.token.claim
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	zoneinfo	user.attribute
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	true	id.token.claim
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	true	access.token.claim
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	zoneinfo	claim.name
ff9bfbe4-2983-4c1f-80e0-e3709ff4d004	String	jsonType.label
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	true	introspection.token.claim
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	true	userinfo.token.claim
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	email	user.attribute
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	true	id.token.claim
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	true	access.token.claim
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	email	claim.name
25b9ec0e-c410-4fb0-a328-b0afd6d0c150	String	jsonType.label
9f8c621a-c542-48be-8df5-afccaf9fe825	true	introspection.token.claim
9f8c621a-c542-48be-8df5-afccaf9fe825	true	userinfo.token.claim
9f8c621a-c542-48be-8df5-afccaf9fe825	emailVerified	user.attribute
9f8c621a-c542-48be-8df5-afccaf9fe825	true	id.token.claim
9f8c621a-c542-48be-8df5-afccaf9fe825	true	access.token.claim
9f8c621a-c542-48be-8df5-afccaf9fe825	email_verified	claim.name
9f8c621a-c542-48be-8df5-afccaf9fe825	boolean	jsonType.label
dd816960-4cde-4d2e-aae5-17867d204936	formatted	user.attribute.formatted
dd816960-4cde-4d2e-aae5-17867d204936	country	user.attribute.country
dd816960-4cde-4d2e-aae5-17867d204936	true	introspection.token.claim
dd816960-4cde-4d2e-aae5-17867d204936	postal_code	user.attribute.postal_code
dd816960-4cde-4d2e-aae5-17867d204936	true	userinfo.token.claim
dd816960-4cde-4d2e-aae5-17867d204936	street	user.attribute.street
dd816960-4cde-4d2e-aae5-17867d204936	true	id.token.claim
dd816960-4cde-4d2e-aae5-17867d204936	region	user.attribute.region
dd816960-4cde-4d2e-aae5-17867d204936	true	access.token.claim
dd816960-4cde-4d2e-aae5-17867d204936	locality	user.attribute.locality
06d08456-6170-4dec-8860-ebf6e29af848	true	introspection.token.claim
06d08456-6170-4dec-8860-ebf6e29af848	true	userinfo.token.claim
06d08456-6170-4dec-8860-ebf6e29af848	phoneNumber	user.attribute
06d08456-6170-4dec-8860-ebf6e29af848	true	id.token.claim
06d08456-6170-4dec-8860-ebf6e29af848	true	access.token.claim
06d08456-6170-4dec-8860-ebf6e29af848	phone_number	claim.name
06d08456-6170-4dec-8860-ebf6e29af848	String	jsonType.label
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	true	introspection.token.claim
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	true	userinfo.token.claim
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	phoneNumberVerified	user.attribute
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	true	id.token.claim
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	true	access.token.claim
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	phone_number_verified	claim.name
3633bc5d-e3fb-40bd-8f1b-da3d92a9b818	boolean	jsonType.label
574d0867-0126-4ee7-9ca9-cca6f6000bba	true	introspection.token.claim
574d0867-0126-4ee7-9ca9-cca6f6000bba	true	multivalued
574d0867-0126-4ee7-9ca9-cca6f6000bba	foo	user.attribute
574d0867-0126-4ee7-9ca9-cca6f6000bba	true	access.token.claim
574d0867-0126-4ee7-9ca9-cca6f6000bba	realm_access.roles	claim.name
574d0867-0126-4ee7-9ca9-cca6f6000bba	String	jsonType.label
a777fd5b-ed53-478c-9a41-f77f5e3e746a	true	introspection.token.claim
a777fd5b-ed53-478c-9a41-f77f5e3e746a	true	access.token.claim
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	true	introspection.token.claim
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	true	multivalued
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	foo	user.attribute
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	true	access.token.claim
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	resource_access.${client_id}.roles	claim.name
af76a4b9-8d44-4bb1-84a4-ab80663c3dc2	String	jsonType.label
f8730f9d-a5e1-4377-a5f5-c9c1d6c7ad44	true	introspection.token.claim
f8730f9d-a5e1-4377-a5f5-c9c1d6c7ad44	true	access.token.claim
408b6f06-65c2-44ad-882f-4cdc221d3f9a	true	introspection.token.claim
408b6f06-65c2-44ad-882f-4cdc221d3f9a	true	multivalued
408b6f06-65c2-44ad-882f-4cdc221d3f9a	foo	user.attribute
408b6f06-65c2-44ad-882f-4cdc221d3f9a	true	id.token.claim
408b6f06-65c2-44ad-882f-4cdc221d3f9a	true	access.token.claim
408b6f06-65c2-44ad-882f-4cdc221d3f9a	groups	claim.name
408b6f06-65c2-44ad-882f-4cdc221d3f9a	String	jsonType.label
95be68e1-6e74-4cb3-96a3-d26a6c58496e	true	introspection.token.claim
95be68e1-6e74-4cb3-96a3-d26a6c58496e	true	userinfo.token.claim
95be68e1-6e74-4cb3-96a3-d26a6c58496e	username	user.attribute
95be68e1-6e74-4cb3-96a3-d26a6c58496e	true	id.token.claim
95be68e1-6e74-4cb3-96a3-d26a6c58496e	true	access.token.claim
95be68e1-6e74-4cb3-96a3-d26a6c58496e	upn	claim.name
95be68e1-6e74-4cb3-96a3-d26a6c58496e	String	jsonType.label
dd3e2ca2-9618-4dbd-ab35-e05812607dae	true	introspection.token.claim
dd3e2ca2-9618-4dbd-ab35-e05812607dae	true	id.token.claim
dd3e2ca2-9618-4dbd-ab35-e05812607dae	true	access.token.claim
352699af-d57a-411f-9463-fa02538cd0ec	AUTH_TIME	user.session.note
352699af-d57a-411f-9463-fa02538cd0ec	true	introspection.token.claim
352699af-d57a-411f-9463-fa02538cd0ec	true	id.token.claim
352699af-d57a-411f-9463-fa02538cd0ec	true	access.token.claim
352699af-d57a-411f-9463-fa02538cd0ec	auth_time	claim.name
352699af-d57a-411f-9463-fa02538cd0ec	long	jsonType.label
bdf1d828-bbeb-442e-b1fc-950577188833	true	introspection.token.claim
bdf1d828-bbeb-442e-b1fc-950577188833	true	access.token.claim
ad6c1707-df22-4d3b-af45-e0d26575f84b	true	introspection.token.claim
ad6c1707-df22-4d3b-af45-e0d26575f84b	true	multivalued
ad6c1707-df22-4d3b-af45-e0d26575f84b	true	id.token.claim
ad6c1707-df22-4d3b-af45-e0d26575f84b	true	access.token.claim
ad6c1707-df22-4d3b-af45-e0d26575f84b	organization	claim.name
ad6c1707-df22-4d3b-af45-e0d26575f84b	String	jsonType.label
9102de19-d660-49be-8d33-5cd442989698	false	single
9102de19-d660-49be-8d33-5cd442989698	Basic	attribute.nameformat
9102de19-d660-49be-8d33-5cd442989698	Role	attribute.name
1c948a22-9493-42c8-a623-e186c4cb2865	true	introspection.token.claim
1c948a22-9493-42c8-a623-e186c4cb2865	true	userinfo.token.claim
1c948a22-9493-42c8-a623-e186c4cb2865	middleName	user.attribute
1c948a22-9493-42c8-a623-e186c4cb2865	true	id.token.claim
1c948a22-9493-42c8-a623-e186c4cb2865	true	access.token.claim
1c948a22-9493-42c8-a623-e186c4cb2865	middle_name	claim.name
1c948a22-9493-42c8-a623-e186c4cb2865	String	jsonType.label
2f5f1856-5a7e-41c4-8428-882c3f7219f2	true	introspection.token.claim
2f5f1856-5a7e-41c4-8428-882c3f7219f2	true	userinfo.token.claim
2f5f1856-5a7e-41c4-8428-882c3f7219f2	birthdate	user.attribute
2f5f1856-5a7e-41c4-8428-882c3f7219f2	true	id.token.claim
2f5f1856-5a7e-41c4-8428-882c3f7219f2	true	access.token.claim
2f5f1856-5a7e-41c4-8428-882c3f7219f2	birthdate	claim.name
2f5f1856-5a7e-41c4-8428-882c3f7219f2	String	jsonType.label
56278ce5-a988-4409-8982-f528f59dd9dd	true	introspection.token.claim
56278ce5-a988-4409-8982-f528f59dd9dd	true	userinfo.token.claim
56278ce5-a988-4409-8982-f528f59dd9dd	firstName	user.attribute
56278ce5-a988-4409-8982-f528f59dd9dd	true	id.token.claim
56278ce5-a988-4409-8982-f528f59dd9dd	true	access.token.claim
56278ce5-a988-4409-8982-f528f59dd9dd	given_name	claim.name
56278ce5-a988-4409-8982-f528f59dd9dd	String	jsonType.label
7fa33938-1886-4148-99c2-a672a8adba58	true	introspection.token.claim
7fa33938-1886-4148-99c2-a672a8adba58	true	userinfo.token.claim
7fa33938-1886-4148-99c2-a672a8adba58	locale	user.attribute
7fa33938-1886-4148-99c2-a672a8adba58	true	id.token.claim
7fa33938-1886-4148-99c2-a672a8adba58	true	access.token.claim
7fa33938-1886-4148-99c2-a672a8adba58	locale	claim.name
7fa33938-1886-4148-99c2-a672a8adba58	String	jsonType.label
89763df2-fc6f-4248-9d64-307f3fb237b8	true	introspection.token.claim
89763df2-fc6f-4248-9d64-307f3fb237b8	true	userinfo.token.claim
89763df2-fc6f-4248-9d64-307f3fb237b8	updatedAt	user.attribute
89763df2-fc6f-4248-9d64-307f3fb237b8	true	id.token.claim
89763df2-fc6f-4248-9d64-307f3fb237b8	true	access.token.claim
89763df2-fc6f-4248-9d64-307f3fb237b8	updated_at	claim.name
89763df2-fc6f-4248-9d64-307f3fb237b8	long	jsonType.label
92335ca8-f5ab-4531-b064-413b208063b5	true	introspection.token.claim
92335ca8-f5ab-4531-b064-413b208063b5	true	userinfo.token.claim
92335ca8-f5ab-4531-b064-413b208063b5	username	user.attribute
92335ca8-f5ab-4531-b064-413b208063b5	true	id.token.claim
92335ca8-f5ab-4531-b064-413b208063b5	true	access.token.claim
92335ca8-f5ab-4531-b064-413b208063b5	preferred_username	claim.name
92335ca8-f5ab-4531-b064-413b208063b5	String	jsonType.label
afc68964-2329-4957-abcb-8bc87349c35d	true	introspection.token.claim
afc68964-2329-4957-abcb-8bc87349c35d	true	userinfo.token.claim
afc68964-2329-4957-abcb-8bc87349c35d	picture	user.attribute
afc68964-2329-4957-abcb-8bc87349c35d	true	id.token.claim
afc68964-2329-4957-abcb-8bc87349c35d	true	access.token.claim
afc68964-2329-4957-abcb-8bc87349c35d	picture	claim.name
afc68964-2329-4957-abcb-8bc87349c35d	String	jsonType.label
b2179262-b662-451d-81c1-4d3f492a5e4b	true	introspection.token.claim
b2179262-b662-451d-81c1-4d3f492a5e4b	true	userinfo.token.claim
b2179262-b662-451d-81c1-4d3f492a5e4b	lastName	user.attribute
b2179262-b662-451d-81c1-4d3f492a5e4b	true	id.token.claim
b2179262-b662-451d-81c1-4d3f492a5e4b	true	access.token.claim
b2179262-b662-451d-81c1-4d3f492a5e4b	family_name	claim.name
b2179262-b662-451d-81c1-4d3f492a5e4b	String	jsonType.label
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	true	introspection.token.claim
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	true	userinfo.token.claim
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	nickname	user.attribute
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	true	id.token.claim
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	true	access.token.claim
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	nickname	claim.name
c4cf4eaf-5804-49ac-ac44-c18eb749e52b	String	jsonType.label
cf34e986-9099-42dd-b431-42d99fb5b223	true	introspection.token.claim
cf34e986-9099-42dd-b431-42d99fb5b223	true	userinfo.token.claim
cf34e986-9099-42dd-b431-42d99fb5b223	gender	user.attribute
cf34e986-9099-42dd-b431-42d99fb5b223	true	id.token.claim
cf34e986-9099-42dd-b431-42d99fb5b223	true	access.token.claim
cf34e986-9099-42dd-b431-42d99fb5b223	gender	claim.name
cf34e986-9099-42dd-b431-42d99fb5b223	String	jsonType.label
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	true	introspection.token.claim
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	true	userinfo.token.claim
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	website	user.attribute
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	true	id.token.claim
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	true	access.token.claim
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	website	claim.name
eb84e958-c946-4e98-98a0-e0a0e3cbd6b1	String	jsonType.label
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	true	introspection.token.claim
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	true	userinfo.token.claim
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	zoneinfo	user.attribute
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	true	id.token.claim
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	true	access.token.claim
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	zoneinfo	claim.name
ee966b9e-5ea7-4c8b-b925-9879a414d2f2	String	jsonType.label
f92de98f-e76b-4631-ab30-65209362a85f	true	introspection.token.claim
f92de98f-e76b-4631-ab30-65209362a85f	true	userinfo.token.claim
f92de98f-e76b-4631-ab30-65209362a85f	true	id.token.claim
f92de98f-e76b-4631-ab30-65209362a85f	true	access.token.claim
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	true	introspection.token.claim
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	true	userinfo.token.claim
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	profile	user.attribute
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	true	id.token.claim
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	true	access.token.claim
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	profile	claim.name
fa27caa7-cf05-4b09-8c8f-7b6ec3aea64a	String	jsonType.label
96628b24-1cfd-4dff-ad00-894b4ef7753f	true	introspection.token.claim
96628b24-1cfd-4dff-ad00-894b4ef7753f	true	userinfo.token.claim
96628b24-1cfd-4dff-ad00-894b4ef7753f	emailVerified	user.attribute
96628b24-1cfd-4dff-ad00-894b4ef7753f	true	id.token.claim
96628b24-1cfd-4dff-ad00-894b4ef7753f	true	access.token.claim
96628b24-1cfd-4dff-ad00-894b4ef7753f	email_verified	claim.name
96628b24-1cfd-4dff-ad00-894b4ef7753f	boolean	jsonType.label
c2945119-919c-4410-a249-93c1f6a66dee	true	introspection.token.claim
c2945119-919c-4410-a249-93c1f6a66dee	true	userinfo.token.claim
c2945119-919c-4410-a249-93c1f6a66dee	email	user.attribute
c2945119-919c-4410-a249-93c1f6a66dee	true	id.token.claim
c2945119-919c-4410-a249-93c1f6a66dee	true	access.token.claim
c2945119-919c-4410-a249-93c1f6a66dee	email	claim.name
c2945119-919c-4410-a249-93c1f6a66dee	String	jsonType.label
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	formatted	user.attribute.formatted
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	country	user.attribute.country
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	true	introspection.token.claim
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	postal_code	user.attribute.postal_code
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	true	userinfo.token.claim
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	street	user.attribute.street
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	true	id.token.claim
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	region	user.attribute.region
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	true	access.token.claim
8ff7bf75-a6cd-4b2b-a04a-ca0798d36a9c	locality	user.attribute.locality
3efcc167-1f99-4388-894a-c9ce8212614f	true	introspection.token.claim
3efcc167-1f99-4388-894a-c9ce8212614f	true	userinfo.token.claim
3efcc167-1f99-4388-894a-c9ce8212614f	phoneNumber	user.attribute
3efcc167-1f99-4388-894a-c9ce8212614f	true	id.token.claim
3efcc167-1f99-4388-894a-c9ce8212614f	true	access.token.claim
3efcc167-1f99-4388-894a-c9ce8212614f	phone_number	claim.name
3efcc167-1f99-4388-894a-c9ce8212614f	String	jsonType.label
866eddea-2159-4924-8ef2-627319d2493c	true	introspection.token.claim
866eddea-2159-4924-8ef2-627319d2493c	true	userinfo.token.claim
866eddea-2159-4924-8ef2-627319d2493c	phoneNumberVerified	user.attribute
866eddea-2159-4924-8ef2-627319d2493c	true	id.token.claim
866eddea-2159-4924-8ef2-627319d2493c	true	access.token.claim
866eddea-2159-4924-8ef2-627319d2493c	phone_number_verified	claim.name
866eddea-2159-4924-8ef2-627319d2493c	boolean	jsonType.label
208b80da-e92d-40ed-9925-f64d477a1222	true	introspection.token.claim
208b80da-e92d-40ed-9925-f64d477a1222	true	multivalued
208b80da-e92d-40ed-9925-f64d477a1222	foo	user.attribute
208b80da-e92d-40ed-9925-f64d477a1222	true	access.token.claim
208b80da-e92d-40ed-9925-f64d477a1222	resource_access.${client_id}.roles	claim.name
208b80da-e92d-40ed-9925-f64d477a1222	String	jsonType.label
742962bf-7835-47d3-99ff-25bc19e17e96	true	introspection.token.claim
742962bf-7835-47d3-99ff-25bc19e17e96	true	multivalued
742962bf-7835-47d3-99ff-25bc19e17e96	foo	user.attribute
742962bf-7835-47d3-99ff-25bc19e17e96	true	access.token.claim
742962bf-7835-47d3-99ff-25bc19e17e96	realm_access.roles	claim.name
742962bf-7835-47d3-99ff-25bc19e17e96	String	jsonType.label
8ca5ba57-6dd1-4590-9199-54f5325dd9ef	true	introspection.token.claim
8ca5ba57-6dd1-4590-9199-54f5325dd9ef	true	access.token.claim
88029615-c8d1-4157-a82b-1828a80a112b	true	introspection.token.claim
88029615-c8d1-4157-a82b-1828a80a112b	true	access.token.claim
151e6424-f07a-46ad-8bc3-848248529871	true	introspection.token.claim
151e6424-f07a-46ad-8bc3-848248529871	true	userinfo.token.claim
151e6424-f07a-46ad-8bc3-848248529871	username	user.attribute
151e6424-f07a-46ad-8bc3-848248529871	true	id.token.claim
151e6424-f07a-46ad-8bc3-848248529871	true	access.token.claim
151e6424-f07a-46ad-8bc3-848248529871	upn	claim.name
151e6424-f07a-46ad-8bc3-848248529871	String	jsonType.label
fd6b8cdd-205c-421d-bfb0-b837734b3e53	true	introspection.token.claim
fd6b8cdd-205c-421d-bfb0-b837734b3e53	true	multivalued
fd6b8cdd-205c-421d-bfb0-b837734b3e53	foo	user.attribute
fd6b8cdd-205c-421d-bfb0-b837734b3e53	true	id.token.claim
fd6b8cdd-205c-421d-bfb0-b837734b3e53	true	access.token.claim
fd6b8cdd-205c-421d-bfb0-b837734b3e53	groups	claim.name
fd6b8cdd-205c-421d-bfb0-b837734b3e53	String	jsonType.label
80e767ca-cd20-4277-92c2-849f1230f591	true	introspection.token.claim
80e767ca-cd20-4277-92c2-849f1230f591	true	id.token.claim
80e767ca-cd20-4277-92c2-849f1230f591	true	access.token.claim
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	AUTH_TIME	user.session.note
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	true	introspection.token.claim
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	true	id.token.claim
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	true	access.token.claim
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	auth_time	claim.name
63d9bdbc-8c32-455d-b83f-1fd5977f5a35	long	jsonType.label
9ac31df8-9719-4c97-9cfa-9af8ae20c5b8	true	introspection.token.claim
9ac31df8-9719-4c97-9cfa-9af8ae20c5b8	true	access.token.claim
847b440e-f527-46af-a1f4-96d422fd92e5	true	introspection.token.claim
847b440e-f527-46af-a1f4-96d422fd92e5	true	multivalued
847b440e-f527-46af-a1f4-96d422fd92e5	true	id.token.claim
847b440e-f527-46af-a1f4-96d422fd92e5	true	access.token.claim
847b440e-f527-46af-a1f4-96d422fd92e5	organization	claim.name
847b440e-f527-46af-a1f4-96d422fd92e5	String	jsonType.label
5425d134-c2f9-4c07-b2e0-38f80f12eb12	true	introspection.token.claim
5425d134-c2f9-4c07-b2e0-38f80f12eb12	true	userinfo.token.claim
5425d134-c2f9-4c07-b2e0-38f80f12eb12	locale	user.attribute
5425d134-c2f9-4c07-b2e0-38f80f12eb12	true	id.token.claim
5425d134-c2f9-4c07-b2e0-38f80f12eb12	true	access.token.claim
5425d134-c2f9-4c07-b2e0-38f80f12eb12	locale	claim.name
5425d134-c2f9-4c07-b2e0-38f80f12eb12	String	jsonType.label
4cf10725-2778-4b21-89a0-28a2ddff565c	clientAddress	user.session.note
4cf10725-2778-4b21-89a0-28a2ddff565c	true	introspection.token.claim
4cf10725-2778-4b21-89a0-28a2ddff565c	true	id.token.claim
4cf10725-2778-4b21-89a0-28a2ddff565c	true	access.token.claim
4cf10725-2778-4b21-89a0-28a2ddff565c	clientAddress	claim.name
4cf10725-2778-4b21-89a0-28a2ddff565c	String	jsonType.label
dc016302-f0b1-4639-9aa1-7574fdcaefd9	clientHost	user.session.note
dc016302-f0b1-4639-9aa1-7574fdcaefd9	true	introspection.token.claim
dc016302-f0b1-4639-9aa1-7574fdcaefd9	true	id.token.claim
dc016302-f0b1-4639-9aa1-7574fdcaefd9	true	access.token.claim
dc016302-f0b1-4639-9aa1-7574fdcaefd9	clientHost	claim.name
dc016302-f0b1-4639-9aa1-7574fdcaefd9	String	jsonType.label
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	client_id	user.session.note
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	true	introspection.token.claim
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	true	id.token.claim
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	true	access.token.claim
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	client_id	claim.name
fe5dc7fe-dae7-48dc-a9e4-66ed5cc499fc	String	jsonType.label
0799d59d-8cf7-418e-ad5d-97ffe8da491b	client_id	user.session.note
0799d59d-8cf7-418e-ad5d-97ffe8da491b	true	introspection.token.claim
0799d59d-8cf7-418e-ad5d-97ffe8da491b	true	id.token.claim
0799d59d-8cf7-418e-ad5d-97ffe8da491b	true	access.token.claim
0799d59d-8cf7-418e-ad5d-97ffe8da491b	client_id	claim.name
0799d59d-8cf7-418e-ad5d-97ffe8da491b	String	jsonType.label
745ad4fd-ef75-4af6-9369-f8317149965b	clientAddress	user.session.note
745ad4fd-ef75-4af6-9369-f8317149965b	true	introspection.token.claim
745ad4fd-ef75-4af6-9369-f8317149965b	true	id.token.claim
745ad4fd-ef75-4af6-9369-f8317149965b	true	access.token.claim
745ad4fd-ef75-4af6-9369-f8317149965b	clientAddress	claim.name
745ad4fd-ef75-4af6-9369-f8317149965b	String	jsonType.label
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	clientHost	user.session.note
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	true	introspection.token.claim
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	true	id.token.claim
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	true	access.token.claim
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	clientHost	claim.name
7efd8b06-c7fc-49c7-8b63-9a284b5c7154	String	jsonType.label
1c70e903-5bd8-4517-ba32-9c5d9143c31b	clientHost	user.session.note
1c70e903-5bd8-4517-ba32-9c5d9143c31b	true	introspection.token.claim
1c70e903-5bd8-4517-ba32-9c5d9143c31b	true	id.token.claim
1c70e903-5bd8-4517-ba32-9c5d9143c31b	true	access.token.claim
1c70e903-5bd8-4517-ba32-9c5d9143c31b	clientHost	claim.name
1c70e903-5bd8-4517-ba32-9c5d9143c31b	String	jsonType.label
21f90fa8-f8ed-46c3-9c81-20770cf3f347	client_id	user.session.note
21f90fa8-f8ed-46c3-9c81-20770cf3f347	true	introspection.token.claim
21f90fa8-f8ed-46c3-9c81-20770cf3f347	true	id.token.claim
21f90fa8-f8ed-46c3-9c81-20770cf3f347	true	access.token.claim
21f90fa8-f8ed-46c3-9c81-20770cf3f347	client_id	claim.name
21f90fa8-f8ed-46c3-9c81-20770cf3f347	String	jsonType.label
5359c5d2-aa87-4d63-939f-2b91cde7934c	clientAddress	user.session.note
5359c5d2-aa87-4d63-939f-2b91cde7934c	true	introspection.token.claim
5359c5d2-aa87-4d63-939f-2b91cde7934c	true	id.token.claim
5359c5d2-aa87-4d63-939f-2b91cde7934c	true	access.token.claim
5359c5d2-aa87-4d63-939f-2b91cde7934c	clientAddress	claim.name
5359c5d2-aa87-4d63-939f-2b91cde7934c	String	jsonType.label
\.


--
-- Data for Name: realm; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm (id, access_code_lifespan, user_action_lifespan, access_token_lifespan, account_theme, admin_theme, email_theme, enabled, events_enabled, events_expiration, login_theme, name, not_before, password_policy, registration_allowed, remember_me, reset_password_allowed, social, ssl_required, sso_idle_timeout, sso_max_lifespan, update_profile_on_soc_login, verify_email, master_admin_client, login_lifespan, internationalization_enabled, default_locale, reg_email_as_username, admin_events_enabled, admin_events_details_enabled, edit_username_allowed, otp_policy_counter, otp_policy_window, otp_policy_period, otp_policy_digits, otp_policy_alg, otp_policy_type, browser_flow, registration_flow, direct_grant_flow, reset_credentials_flow, client_auth_flow, offline_session_idle_timeout, revoke_refresh_token, access_token_life_implicit, login_with_email_allowed, duplicate_emails_allowed, docker_auth_flow, refresh_token_max_reuse, allow_user_managed_access, sso_max_lifespan_remember_me, sso_idle_timeout_remember_me, default_role) FROM stdin;
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	60	300	60	\N	\N	\N	t	f	0	\N	master	0	\N	f	f	f	f	NONE	1800	36000	f	f	2c5ef2f2-2744-45a4-84d4-3f415fdffb66	1800	f	\N	f	f	f	f	0	1	30	6	HmacSHA1	totp	45122d0f-be8b-416e-b5fe-be00be5a3951	c968714d-ace1-4f1c-9572-fd0ca8c72015	eeedf0bc-7aac-4740-9362-e833475f0e80	331df917-92c1-41ca-8c78-bc24ada19f1e	39fa8bbf-c894-42e3-ae45-51500a626b0f	2592000	f	900	t	f	60587040-2393-409c-85db-12680c541b35	0	f	0	0	edd48af0-4b23-4321-b326-ed53d5a87848
47b2165f-b44e-42c2-a3c2-55675da0581f	60	300	300	\N	\N	\N	t	t	86400	\N	kuwa	0	\N	t	t	t	f	NONE	1800	36000	f	f	7870c868-f25c-475d-bb21-83e53483451e	1800	f	\N	f	t	t	f	0	1	30	6	HmacSHA1	totp	98e9c75c-acf0-441b-9a4b-dcdeca372327	b1e52df2-8903-4dfd-995f-69e83ebd170b	a5d68e5a-4ca4-4f38-a92a-85e6074d8f5a	2c922e3b-ec24-4554-bf20-b93860e191ec	ed4ff2d1-f8c8-4c20-b6ba-2ad719add059	2592000	f	900	t	f	76e45270-092d-4968-b059-988883f881bd	0	f	0	0	fab9ca51-709d-4d90-8473-ce8f2ba4a979
\.


--
-- Data for Name: realm_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_attribute (name, realm_id, value) FROM stdin;
bruteForceProtected	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
permanentLockout	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
maxTemporaryLockouts	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
bruteForceStrategy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	MULTIPLE
maxFailureWaitSeconds	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	900
minimumQuickLoginWaitSeconds	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	60
waitIncrementSeconds	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	60
quickLoginCheckMilliSeconds	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	1000
maxDeltaTimeSeconds	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	43200
failureFactor	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	30
realmReusableOtpCode	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
firstBrokerLoginFlowId	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	3dba8935-8e54-47be-996c-e42a48d414c6
displayName	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	Keycloak
displayNameHtml	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	<div class="kc-logo-text"><span>Keycloak</span></div>
defaultSignatureAlgorithm	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	RS256
offlineSessionMaxLifespanEnabled	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
offlineSessionMaxLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	5184000
frontendUrl	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	
acr.loa.map	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	{}
cibaBackchannelTokenDeliveryMode	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	poll
cibaExpiresIn	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	120
cibaAuthRequestedUserHint	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	login_hint
parRequestUriLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	60
cibaInterval	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	5
organizationsEnabled	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
actionTokenGeneratedByAdminLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	43200
actionTokenGeneratedByUserLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	300
oauth2DeviceCodeLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	600
oauth2DevicePollingInterval	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	5
clientSessionIdleTimeout	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
clientSessionMaxLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
clientOfflineSessionIdleTimeout	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
clientOfflineSessionMaxLifespan	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
webAuthnPolicyRpEntityName	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	keycloak
webAuthnPolicySignatureAlgorithms	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	ES256,RS256
webAuthnPolicyRpId	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	
webAuthnPolicyAttestationConveyancePreference	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyAuthenticatorAttachment	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyRequireResidentKey	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyUserVerificationRequirement	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyCreateTimeout	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
webAuthnPolicyAvoidSameAuthenticatorRegister	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
webAuthnPolicyRpEntityNamePasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	keycloak
webAuthnPolicySignatureAlgorithmsPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	ES256,RS256
webAuthnPolicyRpIdPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	
webAuthnPolicyAttestationConveyancePreferencePasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyAuthenticatorAttachmentPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyRequireResidentKeyPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyUserVerificationRequirementPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	not specified
webAuthnPolicyCreateTimeoutPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	0
webAuthnPolicyAvoidSameAuthenticatorRegisterPasswordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	false
client-policies.profiles	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	{"profiles":[]}
client-policies.policies	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	{"policies":[]}
_browser_header.contentSecurityPolicyReportOnly	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	
_browser_header.xContentTypeOptions	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	nosniff
_browser_header.referrerPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	no-referrer
_browser_header.xRobotsTag	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	none
_browser_header.xFrameOptions	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	SAMEORIGIN
_browser_header.contentSecurityPolicy	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	1; mode=block
_browser_header.strictTransportSecurity	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	max-age=31536000; includeSubDomains
bruteForceProtected	47b2165f-b44e-42c2-a3c2-55675da0581f	false
permanentLockout	47b2165f-b44e-42c2-a3c2-55675da0581f	false
maxTemporaryLockouts	47b2165f-b44e-42c2-a3c2-55675da0581f	0
bruteForceStrategy	47b2165f-b44e-42c2-a3c2-55675da0581f	MULTIPLE
maxFailureWaitSeconds	47b2165f-b44e-42c2-a3c2-55675da0581f	900
minimumQuickLoginWaitSeconds	47b2165f-b44e-42c2-a3c2-55675da0581f	60
waitIncrementSeconds	47b2165f-b44e-42c2-a3c2-55675da0581f	60
quickLoginCheckMilliSeconds	47b2165f-b44e-42c2-a3c2-55675da0581f	1000
maxDeltaTimeSeconds	47b2165f-b44e-42c2-a3c2-55675da0581f	43200
failureFactor	47b2165f-b44e-42c2-a3c2-55675da0581f	30
realmReusableOtpCode	47b2165f-b44e-42c2-a3c2-55675da0581f	false
defaultSignatureAlgorithm	47b2165f-b44e-42c2-a3c2-55675da0581f	RS256
offlineSessionMaxLifespanEnabled	47b2165f-b44e-42c2-a3c2-55675da0581f	false
offlineSessionMaxLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	5184000
actionTokenGeneratedByUserLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	300
oauth2DeviceCodeLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	600
oauth2DevicePollingInterval	47b2165f-b44e-42c2-a3c2-55675da0581f	5
webAuthnPolicyRpEntityName	47b2165f-b44e-42c2-a3c2-55675da0581f	keycloak
webAuthnPolicySignatureAlgorithms	47b2165f-b44e-42c2-a3c2-55675da0581f	ES256,RS256
webAuthnPolicyRpId	47b2165f-b44e-42c2-a3c2-55675da0581f	
webAuthnPolicyAttestationConveyancePreference	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyAuthenticatorAttachment	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyRequireResidentKey	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyUserVerificationRequirement	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyCreateTimeout	47b2165f-b44e-42c2-a3c2-55675da0581f	0
webAuthnPolicyAvoidSameAuthenticatorRegister	47b2165f-b44e-42c2-a3c2-55675da0581f	false
webAuthnPolicyRpEntityNamePasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	keycloak
webAuthnPolicySignatureAlgorithmsPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	ES256,RS256
webAuthnPolicyRpIdPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	
webAuthnPolicyAttestationConveyancePreferencePasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyAuthenticatorAttachmentPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyRequireResidentKeyPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyUserVerificationRequirementPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	not specified
webAuthnPolicyCreateTimeoutPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	0
webAuthnPolicyAvoidSameAuthenticatorRegisterPasswordless	47b2165f-b44e-42c2-a3c2-55675da0581f	false
cibaBackchannelTokenDeliveryMode	47b2165f-b44e-42c2-a3c2-55675da0581f	poll
cibaExpiresIn	47b2165f-b44e-42c2-a3c2-55675da0581f	120
cibaInterval	47b2165f-b44e-42c2-a3c2-55675da0581f	5
cibaAuthRequestedUserHint	47b2165f-b44e-42c2-a3c2-55675da0581f	login_hint
parRequestUriLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	60
firstBrokerLoginFlowId	47b2165f-b44e-42c2-a3c2-55675da0581f	30bdbd08-5994-484d-8f35-e3bf0639feef
acr.loa.map	47b2165f-b44e-42c2-a3c2-55675da0581f	{}
displayName	47b2165f-b44e-42c2-a3c2-55675da0581f	
displayNameHtml	47b2165f-b44e-42c2-a3c2-55675da0581f	
organizationsEnabled	47b2165f-b44e-42c2-a3c2-55675da0581f	false
clientSessionIdleTimeout	47b2165f-b44e-42c2-a3c2-55675da0581f	0
clientSessionMaxLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	0
clientOfflineSessionIdleTimeout	47b2165f-b44e-42c2-a3c2-55675da0581f	0
clientOfflineSessionMaxLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	0
client-policies.profiles	47b2165f-b44e-42c2-a3c2-55675da0581f	{"profiles":[]}
client-policies.policies	47b2165f-b44e-42c2-a3c2-55675da0581f	{"policies":[]}
frontendUrl	47b2165f-b44e-42c2-a3c2-55675da0581f	http://host.docker.internal:8080
shortVerificationUri	47b2165f-b44e-42c2-a3c2-55675da0581f	
actionTokenGeneratedByUserLifespan.verify-email	47b2165f-b44e-42c2-a3c2-55675da0581f	
actionTokenGeneratedByUserLifespan.idp-verify-account-via-email	47b2165f-b44e-42c2-a3c2-55675da0581f	
actionTokenGeneratedByUserLifespan.reset-credentials	47b2165f-b44e-42c2-a3c2-55675da0581f	
actionTokenGeneratedByUserLifespan.execute-actions	47b2165f-b44e-42c2-a3c2-55675da0581f	
actionTokenGeneratedByAdminLifespan	47b2165f-b44e-42c2-a3c2-55675da0581f	1500
adminEventsExpiration	47b2165f-b44e-42c2-a3c2-55675da0581f	86400
_browser_header.contentSecurityPolicyReportOnly	47b2165f-b44e-42c2-a3c2-55675da0581f	
_browser_header.xContentTypeOptions	47b2165f-b44e-42c2-a3c2-55675da0581f	nosniff
_browser_header.referrerPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	no-referrer
_browser_header.xRobotsTag	47b2165f-b44e-42c2-a3c2-55675da0581f	none
_browser_header.xFrameOptions	47b2165f-b44e-42c2-a3c2-55675da0581f	SAMEORIGIN
_browser_header.contentSecurityPolicy	47b2165f-b44e-42c2-a3c2-55675da0581f	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	47b2165f-b44e-42c2-a3c2-55675da0581f	1; mode=block
_browser_header.strictTransportSecurity	47b2165f-b44e-42c2-a3c2-55675da0581f	max-age=31536000; includeSubDomains
\.


--
-- Data for Name: realm_default_groups; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_default_groups (realm_id, group_id) FROM stdin;
\.


--
-- Data for Name: realm_enabled_event_types; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_enabled_event_types (realm_id, value) FROM stdin;
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_CONSENT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_RESET_PASSWORD
47b2165f-b44e-42c2-a3c2-55675da0581f	GRANT_CONSENT
47b2165f-b44e-42c2-a3c2-55675da0581f	VERIFY_PROFILE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_TOTP
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_TOTP
47b2165f-b44e-42c2-a3c2-55675da0581f	REVOKE_GRANT
47b2165f-b44e-42c2-a3c2-55675da0581f	LOGIN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_LOGIN
47b2165f-b44e-42c2-a3c2-55675da0581f	RESET_PASSWORD_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_CREDENTIAL
47b2165f-b44e-42c2-a3c2-55675da0581f	IMPERSONATE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CODE_TO_TOKEN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CUSTOM_REQUIRED_ACTION
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_CODE_TO_TOKEN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	RESTART_AUTHENTICATION
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_PROFILE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	IMPERSONATE
47b2165f-b44e-42c2-a3c2-55675da0581f	LOGIN
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_PASSWORD_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_VERIFY_USER_CODE
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_INITIATED_ACCOUNT_LINKING
47b2165f-b44e-42c2-a3c2-55675da0581f	USER_DISABLED_BY_PERMANENT_LOCKOUT
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_EXTENSION_GRANT
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_CREDENTIAL_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	TOKEN_EXCHANGE
47b2165f-b44e-42c2-a3c2-55675da0581f	REGISTER
47b2165f-b44e-42c2-a3c2-55675da0581f	LOGOUT
47b2165f-b44e-42c2-a3c2-55675da0581f	AUTHREQID_TO_TOKEN
47b2165f-b44e-42c2-a3c2-55675da0581f	DELETE_ACCOUNT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_REGISTER
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_LINK_ACCOUNT
47b2165f-b44e-42c2-a3c2-55675da0581f	USER_DISABLED_BY_TEMPORARY_LOCKOUT
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_PASSWORD
47b2165f-b44e-42c2-a3c2-55675da0581f	DELETE_ACCOUNT
47b2165f-b44e-42c2-a3c2-55675da0581f	FEDERATED_IDENTITY_LINK_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_DELETE
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_FIRST_LOGIN
47b2165f-b44e-42c2-a3c2-55675da0581f	VERIFY_EMAIL
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_DELETE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_LOGIN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	RESTART_AUTHENTICATION_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_FEDERATED_IDENTITY_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	EXECUTE_ACTIONS
47b2165f-b44e-42c2-a3c2-55675da0581f	TOKEN_EXCHANGE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	PERMISSION_TOKEN
47b2165f-b44e-42c2-a3c2-55675da0581f	FEDERATED_IDENTITY_OVERRIDE_LINK
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_IDENTITY_PROVIDER_LINK_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_CREDENTIAL_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	EXECUTE_ACTION_TOKEN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_VERIFY_EMAIL
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_EXTENSION_GRANT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_AUTH
47b2165f-b44e-42c2-a3c2-55675da0581f	EXECUTE_ACTIONS_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_FEDERATED_IDENTITY
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_CODE_TO_TOKEN
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_POST_LOGIN
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_LINK_ACCOUNT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	FEDERATED_IDENTITY_OVERRIDE_LINK_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_EMAIL
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_VERIFY_USER_CODE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	REGISTER_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	REVOKE_GRANT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	LOGOUT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_EMAIL_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	EXECUTE_ACTION_TOKEN
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_UPDATE_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_PROFILE
47b2165f-b44e-42c2-a3c2-55675da0581f	AUTHREQID_TO_TOKEN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	INVITE_ORG_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	FEDERATED_IDENTITY_LINK
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_REGISTER_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	INVITE_ORG
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_VERIFY_EMAIL_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_IDENTITY_PROVIDER_LINK
47b2165f-b44e-42c2-a3c2-55675da0581f	RESET_PASSWORD
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_INITIATED_ACCOUNT_LINKING_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	OAUTH2_DEVICE_AUTH_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_CREDENTIAL
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_CONSENT
47b2165f-b44e-42c2-a3c2-55675da0581f	REMOVE_TOTP_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	VERIFY_EMAIL_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	SEND_RESET_PASSWORD_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CLIENT_UPDATE
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_POST_LOGIN_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CUSTOM_REQUIRED_ACTION_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	UPDATE_TOTP_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	CODE_TO_TOKEN
47b2165f-b44e-42c2-a3c2-55675da0581f	VERIFY_PROFILE
47b2165f-b44e-42c2-a3c2-55675da0581f	GRANT_CONSENT_ERROR
47b2165f-b44e-42c2-a3c2-55675da0581f	IDENTITY_PROVIDER_FIRST_LOGIN_ERROR
\.


--
-- Data for Name: realm_events_listeners; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_events_listeners (realm_id, value) FROM stdin;
6dbaf642-093e-4b01-8d5f-2e00a1c4874d	jboss-logging
47b2165f-b44e-42c2-a3c2-55675da0581f	kafka
47b2165f-b44e-42c2-a3c2-55675da0581f	jboss-logging
\.


--
-- Data for Name: realm_localizations; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_localizations (realm_id, locale, texts) FROM stdin;
\.


--
-- Data for Name: realm_required_credential; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_required_credential (type, form_label, input, secret, realm_id) FROM stdin;
password	password	t	t	6dbaf642-093e-4b01-8d5f-2e00a1c4874d
password	password	t	t	47b2165f-b44e-42c2-a3c2-55675da0581f
\.


--
-- Data for Name: realm_smtp_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_smtp_config (realm_id, value, name) FROM stdin;
\.


--
-- Data for Name: realm_supported_locales; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.realm_supported_locales (realm_id, value) FROM stdin;
\.


--
-- Data for Name: redirect_uris; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.redirect_uris (client_id, value) FROM stdin;
8d562a52-8b1e-427a-bb06-5ce10ba76e9e	/realms/master/account/*
406b9adf-7c81-427c-a025-861328fed477	/realms/master/account/*
544abcfa-f87c-4ad9-ba62-574688af360b	/admin/master/console/*
2257179d-57bb-4a8c-b28b-e33906b8d0fc	/realms/kuwa/account/*
8c670cd7-52f4-4c7a-81c3-73ca46197d83	/realms/kuwa/account/*
b7d7d181-ec17-47ff-8986-ccee85f0b3db	/admin/kuwa/console/*
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	http://localhost:8282/*
f1786a22-b890-403f-a72f-2aca5797bdb3	http://localhost:8283/*
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	http://localhost/*
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	http://localhost:3004/*
007dd8a8-13b3-4b14-a143-e6f2c352e272	http://localhost:8284/*
\.


--
-- Data for Name: required_action_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.required_action_config (required_action_id, value, name) FROM stdin;
\.


--
-- Data for Name: required_action_provider; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) FROM stdin;
1f0a60e4-fa03-446e-a3f8-9b257cc9d583	VERIFY_EMAIL	Verify Email	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	VERIFY_EMAIL	50
8dd56676-e7bd-4b73-86b2-30a78668d6aa	UPDATE_PROFILE	Update Profile	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	UPDATE_PROFILE	40
d40b1098-e917-44bb-b92b-6ea6e5674316	CONFIGURE_TOTP	Configure OTP	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	CONFIGURE_TOTP	10
1c8e7dac-bf36-436a-9503-6786c8077372	UPDATE_PASSWORD	Update Password	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	UPDATE_PASSWORD	30
c2ce4b2b-b9e7-4b76-be2d-533ce64c9ecc	TERMS_AND_CONDITIONS	Terms and Conditions	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	f	TERMS_AND_CONDITIONS	20
6d03022e-968d-432e-b394-fdfc86c5c240	delete_account	Delete Account	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	f	f	delete_account	60
c5f3785d-85bb-452e-b438-078018fe43d2	delete_credential	Delete Credential	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	delete_credential	100
67d237a1-8bb0-4b0e-8501-e898efb45137	update_user_locale	Update User Locale	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	update_user_locale	1000
02b2e547-8b16-41e9-8766-e3f33a84db6a	webauthn-register	Webauthn Register	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	webauthn-register	70
c70d98a7-8b23-4ee2-80a1-a2b730299a1c	webauthn-register-passwordless	Webauthn Register Passwordless	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	webauthn-register-passwordless	80
95f8f158-a7cd-449f-b385-e054694c75d8	VERIFY_PROFILE	Verify Profile	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	t	f	VERIFY_PROFILE	90
b7a6df0a-a228-4872-962d-7a88ff38269f	VERIFY_EMAIL	Verify Email	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	VERIFY_EMAIL	50
86d680d3-4d28-417e-8e75-4c9762bed296	UPDATE_PROFILE	Update Profile	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	UPDATE_PROFILE	40
dcf788fe-92fc-4215-ab10-82f3fa046dae	CONFIGURE_TOTP	Configure OTP	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	CONFIGURE_TOTP	10
4dd0edce-66e4-4ce4-a6bd-8689ef47c40d	UPDATE_PASSWORD	Update Password	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	UPDATE_PASSWORD	30
83c4f630-89fd-4093-b698-fbe698da0459	TERMS_AND_CONDITIONS	Terms and Conditions	47b2165f-b44e-42c2-a3c2-55675da0581f	f	f	TERMS_AND_CONDITIONS	20
86a7db57-3536-4aef-9243-bdf33c656225	delete_account	Delete Account	47b2165f-b44e-42c2-a3c2-55675da0581f	f	f	delete_account	60
a956e052-3f19-455e-a608-e150b2714c0c	delete_credential	Delete Credential	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	delete_credential	100
7a76510d-e8e3-4564-a25e-a16ff85edceb	update_user_locale	Update User Locale	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	update_user_locale	1000
f5f93879-78c2-4ce0-bc59-044d9a918c3c	webauthn-register	Webauthn Register	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	webauthn-register	70
8f81fcd5-2d26-412e-9017-a8e668d050c6	webauthn-register-passwordless	Webauthn Register Passwordless	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	webauthn-register-passwordless	80
8dbcb150-c6bf-43b4-b55d-2f674f7a781b	VERIFY_PROFILE	Verify Profile	47b2165f-b44e-42c2-a3c2-55675da0581f	t	f	VERIFY_PROFILE	90
\.


--
-- Data for Name: resource_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_attribute (id, name, value, resource_id) FROM stdin;
\.


--
-- Data for Name: resource_policy; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_policy (resource_id, policy_id) FROM stdin;
95b70cc8-f9a0-4189-9e08-761143de551f	c0d780c9-86e2-4a89-b95f-7587c20dd4bc
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	d459e42c-73af-420a-8e95-e2f25bba1a9b
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	ee8e8795-eada-438c-8185-42efb77d5a73
\.


--
-- Data for Name: resource_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_scope (resource_id, scope_id) FROM stdin;
95b70cc8-f9a0-4189-9e08-761143de551f	0605200c-642f-480a-89b7-7483187935b5
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	cf26a519-1dd1-4b71-ae17-4ee74d547b00
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	da46779a-8eca-4b82-b0c0-bbf36081619d
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	0605200c-642f-480a-89b7-7483187935b5
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	d8d31a12-aba8-4b4f-bfc8-8b40054f9978
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	03c97f3d-620c-4336-bc60-5e242813d34d
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	5c8f7c0b-2b3c-4f67-8b9e-d02125467034
\.


--
-- Data for Name: resource_server; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_server (id, allow_rs_remote_mgmt, policy_enforce_mode, decision_strategy) FROM stdin;
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	t	0	1
\.


--
-- Data for Name: resource_server_perm_ticket; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_server_perm_ticket (id, owner, requester, created_timestamp, granted_timestamp, resource_id, scope_id, resource_server_id, policy_id) FROM stdin;
\.


--
-- Data for Name: resource_server_policy; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_server_policy (id, name, description, type, decision_strategy, logic, resource_server_id, owner) FROM stdin;
c0d780c9-86e2-4a89-b95f-7587c20dd4bc	Default Permissions		resource	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
73f50b51-ed5f-49dc-8509-1b463208f2ce	Support or Admin users	Users with ROLE_SUPPORT_USER or ROLE_ADMIN_USER	aggregate	0	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
7eed1ab9-6e12-4032-8c2b-1bafe1564a7a	Only admin users	Users with role ROLE_ADMIN_USER	role	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
903ca00c-423f-4fd5-a01c-53da52089601	Only support users	Users with role ROLE_SUPPORT_USER	role	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
0a206b3c-43ba-4a12-89a8-7293335de2d9	Default Policy	User with default realm role  default-roles-kuwa 	role	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
d459e42c-73af-420a-8e95-e2f25bba1a9b	Only admin users can create, upate or delete the resource		scope	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
7db207ce-520d-411f-859f-a48b9cb6a974	Only users with role ROLE_SUPPORT_DE		role	1	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
ee8e8795-eada-438c-8185-42efb77d5a73	Only  users with role  ROLE_SUPPORT_DE or ROLE_ADMIN_USER can see all busines partners from Germany		scope	0	0	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
\.


--
-- Data for Name: resource_server_resource; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_server_resource (id, name, type, icon_uri, owner, resource_server_id, owner_managed_access, display_name) FROM stdin;
95b70cc8-f9a0-4189-9e08-761143de551f	Default Resource	\N		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	f	Default Resource
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	BusinessPartner	\N		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	f	BusinessPartner
\.


--
-- Data for Name: resource_server_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_server_scope (id, name, icon_uri, resource_server_id, display_name) FROM stdin;
cf26a519-1dd1-4b71-ae17-4ee74d547b00	func_create		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	func_create
da46779a-8eca-4b82-b0c0-bbf36081619d	func_delete		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	func_delete
0605200c-642f-480a-89b7-7483187935b5	filter_read		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	filter_read
d8d31a12-aba8-4b4f-bfc8-8b40054f9978	func_update		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	func_update
5c8f7c0b-2b3c-4f67-8b9e-d02125467034	filter_read_de		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	filter_read_de
03c97f3d-620c-4336-bc60-5e242813d34d	filter_read_at		2e1ba24a-b1f3-47bd-90c8-e609005b3adf	\N
\.


--
-- Data for Name: resource_uris; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.resource_uris (resource_id, value) FROM stdin;
95b70cc8-f9a0-4189-9e08-761143de551f	/*
7f91c8bd-4c00-4e4e-93cf-a397e4ad4bcf	/api/business_partners
\.


--
-- Data for Name: revoked_token; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.revoked_token (id, expire) FROM stdin;
\.


--
-- Data for Name: role_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.role_attribute (id, role_id, name, value) FROM stdin;
\.


--
-- Data for Name: scope_mapping; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.scope_mapping (client_id, role_id) FROM stdin;
406b9adf-7c81-427c-a025-861328fed477	b6cb8986-d405-45d1-8770-cb9356bb0478
406b9adf-7c81-427c-a025-861328fed477	b3d37cc6-de8e-4a8a-b0fb-f6e9e95fcf2e
8c670cd7-52f4-4c7a-81c3-73ca46197d83	b8f79106-eee0-4a18-b8b7-9c96ee8125b0
8c670cd7-52f4-4c7a-81c3-73ca46197d83	9e2b42d4-62f8-4525-b984-f1d218de9e5b
\.


--
-- Data for Name: scope_policy; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.scope_policy (scope_id, policy_id) FROM stdin;
d8d31a12-aba8-4b4f-bfc8-8b40054f9978	d459e42c-73af-420a-8e95-e2f25bba1a9b
cf26a519-1dd1-4b71-ae17-4ee74d547b00	d459e42c-73af-420a-8e95-e2f25bba1a9b
da46779a-8eca-4b82-b0c0-bbf36081619d	d459e42c-73af-420a-8e95-e2f25bba1a9b
5c8f7c0b-2b3c-4f67-8b9e-d02125467034	ee8e8795-eada-438c-8185-42efb77d5a73
\.


--
-- Data for Name: user_attribute; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_attribute (name, value, user_id, id, long_value_hash, long_value_hash_lower_case, long_value) FROM stdin;
\.


--
-- Data for Name: user_consent; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_consent (id, client_id, user_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: user_consent_client_scope; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_consent_client_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: user_entity; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) FROM stdin;
5ff08df0-6490-4b95-95f8-23f9ddbc1780	admin@kuwa.de	admin@kuwa.de	t	t	\N	Admin	User	6dbaf642-093e-4b01-8d5f-2e00a1c4874d	kuwaadmin	1741681411339	\N	0
61fffd31-d0f1-4627-8dc5-9f8bd1c74bb4	testuser@kuwa.com	testuser@kuwa.com	t	t	\N	Test	User	47b2165f-b44e-42c2-a3c2-55675da0581f	testuser	1741683084450	\N	0
82143eba-33b2-4afc-903b-1ea1985c948c	supportuser@kuwa.de	supportuser@kuwa.de	t	t	\N	Support	User	47b2165f-b44e-42c2-a3c2-55675da0581f	supportuser	1742910499404	\N	0
a1f0eeaf-7715-4385-a30a-b7854174a335	\N	9bb388bd-84b3-4df5-a38b-f676c838c055	f	t	\N	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	service-account-kuwa-businesspartner-api	1741690332382	2e1ba24a-b1f3-47bd-90c8-e609005b3adf	0
2386d2e1-152b-495e-bcb4-9f3a59a38a67	kuwaadmin@kuwa.de	kuwaadmin@kuwa.de	t	t	\N	kuwa	Admin	47b2165f-b44e-42c2-a3c2-55675da0581f	kuwaadmin	1744717133094	\N	0
b11f5204-6837-4ee4-b291-165f18852918	\N	bd1a6658-aa3c-48e7-ba34-aa1a86084db9	f	t	\N	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	service-account-kuwa-product-api	1744727933772	f1786a22-b890-403f-a72f-2aca5797bdb3	0
0e751f68-69e1-4795-ae43-819266f50b56	\N	a70ffb85-7a1c-498d-96a4-e9887aa2719c	f	t	\N	\N	\N	47b2165f-b44e-42c2-a3c2-55675da0581f	service-account-kuwa-datasync-api	1744800661243	007dd8a8-13b3-4b14-a143-e6f2c352e272	0
2fc95093-d39c-4ce8-90e7-5f2bb400a81f	solution@gmail.com	solution@gmail.com	f	t	\N	Priesly	Enongene	47b2165f-b44e-42c2-a3c2-55675da0581f	penongene-test-kafka	1746189241503	\N	0
\.


--
-- Data for Name: user_federation_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_federation_config (user_federation_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_federation_mapper (id, name, federation_provider_id, federation_mapper_type, realm_id) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper_config; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_federation_mapper_config (user_federation_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_provider; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_federation_provider (id, changed_sync_period, display_name, full_sync_period, last_sync, priority, provider_name, realm_id) FROM stdin;
\.


--
-- Data for Name: user_group_membership; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_group_membership (group_id, user_id, membership_type) FROM stdin;
\.


--
-- Data for Name: user_required_action; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_required_action (user_id, required_action) FROM stdin;
\.


--
-- Data for Name: user_role_mapping; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.user_role_mapping (role_id, user_id) FROM stdin;
edd48af0-4b23-4321-b326-ed53d5a87848	5ff08df0-6490-4b95-95f8-23f9ddbc1780
b66b0192-16ae-4533-a633-03e2ec662fdd	5ff08df0-6490-4b95-95f8-23f9ddbc1780
b8312c3e-9c1a-4beb-bce0-f53997b6050d	5ff08df0-6490-4b95-95f8-23f9ddbc1780
a2fc420b-e62f-4a50-b8d5-cc6c8570294e	5ff08df0-6490-4b95-95f8-23f9ddbc1780
e55a617a-9eb8-4784-a2ba-23a2daabc4b4	5ff08df0-6490-4b95-95f8-23f9ddbc1780
fab9ca51-709d-4d90-8473-ce8f2ba4a979	61fffd31-d0f1-4627-8dc5-9f8bd1c74bb4
fab9ca51-709d-4d90-8473-ce8f2ba4a979	a1f0eeaf-7715-4385-a30a-b7854174a335
00efd4a6-9320-4d33-a055-89166eea4692	a1f0eeaf-7715-4385-a30a-b7854174a335
44837fa4-dbe2-4996-8928-5cb5c05dce1b	61fffd31-d0f1-4627-8dc5-9f8bd1c74bb4
fab9ca51-709d-4d90-8473-ce8f2ba4a979	82143eba-33b2-4afc-903b-1ea1985c948c
d32711d0-65d0-4d21-ae7b-a0744b5fea2b	82143eba-33b2-4afc-903b-1ea1985c948c
fab9ca51-709d-4d90-8473-ce8f2ba4a979	2386d2e1-152b-495e-bcb4-9f3a59a38a67
00efd4a6-9320-4d33-a055-89166eea4692	61fffd31-d0f1-4627-8dc5-9f8bd1c74bb4
fab9ca51-709d-4d90-8473-ce8f2ba4a979	b11f5204-6837-4ee4-b291-165f18852918
dda525a7-b3cf-46fb-a862-1e2047bdac0d	b11f5204-6837-4ee4-b291-165f18852918
dda525a7-b3cf-46fb-a862-1e2047bdac0d	a1f0eeaf-7715-4385-a30a-b7854174a335
fab9ca51-709d-4d90-8473-ce8f2ba4a979	0e751f68-69e1-4795-ae43-819266f50b56
dda525a7-b3cf-46fb-a862-1e2047bdac0d	0e751f68-69e1-4795-ae43-819266f50b56
fab9ca51-709d-4d90-8473-ce8f2ba4a979	2fc95093-d39c-4ce8-90e7-5f2bb400a81f
\.


--
-- Data for Name: username_login_failure; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.username_login_failure (realm_id, username, failed_login_not_before, last_failure, last_ip_failure, num_failures) FROM stdin;
\.


--
-- Data for Name: web_origins; Type: TABLE DATA; Schema: public; Owner: dbusr
--

COPY public.web_origins (client_id, value) FROM stdin;
544abcfa-f87c-4ad9-ba62-574688af360b	+
b7d7d181-ec17-47ff-8986-ccee85f0b3db	+
2e1ba24a-b1f3-47bd-90c8-e609005b3adf	
f1786a22-b890-403f-a72f-2aca5797bdb3	http://localhost:8283
a07a76a1-4ea1-4cae-9d80-68de6c8297f5	
007dd8a8-13b3-4b14-a143-e6f2c352e272	http://localhost:8283
\.


--
-- Name: username_login_failure CONSTRAINT_17-2; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.username_login_failure
    ADD CONSTRAINT "CONSTRAINT_17-2" PRIMARY KEY (realm_id, username);


--
-- Name: org_domain ORG_DOMAIN_pkey; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.org_domain
    ADD CONSTRAINT "ORG_DOMAIN_pkey" PRIMARY KEY (id, name);


--
-- Name: org ORG_pkey; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT "ORG_pkey" PRIMARY KEY (id);


--
-- Name: keycloak_role UK_J3RWUVD56ONTGSUHOGM184WW2-2; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT "UK_J3RWUVD56ONTGSUHOGM184WW2-2" UNIQUE (name, client_realm_constraint);


--
-- Name: client_auth_flow_bindings c_cli_flow_bind; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_auth_flow_bindings
    ADD CONSTRAINT c_cli_flow_bind PRIMARY KEY (client_id, binding_name);


--
-- Name: client_scope_client c_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT c_cli_scope_bind PRIMARY KEY (client_id, scope_id);


--
-- Name: client_initial_access cnstr_client_init_acc_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT cnstr_client_init_acc_pk PRIMARY KEY (id);


--
-- Name: realm_default_groups con_group_id_def_groups; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT con_group_id_def_groups UNIQUE (group_id);


--
-- Name: broker_link constr_broker_link_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.broker_link
    ADD CONSTRAINT constr_broker_link_pk PRIMARY KEY (identity_provider, user_id);


--
-- Name: component_config constr_component_config_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT constr_component_config_pk PRIMARY KEY (id);


--
-- Name: component constr_component_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT constr_component_pk PRIMARY KEY (id);


--
-- Name: fed_user_required_action constr_fed_required_action; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_required_action
    ADD CONSTRAINT constr_fed_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: fed_user_attribute constr_fed_user_attr_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_attribute
    ADD CONSTRAINT constr_fed_user_attr_pk PRIMARY KEY (id);


--
-- Name: fed_user_consent constr_fed_user_consent_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_consent
    ADD CONSTRAINT constr_fed_user_consent_pk PRIMARY KEY (id);


--
-- Name: fed_user_credential constr_fed_user_cred_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_credential
    ADD CONSTRAINT constr_fed_user_cred_pk PRIMARY KEY (id);


--
-- Name: fed_user_group_membership constr_fed_user_group; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_group_membership
    ADD CONSTRAINT constr_fed_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: fed_user_role_mapping constr_fed_user_role; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_role_mapping
    ADD CONSTRAINT constr_fed_user_role PRIMARY KEY (role_id, user_id);


--
-- Name: federated_user constr_federated_user; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.federated_user
    ADD CONSTRAINT constr_federated_user PRIMARY KEY (id);


--
-- Name: realm_default_groups constr_realm_default_groups; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT constr_realm_default_groups PRIMARY KEY (realm_id, group_id);


--
-- Name: realm_enabled_event_types constr_realm_enabl_event_types; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT constr_realm_enabl_event_types PRIMARY KEY (realm_id, value);


--
-- Name: realm_events_listeners constr_realm_events_listeners; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT constr_realm_events_listeners PRIMARY KEY (realm_id, value);


--
-- Name: realm_supported_locales constr_realm_supported_locales; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT constr_realm_supported_locales PRIMARY KEY (realm_id, value);


--
-- Name: identity_provider constraint_2b; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT constraint_2b PRIMARY KEY (internal_id);


--
-- Name: client_attributes constraint_3c; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT constraint_3c PRIMARY KEY (client_id, name);


--
-- Name: event_entity constraint_4; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.event_entity
    ADD CONSTRAINT constraint_4 PRIMARY KEY (id);


--
-- Name: federated_identity constraint_40; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT constraint_40 PRIMARY KEY (identity_provider, user_id);


--
-- Name: realm constraint_4a; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT constraint_4a PRIMARY KEY (id);


--
-- Name: user_federation_provider constraint_5c; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT constraint_5c PRIMARY KEY (id);


--
-- Name: client constraint_7; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT constraint_7 PRIMARY KEY (id);


--
-- Name: scope_mapping constraint_81; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT constraint_81 PRIMARY KEY (client_id, role_id);


--
-- Name: client_node_registrations constraint_84; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT constraint_84 PRIMARY KEY (client_id, name);


--
-- Name: realm_attribute constraint_9; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT constraint_9 PRIMARY KEY (name, realm_id);


--
-- Name: realm_required_credential constraint_92; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT constraint_92 PRIMARY KEY (realm_id, type);


--
-- Name: keycloak_role constraint_a; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT constraint_a PRIMARY KEY (id);


--
-- Name: admin_event_entity constraint_admin_event_entity; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.admin_event_entity
    ADD CONSTRAINT constraint_admin_event_entity PRIMARY KEY (id);


--
-- Name: authenticator_config_entry constraint_auth_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authenticator_config_entry
    ADD CONSTRAINT constraint_auth_cfg_pk PRIMARY KEY (authenticator_id, name);


--
-- Name: authentication_execution constraint_auth_exec_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT constraint_auth_exec_pk PRIMARY KEY (id);


--
-- Name: authentication_flow constraint_auth_flow_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT constraint_auth_flow_pk PRIMARY KEY (id);


--
-- Name: authenticator_config constraint_auth_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT constraint_auth_pk PRIMARY KEY (id);


--
-- Name: user_role_mapping constraint_c; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT constraint_c PRIMARY KEY (role_id, user_id);


--
-- Name: composite_role constraint_composite_role; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT constraint_composite_role PRIMARY KEY (composite, child_role);


--
-- Name: identity_provider_config constraint_d; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT constraint_d PRIMARY KEY (identity_provider_id, name);


--
-- Name: policy_config constraint_dpc; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT constraint_dpc PRIMARY KEY (policy_id, name);


--
-- Name: realm_smtp_config constraint_e; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT constraint_e PRIMARY KEY (realm_id, name);


--
-- Name: credential constraint_f; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT constraint_f PRIMARY KEY (id);


--
-- Name: user_federation_config constraint_f9; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT constraint_f9 PRIMARY KEY (user_federation_provider_id, name);


--
-- Name: resource_server_perm_ticket constraint_fapmt; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT constraint_fapmt PRIMARY KEY (id);


--
-- Name: resource_server_resource constraint_farsr; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT constraint_farsr PRIMARY KEY (id);


--
-- Name: resource_server_policy constraint_farsrp; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT constraint_farsrp PRIMARY KEY (id);


--
-- Name: associated_policy constraint_farsrpap; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT constraint_farsrpap PRIMARY KEY (policy_id, associated_policy_id);


--
-- Name: resource_policy constraint_farsrpp; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT constraint_farsrpp PRIMARY KEY (resource_id, policy_id);


--
-- Name: resource_server_scope constraint_farsrs; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT constraint_farsrs PRIMARY KEY (id);


--
-- Name: resource_scope constraint_farsrsp; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT constraint_farsrsp PRIMARY KEY (resource_id, scope_id);


--
-- Name: scope_policy constraint_farsrsps; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT constraint_farsrsps PRIMARY KEY (scope_id, policy_id);


--
-- Name: user_entity constraint_fb; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT constraint_fb PRIMARY KEY (id);


--
-- Name: user_federation_mapper_config constraint_fedmapper_cfg_pm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT constraint_fedmapper_cfg_pm PRIMARY KEY (user_federation_mapper_id, name);


--
-- Name: user_federation_mapper constraint_fedmapperpm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT constraint_fedmapperpm PRIMARY KEY (id);


--
-- Name: fed_user_consent_cl_scope constraint_fgrntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.fed_user_consent_cl_scope
    ADD CONSTRAINT constraint_fgrntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent_client_scope constraint_grntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT constraint_grntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent constraint_grntcsnt_pm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT constraint_grntcsnt_pm PRIMARY KEY (id);


--
-- Name: keycloak_group constraint_group; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT constraint_group PRIMARY KEY (id);


--
-- Name: group_attribute constraint_group_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT constraint_group_attribute_pk PRIMARY KEY (id);


--
-- Name: group_role_mapping constraint_group_role; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT constraint_group_role PRIMARY KEY (role_id, group_id);


--
-- Name: identity_provider_mapper constraint_idpm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT constraint_idpm PRIMARY KEY (id);


--
-- Name: idp_mapper_config constraint_idpmconfig; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT constraint_idpmconfig PRIMARY KEY (idp_mapper_id, name);


--
-- Name: migration_model constraint_migmod; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.migration_model
    ADD CONSTRAINT constraint_migmod PRIMARY KEY (id);


--
-- Name: offline_client_session constraint_offl_cl_ses_pk3; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.offline_client_session
    ADD CONSTRAINT constraint_offl_cl_ses_pk3 PRIMARY KEY (user_session_id, client_id, client_storage_provider, external_client_id, offline_flag);


--
-- Name: offline_user_session constraint_offl_us_ses_pk2; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.offline_user_session
    ADD CONSTRAINT constraint_offl_us_ses_pk2 PRIMARY KEY (user_session_id, offline_flag);


--
-- Name: protocol_mapper constraint_pcm; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT constraint_pcm PRIMARY KEY (id);


--
-- Name: protocol_mapper_config constraint_pmconfig; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT constraint_pmconfig PRIMARY KEY (protocol_mapper_id, name);


--
-- Name: redirect_uris constraint_redirect_uris; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT constraint_redirect_uris PRIMARY KEY (client_id, value);


--
-- Name: required_action_config constraint_req_act_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.required_action_config
    ADD CONSTRAINT constraint_req_act_cfg_pk PRIMARY KEY (required_action_id, name);


--
-- Name: required_action_provider constraint_req_act_prv_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT constraint_req_act_prv_pk PRIMARY KEY (id);


--
-- Name: user_required_action constraint_required_action; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT constraint_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: resource_uris constraint_resour_uris_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT constraint_resour_uris_pk PRIMARY KEY (resource_id, value);


--
-- Name: role_attribute constraint_role_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT constraint_role_attribute_pk PRIMARY KEY (id);


--
-- Name: revoked_token constraint_rt; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.revoked_token
    ADD CONSTRAINT constraint_rt PRIMARY KEY (id);


--
-- Name: user_attribute constraint_user_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT constraint_user_attribute_pk PRIMARY KEY (id);


--
-- Name: user_group_membership constraint_user_group; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT constraint_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: web_origins constraint_web_origins; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT constraint_web_origins PRIMARY KEY (client_id, value);


--
-- Name: databasechangeloglock databasechangeloglock_pkey; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.databasechangeloglock
    ADD CONSTRAINT databasechangeloglock_pkey PRIMARY KEY (id);


--
-- Name: client_scope_attributes pk_cl_tmpl_attr; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT pk_cl_tmpl_attr PRIMARY KEY (scope_id, name);


--
-- Name: client_scope pk_cli_template; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT pk_cli_template PRIMARY KEY (id);


--
-- Name: resource_server pk_resource_server; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server
    ADD CONSTRAINT pk_resource_server PRIMARY KEY (id);


--
-- Name: client_scope_role_mapping pk_template_scope; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT pk_template_scope PRIMARY KEY (scope_id, role_id);


--
-- Name: default_client_scope r_def_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT r_def_cli_scope_bind PRIMARY KEY (realm_id, scope_id);


--
-- Name: realm_localizations realm_localizations_pkey; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_localizations
    ADD CONSTRAINT realm_localizations_pkey PRIMARY KEY (realm_id, locale);


--
-- Name: resource_attribute res_attr_pk; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT res_attr_pk PRIMARY KEY (id);


--
-- Name: keycloak_group sibling_names; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT sibling_names UNIQUE (realm_id, parent_group, name);


--
-- Name: identity_provider uk_2daelwnibji49avxsrtuf6xj33; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT uk_2daelwnibji49avxsrtuf6xj33 UNIQUE (provider_alias, realm_id);


--
-- Name: client uk_b71cjlbenv945rb6gcon438at; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT uk_b71cjlbenv945rb6gcon438at UNIQUE (realm_id, client_id);


--
-- Name: client_scope uk_cli_scope; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT uk_cli_scope UNIQUE (realm_id, name);


--
-- Name: user_entity uk_dykn684sl8up1crfei6eckhd7; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_dykn684sl8up1crfei6eckhd7 UNIQUE (realm_id, email_constraint);


--
-- Name: user_consent uk_external_consent; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_external_consent UNIQUE (client_storage_provider, external_client_id, user_id);


--
-- Name: resource_server_resource uk_frsr6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5ha6 UNIQUE (name, owner, resource_server_id);


--
-- Name: resource_server_perm_ticket uk_frsr6t700s9v50bu18ws5pmt; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5pmt UNIQUE (owner, requester, resource_server_id, resource_id, scope_id);


--
-- Name: resource_server_policy uk_frsrpt700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT uk_frsrpt700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: resource_server_scope uk_frsrst700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT uk_frsrst700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: user_consent uk_local_consent; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_local_consent UNIQUE (client_id, user_id);


--
-- Name: org uk_org_alias; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_alias UNIQUE (realm_id, alias);


--
-- Name: org uk_org_group; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_group UNIQUE (group_id);


--
-- Name: org uk_org_name; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_name UNIQUE (realm_id, name);


--
-- Name: realm uk_orvsdmla56612eaefiq6wl5oi; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT uk_orvsdmla56612eaefiq6wl5oi UNIQUE (name);


--
-- Name: user_entity uk_ru8tt6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_ru8tt6t700s9v50bu18ws5ha6 UNIQUE (realm_id, username);


--
-- Name: fed_user_attr_long_values; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX fed_user_attr_long_values ON public.fed_user_attribute USING btree (long_value_hash, name);


--
-- Name: fed_user_attr_long_values_lower_case; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX fed_user_attr_long_values_lower_case ON public.fed_user_attribute USING btree (long_value_hash_lower_case, name);


--
-- Name: idx_admin_event_time; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_admin_event_time ON public.admin_event_entity USING btree (realm_id, admin_event_time);


--
-- Name: idx_assoc_pol_assoc_pol_id; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_assoc_pol_assoc_pol_id ON public.associated_policy USING btree (associated_policy_id);


--
-- Name: idx_auth_config_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_auth_config_realm ON public.authenticator_config USING btree (realm_id);


--
-- Name: idx_auth_exec_flow; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_auth_exec_flow ON public.authentication_execution USING btree (flow_id);


--
-- Name: idx_auth_exec_realm_flow; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_auth_exec_realm_flow ON public.authentication_execution USING btree (realm_id, flow_id);


--
-- Name: idx_auth_flow_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_auth_flow_realm ON public.authentication_flow USING btree (realm_id);


--
-- Name: idx_cl_clscope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_cl_clscope ON public.client_scope_client USING btree (scope_id);


--
-- Name: idx_client_att_by_name_value; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_client_att_by_name_value ON public.client_attributes USING btree (name, substr(value, 1, 255));


--
-- Name: idx_client_id; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_client_id ON public.client USING btree (client_id);


--
-- Name: idx_client_init_acc_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_client_init_acc_realm ON public.client_initial_access USING btree (realm_id);


--
-- Name: idx_clscope_attrs; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_clscope_attrs ON public.client_scope_attributes USING btree (scope_id);


--
-- Name: idx_clscope_cl; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_clscope_cl ON public.client_scope_client USING btree (client_id);


--
-- Name: idx_clscope_protmap; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_clscope_protmap ON public.protocol_mapper USING btree (client_scope_id);


--
-- Name: idx_clscope_role; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_clscope_role ON public.client_scope_role_mapping USING btree (scope_id);


--
-- Name: idx_compo_config_compo; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_compo_config_compo ON public.component_config USING btree (component_id);


--
-- Name: idx_component_provider_type; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_component_provider_type ON public.component USING btree (provider_type);


--
-- Name: idx_component_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_component_realm ON public.component USING btree (realm_id);


--
-- Name: idx_composite; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_composite ON public.composite_role USING btree (composite);


--
-- Name: idx_composite_child; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_composite_child ON public.composite_role USING btree (child_role);


--
-- Name: idx_defcls_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_defcls_realm ON public.default_client_scope USING btree (realm_id);


--
-- Name: idx_defcls_scope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_defcls_scope ON public.default_client_scope USING btree (scope_id);


--
-- Name: idx_event_time; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_event_time ON public.event_entity USING btree (realm_id, event_time);


--
-- Name: idx_fedidentity_feduser; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fedidentity_feduser ON public.federated_identity USING btree (federated_user_id);


--
-- Name: idx_fedidentity_user; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fedidentity_user ON public.federated_identity USING btree (user_id);


--
-- Name: idx_fu_attribute; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_attribute ON public.fed_user_attribute USING btree (user_id, realm_id, name);


--
-- Name: idx_fu_cnsnt_ext; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_cnsnt_ext ON public.fed_user_consent USING btree (user_id, client_storage_provider, external_client_id);


--
-- Name: idx_fu_consent; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_consent ON public.fed_user_consent USING btree (user_id, client_id);


--
-- Name: idx_fu_consent_ru; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_consent_ru ON public.fed_user_consent USING btree (realm_id, user_id);


--
-- Name: idx_fu_credential; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_credential ON public.fed_user_credential USING btree (user_id, type);


--
-- Name: idx_fu_credential_ru; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_credential_ru ON public.fed_user_credential USING btree (realm_id, user_id);


--
-- Name: idx_fu_group_membership; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_group_membership ON public.fed_user_group_membership USING btree (user_id, group_id);


--
-- Name: idx_fu_group_membership_ru; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_group_membership_ru ON public.fed_user_group_membership USING btree (realm_id, user_id);


--
-- Name: idx_fu_required_action; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_required_action ON public.fed_user_required_action USING btree (user_id, required_action);


--
-- Name: idx_fu_required_action_ru; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_required_action_ru ON public.fed_user_required_action USING btree (realm_id, user_id);


--
-- Name: idx_fu_role_mapping; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_role_mapping ON public.fed_user_role_mapping USING btree (user_id, role_id);


--
-- Name: idx_fu_role_mapping_ru; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_fu_role_mapping_ru ON public.fed_user_role_mapping USING btree (realm_id, user_id);


--
-- Name: idx_group_att_by_name_value; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_group_att_by_name_value ON public.group_attribute USING btree (name, ((value)::character varying(250)));


--
-- Name: idx_group_attr_group; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_group_attr_group ON public.group_attribute USING btree (group_id);


--
-- Name: idx_group_role_mapp_group; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_group_role_mapp_group ON public.group_role_mapping USING btree (group_id);


--
-- Name: idx_id_prov_mapp_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_id_prov_mapp_realm ON public.identity_provider_mapper USING btree (realm_id);


--
-- Name: idx_ident_prov_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_ident_prov_realm ON public.identity_provider USING btree (realm_id);


--
-- Name: idx_idp_for_login; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_idp_for_login ON public.identity_provider USING btree (realm_id, enabled, link_only, hide_on_login, organization_id);


--
-- Name: idx_idp_realm_org; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_idp_realm_org ON public.identity_provider USING btree (realm_id, organization_id);


--
-- Name: idx_keycloak_role_client; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_keycloak_role_client ON public.keycloak_role USING btree (client);


--
-- Name: idx_keycloak_role_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_keycloak_role_realm ON public.keycloak_role USING btree (realm);


--
-- Name: idx_offline_uss_by_broker_session_id; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_offline_uss_by_broker_session_id ON public.offline_user_session USING btree (broker_session_id, realm_id);


--
-- Name: idx_offline_uss_by_last_session_refresh; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_offline_uss_by_last_session_refresh ON public.offline_user_session USING btree (realm_id, offline_flag, last_session_refresh);


--
-- Name: idx_offline_uss_by_user; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_offline_uss_by_user ON public.offline_user_session USING btree (user_id, realm_id, offline_flag);


--
-- Name: idx_org_domain_org_id; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_org_domain_org_id ON public.org_domain USING btree (org_id);


--
-- Name: idx_perm_ticket_owner; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_perm_ticket_owner ON public.resource_server_perm_ticket USING btree (owner);


--
-- Name: idx_perm_ticket_requester; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_perm_ticket_requester ON public.resource_server_perm_ticket USING btree (requester);


--
-- Name: idx_protocol_mapper_client; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_protocol_mapper_client ON public.protocol_mapper USING btree (client_id);


--
-- Name: idx_realm_attr_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_attr_realm ON public.realm_attribute USING btree (realm_id);


--
-- Name: idx_realm_clscope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_clscope ON public.client_scope USING btree (realm_id);


--
-- Name: idx_realm_def_grp_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_def_grp_realm ON public.realm_default_groups USING btree (realm_id);


--
-- Name: idx_realm_evt_list_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_evt_list_realm ON public.realm_events_listeners USING btree (realm_id);


--
-- Name: idx_realm_evt_types_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_evt_types_realm ON public.realm_enabled_event_types USING btree (realm_id);


--
-- Name: idx_realm_master_adm_cli; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_master_adm_cli ON public.realm USING btree (master_admin_client);


--
-- Name: idx_realm_supp_local_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_realm_supp_local_realm ON public.realm_supported_locales USING btree (realm_id);


--
-- Name: idx_redir_uri_client; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_redir_uri_client ON public.redirect_uris USING btree (client_id);


--
-- Name: idx_req_act_prov_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_req_act_prov_realm ON public.required_action_provider USING btree (realm_id);


--
-- Name: idx_res_policy_policy; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_res_policy_policy ON public.resource_policy USING btree (policy_id);


--
-- Name: idx_res_scope_scope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_res_scope_scope ON public.resource_scope USING btree (scope_id);


--
-- Name: idx_res_serv_pol_res_serv; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_res_serv_pol_res_serv ON public.resource_server_policy USING btree (resource_server_id);


--
-- Name: idx_res_srv_res_res_srv; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_res_srv_res_res_srv ON public.resource_server_resource USING btree (resource_server_id);


--
-- Name: idx_res_srv_scope_res_srv; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_res_srv_scope_res_srv ON public.resource_server_scope USING btree (resource_server_id);


--
-- Name: idx_rev_token_on_expire; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_rev_token_on_expire ON public.revoked_token USING btree (expire);


--
-- Name: idx_role_attribute; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_role_attribute ON public.role_attribute USING btree (role_id);


--
-- Name: idx_role_clscope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_role_clscope ON public.client_scope_role_mapping USING btree (role_id);


--
-- Name: idx_scope_mapping_role; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_scope_mapping_role ON public.scope_mapping USING btree (role_id);


--
-- Name: idx_scope_policy_policy; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_scope_policy_policy ON public.scope_policy USING btree (policy_id);


--
-- Name: idx_update_time; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_update_time ON public.migration_model USING btree (update_time);


--
-- Name: idx_usconsent_clscope; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_usconsent_clscope ON public.user_consent_client_scope USING btree (user_consent_id);


--
-- Name: idx_usconsent_scope_id; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_usconsent_scope_id ON public.user_consent_client_scope USING btree (scope_id);


--
-- Name: idx_user_attribute; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_attribute ON public.user_attribute USING btree (user_id);


--
-- Name: idx_user_attribute_name; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_attribute_name ON public.user_attribute USING btree (name, value);


--
-- Name: idx_user_consent; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_consent ON public.user_consent USING btree (user_id);


--
-- Name: idx_user_credential; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_credential ON public.credential USING btree (user_id);


--
-- Name: idx_user_email; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_email ON public.user_entity USING btree (email);


--
-- Name: idx_user_group_mapping; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_group_mapping ON public.user_group_membership USING btree (user_id);


--
-- Name: idx_user_reqactions; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_reqactions ON public.user_required_action USING btree (user_id);


--
-- Name: idx_user_role_mapping; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_role_mapping ON public.user_role_mapping USING btree (user_id);


--
-- Name: idx_user_service_account; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_user_service_account ON public.user_entity USING btree (realm_id, service_account_client_link);


--
-- Name: idx_usr_fed_map_fed_prv; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_usr_fed_map_fed_prv ON public.user_federation_mapper USING btree (federation_provider_id);


--
-- Name: idx_usr_fed_map_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_usr_fed_map_realm ON public.user_federation_mapper USING btree (realm_id);


--
-- Name: idx_usr_fed_prv_realm; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_usr_fed_prv_realm ON public.user_federation_provider USING btree (realm_id);


--
-- Name: idx_web_orig_client; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX idx_web_orig_client ON public.web_origins USING btree (client_id);


--
-- Name: user_attr_long_values; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX user_attr_long_values ON public.user_attribute USING btree (long_value_hash, name);


--
-- Name: user_attr_long_values_lower_case; Type: INDEX; Schema: public; Owner: dbusr
--

CREATE INDEX user_attr_long_values_lower_case ON public.user_attribute USING btree (long_value_hash_lower_case, name);


--
-- Name: identity_provider fk2b4ebc52ae5c3b34; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT fk2b4ebc52ae5c3b34 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_attributes fk3c47c64beacca966; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT fk3c47c64beacca966 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: federated_identity fk404288b92ef007a6; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT fk404288b92ef007a6 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_node_registrations fk4129723ba992f594; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT fk4129723ba992f594 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: redirect_uris fk_1burs8pb4ouj97h5wuppahv9f; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT fk_1burs8pb4ouj97h5wuppahv9f FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: user_federation_provider fk_1fj32f6ptolw2qy60cd8n01e8; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT fk_1fj32f6ptolw2qy60cd8n01e8 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_required_credential fk_5hg65lybevavkqfki3kponh9v; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT fk_5hg65lybevavkqfki3kponh9v FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_attribute fk_5hrm2vlf9ql5fu022kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu022kqepovbr FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: user_attribute fk_5hrm2vlf9ql5fu043kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu043kqepovbr FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: user_required_action fk_6qj3w1jw9cvafhe19bwsiuvmd; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT fk_6qj3w1jw9cvafhe19bwsiuvmd FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: keycloak_role fk_6vyqfe4cn4wlq8r6kt5vdsj5c; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT fk_6vyqfe4cn4wlq8r6kt5vdsj5c FOREIGN KEY (realm) REFERENCES public.realm(id);


--
-- Name: realm_smtp_config fk_70ej8xdxgxd0b9hh6180irr0o; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT fk_70ej8xdxgxd0b9hh6180irr0o FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_attribute fk_8shxd6l3e9atqukacxgpffptw; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT fk_8shxd6l3e9atqukacxgpffptw FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: composite_role fk_a63wvekftu8jo1pnj81e7mce2; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_a63wvekftu8jo1pnj81e7mce2 FOREIGN KEY (composite) REFERENCES public.keycloak_role(id);


--
-- Name: authentication_execution fk_auth_exec_flow; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_flow FOREIGN KEY (flow_id) REFERENCES public.authentication_flow(id);


--
-- Name: authentication_execution fk_auth_exec_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authentication_flow fk_auth_flow_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT fk_auth_flow_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authenticator_config fk_auth_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT fk_auth_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_role_mapping fk_c4fqv34p1mbylloxang7b1q3l; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT fk_c4fqv34p1mbylloxang7b1q3l FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_scope_attributes fk_cl_scope_attr_scope; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT fk_cl_scope_attr_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope_role_mapping fk_cl_scope_rm_scope; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT fk_cl_scope_rm_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: protocol_mapper fk_cli_scope_mapper; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_cli_scope_mapper FOREIGN KEY (client_scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_initial_access fk_client_init_acc_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT fk_client_init_acc_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: component_config fk_component_config; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT fk_component_config FOREIGN KEY (component_id) REFERENCES public.component(id);


--
-- Name: component fk_component_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT fk_component_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_default_groups fk_def_groups_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT fk_def_groups_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_mapper_config fk_fedmapper_cfg; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT fk_fedmapper_cfg FOREIGN KEY (user_federation_mapper_id) REFERENCES public.user_federation_mapper(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_fedprv; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_fedprv FOREIGN KEY (federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: associated_policy fk_frsr5s213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsr5s213xcx4wnkog82ssrfy FOREIGN KEY (associated_policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrasp13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrasp13xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog82sspmt; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82sspmt FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_resource fk_frsrho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog83sspmt; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog83sspmt FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog84sspmt; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog84sspmt FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: associated_policy fk_frsrpas14xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsrpas14xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrpass3xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrpass3xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_perm_ticket fk_frsrpo2128cx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrpo2128cx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_policy fk_frsrpo213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT fk_frsrpo213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_scope fk_frsrpos13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrpos13xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpos53xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpos53xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpp213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpp213xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_scope fk_frsrps213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrps213xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_scope fk_frsrso213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT fk_frsrso213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: composite_role fk_gr7thllb9lu8q4vqa4524jjy8; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_gr7thllb9lu8q4vqa4524jjy8 FOREIGN KEY (child_role) REFERENCES public.keycloak_role(id);


--
-- Name: user_consent_client_scope fk_grntcsnt_clsc_usc; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT fk_grntcsnt_clsc_usc FOREIGN KEY (user_consent_id) REFERENCES public.user_consent(id);


--
-- Name: user_consent fk_grntcsnt_user; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT fk_grntcsnt_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: group_attribute fk_group_attribute_group; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT fk_group_attribute_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: group_role_mapping fk_group_role_group; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT fk_group_role_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: realm_enabled_event_types fk_h846o4h0w8epx5nwedrf5y69j; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT fk_h846o4h0w8epx5nwedrf5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_events_listeners fk_h846o4h0w8epx5nxev9f5y69j; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT fk_h846o4h0w8epx5nxev9f5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: identity_provider_mapper fk_idpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT fk_idpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: idp_mapper_config fk_idpmconfig; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT fk_idpmconfig FOREIGN KEY (idp_mapper_id) REFERENCES public.identity_provider_mapper(id);


--
-- Name: web_origins fk_lojpho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT fk_lojpho213xcx4wnkog82ssrfy FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: scope_mapping fk_ouse064plmlr732lxjcn1q5f1; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT fk_ouse064plmlr732lxjcn1q5f1 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: protocol_mapper fk_pcm_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_pcm_realm FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: credential fk_pfyr0glasqyl0dei3kl69r6v0; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT fk_pfyr0glasqyl0dei3kl69r6v0 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: protocol_mapper_config fk_pmconfig; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT fk_pmconfig FOREIGN KEY (protocol_mapper_id) REFERENCES public.protocol_mapper(id);


--
-- Name: default_client_scope fk_r_def_cli_scope_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT fk_r_def_cli_scope_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: required_action_provider fk_req_act_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT fk_req_act_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_uris fk_resource_server_uris; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT fk_resource_server_uris FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: role_attribute fk_role_attribute_id; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT fk_role_attribute_id FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_supported_locales fk_supported_locales_realm; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT fk_supported_locales_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_config fk_t13hpu1j94r2ebpekr39x5eu5; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT fk_t13hpu1j94r2ebpekr39x5eu5 FOREIGN KEY (user_federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_group_membership fk_user_group_user; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT fk_user_group_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: policy_config fkdc34197cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT fkdc34197cf864c4e43 FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: identity_provider_config fkdc4897cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: dbusr
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT fkdc4897cf864c4e43 FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(internal_id);


--
-- PostgreSQL database dump complete
--


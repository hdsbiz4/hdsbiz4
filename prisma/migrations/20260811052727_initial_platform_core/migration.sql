-- CreateTable
CREATE TABLE "master_data_types" (
    "id" UUID NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "remarks" TEXT,
    "module_code" VARCHAR(50) NOT NULL DEFAULT 'PLATFORM',
    "is_system" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_tenant_extendable" BOOLEAN NOT NULL DEFAULT false,
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "icon" VARCHAR(100),
    "color" CHAR(7),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "master_data_types_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_data_values" (
    "id" UUID NOT NULL,
    "master_data_type_id" UUID NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "remarks" TEXT,
    "is_system" BOOLEAN NOT NULL DEFAULT true,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "icon" VARCHAR(100),
    "color" CHAR(7),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "master_data_values_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organizations" (
    "id" UUID NOT NULL,
    "organization_status_id" UUID NOT NULL,
    "industry_id" UUID,
    "organization_code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "registration_number" VARCHAR(100),
    "tax_number" VARCHAR(100),
    "description" TEXT,
    "remarks" TEXT,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organizations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_configurations" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "default_currency_id" UUID NOT NULL,
    "default_language_id" UUID NOT NULL,
    "default_timezone_id" UUID NOT NULL,
    "default_country_id" UUID,
    "date_format_id" UUID NOT NULL,
    "time_format_id" UUID NOT NULL,
    "number_format_id" UUID NOT NULL,
    "week_start_day_id" UUID NOT NULL,
    "fiscal_year_start_month" SMALLINT NOT NULL,
    "fiscal_year_start_day" SMALLINT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_configurations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_addresses" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "address_type_id" UUID NOT NULL,
    "country_id" UUID NOT NULL,
    "state_id" UUID,
    "city_id" UUID,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "address_line_1" VARCHAR(200) NOT NULL,
    "address_line_2" VARCHAR(200),
    "building" VARCHAR(100),
    "floor" VARCHAR(50),
    "unit" VARCHAR(50),
    "street" VARCHAR(150),
    "area" VARCHAR(150),
    "landmark" VARCHAR(200),
    "postal_code" VARCHAR(20),
    "latitude" DECIMAL(10,8),
    "longitude" DECIMAL(11,8),
    "plus_code" VARCHAR(20),
    "map_label" VARCHAR(100),
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_billing" BOOLEAN NOT NULL DEFAULT false,
    "is_shipping" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_addresses_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_contacts" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "contact_type_id" UUID NOT NULL,
    "department_id" UUID,
    "designation_id" UUID,
    "first_name" VARCHAR(100) NOT NULL,
    "middle_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "display_name" VARCHAR(200) NOT NULL,
    "job_title" VARCHAR(150),
    "email" VARCHAR(255),
    "alternate_email" VARCHAR(255),
    "phone_country_code" VARCHAR(10),
    "mobile_number" VARCHAR(30),
    "alternate_mobile" VARCHAR(30),
    "landline_number" VARCHAR(30),
    "extension" VARCHAR(20),
    "website" VARCHAR(255),
    "linkedin_url" VARCHAR(255),
    "remarks" TEXT,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_billing_contact" BOOLEAN NOT NULL DEFAULT false,
    "is_support_contact" BOOLEAN NOT NULL DEFAULT false,
    "is_emergency_contact" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_contacts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_brandings" (
    "organization_id" UUID NOT NULL,
    "logo_url" VARCHAR(500),
    "icon_url" VARCHAR(500),
    "banner_url" VARCHAR(500),
    "cover_image_url" VARCHAR(500),
    "login_background_url" VARCHAR(500),
    "email_header_url" VARCHAR(500),
    "email_footer_url" VARCHAR(500),
    "report_header_url" VARCHAR(500),
    "report_footer_url" VARCHAR(500),
    "watermark_url" VARCHAR(500),
    "favicon_url" VARCHAR(500),
    "organization_slogan" VARCHAR(250),
    "primary_color" CHAR(7),
    "secondary_color" CHAR(7),
    "accent_color" CHAR(7),
    "font_family_id" UUID,
    "portal_theme_id" UUID,
    "welcome_message" VARCHAR(500),
    "copyright_text" VARCHAR(250),
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_custom_branding_enabled" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1
);

-- CreateTable
CREATE TABLE "organization_social_links" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "social_platform_id" UUID NOT NULL,
    "profile_name" VARCHAR(150),
    "display_name" VARCHAR(150),
    "username" VARCHAR(100),
    "profile_url" VARCHAR(500) NOT NULL,
    "icon_override_url" VARCHAR(500),
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_verified" BOOLEAN NOT NULL DEFAULT false,
    "is_public" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_social_links_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_bankings" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "bank_account_type_id" UUID NOT NULL,
    "currency_id" UUID NOT NULL,
    "country_id" UUID NOT NULL,
    "account_nickname" VARCHAR(100),
    "bank_name" VARCHAR(150) NOT NULL,
    "branch_name" VARCHAR(150),
    "branch_code" VARCHAR(50),
    "account_title" VARCHAR(200) NOT NULL,
    "account_number" VARCHAR(100) NOT NULL,
    "account_alias" VARCHAR(100),
    "iban" VARCHAR(50),
    "swift_code" VARCHAR(20),
    "bank_code" VARCHAR(30),
    "routing_number" VARCHAR(50),
    "bank_address" VARCHAR(300),
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "support_online_payments" BOOLEAN NOT NULL DEFAULT false,
    "supports_wire_transfer" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_bankings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_documents" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "document_type_id" UUID NOT NULL,
    "country_id" UUID,
    "document_status_id" UUID NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "document_description" TEXT,
    "document_number" VARCHAR(100),
    "issuing_authority" VARCHAR(200),
    "issue_date" DATE,
    "expiry_date" DATE,
    "file_name" VARCHAR(255) NOT NULL,
    "original_file_name" VARCHAR(255),
    "mime_type" VARCHAR(100),
    "file_extension" VARCHAR(20),
    "file_size" BIGINT,
    "checksum" VARCHAR(128),
    "storage_provider" VARCHAR(50),
    "storage_bucket" VARCHAR(100),
    "storage_path" VARCHAR(500) NOT NULL,
    "thumbnail_path" VARCHAR(500),
    "storage_object_id" VARCHAR(255),
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_verified" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_documents_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_subscriptions" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "subscription_plan_id" UUID NOT NULL,
    "billing_cycle_id" UUID NOT NULL,
    "subscription_status_id" UUID NOT NULL,
    "subscription_code" VARCHAR(50) NOT NULL,
    "subscription_name" VARCHAR(150) NOT NULL,
    "trial_start_date" DATE,
    "trial_end_date" DATE,
    "billing_customer_id" VARCHAR(150),
    "billing_subscription_id" VARCHAR(150),
    "subscription_start_date" DATE NOT NULL,
    "subscription_end_date" DATE,
    "renewal_date" DATE,
    "grace_period_end_date" DATE,
    "renewal_reminder_days" INTEGER,
    "cancellation_date" DATE,
    "max_users" INTEGER NOT NULL DEFAULT 0,
    "max_branches" INTEGER NOT NULL DEFAULT 0,
    "max_storage_bytes" BIGINT NOT NULL DEFAULT 0,
    "max_api_calls_per_day" INTEGER NOT NULL DEFAULT 0,
    "price" DECIMAL(18,2),
    "setup_fee" DECIMAL(18,2),
    "currency_code" VARCHAR(10),
    "license_key" VARCHAR(255),
    "activation_date" DATE,
    "features" JSONB,
    "remarks" TEXT,
    "is_trial" BOOLEAN NOT NULL DEFAULT false,
    "auto_renew" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "cancelled_at" DATE,
    "cancel_reason" VARCHAR(250),
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_subscriptions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_security" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "password_policy_id" UUID NOT NULL,
    "authentication_method_id" UUID NOT NULL,
    "mfa_policy_id" UUID NOT NULL,
    "allowed_mfa_methods" JSONB,
    "session_timeout_minutes" INTEGER NOT NULL DEFAULT 60,
    "max_concurrent_sessions" INTEGER NOT NULL DEFAULT 1,
    "remember_me_duration_days" INTEGER DEFAULT 30,
    "minimum_password_length" SMALLINT NOT NULL DEFAULT 8,
    "password_expiry_days" SMALLINT NOT NULL DEFAULT 90,
    "password_expiry_warning_days" SMALLINT NOT NULL DEFAULT 7,
    "password_history_count" SMALLINT NOT NULL DEFAULT 5,
    "require_uppercase" BOOLEAN NOT NULL DEFAULT true,
    "require_lowercase" BOOLEAN NOT NULL DEFAULT true,
    "require_numbers" BOOLEAN NOT NULL DEFAULT true,
    "require_special_characters" BOOLEAN NOT NULL DEFAULT true,
    "failed_login_attempts" SMALLINT NOT NULL DEFAULT 5,
    "account_lock_minutes" SMALLINT NOT NULL DEFAULT 30,
    "failed_login_reset_minutes" SMALLINT NOT NULL DEFAULT 30,
    "allow_ip_whitelist" BOOLEAN NOT NULL DEFAULT false,
    "trusted_ip_ranges" TEXT,
    "require_email_verification" BOOLEAN NOT NULL DEFAULT true,
    "require_phone_verification" BOOLEAN NOT NULL DEFAULT false,
    "require_mfa" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "remarks" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_security_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_integrations" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "integration_type_id" UUID NOT NULL,
    "integration_provider_id" UUID NOT NULL,
    "authentication_type_id" UUID NOT NULL,
    "integration_code" VARCHAR(50) NOT NULL,
    "integration_name" VARCHAR(150) NOT NULL,
    "provider_account_id" VARCHAR(150),
    "external_reference_id" VARCHAR(150),
    "endpoint_url" VARCHAR(500),
    "credentials_json" JSONB,
    "credential_reference" VARCHAR(255),
    "configuration_json" JSONB,
    "callback_url" VARCHAR(500),
    "webhook_secret" VARCHAR(255),
    "api_version" VARCHAR(50),
    "is_enabled" BOOLEAN NOT NULL DEFAULT true,
    "is_sandbox" BOOLEAN NOT NULL DEFAULT false,
    "environment_name" VARCHAR(50),
    "last_connected_at" TIMESTAMPTZ(6),
    "last_sync_at" TIMESTAMPTZ(6),
    "last_error_at" TIMESTAMPTZ(6),
    "last_error_message" TEXT,
    "sync_interval_minutes" INTEGER DEFAULT 60,
    "is_auto_sync_enabled" BOOLEAN NOT NULL DEFAULT true,
    "remarks" TEXT,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_integrations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "username" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "phone" VARCHAR(30),
    "password_hash" TEXT NOT NULL,
    "first_name" VARCHAR(100) NOT NULL,
    "middle_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "display_name" VARCHAR(200),
    "avatar_url" VARCHAR(500),
    "preferred_language_id" UUID,
    "is_email_verified" BOOLEAN NOT NULL DEFAULT false,
    "is_phone_verified" BOOLEAN NOT NULL DEFAULT false,
    "is_locked" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "last_login_at" TIMESTAMPTZ(6),
    "password_changed_at" TIMESTAMPTZ(6),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_profiles" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "gender_id" UUID,
    "marital_status_id" UUID,
    "nationality_id" UUID,
    "blood_group_id" UUID,
    "date_of_birth" DATE,
    "place_of_birth" VARCHAR(150),
    "national_id" VARCHAR(100),
    "passport_number" VARCHAR(100),
    "employee_code" VARCHAR(50),
    "joining_date" DATE,
    "emergency_contact_name" VARCHAR(200),
    "emergency_contact_phone" VARCHAR(30),
    "emergency_contact_relationship" VARCHAR(100),
    "biography" TEXT,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_profiles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "roles" (
    "id" UUID NOT NULL,
    "code" VARCHAR(50) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "remarks" TEXT,
    "role_type_id" UUID NOT NULL,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "icon" VARCHAR(100),
    "color" CHAR(7),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "roles_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "permissions" (
    "id" UUID NOT NULL,
    "code" VARCHAR(150) NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "remarks" TEXT,
    "module_id" UUID NOT NULL,
    "permission_group_id" UUID NOT NULL,
    "is_system" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "display_order" INTEGER NOT NULL DEFAULT 0,
    "icon" VARCHAR(100),
    "color" CHAR(7),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "role_permissions" (
    "id" UUID NOT NULL,
    "role_id" UUID NOT NULL,
    "permission_id" UUID NOT NULL,
    "is_allowed" BOOLEAN NOT NULL DEFAULT true,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "role_permissions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_users" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "role_id" UUID NOT NULL,
    "branch_id" UUID,
    "department_id" UUID,
    "employee_number" VARCHAR(50),
    "joining_date" DATE,
    "leaving_date" DATE,
    "is_owner" BOOLEAN NOT NULL DEFAULT false,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "password_history" (
    "id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "password_hash" VARCHAR(255) NOT NULL,
    "changed_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "change_reason_id" UUID,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "password_history_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "login_history" (
    "id" UUID NOT NULL,
    "organization_id" UUID,
    "user_id" UUID,
    "session_id" UUID,
    "username_or_email" VARCHAR(255) NOT NULL,
    "event_type_id" UUID NOT NULL,
    "failure_reason_id" UUID,
    "is_success" BOOLEAN NOT NULL DEFAULT false,
    "device_name" VARCHAR(150),
    "device_type" VARCHAR(50),
    "operating_system" VARCHAR(100),
    "browser" VARCHAR(100),
    "browser_version" VARCHAR(50),
    "ip_address" INET,
    "country" VARCHAR(100),
    "city" VARCHAR(100),
    "user_agent" TEXT,
    "occurred_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "login_history_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_sessions" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "session_type_id" UUID NOT NULL,
    "refresh_token_hash" VARCHAR(255) NOT NULL,
    "device_name" VARCHAR(150),
    "device_type" VARCHAR(50),
    "operating_system" VARCHAR(100),
    "browser" VARCHAR(100),
    "browser_version" VARCHAR(50),
    "ip_address" INET,
    "country" VARCHAR(100),
    "city" VARCHAR(100),
    "user_agent" TEXT,
    "login_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_activity_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expires_at" TIMESTAMPTZ(6) NOT NULL,
    "logout_at" TIMESTAMPTZ(6),
    "remember_me" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_revoked" BOOLEAN NOT NULL DEFAULT false,
    "revoked_reason_id" UUID,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_sessions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "api_keys" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID,
    "key_name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "key_prefix" VARCHAR(20) NOT NULL,
    "api_key_hash" VARCHAR(255) NOT NULL,
    "permissions" JSONB NOT NULL DEFAULT '[]',
    "environment_id" UUID,
    "issued_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expires_at" TIMESTAMPTZ(6),
    "last_used_at" TIMESTAMPTZ(6),
    "last_used_ip" INET,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_revoked" BOOLEAN NOT NULL DEFAULT false,
    "revoked_at" TIMESTAMPTZ(6),
    "revoked_reason_id" UUID,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "api_keys_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_preferences" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "language_id" UUID,
    "time_zone_id" UUID,
    "date_format_id" UUID,
    "time_format_id" UUID,
    "number_format_id" UUID,
    "currency_id" UUID,
    "theme_id" UUID,
    "startup_module_id" UUID,
    "startup_page" VARCHAR(200),
    "default_dashboard_id" UUID,
    "sidebar_collapsed" BOOLEAN NOT NULL DEFAULT false,
    "default_organization_id" UUID,
    "default_branch_id" UUID,
    "default_department_id" UUID,
    "default_location_id" UUID,
    "notification_preferences" JSONB NOT NULL DEFAULT '{}',
    "accessibility_preferences" JSONB NOT NULL DEFAULT '{}',
    "ui_preferences" JSONB NOT NULL DEFAULT '{}',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_preferences_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_mfa_devices" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "device_type_id" UUID NOT NULL,
    "device_name" VARCHAR(150) NOT NULL,
    "device_identifier" VARCHAR(255),
    "credential_id" TEXT,
    "public_key" TEXT,
    "secret_hash" VARCHAR(255),
    "is_verified" BOOLEAN NOT NULL DEFAULT false,
    "verified_at" TIMESTAMPTZ(6),
    "verified_by" UUID,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_backup" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_revoked" BOOLEAN NOT NULL DEFAULT false,
    "registered_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_used_at" TIMESTAMPTZ(6),
    "last_used_ip" INET,
    "expires_at" TIMESTAMPTZ(6),
    "revoked_at" TIMESTAMPTZ(6),
    "usage_counter" BIGINT NOT NULL DEFAULT 0,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_mfa_devices_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_identity_providers" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "provider_type_id" UUID NOT NULL,
    "provider_display_name" VARCHAR(150),
    "provider_user_id" VARCHAR(255) NOT NULL,
    "provider_email" VARCHAR(320),
    "provider_username" VARCHAR(255),
    "provider_tenant" VARCHAR(255),
    "provider_metadata" JSONB NOT NULL DEFAULT '{}',
    "sync_status_id" UUID,
    "is_primary" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "linked_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_login_at" TIMESTAMPTZ(6),
    "unlinked_at" TIMESTAMPTZ(6),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_identity_providers_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "user_recovery_codes" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "batch_id" UUID NOT NULL,
    "recovery_code_hash" VARCHAR(255) NOT NULL,
    "is_used" BOOLEAN NOT NULL DEFAULT false,
    "used_at" TIMESTAMPTZ(6),
    "used_ip" INET,
    "used_session_id" UUID,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "generated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expires_at" TIMESTAMPTZ(6),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "user_recovery_codes_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "organization_metadata" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "metadata_key" VARCHAR(150) NOT NULL,
    "metadata_value" TEXT,
    "value_type" VARCHAR(30) NOT NULL,
    "category" VARCHAR(100),
    "description" TEXT,
    "remarks" TEXT,
    "metadata_json" JSONB,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_encrypted" BOOLEAN NOT NULL DEFAULT false,
    "is_read_only" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "organization_metadata_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "audit_logs" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID,
    "api_key_id" UUID,
    "session_id" UUID,
    "event_code" VARCHAR(100) NOT NULL,
    "event_name" VARCHAR(200) NOT NULL,
    "module_name" VARCHAR(100) NOT NULL,
    "entity_name" VARCHAR(100) NOT NULL,
    "entity_id" UUID,
    "operation_id" UUID NOT NULL,
    "source_id" UUID,
    "severity_id" UUID,
    "old_values" JSONB,
    "new_values" JSONB,
    "changed_fields" JSONB,
    "additional_data" JSONB,
    "ip_address" INET,
    "user_agent" VARCHAR(1000),
    "request_id" VARCHAR(100),
    "correlation_id" VARCHAR(100),
    "is_successful" BOOLEAN NOT NULL DEFAULT true,
    "failure_reason" TEXT,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "audit_logs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notifications" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "user_id" UUID NOT NULL,
    "notification_type_id" UUID NOT NULL,
    "notification_priority_id" UUID NOT NULL,
    "notification_category_id" UUID,
    "notification_status_id" UUID NOT NULL,
    "notification_code" VARCHAR(50) NOT NULL,
    "notification_title" VARCHAR(250) NOT NULL,
    "notification_summary" VARCHAR(500),
    "notification_message" TEXT NOT NULL,
    "module_name" VARCHAR(100),
    "entity_name" VARCHAR(100),
    "entity_id" UUID,
    "action_label" VARCHAR(100),
    "action_url" VARCHAR(500),
    "scheduled_at" TIMESTAMPTZ(6),
    "expires_at" TIMESTAMPTZ(6),
    "is_read" BOOLEAN NOT NULL DEFAULT false,
    "read_at" TIMESTAMPTZ(6),
    "is_delivered" BOOLEAN NOT NULL DEFAULT false,
    "delivered_at" TIMESTAMPTZ(6),
    "payload" JSONB,
    "metadata" JSONB,
    "is_pinned" BOOLEAN NOT NULL DEFAULT false,
    "is_archived" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "notifications_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notification_deliveries" (
    "id" UUID NOT NULL,
    "notification_id" UUID NOT NULL,
    "channel_id" UUID NOT NULL,
    "status_id" UUID NOT NULL,
    "provider_id" UUID,
    "recipient_address" VARCHAR(500) NOT NULL,
    "recipient_name" VARCHAR(200),
    "subject" VARCHAR(500),
    "message" TEXT,
    "provider_message_id" VARCHAR(255),
    "provider_response" JSONB,
    "provider_error_code" VARCHAR(100),
    "provider_error_message" TEXT,
    "attempt_number" SMALLINT NOT NULL DEFAULT 1,
    "max_attempts" SMALLINT NOT NULL DEFAULT 3,
    "next_retry_at" TIMESTAMPTZ(6),
    "scheduled_at" TIMESTAMPTZ(6),
    "queued_at" TIMESTAMPTZ(6),
    "sent_at" TIMESTAMPTZ(6),
    "delivered_at" TIMESTAMPTZ(6),
    "failed_at" TIMESTAMPTZ(6),
    "template_code" VARCHAR(100),
    "payload" JSONB,
    "metadata" JSONB,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "notification_deliveries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_entities" (
    "id" UUID NOT NULL,
    "organization_id" UUID,
    "entity_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_entities_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_fields" (
    "id" UUID NOT NULL,
    "entity_id" UUID NOT NULL,
    "field_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "default_value" TEXT,
    "is_required" BOOLEAN NOT NULL DEFAULT false,
    "is_unique" BOOLEAN NOT NULL DEFAULT false,
    "is_searchable" BOOLEAN NOT NULL DEFAULT false,
    "is_read_only" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_fields_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_relationships" (
    "id" UUID NOT NULL,
    "source_entity_id" UUID NOT NULL,
    "target_entity_id" UUID NOT NULL,
    "relationship_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_relationships_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_forms" (
    "id" UUID NOT NULL,
    "entity_id" UUID NOT NULL,
    "form_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_forms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_form_sections" (
    "id" UUID NOT NULL,
    "form_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_form_sections_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_form_fields" (
    "id" UUID NOT NULL,
    "section_id" UUID NOT NULL,
    "field_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "label" VARCHAR(200),
    "placeholder" VARCHAR(300),
    "help_text" TEXT,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "column_span" INTEGER NOT NULL DEFAULT 12,
    "is_visible" BOOLEAN NOT NULL DEFAULT true,
    "is_required" BOOLEAN NOT NULL DEFAULT false,
    "is_read_only" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_form_fields_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_views" (
    "id" UUID NOT NULL,
    "entity_id" UUID NOT NULL,
    "view_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_views_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_view_columns" (
    "id" UUID NOT NULL,
    "view_id" UUID NOT NULL,
    "field_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "label" VARCHAR(200),
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_visible" BOOLEAN NOT NULL DEFAULT true,
    "width" INTEGER,
    "alignment_id" UUID,
    "is_sortable" BOOLEAN NOT NULL DEFAULT true,
    "sort_priority" INTEGER,
    "sort_direction_id" UUID,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_view_columns_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_workflows" (
    "id" UUID NOT NULL,
    "entity_id" UUID NOT NULL,
    "workflow_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_workflows_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_workflow_steps" (
    "id" UUID NOT NULL,
    "workflow_id" UUID NOT NULL,
    "step_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_initial" BOOLEAN NOT NULL DEFAULT false,
    "is_terminal" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_workflow_steps_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_workflow_transitions" (
    "id" UUID NOT NULL,
    "workflow_id" UUID NOT NULL,
    "source_step_id" UUID NOT NULL,
    "target_step_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_workflow_transitions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_workflow_conditions" (
    "id" UUID NOT NULL,
    "transition_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "field_code" VARCHAR(100) NOT NULL,
    "operator_code" VARCHAR(50) NOT NULL,
    "comparison_value" TEXT,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_workflow_conditions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metadata_workflow_actions" (
    "id" UUID NOT NULL,
    "transition_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "action_type_code" VARCHAR(100) NOT NULL,
    "configuration" JSONB NOT NULL,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "metadata_workflow_actions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "dashboards" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "dashboard_type_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "configuration_json" JSONB,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "dashboards_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "dashboard_widgets" (
    "id" UUID NOT NULL,
    "dashboard_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "widget_type_code" VARCHAR(100) NOT NULL,
    "configuration" JSONB NOT NULL,
    "position_x" INTEGER NOT NULL DEFAULT 0,
    "position_y" INTEGER NOT NULL DEFAULT 0,
    "width" INTEGER NOT NULL DEFAULT 1,
    "height" INTEGER NOT NULL DEFAULT 1,
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_visible" BOOLEAN NOT NULL DEFAULT true,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "dashboard_widgets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "menus" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "parent_id" UUID,
    "menu_type_id" UUID NOT NULL,
    "permission_id" UUID,
    "dashboard_id" UUID,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "icon" VARCHAR(100),
    "route" VARCHAR(500),
    "url" VARCHAR(1000),
    "sort_order" INTEGER NOT NULL DEFAULT 0,
    "is_visible" BOOLEAN NOT NULL DEFAULT true,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "configuration_json" JSONB,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "menus_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_flags" (
    "id" UUID NOT NULL,
    "organization_id" UUID NOT NULL,
    "code" VARCHAR(100) NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "display_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "default_enabled" BOOLEAN NOT NULL DEFAULT false,
    "is_enabled" BOOLEAN NOT NULL DEFAULT false,
    "is_system" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "configuration_json" JSONB,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL,
    "created_by" UUID,
    "updated_by" UUID,
    "deleted_at" TIMESTAMPTZ(6),
    "version" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "feature_flags_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "master_data_types_code_key" ON "master_data_types"("code");

-- CreateIndex
CREATE INDEX "idx_master_data_types_module_code" ON "master_data_types"("module_code");

-- CreateIndex
CREATE INDEX "idx_master_data_types_module_active" ON "master_data_types"("module_code", "is_active");

-- CreateIndex
CREATE INDEX "idx_master_data_types_display_name" ON "master_data_types"("display_order", "name");

-- CreateIndex
CREATE INDEX "idx_master_data_types_created_at" ON "master_data_types"("created_at");

-- CreateIndex
CREATE INDEX "idx_master_data_values_type" ON "master_data_values"("master_data_type_id");

-- CreateIndex
CREATE INDEX "idx_master_data_values_active" ON "master_data_values"("is_active");

-- CreateIndex
CREATE INDEX "idx_master_data_values_display_name" ON "master_data_values"("display_order", "name");

-- CreateIndex
CREATE UNIQUE INDEX "uq_master_data_values_type_code" ON "master_data_values"("master_data_type_id", "code");

-- CreateIndex
CREATE UNIQUE INDEX "organizations_organization_code_key" ON "organizations"("organization_code");

-- CreateIndex
CREATE INDEX "idx_organizations_status" ON "organizations"("organization_status_id");

-- CreateIndex
CREATE INDEX "idx_organizations_industry" ON "organizations"("industry_id");

-- CreateIndex
CREATE INDEX "idx_organizations_active" ON "organizations"("is_active");

-- CreateIndex
CREATE INDEX "idx_organizations_created_at" ON "organizations"("created_at");

-- CreateIndex
CREATE INDEX "idx_organizations_display_name" ON "organizations"("display_name");

-- CreateIndex
CREATE UNIQUE INDEX "organization_configurations_organization_id_key" ON "organization_configurations"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_active" ON "organization_configurations"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_created_at" ON "organization_configurations"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_currency" ON "organization_configurations"("default_currency_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_language" ON "organization_configurations"("default_language_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_timezone" ON "organization_configurations"("default_timezone_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_country" ON "organization_configurations"("default_country_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_date_format" ON "organization_configurations"("date_format_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_time_format" ON "organization_configurations"("time_format_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_number_format" ON "organization_configurations"("number_format_id");

-- CreateIndex
CREATE INDEX "idx_organization_configurations_week_start_day" ON "organization_configurations"("week_start_day_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_organization" ON "organization_addresses"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_address_type" ON "organization_addresses"("address_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_country" ON "organization_addresses"("country_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_state" ON "organization_addresses"("state_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_city" ON "organization_addresses"("city_id");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_active" ON "organization_addresses"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_primary" ON "organization_addresses"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_billing" ON "organization_addresses"("is_billing");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_shipping" ON "organization_addresses"("is_shipping");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_created_at" ON "organization_addresses"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_name" ON "organization_addresses"("name");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_org_active" ON "organization_addresses"("organization_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_organization_addresses_geo" ON "organization_addresses"("latitude", "longitude");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_addresses_code" ON "organization_addresses"("organization_id", "code");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_organization" ON "organization_contacts"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_contact_type" ON "organization_contacts"("contact_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_department" ON "organization_contacts"("department_id");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_designation" ON "organization_contacts"("designation_id");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_email" ON "organization_contacts"("email");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_mobile" ON "organization_contacts"("mobile_number");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_display_name" ON "organization_contacts"("display_name");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_active" ON "organization_contacts"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_primary" ON "organization_contacts"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_created_at" ON "organization_contacts"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_contacts_org_active" ON "organization_contacts"("organization_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "organization_brandings_organization_id_key" ON "organization_brandings"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_brandings_active" ON "organization_brandings"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_brandings_created_at" ON "organization_brandings"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_brandings_font" ON "organization_brandings"("font_family_id");

-- CreateIndex
CREATE INDEX "idx_organization_brandings_theme" ON "organization_brandings"("portal_theme_id");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_organization" ON "organization_social_links"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_platform" ON "organization_social_links"("social_platform_id");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_active" ON "organization_social_links"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_primary" ON "organization_social_links"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_public" ON "organization_social_links"("is_public");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_display_order" ON "organization_social_links"("display_order");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_created_at" ON "organization_social_links"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_social_links_org_active" ON "organization_social_links"("organization_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_social_platform" ON "organization_social_links"("organization_id", "social_platform_id");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_organization" ON "organization_bankings"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_account_type" ON "organization_bankings"("bank_account_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_currency" ON "organization_bankings"("currency_id");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_country" ON "organization_bankings"("country_id");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_primary" ON "organization_bankings"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_active" ON "organization_bankings"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_display_order" ON "organization_bankings"("display_order");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_created_at" ON "organization_bankings"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_bankings_org_active" ON "organization_bankings"("organization_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_bank_account" ON "organization_bankings"("organization_id", "account_number");

-- CreateIndex
CREATE INDEX "idx_organization_documents_organization" ON "organization_documents"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_documents_document_type" ON "organization_documents"("document_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_documents_country" ON "organization_documents"("country_id");

-- CreateIndex
CREATE INDEX "idx_organization_documents_status" ON "organization_documents"("document_status_id");

-- CreateIndex
CREATE INDEX "idx_organization_documents_active" ON "organization_documents"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_documents_primary" ON "organization_documents"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_documents_verified" ON "organization_documents"("is_verified");

-- CreateIndex
CREATE INDEX "idx_organization_documents_display_order" ON "organization_documents"("display_order");

-- CreateIndex
CREATE INDEX "idx_organization_documents_created_at" ON "organization_documents"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_documents_expiry" ON "organization_documents"("expiry_date");

-- CreateIndex
CREATE INDEX "idx_organization_documents_org_active" ON "organization_documents"("organization_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_documents_code" ON "organization_documents"("organization_id", "code");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_plan" ON "organization_subscriptions"("subscription_plan_id");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_billing_cycle" ON "organization_subscriptions"("billing_cycle_id");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_status" ON "organization_subscriptions"("subscription_status_id");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_active" ON "organization_subscriptions"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_trial" ON "organization_subscriptions"("is_trial");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_end_date" ON "organization_subscriptions"("subscription_end_date");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_renewal" ON "organization_subscriptions"("renewal_date");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_grace_period" ON "organization_subscriptions"("grace_period_end_date");

-- CreateIndex
CREATE INDEX "idx_organization_subscriptions_created_at" ON "organization_subscriptions"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_subscription" ON "organization_subscriptions"("organization_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_subscriptions_code" ON "organization_subscriptions"("organization_id", "subscription_code");

-- CreateIndex
CREATE INDEX "idx_organization_security_password_policy" ON "organization_security"("password_policy_id");

-- CreateIndex
CREATE INDEX "idx_organization_security_authentication_method" ON "organization_security"("authentication_method_id");

-- CreateIndex
CREATE INDEX "idx_organization_security_mfa_policy" ON "organization_security"("mfa_policy_id");

-- CreateIndex
CREATE INDEX "idx_organization_security_active" ON "organization_security"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_security_mfa_required" ON "organization_security"("require_mfa");

-- CreateIndex
CREATE INDEX "idx_organization_security_email_verification" ON "organization_security"("require_email_verification");

-- CreateIndex
CREATE INDEX "idx_organization_security_phone_verification" ON "organization_security"("require_phone_verification");

-- CreateIndex
CREATE INDEX "idx_organization_security_created_at" ON "organization_security"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_security" ON "organization_security"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_organization" ON "organization_integrations"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_type" ON "organization_integrations"("integration_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_provider" ON "organization_integrations"("integration_provider_id");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_authentication" ON "organization_integrations"("authentication_type_id");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_enabled" ON "organization_integrations"("is_enabled");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_sandbox" ON "organization_integrations"("is_sandbox");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_active" ON "organization_integrations"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_created_at" ON "organization_integrations"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_last_sync" ON "organization_integrations"("last_sync_at");

-- CreateIndex
CREATE INDEX "idx_organization_integrations_org_active" ON "organization_integrations"("organization_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_integrations_code" ON "organization_integrations"("organization_id", "integration_code");

-- CreateIndex
CREATE UNIQUE INDEX "uq_users_username" ON "users"("username");

-- CreateIndex
CREATE UNIQUE INDEX "uq_users_email" ON "users"("email");

-- CreateIndex
CREATE UNIQUE INDEX "uq_users_phone" ON "users"("phone");

-- CreateIndex
CREATE INDEX "idx_users_language" ON "users"("preferred_language_id");

-- CreateIndex
CREATE INDEX "idx_users_active" ON "users"("is_active");

-- CreateIndex
CREATE INDEX "idx_users_locked" ON "users"("is_locked");

-- CreateIndex
CREATE INDEX "idx_users_email_verified" ON "users"("is_email_verified");

-- CreateIndex
CREATE INDEX "idx_users_phone_verified" ON "users"("is_phone_verified");

-- CreateIndex
CREATE INDEX "idx_users_last_login" ON "users"("last_login_at");

-- CreateIndex
CREATE INDEX "idx_users_created_at" ON "users"("created_at");

-- CreateIndex
CREATE INDEX "idx_users_display_name" ON "users"("display_name");

-- CreateIndex
CREATE INDEX "idx_users_first_name" ON "users"("first_name");

-- CreateIndex
CREATE INDEX "idx_users_last_name" ON "users"("last_name");

-- CreateIndex
CREATE UNIQUE INDEX "uq_user_profiles_user" ON "user_profiles"("user_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_user_profiles_national_id" ON "user_profiles"("national_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_user_profiles_passport_number" ON "user_profiles"("passport_number");

-- CreateIndex
CREATE UNIQUE INDEX "uq_user_profiles_employee_code" ON "user_profiles"("employee_code");

-- CreateIndex
CREATE INDEX "idx_user_profiles_gender" ON "user_profiles"("gender_id");

-- CreateIndex
CREATE INDEX "idx_user_profiles_marital_status" ON "user_profiles"("marital_status_id");

-- CreateIndex
CREATE INDEX "idx_user_profiles_nationality" ON "user_profiles"("nationality_id");

-- CreateIndex
CREATE INDEX "idx_user_profiles_blood_group" ON "user_profiles"("blood_group_id");

-- CreateIndex
CREATE INDEX "idx_user_profiles_joining_date" ON "user_profiles"("joining_date");

-- CreateIndex
CREATE INDEX "idx_user_profiles_active" ON "user_profiles"("is_active");

-- CreateIndex
CREATE INDEX "idx_user_profiles_created_at" ON "user_profiles"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_roles_code" ON "roles"("code");

-- CreateIndex
CREATE INDEX "idx_roles_role_type" ON "roles"("role_type_id");

-- CreateIndex
CREATE INDEX "idx_roles_active" ON "roles"("is_active");

-- CreateIndex
CREATE INDEX "idx_roles_default" ON "roles"("is_default");

-- CreateIndex
CREATE INDEX "idx_roles_system" ON "roles"("is_system");

-- CreateIndex
CREATE INDEX "idx_roles_display_order" ON "roles"("display_order");

-- CreateIndex
CREATE INDEX "idx_roles_name" ON "roles"("name");

-- CreateIndex
CREATE INDEX "idx_roles_created_at" ON "roles"("created_at");

-- CreateIndex
CREATE INDEX "idx_roles_role_type_active" ON "roles"("role_type_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_permissions_code" ON "permissions"("code");

-- CreateIndex
CREATE INDEX "idx_permissions_module" ON "permissions"("module_id");

-- CreateIndex
CREATE INDEX "idx_permissions_group" ON "permissions"("permission_group_id");

-- CreateIndex
CREATE INDEX "idx_permissions_active" ON "permissions"("is_active");

-- CreateIndex
CREATE INDEX "idx_permissions_system" ON "permissions"("is_system");

-- CreateIndex
CREATE INDEX "idx_permissions_display_order" ON "permissions"("display_order");

-- CreateIndex
CREATE INDEX "idx_permissions_name" ON "permissions"("name");

-- CreateIndex
CREATE INDEX "idx_permissions_created_at" ON "permissions"("created_at");

-- CreateIndex
CREATE INDEX "idx_permissions_module_active" ON "permissions"("module_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_permissions_group_active" ON "permissions"("permission_group_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_role_permissions_role" ON "role_permissions"("role_id");

-- CreateIndex
CREATE INDEX "idx_role_permissions_permission" ON "role_permissions"("permission_id");

-- CreateIndex
CREATE INDEX "idx_role_permissions_allowed" ON "role_permissions"("is_allowed");

-- CreateIndex
CREATE INDEX "idx_role_permissions_active" ON "role_permissions"("is_active");

-- CreateIndex
CREATE INDEX "idx_role_permissions_created_at" ON "role_permissions"("created_at");

-- CreateIndex
CREATE INDEX "idx_role_permissions_role_active" ON "role_permissions"("role_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_role_permissions_permission_active" ON "role_permissions"("permission_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_role_permissions_role_permission" ON "role_permissions"("role_id", "permission_id");

-- CreateIndex
CREATE INDEX "idx_organization_users_organization" ON "organization_users"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_users_user" ON "organization_users"("user_id");

-- CreateIndex
CREATE INDEX "idx_organization_users_role" ON "organization_users"("role_id");

-- CreateIndex
CREATE INDEX "idx_organization_users_active" ON "organization_users"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_users_owner" ON "organization_users"("is_owner");

-- CreateIndex
CREATE INDEX "idx_organization_users_primary" ON "organization_users"("is_primary");

-- CreateIndex
CREATE INDEX "idx_organization_users_joining_date" ON "organization_users"("joining_date");

-- CreateIndex
CREATE INDEX "idx_organization_users_created_at" ON "organization_users"("created_at");

-- CreateIndex
CREATE INDEX "idx_organization_users_org_active" ON "organization_users"("organization_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_organization_users_user_active" ON "organization_users"("user_id", "is_active");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_users_org_user" ON "organization_users"("organization_id", "user_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_users_employee_number" ON "organization_users"("organization_id", "employee_number");

-- CreateIndex
CREATE INDEX "idx_password_history_user" ON "password_history"("user_id");

-- CreateIndex
CREATE INDEX "idx_password_history_changed_at" ON "password_history"("changed_at");

-- CreateIndex
CREATE INDEX "idx_password_history_user_changed" ON "password_history"("user_id", "changed_at");

-- CreateIndex
CREATE INDEX "idx_password_history_change_reason" ON "password_history"("change_reason_id");

-- CreateIndex
CREATE INDEX "idx_login_history_organization" ON "login_history"("organization_id");

-- CreateIndex
CREATE INDEX "idx_login_history_user" ON "login_history"("user_id");

-- CreateIndex
CREATE INDEX "idx_login_history_session" ON "login_history"("session_id");

-- CreateIndex
CREATE INDEX "idx_login_history_event_type" ON "login_history"("event_type_id");

-- CreateIndex
CREATE INDEX "idx_login_history_failure_reason" ON "login_history"("failure_reason_id");

-- CreateIndex
CREATE INDEX "idx_login_history_success" ON "login_history"("is_success");

-- CreateIndex
CREATE INDEX "idx_login_history_occurred_at" ON "login_history"("occurred_at");

-- CreateIndex
CREATE INDEX "idx_login_history_ip" ON "login_history"("ip_address");

-- CreateIndex
CREATE INDEX "idx_login_history_user_occurred" ON "login_history"("user_id", "occurred_at");

-- CreateIndex
CREATE INDEX "idx_login_history_org_occurred" ON "login_history"("organization_id", "occurred_at");

-- CreateIndex
CREATE INDEX "idx_user_sessions_organization" ON "user_sessions"("organization_id");

-- CreateIndex
CREATE INDEX "idx_user_sessions_user" ON "user_sessions"("user_id");

-- CreateIndex
CREATE INDEX "idx_user_sessions_session_type" ON "user_sessions"("session_type_id");

-- CreateIndex
CREATE INDEX "idx_user_sessions_active" ON "user_sessions"("is_active");

-- CreateIndex
CREATE INDEX "idx_user_sessions_revoked" ON "user_sessions"("is_revoked");

-- CreateIndex
CREATE INDEX "idx_user_sessions_expires" ON "user_sessions"("expires_at");

-- CreateIndex
CREATE INDEX "idx_user_sessions_login" ON "user_sessions"("login_at");

-- CreateIndex
CREATE INDEX "idx_user_sessions_user_active" ON "user_sessions"("user_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_user_sessions_org_active" ON "user_sessions"("organization_id", "is_active");

-- CreateIndex
CREATE INDEX "idx_user_sessions_ip" ON "user_sessions"("ip_address");

-- CreateIndex
CREATE INDEX "idx_api_keys_organization" ON "api_keys"("organization_id");

-- CreateIndex
CREATE INDEX "idx_api_keys_user" ON "api_keys"("user_id");

-- CreateIndex
CREATE INDEX "idx_api_keys_prefix" ON "api_keys"("key_prefix");

-- CreateIndex
CREATE INDEX "idx_api_keys_environment" ON "api_keys"("environment_id");

-- CreateIndex
CREATE INDEX "idx_api_keys_active" ON "api_keys"("is_active");

-- CreateIndex
CREATE INDEX "idx_api_keys_revoked" ON "api_keys"("is_revoked");

-- CreateIndex
CREATE INDEX "idx_api_keys_expires" ON "api_keys"("expires_at");

-- CreateIndex
CREATE INDEX "idx_api_keys_last_used" ON "api_keys"("last_used_at");

-- CreateIndex
CREATE UNIQUE INDEX "uk_api_keys_hash" ON "api_keys"("api_key_hash");

-- CreateIndex
CREATE UNIQUE INDEX "uk_user_preferences_user" ON "user_preferences"("user_id");

-- CreateIndex
CREATE INDEX "idx_user_preferences_organization" ON "user_preferences"("organization_id");

-- CreateIndex
CREATE INDEX "idx_user_preferences_theme" ON "user_preferences"("theme_id");

-- CreateIndex
CREATE INDEX "idx_user_preferences_language" ON "user_preferences"("language_id");

-- CreateIndex
CREATE INDEX "idx_user_preferences_timezone" ON "user_preferences"("time_zone_id");

-- CreateIndex
CREATE INDEX "idx_user_preferences_startup_module" ON "user_preferences"("startup_module_id");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_org" ON "user_mfa_devices"("organization_id");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_user" ON "user_mfa_devices"("user_id");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_type" ON "user_mfa_devices"("device_type_id");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_active" ON "user_mfa_devices"("is_active");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_verified" ON "user_mfa_devices"("is_verified");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_primary" ON "user_mfa_devices"("is_primary");

-- CreateIndex
CREATE INDEX "idx_user_mfa_devices_last_used" ON "user_mfa_devices"("last_used_at");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_org" ON "user_identity_providers"("organization_id");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_user" ON "user_identity_providers"("user_id");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_provider" ON "user_identity_providers"("provider_type_id");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_sync_status" ON "user_identity_providers"("sync_status_id");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_active" ON "user_identity_providers"("is_active");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_primary" ON "user_identity_providers"("is_primary");

-- CreateIndex
CREATE INDEX "idx_user_identity_providers_last_login" ON "user_identity_providers"("last_login_at");

-- CreateIndex
CREATE UNIQUE INDEX "uk_user_identity_provider" ON "user_identity_providers"("provider_type_id", "provider_user_id");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_org" ON "user_recovery_codes"("organization_id");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_user" ON "user_recovery_codes"("user_id");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_batch" ON "user_recovery_codes"("batch_id");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_session" ON "user_recovery_codes"("used_session_id");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_active" ON "user_recovery_codes"("is_active");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_used" ON "user_recovery_codes"("is_used");

-- CreateIndex
CREATE INDEX "idx_user_recovery_codes_generated" ON "user_recovery_codes"("generated_at");

-- CreateIndex
CREATE UNIQUE INDEX "uk_user_recovery_code_hash" ON "user_recovery_codes"("recovery_code_hash");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_organization" ON "organization_metadata"("organization_id");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_key" ON "organization_metadata"("metadata_key");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_category" ON "organization_metadata"("category");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_value_type" ON "organization_metadata"("value_type");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_active" ON "organization_metadata"("is_active");

-- CreateIndex
CREATE INDEX "idx_organization_metadata_created_at" ON "organization_metadata"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_organization_metadata_key" ON "organization_metadata"("organization_id", "metadata_key");

-- CreateIndex
CREATE INDEX "idx_audit_logs_organization" ON "audit_logs"("organization_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_user" ON "audit_logs"("user_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_api_key" ON "audit_logs"("api_key_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_session" ON "audit_logs"("session_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_operation" ON "audit_logs"("operation_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_source" ON "audit_logs"("source_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_severity" ON "audit_logs"("severity_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_entity_name" ON "audit_logs"("entity_name");

-- CreateIndex
CREATE INDEX "idx_audit_logs_entity_id" ON "audit_logs"("entity_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_module" ON "audit_logs"("module_name");

-- CreateIndex
CREATE INDEX "idx_audit_logs_event_code" ON "audit_logs"("event_code");

-- CreateIndex
CREATE INDEX "idx_audit_logs_request" ON "audit_logs"("request_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_correlation" ON "audit_logs"("correlation_id");

-- CreateIndex
CREATE INDEX "idx_audit_logs_success" ON "audit_logs"("is_successful");

-- CreateIndex
CREATE INDEX "idx_audit_logs_created_at" ON "audit_logs"("created_at");

-- CreateIndex
CREATE INDEX "idx_audit_logs_org_created" ON "audit_logs"("organization_id", "created_at");

-- CreateIndex
CREATE INDEX "idx_notifications_organization" ON "notifications"("organization_id");

-- CreateIndex
CREATE INDEX "idx_notifications_user" ON "notifications"("user_id");

-- CreateIndex
CREATE INDEX "idx_notifications_type" ON "notifications"("notification_type_id");

-- CreateIndex
CREATE INDEX "idx_notifications_priority" ON "notifications"("notification_priority_id");

-- CreateIndex
CREATE INDEX "idx_notifications_category" ON "notifications"("notification_category_id");

-- CreateIndex
CREATE INDEX "idx_notifications_status" ON "notifications"("notification_status_id");

-- CreateIndex
CREATE INDEX "idx_notifications_read" ON "notifications"("is_read");

-- CreateIndex
CREATE INDEX "idx_notifications_delivered" ON "notifications"("is_delivered");

-- CreateIndex
CREATE INDEX "idx_notifications_pinned" ON "notifications"("is_pinned");

-- CreateIndex
CREATE INDEX "idx_notifications_archived" ON "notifications"("is_archived");

-- CreateIndex
CREATE INDEX "idx_notifications_active" ON "notifications"("is_active");

-- CreateIndex
CREATE INDEX "idx_notifications_scheduled" ON "notifications"("scheduled_at");

-- CreateIndex
CREATE INDEX "idx_notifications_expiry" ON "notifications"("expires_at");

-- CreateIndex
CREATE INDEX "idx_notifications_created_at" ON "notifications"("created_at");

-- CreateIndex
CREATE INDEX "idx_notifications_org_user" ON "notifications"("organization_id", "user_id");

-- CreateIndex
CREATE INDEX "idx_notifications_org_read" ON "notifications"("organization_id", "is_read");

-- CreateIndex
CREATE INDEX "idx_notifications_entity" ON "notifications"("module_name", "entity_name", "entity_id");

-- CreateIndex
CREATE UNIQUE INDEX "uq_notifications_code" ON "notifications"("organization_id", "notification_code");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_notification" ON "notification_deliveries"("notification_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_channel" ON "notification_deliveries"("channel_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_status" ON "notification_deliveries"("status_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_provider" ON "notification_deliveries"("provider_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_recipient" ON "notification_deliveries"("recipient_address");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_provider_message" ON "notification_deliveries"("provider_message_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_next_retry" ON "notification_deliveries"("next_retry_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_scheduled" ON "notification_deliveries"("scheduled_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_sent" ON "notification_deliveries"("sent_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_delivered" ON "notification_deliveries"("delivered_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_failed" ON "notification_deliveries"("failed_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_active" ON "notification_deliveries"("is_active");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_created_at" ON "notification_deliveries"("created_at");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_notification_channel" ON "notification_deliveries"("notification_id", "channel_id");

-- CreateIndex
CREATE INDEX "idx_notification_deliveries_status_retry" ON "notification_deliveries"("status_id", "next_retry_at");

-- CreateIndex
CREATE INDEX "idx_metadata_entities_organization" ON "metadata_entities"("organization_id");

-- CreateIndex
CREATE INDEX "idx_metadata_entities_entity_type" ON "metadata_entities"("entity_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_entities_system" ON "metadata_entities"("is_system");

-- CreateIndex
CREATE INDEX "idx_metadata_entities_active" ON "metadata_entities"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_entities_created_at" ON "metadata_entities"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_entities_organization_code" ON "metadata_entities"("organization_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_entity" ON "metadata_fields"("entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_type" ON "metadata_fields"("field_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_system" ON "metadata_fields"("is_system");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_active" ON "metadata_fields"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_sort_order" ON "metadata_fields"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_fields_created_at" ON "metadata_fields"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_fields_entity_code" ON "metadata_fields"("entity_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_source" ON "metadata_relationships"("source_entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_target" ON "metadata_relationships"("target_entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_type" ON "metadata_relationships"("relationship_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_system" ON "metadata_relationships"("is_system");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_active" ON "metadata_relationships"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_relationships_created_at" ON "metadata_relationships"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_relationships_source_target_code" ON "metadata_relationships"("source_entity_id", "target_entity_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_entity" ON "metadata_forms"("entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_type" ON "metadata_forms"("form_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_default" ON "metadata_forms"("is_default");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_system" ON "metadata_forms"("is_system");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_active" ON "metadata_forms"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_sort_order" ON "metadata_forms"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_forms_created_at" ON "metadata_forms"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_forms_entity_code" ON "metadata_forms"("entity_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_form_sections_form" ON "metadata_form_sections"("form_id");

-- CreateIndex
CREATE INDEX "idx_metadata_form_sections_active" ON "metadata_form_sections"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_form_sections_order" ON "metadata_form_sections"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_form_sections_created_at" ON "metadata_form_sections"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_form_sections_form_code" ON "metadata_form_sections"("form_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_form_fields_section" ON "metadata_form_fields"("section_id");

-- CreateIndex
CREATE INDEX "idx_metadata_form_fields_field" ON "metadata_form_fields"("field_id");

-- CreateIndex
CREATE INDEX "idx_metadata_form_fields_active" ON "metadata_form_fields"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_form_fields_order" ON "metadata_form_fields"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_form_fields_created_at" ON "metadata_form_fields"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_form_fields_section_code" ON "metadata_form_fields"("section_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_views_entity" ON "metadata_views"("entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_views_view_type" ON "metadata_views"("view_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_views_default" ON "metadata_views"("is_default");

-- CreateIndex
CREATE INDEX "idx_metadata_views_active" ON "metadata_views"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_views_created_at" ON "metadata_views"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_views_entity_code" ON "metadata_views"("entity_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_view" ON "metadata_view_columns"("view_id");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_field" ON "metadata_view_columns"("field_id");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_alignment" ON "metadata_view_columns"("alignment_id");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_sort_direction" ON "metadata_view_columns"("sort_direction_id");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_visible" ON "metadata_view_columns"("is_visible");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_active" ON "metadata_view_columns"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_view_columns_sort_order" ON "metadata_view_columns"("sort_order");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_view_columns_view_code" ON "metadata_view_columns"("view_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflows_entity" ON "metadata_workflows"("entity_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflows_workflow_type" ON "metadata_workflows"("workflow_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflows_default" ON "metadata_workflows"("is_default");

-- CreateIndex
CREATE INDEX "idx_metadata_workflows_active" ON "metadata_workflows"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_workflows_created_at" ON "metadata_workflows"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_workflows_entity_code" ON "metadata_workflows"("entity_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_workflow" ON "metadata_workflow_steps"("workflow_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_step_type" ON "metadata_workflow_steps"("step_type_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_sort_order" ON "metadata_workflow_steps"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_initial" ON "metadata_workflow_steps"("is_initial");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_terminal" ON "metadata_workflow_steps"("is_terminal");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_active" ON "metadata_workflow_steps"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_steps_created_at" ON "metadata_workflow_steps"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_workflow_steps_workflow_code" ON "metadata_workflow_steps"("workflow_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_workflow" ON "metadata_workflow_transitions"("workflow_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_source_step" ON "metadata_workflow_transitions"("source_step_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_target_step" ON "metadata_workflow_transitions"("target_step_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_sort_order" ON "metadata_workflow_transitions"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_active" ON "metadata_workflow_transitions"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_transitions_created_at" ON "metadata_workflow_transitions"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_workflow_transitions_workflow_code" ON "metadata_workflow_transitions"("workflow_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_transition" ON "metadata_workflow_conditions"("transition_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_field" ON "metadata_workflow_conditions"("field_code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_operator" ON "metadata_workflow_conditions"("operator_code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_sort_order" ON "metadata_workflow_conditions"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_active" ON "metadata_workflow_conditions"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_conditions_created_at" ON "metadata_workflow_conditions"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_workflow_conditions_transition_code" ON "metadata_workflow_conditions"("transition_id", "code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_actions_transition" ON "metadata_workflow_actions"("transition_id");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_actions_action_type" ON "metadata_workflow_actions"("action_type_code");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_actions_sort_order" ON "metadata_workflow_actions"("sort_order");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_actions_active" ON "metadata_workflow_actions"("is_active");

-- CreateIndex
CREATE INDEX "idx_metadata_workflow_actions_created_at" ON "metadata_workflow_actions"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_metadata_workflow_actions_transition_code" ON "metadata_workflow_actions"("transition_id", "code");

-- CreateIndex
CREATE INDEX "idx_dashboards_organization" ON "dashboards"("organization_id");

-- CreateIndex
CREATE INDEX "idx_dashboards_dashboard_type" ON "dashboards"("dashboard_type_id");

-- CreateIndex
CREATE INDEX "idx_dashboards_default" ON "dashboards"("is_default");

-- CreateIndex
CREATE INDEX "idx_dashboards_active" ON "dashboards"("is_active");

-- CreateIndex
CREATE INDEX "idx_dashboards_created_at" ON "dashboards"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_dashboards_organization_code" ON "dashboards"("organization_id", "code");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_dashboard" ON "dashboard_widgets"("dashboard_id");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_widget_type" ON "dashboard_widgets"("widget_type_code");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_sort_order" ON "dashboard_widgets"("sort_order");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_visible" ON "dashboard_widgets"("is_visible");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_active" ON "dashboard_widgets"("is_active");

-- CreateIndex
CREATE INDEX "idx_dashboard_widgets_created_at" ON "dashboard_widgets"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_dashboard_widgets_dashboard_code" ON "dashboard_widgets"("dashboard_id", "code");

-- CreateIndex
CREATE INDEX "idx_menus_organization" ON "menus"("organization_id");

-- CreateIndex
CREATE INDEX "idx_menus_parent" ON "menus"("parent_id");

-- CreateIndex
CREATE INDEX "idx_menus_menu_type" ON "menus"("menu_type_id");

-- CreateIndex
CREATE INDEX "idx_menus_permission" ON "menus"("permission_id");

-- CreateIndex
CREATE INDEX "idx_menus_dashboard" ON "menus"("dashboard_id");

-- CreateIndex
CREATE INDEX "idx_menus_organization_parent_sort" ON "menus"("organization_id", "parent_id", "sort_order");

-- CreateIndex
CREATE INDEX "idx_menus_visible" ON "menus"("is_visible");

-- CreateIndex
CREATE INDEX "idx_menus_system" ON "menus"("is_system");

-- CreateIndex
CREATE INDEX "idx_menus_active" ON "menus"("is_active");

-- CreateIndex
CREATE INDEX "idx_menus_created_at" ON "menus"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_menus_organization_code" ON "menus"("organization_id", "code");

-- CreateIndex
CREATE INDEX "idx_feature_flags_organization" ON "feature_flags"("organization_id");

-- CreateIndex
CREATE INDEX "idx_feature_flags_system" ON "feature_flags"("is_system");

-- CreateIndex
CREATE INDEX "idx_feature_flags_active" ON "feature_flags"("is_active");

-- CreateIndex
CREATE INDEX "idx_feature_flags_created_at" ON "feature_flags"("created_at");

-- CreateIndex
CREATE UNIQUE INDEX "uq_feature_flags_organization_code" ON "feature_flags"("organization_id", "code");

-- AddForeignKey
ALTER TABLE "master_data_values" ADD CONSTRAINT "master_data_values_master_data_type_id_fkey" FOREIGN KEY ("master_data_type_id") REFERENCES "master_data_types"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organizations" ADD CONSTRAINT "organizations_organization_status_id_fkey" FOREIGN KEY ("organization_status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organizations" ADD CONSTRAINT "organizations_industry_id_fkey" FOREIGN KEY ("industry_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_default_currency_id_fkey" FOREIGN KEY ("default_currency_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_default_language_id_fkey" FOREIGN KEY ("default_language_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_default_timezone_id_fkey" FOREIGN KEY ("default_timezone_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_default_country_id_fkey" FOREIGN KEY ("default_country_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_date_format_id_fkey" FOREIGN KEY ("date_format_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_time_format_id_fkey" FOREIGN KEY ("time_format_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_number_format_id_fkey" FOREIGN KEY ("number_format_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_configurations" ADD CONSTRAINT "organization_configurations_week_start_day_id_fkey" FOREIGN KEY ("week_start_day_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_addresses" ADD CONSTRAINT "organization_addresses_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_addresses" ADD CONSTRAINT "organization_addresses_address_type_id_fkey" FOREIGN KEY ("address_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_addresses" ADD CONSTRAINT "organization_addresses_country_id_fkey" FOREIGN KEY ("country_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_addresses" ADD CONSTRAINT "organization_addresses_state_id_fkey" FOREIGN KEY ("state_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_addresses" ADD CONSTRAINT "organization_addresses_city_id_fkey" FOREIGN KEY ("city_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_contacts" ADD CONSTRAINT "organization_contacts_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_contacts" ADD CONSTRAINT "organization_contacts_contact_type_id_fkey" FOREIGN KEY ("contact_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_contacts" ADD CONSTRAINT "organization_contacts_department_id_fkey" FOREIGN KEY ("department_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_contacts" ADD CONSTRAINT "organization_contacts_designation_id_fkey" FOREIGN KEY ("designation_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_brandings" ADD CONSTRAINT "organization_brandings_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_brandings" ADD CONSTRAINT "organization_brandings_font_family_id_fkey" FOREIGN KEY ("font_family_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_brandings" ADD CONSTRAINT "organization_brandings_portal_theme_id_fkey" FOREIGN KEY ("portal_theme_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_social_links" ADD CONSTRAINT "organization_social_links_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_social_links" ADD CONSTRAINT "organization_social_links_social_platform_id_fkey" FOREIGN KEY ("social_platform_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_bankings" ADD CONSTRAINT "organization_bankings_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_bankings" ADD CONSTRAINT "organization_bankings_bank_account_type_id_fkey" FOREIGN KEY ("bank_account_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_bankings" ADD CONSTRAINT "organization_bankings_currency_id_fkey" FOREIGN KEY ("currency_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_bankings" ADD CONSTRAINT "organization_bankings_country_id_fkey" FOREIGN KEY ("country_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_documents" ADD CONSTRAINT "organization_documents_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_documents" ADD CONSTRAINT "organization_documents_document_type_id_fkey" FOREIGN KEY ("document_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_documents" ADD CONSTRAINT "organization_documents_country_id_fkey" FOREIGN KEY ("country_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_documents" ADD CONSTRAINT "organization_documents_document_status_id_fkey" FOREIGN KEY ("document_status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_subscriptions" ADD CONSTRAINT "organization_subscriptions_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_subscriptions" ADD CONSTRAINT "organization_subscriptions_subscription_plan_id_fkey" FOREIGN KEY ("subscription_plan_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_subscriptions" ADD CONSTRAINT "organization_subscriptions_billing_cycle_id_fkey" FOREIGN KEY ("billing_cycle_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_subscriptions" ADD CONSTRAINT "organization_subscriptions_subscription_status_id_fkey" FOREIGN KEY ("subscription_status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_security" ADD CONSTRAINT "organization_security_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_security" ADD CONSTRAINT "organization_security_password_policy_id_fkey" FOREIGN KEY ("password_policy_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_security" ADD CONSTRAINT "organization_security_authentication_method_id_fkey" FOREIGN KEY ("authentication_method_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_security" ADD CONSTRAINT "organization_security_mfa_policy_id_fkey" FOREIGN KEY ("mfa_policy_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_integrations" ADD CONSTRAINT "organization_integrations_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_integrations" ADD CONSTRAINT "organization_integrations_integration_type_id_fkey" FOREIGN KEY ("integration_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_integrations" ADD CONSTRAINT "organization_integrations_integration_provider_id_fkey" FOREIGN KEY ("integration_provider_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_integrations" ADD CONSTRAINT "organization_integrations_authentication_type_id_fkey" FOREIGN KEY ("authentication_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_preferred_language_id_fkey" FOREIGN KEY ("preferred_language_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profiles" ADD CONSTRAINT "user_profiles_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profiles" ADD CONSTRAINT "user_profiles_gender_id_fkey" FOREIGN KEY ("gender_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profiles" ADD CONSTRAINT "user_profiles_marital_status_id_fkey" FOREIGN KEY ("marital_status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profiles" ADD CONSTRAINT "user_profiles_nationality_id_fkey" FOREIGN KEY ("nationality_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_profiles" ADD CONSTRAINT "user_profiles_blood_group_id_fkey" FOREIGN KEY ("blood_group_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "roles" ADD CONSTRAINT "roles_role_type_id_fkey" FOREIGN KEY ("role_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "permissions" ADD CONSTRAINT "permissions_module_id_fkey" FOREIGN KEY ("module_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "permissions" ADD CONSTRAINT "permissions_permission_group_id_fkey" FOREIGN KEY ("permission_group_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_role_id_fkey" FOREIGN KEY ("role_id") REFERENCES "roles"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "role_permissions" ADD CONSTRAINT "role_permissions_permission_id_fkey" FOREIGN KEY ("permission_id") REFERENCES "permissions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_users" ADD CONSTRAINT "organization_users_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_users" ADD CONSTRAINT "organization_users_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_users" ADD CONSTRAINT "organization_users_role_id_fkey" FOREIGN KEY ("role_id") REFERENCES "roles"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "password_history" ADD CONSTRAINT "password_history_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "password_history" ADD CONSTRAINT "password_history_change_reason_id_fkey" FOREIGN KEY ("change_reason_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "login_history" ADD CONSTRAINT "login_history_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "login_history" ADD CONSTRAINT "login_history_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "login_history" ADD CONSTRAINT "login_history_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "user_sessions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "login_history" ADD CONSTRAINT "login_history_event_type_id_fkey" FOREIGN KEY ("event_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "login_history" ADD CONSTRAINT "login_history_failure_reason_id_fkey" FOREIGN KEY ("failure_reason_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_sessions" ADD CONSTRAINT "user_sessions_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_sessions" ADD CONSTRAINT "user_sessions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_sessions" ADD CONSTRAINT "user_sessions_session_type_id_fkey" FOREIGN KEY ("session_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_sessions" ADD CONSTRAINT "user_sessions_revoked_reason_id_fkey" FOREIGN KEY ("revoked_reason_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "api_keys" ADD CONSTRAINT "api_keys_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "api_keys" ADD CONSTRAINT "api_keys_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "api_keys" ADD CONSTRAINT "api_keys_environment_id_fkey" FOREIGN KEY ("environment_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "api_keys" ADD CONSTRAINT "api_keys_revoked_reason_id_fkey" FOREIGN KEY ("revoked_reason_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_language_id_fkey" FOREIGN KEY ("language_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_time_zone_id_fkey" FOREIGN KEY ("time_zone_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_date_format_id_fkey" FOREIGN KEY ("date_format_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_time_format_id_fkey" FOREIGN KEY ("time_format_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_number_format_id_fkey" FOREIGN KEY ("number_format_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_currency_id_fkey" FOREIGN KEY ("currency_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_preferences" ADD CONSTRAINT "user_preferences_theme_id_fkey" FOREIGN KEY ("theme_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_mfa_devices" ADD CONSTRAINT "user_mfa_devices_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_mfa_devices" ADD CONSTRAINT "user_mfa_devices_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_mfa_devices" ADD CONSTRAINT "user_mfa_devices_device_type_id_fkey" FOREIGN KEY ("device_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_identity_providers" ADD CONSTRAINT "user_identity_providers_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_identity_providers" ADD CONSTRAINT "user_identity_providers_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_identity_providers" ADD CONSTRAINT "user_identity_providers_provider_type_id_fkey" FOREIGN KEY ("provider_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_identity_providers" ADD CONSTRAINT "user_identity_providers_sync_status_id_fkey" FOREIGN KEY ("sync_status_id") REFERENCES "master_data_values"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_recovery_codes" ADD CONSTRAINT "user_recovery_codes_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_recovery_codes" ADD CONSTRAINT "user_recovery_codes_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "user_recovery_codes" ADD CONSTRAINT "user_recovery_codes_used_session_id_fkey" FOREIGN KEY ("used_session_id") REFERENCES "user_sessions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "organization_metadata" ADD CONSTRAINT "organization_metadata_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_api_key_id_fkey" FOREIGN KEY ("api_key_id") REFERENCES "api_keys"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_session_id_fkey" FOREIGN KEY ("session_id") REFERENCES "user_sessions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_operation_id_fkey" FOREIGN KEY ("operation_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_source_id_fkey" FOREIGN KEY ("source_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "audit_logs" ADD CONSTRAINT "audit_logs_severity_id_fkey" FOREIGN KEY ("severity_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_notification_type_id_fkey" FOREIGN KEY ("notification_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_notification_priority_id_fkey" FOREIGN KEY ("notification_priority_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_notification_category_id_fkey" FOREIGN KEY ("notification_category_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notifications" ADD CONSTRAINT "notifications_notification_status_id_fkey" FOREIGN KEY ("notification_status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_deliveries" ADD CONSTRAINT "notification_deliveries_notification_id_fkey" FOREIGN KEY ("notification_id") REFERENCES "notifications"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_deliveries" ADD CONSTRAINT "notification_deliveries_channel_id_fkey" FOREIGN KEY ("channel_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_deliveries" ADD CONSTRAINT "notification_deliveries_status_id_fkey" FOREIGN KEY ("status_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notification_deliveries" ADD CONSTRAINT "notification_deliveries_provider_id_fkey" FOREIGN KEY ("provider_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_entities" ADD CONSTRAINT "metadata_entities_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_entities" ADD CONSTRAINT "metadata_entities_entity_type_id_fkey" FOREIGN KEY ("entity_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_fields" ADD CONSTRAINT "metadata_fields_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_fields" ADD CONSTRAINT "metadata_fields_field_type_id_fkey" FOREIGN KEY ("field_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_relationships" ADD CONSTRAINT "metadata_relationships_source_entity_id_fkey" FOREIGN KEY ("source_entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_relationships" ADD CONSTRAINT "metadata_relationships_target_entity_id_fkey" FOREIGN KEY ("target_entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_relationships" ADD CONSTRAINT "metadata_relationships_relationship_type_id_fkey" FOREIGN KEY ("relationship_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_forms" ADD CONSTRAINT "metadata_forms_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_forms" ADD CONSTRAINT "metadata_forms_form_type_id_fkey" FOREIGN KEY ("form_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_form_sections" ADD CONSTRAINT "metadata_form_sections_form_id_fkey" FOREIGN KEY ("form_id") REFERENCES "metadata_forms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_form_fields" ADD CONSTRAINT "metadata_form_fields_section_id_fkey" FOREIGN KEY ("section_id") REFERENCES "metadata_form_sections"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_form_fields" ADD CONSTRAINT "metadata_form_fields_field_id_fkey" FOREIGN KEY ("field_id") REFERENCES "metadata_fields"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_views" ADD CONSTRAINT "metadata_views_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_views" ADD CONSTRAINT "metadata_views_view_type_id_fkey" FOREIGN KEY ("view_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_view_columns" ADD CONSTRAINT "metadata_view_columns_view_id_fkey" FOREIGN KEY ("view_id") REFERENCES "metadata_views"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_view_columns" ADD CONSTRAINT "metadata_view_columns_field_id_fkey" FOREIGN KEY ("field_id") REFERENCES "metadata_fields"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_view_columns" ADD CONSTRAINT "metadata_view_columns_alignment_id_fkey" FOREIGN KEY ("alignment_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_view_columns" ADD CONSTRAINT "metadata_view_columns_sort_direction_id_fkey" FOREIGN KEY ("sort_direction_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflows" ADD CONSTRAINT "metadata_workflows_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "metadata_entities"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflows" ADD CONSTRAINT "metadata_workflows_workflow_type_id_fkey" FOREIGN KEY ("workflow_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_steps" ADD CONSTRAINT "metadata_workflow_steps_workflow_id_fkey" FOREIGN KEY ("workflow_id") REFERENCES "metadata_workflows"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_steps" ADD CONSTRAINT "metadata_workflow_steps_step_type_id_fkey" FOREIGN KEY ("step_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_transitions" ADD CONSTRAINT "metadata_workflow_transitions_workflow_id_fkey" FOREIGN KEY ("workflow_id") REFERENCES "metadata_workflows"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_transitions" ADD CONSTRAINT "metadata_workflow_transitions_source_step_id_fkey" FOREIGN KEY ("source_step_id") REFERENCES "metadata_workflow_steps"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_transitions" ADD CONSTRAINT "metadata_workflow_transitions_target_step_id_fkey" FOREIGN KEY ("target_step_id") REFERENCES "metadata_workflow_steps"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_conditions" ADD CONSTRAINT "metadata_workflow_conditions_transition_id_fkey" FOREIGN KEY ("transition_id") REFERENCES "metadata_workflow_transitions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "metadata_workflow_actions" ADD CONSTRAINT "metadata_workflow_actions_transition_id_fkey" FOREIGN KEY ("transition_id") REFERENCES "metadata_workflow_transitions"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "dashboards" ADD CONSTRAINT "dashboards_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "dashboards" ADD CONSTRAINT "dashboards_dashboard_type_id_fkey" FOREIGN KEY ("dashboard_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "dashboard_widgets" ADD CONSTRAINT "dashboard_widgets_dashboard_id_fkey" FOREIGN KEY ("dashboard_id") REFERENCES "dashboards"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "menus" ADD CONSTRAINT "menus_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "menus" ADD CONSTRAINT "menus_parent_id_fkey" FOREIGN KEY ("parent_id") REFERENCES "menus"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "menus" ADD CONSTRAINT "menus_menu_type_id_fkey" FOREIGN KEY ("menu_type_id") REFERENCES "master_data_values"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "menus" ADD CONSTRAINT "menus_permission_id_fkey" FOREIGN KEY ("permission_id") REFERENCES "permissions"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "menus" ADD CONSTRAINT "menus_dashboard_id_fkey" FOREIGN KEY ("dashboard_id") REFERENCES "dashboards"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_flags" ADD CONSTRAINT "feature_flags_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "organizations"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

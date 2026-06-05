-- =========================================================
-- SMART FINANCE TRACKER WITH AI INSIGHTS
-- MYSQL 8+ FULL SCHEMA
-- =========================================================

CREATE DATABASE IF NOT EXISTS smart_finance_tracker;

USE smart_finance_tracker;

-- =========================================================
-- USERS
-- =========================================================

CREATE TABLE users (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    full_name VARCHAR(120),

    email VARCHAR(255) UNIQUE NOT NULL,

    password_hash TEXT NOT NULL,

    phone VARCHAR(20),

    avatar_url TEXT,

    currency VARCHAR(10) DEFAULT 'USD',

    timezone VARCHAR(50) DEFAULT 'UTC',

    is_verified BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================================
-- ACCOUNTS
-- =========================================================

CREATE TABLE accounts (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    name VARCHAR(100) NOT NULL,

    account_type ENUM(
        'SAVINGS',
        'CURRENT',
        'CREDIT_CARD',
        'CASH',
        'INVESTMENT',
        'CRYPTO'
    ) NOT NULL,

    provider VARCHAR(100),

    account_number_masked VARCHAR(20),

    balance DECIMAL(15,2) DEFAULT 0,

    currency VARCHAR(10) DEFAULT 'USD',

    is_active BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_accounts_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- CATEGORIES
-- =========================================================

CREATE TABLE categories (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36),

    name VARCHAR(50) NOT NULL,

    icon VARCHAR(50),

    color VARCHAR(20),

    type ENUM(
        'INCOME',
        'EXPENSE'
    ) NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_categories_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- RECEIPTS
-- =========================================================

CREATE TABLE receipts (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    image_url TEXT NOT NULL,

    extracted_text LONGTEXT,

    merchant_name VARCHAR(120),

    total_amount DECIMAL(15,2),

    receipt_date TIMESTAMP NULL,

    ocr_status ENUM(
        'PROCESSING',
        'COMPLETED',
        'FAILED'
    ) DEFAULT 'PROCESSING',

    confidence_score DECIMAL(5,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_receipts_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- TRANSACTIONS
-- =========================================================

CREATE TABLE transactions (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    account_id CHAR(36),

    category_id CHAR(36),

    receipt_id CHAR(36),

    amount DECIMAL(15,2) NOT NULL,

    transaction_type ENUM(
        'INCOME',
        'EXPENSE',
        'TRANSFER'
    ) NOT NULL,

    merchant_name VARCHAR(120),

    description TEXT,

    payment_method VARCHAR(50),

    reference_number VARCHAR(100),

    location TEXT,

    latitude DECIMAL(10,7),

    longitude DECIMAL(10,7),

    transaction_date TIMESTAMP NOT NULL,

    is_recurring BOOLEAN DEFAULT FALSE,

    is_flagged BOOLEAN DEFAULT FALSE,

    tags JSON,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_transactions_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    CONSTRAINT fk_transactions_account
    FOREIGN KEY (account_id)
    REFERENCES accounts(id)
    ON DELETE SET NULL,

    CONSTRAINT fk_transactions_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE SET NULL,

    CONSTRAINT fk_transactions_receipt
    FOREIGN KEY (receipt_id)
    REFERENCES receipts(id)
    ON DELETE SET NULL
);

-- =========================================================
-- BUDGETS
-- =========================================================

CREATE TABLE budgets (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    category_id CHAR(36),

    monthly_limit DECIMAL(15,2) NOT NULL,

    spent_amount DECIMAL(15,2) DEFAULT 0,

    alert_threshold INT DEFAULT 80,

    month INT NOT NULL,

    year INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_budgets_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    CONSTRAINT fk_budgets_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE CASCADE
);

-- =========================================================
-- SUBSCRIPTIONS
-- =========================================================

CREATE TABLE subscriptions (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    merchant_name VARCHAR(120) NOT NULL,

    category_id CHAR(36),

    amount DECIMAL(15,2) NOT NULL,

    billing_cycle ENUM(
        'WEEKLY',
        'MONTHLY',
        'YEARLY'
    ) NOT NULL,

    start_date TIMESTAMP NULL,

    next_billing_date TIMESTAMP NULL,

    last_charged_date TIMESTAMP NULL,

    is_active BOOLEAN DEFAULT TRUE,

    cancellation_url TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_subscriptions_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    CONSTRAINT fk_subscriptions_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE SET NULL
);

-- =========================================================
-- AI INSIGHTS
-- =========================================================

CREATE TABLE ai_insights (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    insight_type VARCHAR(50),

    title VARCHAR(255),

    description TEXT,

    recommendation TEXT,

    priority ENUM(
        'LOW',
        'MEDIUM',
        'HIGH'
    ),

    confidence_score DECIMAL(5,2),

    is_read BOOLEAN DEFAULT FALSE,

    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ai_insights_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- INVESTMENTS
-- =========================================================

CREATE TABLE investments (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    asset_name VARCHAR(100) NOT NULL,

    ticker VARCHAR(20),

    asset_type ENUM(
        'STOCK',
        'ETF',
        'CRYPTO',
        'MUTUAL_FUND',
        'BOND'
    ),

    exchange_name VARCHAR(50),

    quantity DECIMAL(15,4),

    average_buy_price DECIMAL(15,2),

    current_price DECIMAL(15,2),

    invested_amount DECIMAL(15,2),

    current_value DECIMAL(15,2),

    profit_loss DECIMAL(15,2),

    profit_loss_percentage DECIMAL(10,2),

    purchase_date TIMESTAMP NULL,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_investments_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- INVESTMENT TRANSACTIONS
-- =========================================================

CREATE TABLE investment_transactions (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    investment_id CHAR(36) NOT NULL,

    transaction_type ENUM(
        'BUY',
        'SELL'
    ),

    quantity DECIMAL(15,4),

    price DECIMAL(15,2),

    total_amount DECIMAL(15,2),

    transaction_date TIMESTAMP NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_investment_transactions
    FOREIGN KEY (investment_id)
    REFERENCES investments(id)
    ON DELETE CASCADE
);

-- =========================================================
-- FORECASTS
-- =========================================================

CREATE TABLE forecasts (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    forecast_type VARCHAR(50),

    predicted_amount DECIMAL(15,2),

    confidence_score DECIMAL(5,2),

    forecast_month INT,

    forecast_year INT,

    generated_by VARCHAR(50),

    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_forecasts_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- NOTIFICATIONS
-- =========================================================

CREATE TABLE notifications (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    title VARCHAR(255),

    message TEXT,

    type VARCHAR(50),

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_notifications_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- FINANCIAL GOALS
-- =========================================================

CREATE TABLE financial_goals (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    title VARCHAR(120),

    description TEXT,

    target_amount DECIMAL(15,2),

    current_amount DECIMAL(15,2) DEFAULT 0,

    target_date DATE,

    status ENUM(
        'ACTIVE',
        'COMPLETED',
        'CANCELLED'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_goals_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- USER DEVICES
-- =========================================================

CREATE TABLE user_devices (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    device_token TEXT NOT NULL,

    platform ENUM(
        'ANDROID',
        'IOS',
        'WEB'
    ),

    last_active TIMESTAMP NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user_devices_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- INTEGRATIONS
-- =========================================================

CREATE TABLE integrations (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36) NOT NULL,

    provider_name VARCHAR(100),

    access_token TEXT,

    refresh_token TEXT,

    token_expiry TIMESTAMP NULL,

    is_active BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_integrations_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- =========================================================
-- AUDIT LOGS
-- =========================================================

CREATE TABLE audit_logs (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),

    user_id CHAR(36),

    action VARCHAR(100),

    entity_name VARCHAR(100),

    entity_id CHAR(36),

    metadata JSON,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_logs_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE SET NULL
);

-- =========================================================
-- INDEXES
-- =========================================================

CREATE INDEX idx_users_email
ON users(email);

CREATE INDEX idx_transactions_user_id
ON transactions(user_id);

CREATE INDEX idx_transactions_account_id
ON transactions(account_id);

CREATE INDEX idx_transactions_category_id
ON transactions(category_id);

CREATE INDEX idx_transactions_date
ON transactions(transaction_date);

CREATE INDEX idx_transactions_merchant
ON transactions(merchant_name);

CREATE INDEX idx_budgets_user
ON budgets(user_id);

CREATE INDEX idx_subscriptions_user
ON subscriptions(user_id);

CREATE INDEX idx_ai_insights_user
ON ai_insights(user_id);

CREATE INDEX idx_investments_user
ON investments(user_id);

CREATE INDEX idx_forecasts_user
ON forecasts(user_id);

CREATE INDEX idx_notifications_user
ON notifications(user_id);

CREATE INDEX idx_receipts_user
ON receipts(user_id);

-- =========================================================
-- DEFAULT CATEGORIES
-- =========================================================

INSERT INTO categories (
    id,
    name,
    type,
    icon,
    color
)
VALUES
(UUID(), 'Food', 'EXPENSE', 'utensils', '#FF6B6B'),
(UUID(), 'Transport', 'EXPENSE', 'car', '#4ECDC4'),
(UUID(), 'Shopping', 'EXPENSE', 'shopping-bag', '#FFD166'),
(UUID(), 'Bills', 'EXPENSE', 'receipt', '#6A4C93'),
(UUID(), 'Entertainment', 'EXPENSE', 'film', '#F72585'),

(UUID(), 'Salary', 'INCOME', 'wallet', '#2ECC71'),
(UUID(), 'Freelance', 'INCOME', 'briefcase', '#3498DB'),
(UUID(), 'Investments', 'INCOME', 'trending-up', '#9B5DE5');

-- =========================================================
-- END OF MYSQL SCHEMA
-- =========================================================

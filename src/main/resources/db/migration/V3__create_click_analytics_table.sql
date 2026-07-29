CREATE TABLE click_analytics (
    id UUID PRIMARY KEY,

    url_id UUID NOT NULL,

    ip_hash VARCHAR(255),

    country VARCHAR(100),

    city VARCHAR(100),

    browser VARCHAR(100),

    operating_system VARCHAR(100),

    device_type VARCHAR(50),

    referrer TEXT,

    clicked_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_click_analytics_url
        FOREIGN KEY (url_id)
        REFERENCES urls(id)
        ON DELETE CASCADE
);
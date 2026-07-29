CREATE TABLE urls (
    id UUID PRIMARY KEY,

    user_id UUID NOT NULL,

    original_url TEXT NOT NULL,

    short_code VARCHAR(20) NOT NULL UNIQUE,

    expires_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_urls_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);
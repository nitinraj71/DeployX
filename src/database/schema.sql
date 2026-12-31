CREATE TABLE IF NOT EXISTS deployments (
    id UUID PRIMARY KEY,

    repo_url TEXT NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'QUEUED'
        CHECK (status IN ('QUEUED', 'BUILDING', 'READY', 'FAILED')),

    subdomain VARCHAR(100) UNIQUE NOT NULL,

    artifact_key TEXT,

    error_message TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

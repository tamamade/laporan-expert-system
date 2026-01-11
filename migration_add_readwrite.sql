-- Migration: Add score_readwrite column for VARK model
-- Run this in your Supabase SQL Editor

-- Add the score_readwrite column to the results table
ALTER TABLE results ADD COLUMN IF NOT EXISTS score_readwrite INTEGER DEFAULT 0;

-- Comment describing the column
COMMENT ON COLUMN results.score_readwrite IS 'Score for Read/Write learning style (VARK R component)';

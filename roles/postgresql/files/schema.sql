-- Create votes table
CREATE TABLE IF NOT EXISTS votes (
    id SERIAL PRIMARY KEY,
    vote VARCHAR(50) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on vote column for better performance
CREATE INDEX IF NOT EXISTS idx_votes_vote ON votes(vote);

-- Create index on timestamp for better performance
CREATE INDEX IF NOT EXISTS idx_votes_timestamp ON votes(timestamp);

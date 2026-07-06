DROP TABLE IF EXISTS first_schema.students;

CREATE TABLE first_schema.app_events (
    --UUID data type is used to store unique identifiers for each event
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_name VARCHAR(255) NOT NULL,
    event_date DATE NOT NULL,
    event_time TIME NOT NULL,
    location TEXT,
    is_virtual BOOLEAN DEFAULT FALSE,
     --jsonb data type is used to store structured data in JSON format
    metadata JSONB DEFAULT '{}'::JSONB,
    created_at TIMESTAMP DEFAULT NOW()
);
-- query to insert sample data into the app_events table    

-- INSERT INTO first_schema.app_events (event_name, event_date, event_time, location, is_virtual, metadata) VALUES
-- ('Tech Conference', '2024-09-15', '09:00:00', 'Convention Center', FALSE, '{"speakers": ["Alice Johnson", "Bob Smith"], "topics": ["AI", "Cloud Computing"]}'),
-- ('Webinar on Data Science', '2024-10-01', '14:00:00', NULL, TRUE, '{"platform": "Zoom", "host": "Charlie Brown"}'),
-- ('Startup Pitch Night', '2024-11-20', '18:30:00', 'Innovation Hub', FALSE, '{"judges": ["Alice Johnson", "Bob Smith"], "prizes": ["$5000", "$3000"]}');

SELECT event_name,
 metadata ->> 'speakers' AS speakers,
 metadata ->> 'topics' AS topics
 FROM first_schema.app_events WHERE metadata ? 'speakers' AND metadata ? 'topics';
-- the possible roles a user can take up
CREATE TYPE USERROLES AS ENUM ('user', 'moderator', 'admin');

-- moderators: manage topics / take-down post
-- admin: moderators + remove / promote moderators

-- this is for the storage of photo (for the user image and stuff)
CREATE TYPE rect AS (
    x INTEGER, y INTEGER, w INTEGER, h INTEGER
);

CREATE DOMAIN crop_rect AS rect 
    -- this just ensure all x, y, w and h are filled up
    CHECK (VALUE IS NULL OR VALUE IS NOT NULL)
    CHECK ((VALUE).x >= 0 AND (VALUE).y >= 0)
    CHECK ((VALUE).w > 0 AND (VALUE).h > 0);

CREATE TABLE IMAGES (
    id SERIAL PRIMARY KEY,

    -- the image URL is either a link or stored in my database
    image_URL TEXT NOT NULL CHECK (image_URL LIKE 'https://%' OR image_url 
        LIKE '/images/%'), 

    -- if the image is cropped
    crop crop_rect,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- username max: 32 characters,
-- email and username ARE NOT CASE-SENSITIVE
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(32) UNIQUE NOT NULL CHECK(username = LOWER(username)),
    email TEXT UNIQUE NOT NULL CHECK(email = LOWER(email) AND
        (email LIKE '_%@_%._%')), 
    hashed_password VARCHAR(60) NOT NULL,
    user_role USERROLES NOT NULL DEFAULT 'user',
    points INT NOT NULL DEFAULT 0, -- cache
    
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE, 
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- stuff user can change 
    user_desc TEXT,
    user_pict INTEGER REFERENCES images(id) ON DELETE SET NULL
);

CREATE TABLE topics (
    id SERIAL PRIMARY KEY,
    topic_name VARCHAR(32) UNIQUE NOT NULL CHECK(username = LOWER(username)),
    
    topic_desc TEXT,

    -- may want to have some default photos that i can use
    topic_pic INTEGER REFERENCES images(id) ON DELETE SET NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_by INTEGER NOT NULL REFERENCES users(id),
);
    


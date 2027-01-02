-- here is a nice table of everything:


-- the possible roles a user can take up
CREATE TYPE USERROLES AS ENUM ('user', 'moderator', 'admin');

-- some of these are extra features (TODO: Extra)
CREATE TYPE POSTTYPE AS ENUM ('ask', 'share', 
    'discuss', 'announcement', 'poll', 'event', 'others');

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

    -- circular reference: (so i used alter)
    -- created_by INTEGER REFERENCES users(id)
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
    
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE, 
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- stuff user can change 
    user_desc TEXT,
    user_pict INTEGER REFERENCES images(id) ON DELETE SET NULL,

    points INTEGER NOT NULL DEFAULT 0 -- cache
);

-- to prevent circular reference
ALTER TABLE images 
    ADD COLUMN created_by INTEGER REFERENCES users(id);

CREATE TABLE topics (
    id SERIAL PRIMARY KEY,
    topic_name VARCHAR(32) UNIQUE NOT NULL CHECK(topic_name = LOWER(topic_name)),
    
    topic_desc TEXT,

    -- may want to have some default photos that i can use
    topic_pic INTEGER REFERENCES images(id) ON DELETE SET NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_by INTEGER NOT NULL REFERENCES users(id),

    points INTEGER NOT NULL DEFAULT 0, -- cached (subscribed)

    is_deleted BOOLEAN NOT NULL DEFAULT FALSE
);
    
CREATE TABLE topics_subscribed (
    user_id INTEGER NOT NULL REFERENCES users(id),
    topic_id INTEGER NOT NULL REFERENCES topics(id),
    
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    notification_on BOOLEAN NOT NULL DEFAULT FALSE,

    PRIMARY KEY (user_id, topic_id)
);

CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(128) NOT NULL,

    -- stats about the post:
    post_type POSTTYPE NOT NULL DEFAULT('ask'),
    topic_id INTEGER NOT NULL REFERENCES topics(id),
    created_by INTEGER NOT NULL REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    modified_at TIMESTAMPTZ DEFAULT NULL,

    -- # one posts can only have one photo (TODO: use either array or another table):
    posts_pict INTEGER REFERENCES images(id) ON DELETE SET NULL,
    posts_desc TEXT,

    -- external stuff
    -- is archived (still visible, no new comments) while private means that only the poster can see
    is_archived BOOLEAN DEFAULT FALSE,
    is_private BOOLEAN DEFAULT FALSE,
    is_anonymous BOOLEAN DEFAULT FALSE,
    is_solved BOOLEAN DEFAULT FALSE,
    is_deleted BOOLEAN DEFAULT FALSE -- note this is for karma tracking

);

CREATE TABLE post_votes (
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    post_id INTEGER NOT NULL REFERENCES posts(id) ON DELETE CASCADE,

    -- 1 is upvote, 0 is not upvotes, -1 is downvote
    points INTEGER NOT NULL DEFAULT 0 CHECK( points IN (-1, 0, 1)),
    
    flagged BOOLEAN NOT NULL DEFAULT FALSE,
    last_updated TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    PRIMARY KEY (user_id, post_id)
);

CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
    
    cmt_desc TEXT NOT NULL,
    cmt_pict INTEGER REFERENCES images(id) ON DELETE SET NULL,

    -- comment info: 
    -- if a user is deleted: it will be "soft deleted", whether the user chooses to leave thier comment seen 
    -- is another thing.
    created_by INTEGER REFERENCES users(id) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    modified_at TIMESTAMPTZ DEFAULT NULL,

    -- NUll MEANS: it isn't a reply to another comment
    -- if previous comment wasn't soft deleted (this one will be removed.)
    replying_to INTEGER DEFAULT NULL REFERENCES comments(id) ON DELETE CASCADE,

    is_pinned BOOLEAN DEFAULT FALSE NOT NULL,
    is_deleted BOOLEAN DEFAULT FALSE NOT NULL,
    is_anonymous BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE TABLE comment_votes (
    user_id INTEGER NOT NULL REFERENCES users(id),
    comment_id INTEGER NOT NULL REFERENCES comments(id),
    
    -- 1 is upvote, 0 is not upvotes, -1 is downvote
    points INTEGER NOT NULL DEFAULT 0 CHECK( points IN (-1, 0, 1)),

    flagged BOOLEAN NOT NULL DEFAULT FALSE,

    last_updated TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, comment_id)
);

-- this is the extra features can handle it later
CREATE TABLE revision_items (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    modified_at TIMESTAMPTZ DEFAULT NULL,

    post_id INTEGER REFERENCES posts(id), -- how to make can be nullable?
    content TEXT
    
);


-- extra comments here:

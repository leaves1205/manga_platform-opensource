CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  avatar_url VARCHAR(255),
  bio TEXT,
  is_creator BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE comics (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  description TEXT,
  cover_url VARCHAR(255),
  author_id INTEGER REFERENCES users(id),
  comic_status VARCHAR(20) DEFAULT 'ongoing',
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE chapters (
  id SERIAL PRIMARY KEY,
  comic_id INTEGER REFERENCES comics(id),
  title VARCHAR(100),
  chapter_number INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE pages (
  id SERIAL PRIMARY KEY,
  chapter_id INTEGER REFERENCES chapters(id),
  page_number INTEGER NOT NULL,
  image_url VARCHAR(255) NOT NULL
);

CREATE TABLE tags (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE comic_tags (
  comic_id INTEGER REFERENCES comics(id),
  tag_id INTEGER REFERENCES tags(id),
  PRIMARY KEY (comic_id, tag_id)
);

CREATE TABLE follows (
  follower_id INTEGER REFERENCES users(id),
  following_id INTEGER REFERENCES users(id),
  created_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (follower_id, following_id)
);

CREATE TABLE favorites (
  user_id INTEGER REFERENCES users(id),
  comic_id INTEGER REFERENCES comics(id),
  created_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (user_id, comic_id)
);

CREATE TABLE comments (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  comic_id INTEGER REFERENCES comics(id),
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE likes (
  user_id INTEGER REFERENCES users(id),
  comic_id INTEGER REFERENCES comics(id),
  PRIMARY KEY (user_id, comic_id)
);
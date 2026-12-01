CREATE TABLE users
(
    `id`            BIGINT PRIMARY KEY AUTO_INCREMENT,
    `email`         VARCHAR(100) NOT NULL,
    `password`      VARCHAR(255) NOT NULL,
    `nickname`      VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    `provider`      VARCHAR(10)  NOT NULL DEFAULT 'NONE',
    `role`          VARCHAR(10)  NOT NULL DEFAULT 'NORMAL',
    `profile`       VARCHAR(255) NOT NULL,
    `refresh_token` VARCHAR(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
    `is_withdraw`   BOOLEAN     NOT NULL DEFAULT 'FALSE',
    `withdrawn_at`  DATETIME,
    `created_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at`    DATETIME,

    CONSTRAINT `uk_users_email` UNIQUE (`email`),
    CONSTRAINT `uk_users_nickname` UNIQUE (`nickname`)
);

CREATE TABLE posts
(
    `id`            BIGINT PRIMARY KEY AUTO_INCREMENT,
    `user_id`       BIGINT NOT NULL,
    `content`       VARCHAR(200) NOT NULL,
    `image`         VARCHAR(200) NOT NULL,
    `created_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at`    DATETIME,

    CONSTRAINT `fk_posts_user`
    FOREIGN KEY (user_id) REFERENCES users(id),
    INDEX  idx_posts_created_at_id(created_at,id)
);

CREATE TABLE comments
(
    `id`            BIGINT PRIMARY KEY AUTO_INCREMENT,
    `post_id`       BIGINT NOT NULL,
    `user_id`       BIGINT NOT NULL,
    `content`       VARCHAR(100) NOT NULL,
    `created_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at`    DATETIME,

    CONSTRAINT `fk_comments_post`
        FOREIGN KEY (post_id) REFERENCES posts(id),
    CONSTRAINT `fk_comments_user`
        FOREIGN KEY (user_id) REFERENCES users(id),
    INDEX  idx_comments_post_id_created_at_id(post_id,created_at,id)
);

CREATE TABLE likes
(
    `id`            BIGINT PRIMARY KEY AUTO_INCREMENT,
    `post_id`       BIGINT NOT NULL,
    `user_id`       BIGINT NOT NULL,
    `is_liked`      BOOLEAN NOT NULL DEFAULT TRUE,
    `created_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `deleted_at`    DATETIME,

    CONSTRAINT `fk_likes_post`
        FOREIGN KEY (post_id) REFERENCES posts(id),
    CONSTRAINT `fk_likes_user`
        FOREIGN KEY (user_id) REFERENCES users(id),
    UNIQUE INDEX  uk_likes_post_id_user_id(post_id,user_id)
)
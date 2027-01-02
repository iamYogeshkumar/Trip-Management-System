CREATE TABLE trip_members
(
    id         BIGINT      NOT NULL AUTO_INCREMENT,
    trip_id    BIGINT      NOT NULL,
    user_id    BIGINT      NOT NULL,
    role       VARCHAR(20) NOT NULL,
    joined_at  DATETIME(6) NOT NULL,
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6) NOT NULL,
    CONSTRAINT pk_trip_members PRIMARY KEY (id),
    CONSTRAINT uk_trip_members_trip_user UNIQUE (trip_id, user_id),
    CONSTRAINT fk_trip_members_trip FOREIGN KEY (trip_id) REFERENCES trips (id),
    CONSTRAINT fk_trip_members_user FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE trip_invitation
(
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    trip_id       BIGINT       NOT NULL,
    invited_by_id BIGINT       NOT NULL,
    invitee_email VARCHAR(150) NOT NULL,
    propose_role  VARCHAR(20)  NOT NULL,
    status        VARCHAR(20)  NOT NULL,
    expires_at    DATETIME(6)  NOT NULL,
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6) NOT NULL,
    CONSTRAINT pk_trip_invitation PRIMARY KEY (id),
    CONSTRAINT fk_trip_invitation_trip FOREIGN KEY (trip_id) REFERENCES trips (id),
    CONSTRAINT fk_trip_invitation_invited_by FOREIGN KEY (invited_by_id) REFERENCES users (id)
);

CREATE TABLE itinerary
(
    id             BIGINT        NOT NULL AUTO_INCREMENT,
    trip_id        BIGINT        NOT NULL,
    itinerary_date DATE          NOT NULL,
    notes          VARCHAR(1000) NULL,
    created_at     DATETIME(6)   NOT NULL,
    updated_at DATETIME(6) NOT NULL,
    CONSTRAINT pk_itinerary PRIMARY KEY (id),
    CONSTRAINT uk_itinerary_trip_date UNIQUE (trip_id, itinerary_date),
    CONSTRAINT fk_itinerary_trip FOREIGN KEY (trip_id) REFERENCES trips (id)
);

CREATE TABLE activities
(
    id             BIGINT         NOT NULL AUTO_INCREMENT,
    itinerary_id   BIGINT         NOT NULL,
    title          VARCHAR(150)   NOT NULL,
    description    VARCHAR(1000)  NULL,
    location       VARCHAR(250)   NULL,
    start_time     TIME(6)        NULL,
    end_time       TIME(6)        NULL,
    estimated_cost DECIMAL(12, 2) NULL,
    display_order  INT            NOT NULL,
    created_at     DATETIME(6)    NOT NULL,
    updated_at DATETIME(6) NOT NULL,
    CONSTRAINT pk_activities PRIMARY KEY (id),
    CONSTRAINT fk_activities_itinerary FOREIGN KEY (itinerary_id) REFERENCES itinerary (id)
);

CREATE INDEX idx_trip_members_user_id ON trip_members(user_id);
CREATE INDEX idx_trip_invitations_email_status ON trip_invitation(invitee_email,status);
CREATE INDEX idx_itinerary_trip_date ON itinerary(trip_id,itinerary_date);
CREATE INDEX idx_activities_itinerary_display_order ON  activities(itinerary_id,display_order);

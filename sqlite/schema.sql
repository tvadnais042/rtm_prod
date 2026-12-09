BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS Boards(
    board_ID TEXT NOT NULL PRIMARY KEY,
    type TEXT NOT NULL, 
    version INT NOT NULL,
    num INT NOT NULL,
    event_ts TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Visual_inspection(
    board_ID TEXT NOT NULL,
    passed BOOLEAN NOT NULL,
    event_ts TEXT NOT NULL,
    comment TEXT,
    FOREIGN KEY(board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Photos(
    board_ID TEXT NOT NULL PRIMARY KEY,
    frontside BLOB NOT NULL,
    backside BLOB NOT NULL,
    event_ts TEXT NOT NULL,
    FOREIGN KEY(board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Power(
    board_ID TEXT NOT NULL PRIMARY KEY,
    power_draw REAL NOT NULL,
    event_ts TEXT NOT NULL,
    FOREIGN KEY(board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS BER_tests(
    board_ID TEXT NOT NULL,
    link INT NOT NULL,
    mezzanine INT NOT NULL,
    event_ts TEXT NOT NULL,
    rate REAL NOT NULL,
    bits_transmitted INT NOT NULL,
    errors INT NOT NULL,
    error_rate REAL NOT NULL,
    PATTERN TEXT NOT NULL,
    TXPRE REAL CHECK(mezzanine != 1 OR TXPRE IS NOT NULL),
    TXPOST REAL CHECK(mezzanine != 1 OR TXPOST IS NOT NULL),
    TXDIFFSWING INT CHECK(mezzanine != 1 OR TXDIFFSWING IS NOT NULL),
    RXTERM INT CHECK(mezzanine != 1 OR RXTERM IS NOT NULL),
    GPIO_Q2 BOOLEAN CHECK(mezzanine != 1 OR GPIO_Q2 IS NULL),
    -- PRIMARY KEY (board_ID, mezzanine, link, GPIO_Q2),
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
); 

CREATE TABLE IF NOT EXISTS eye_diagrams(
    board_ID TEXT NOT NULL,
    link INT NOT NULL,
    event_ts TEXT NOT NULL,
    event_ts_end TEXT NOT NULL,
    SFP_serial TEXT NOT NULL,
    eye_csv BLOB NOT NULL,
    eye_img BLOB,
    PRIMARY KEY (board_ID,link),
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
); 

CREATE TABLE IF NOT EXISTS eeproms(
    board_ID TEXT NOT NULL,
    data_blob BLOB NOT NULL,
    slot INT NOT NULL CHECK(0 <= slot AND slot <= 4),   
    event_ts TEXT NOT NULL, 
    PRIMARY KEY (board_ID,slot),
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
); 

CREATE TABLE IF NOT EXISTS ddmtds(
    board_ID TEXT NOT NULL,
    event_ts TEXT NOT NULL,
    shift_hold_us INT NOT NULL,
    step_size_multiplier INT NOT NULL,
    trial INT NOT NULL,
    pll_input TEXT NOT NULL,
    data_1 BLOB NOT NULL,
    data_2 BLOB NOT NULL,
    data_3 BLOB NOT NULL,
    PRIMARY KEY (board_ID,shift_hold_us,trial),
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
); 

CREATE TABLE IF NOT EXISTS Ethernet(
    board_ID TEXT NOT NULL,
    passed BOOLEAN NOT NULL,
    event_ts TEXT NOT NULL,
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Ilas(
    board_ID TEXT NOT NULL,
    event_ts TEXT NOT NULL,
    rate REAL NOT NULL,
    ila_data BLOB NOT NULL,
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS I2C_addresses(
    board_ID TEXT NOT NULL,
    address INT NOT NULL, 
    FOREIGN KEY (board_ID)
        REFERENCES Boards (board_ID)
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

COMMIT;
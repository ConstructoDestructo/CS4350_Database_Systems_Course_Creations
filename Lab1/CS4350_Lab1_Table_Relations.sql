CREATE TABLE COURSE(
    CourseN VARCHAR2(20),
    CourseName VARCHAR2(100) NOT NULL,
    Nunit INT NOT NULL,
    PRIMARY KEY(CourseN),
    CONSTRAINT nunit_positive_exception CHECK(Nunit > 0) --Think of CONSTRAINT as exception
);

CREATE TABLE Teacher (
    CourseN VARCHAR2(20),
    Quarter VARCHAR2(10),
    TeacherName VARCHAR2(20) NOT NULL,
    PRIMARY KEY(CourseN,Quarter)
);

CREATE TABLE LocationNTime(
    CourseN VARCHAR2(20) NOT NULL,
    Quarter VARCHAR2(10) NOT NULL,
    DayTime DATE NOT NULL,
    RoomN VARCHAR2(10) NOT NULL,
    PRIMARY KEY(CourseN,Quarter,DayTime)
);

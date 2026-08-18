
CREATE TABLE Course
(
  Course_name varchar(35) NOT NULL,
  Course_ID VARCHAR(10) NOT NULL,
  Instrucror VARCHAR(20) NOT NULL,
  PRIMARY KEY (Course_ID)
);

CREATE TABLE Assasment
(
  Assasment_ID VARCHAR(15) NOT NULL,
  Discription VARCHAR(50) UNIQUE,
  Assignment VARCHAR(50) UNIQUE,
  Test VARCHAR(500)UNIQUE,
  Quiz  VARCHAR(500) UNIQUE,
  PRIMARY KEY (Assasment_ID)
);

CREATE TABLE Notification
(
  notiftcation_ID  VARCHAR(15) NOT NULL,
  Messag VARCHAR(500) UNIQUE,
  date DATE ,
  time TIME,
  PRIMARY KEY (notiftcation_ID)
);

CREATE TABLE Feedback
(
  feedback_ID  VARCHAR(15) NOT NULL,
  Phone_num CHAR(12) NOT NULL,
  textmass VARCHAR(500)  NOT NULL,
  EMAIL VARCHAR(30) NOT NULL,
  Subject_for	VARCHAR(20) UNIQUE,
  USER_nam VARCHAR(20) NOT NULL,
  PRIMARY KEY (feedback_ID),
 
);

CREATE TABLE support
(
  support_ID  VARCHAR(15) NOT NULL,
  StatusT  VARCHAR(15) NOT NULL,
  PRIMARY KEY (support_ID)
);

CREATE TABLE Matrial
(
  Genertor  VARCHAR(15) NOT NULL,
  Title VARCHAR(15) NOT NULL,
  MaterialID  VARCHAR(10) NOT NULL,
  PRIMARY KEY (MaterialID)
);

CREATE TABLE Discusion
(
  Topic  VARCHAR(15) UNIQUE,
  Descusion_ID  VARCHAR(15) NOT NULL,
  Content VARCHAR(500) NOT NULL,
  PRIMARY KEY (Descusion_ID)
);

CREATE TABLE Student
(
  last_name  VARCHAR(15) NOT NULL,
  first_name  VARCHAR(15) NOT NULL,
  Student_Id  VARCHAR(15) NOT NULL,
  Email  VARCHAR(30) NOT NULL,
  student_pass  VARCHAR(15) NOT NULL,
  Stud_user_nam VARCHAR(15) NOT NULL,
  feedback_ID VARCHAR(15)unique,
  Descusion_ID VARCHAR(15) unique,
  Course_ID VARCHAR(10)unique,
  notiftcation_ID VARCHAR(15) unique,
  support_ID VARCHAR(15) unique,
  PRIMARY KEY (Student_Id),
  FOREIGN KEY (Descusion_ID) REFERENCES Discusion(Descusion_ID),
  FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
  FOREIGN KEY (notiftcation_ID) REFERENCES Notification(notiftcation_ID),
  FOREIGN KEY (support_ID) REFERENCES support(support_ID)
);

CREATE TABLE Administrator
(
  Admin_user_name VARCHAR(10) NOT NULL,
  first_name VARCHAR(15) NOT NULL,
  last_name VARCHAR(15) NOT NULL,
  Email VARCHAR(15) NOT NULL,
  Admin_Id VARCHAR(15) NOT NULL,
  Admin_pass VARCHAR(20) NOT NULL,
  Course_ID VARCHAR(10) unique,
  notiftcation_ID VARCHAR(15) unique,
  PRIMARY KEY (Admin_Id),
  FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
  FOREIGN KEY (notiftcation_ID) REFERENCES Notification(notiftcation_ID)
);

CREATE TABLE Guest
(
  Last_name VARCHAR(15) NOT NULL,
  first_name VARCHAR(15) NOT NULL,
  UserId VARCHAR(15) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  Gust_pass VARCHAR(50) NOT NULL,
  Gust_user_name VARCHAR(15) NOT NULL,
  Course_ID VARCHAR(10) unique,
  support_ID VARCHAR(15) unique,
  feedback_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId),
  FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
  FOREIGN KEY (support_ID) REFERENCES support(support_ID),
  FOREIGN KEY (feedback_ID) REFERENCES Feedback(feedback_ID)
);

CREATE TABLE Take
(
  UserId VARCHAR(15) unique,
  Assasment_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId, Assasment_ID),
  FOREIGN KEY (UserId) REFERENCES Student(Student_Id),
  FOREIGN KEY (Assasment_ID) REFERENCES Assasment(Assasment_ID)
);

CREATE TABLE send
(
  UserId VARCHAR(15) unique,
  notiftcation_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId, notiftcation_ID),
  FOREIGN KEY (UserId) REFERENCES Administrator(Admin_Id),
  FOREIGN KEY (notiftcation_ID) REFERENCES Notification(notiftcation_ID)
);

CREATE TABLE solve
(
  UserId VARCHAR(15) unique,
  support_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId, support_ID),
  FOREIGN KEY (UserId) REFERENCES Administrator(Admin_Id),
  FOREIGN KEY (support_ID) REFERENCES support(support_ID)
);

CREATE TABLE receive
(
  UserId VARCHAR(15) unique,
  feedback_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId, feedback_ID),
  FOREIGN KEY (UserId) REFERENCES Administrator(Admin_Id),
  FOREIGN KEY (feedback_ID) REFERENCES Feedback(feedback_ID)
);

CREATE TABLE Department
(
  Department_name  VARCHAR(15) NOT NULL,
  department_Id VARCHAR(15) NOT NULL,
  student_UserId VARCHAR(15) unique,
  guest_UserId VARCHAR(15) unique,
  PRIMARY KEY (department_Id),
  FOREIGN KEY (student_UserId ) REFERENCES Student(Student_Id),
  FOREIGN KEY (guest_UserId ) REFERENCES Guest(UserId)
);

CREATE TABLE JTA
(
  
  UserId VARCHAR(15) NOT NULL,
  First_Name_ VARCHAR(15) NOT NULL,
  Last_name VARCHAR(15) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  jta_Pass VARCHAR(50) NOT NULL,
  Descusion_ID VARCHAR(15) unique,
  notiftcation_ID VARCHAR(15) unique,
  MaterialID VARCHAR(10) unique,
  department_Id VARCHAR(15) unique,
  Assasment_ID VARCHAR(15) unique,
  support_ID VARCHAR(15) unique,
  PRIMARY KEY (UserId),
  FOREIGN KEY (Descusion_ID) REFERENCES Discusion(Descusion_ID),
  FOREIGN KEY (notiftcation_ID) REFERENCES Notification(notiftcation_ID),
  FOREIGN KEY (MaterialID) REFERENCES Matrial(MaterialID),
  FOREIGN KEY (department_Id) REFERENCES Department(department_Id),
  FOREIGN KEY (Assasment_ID) REFERENCES Assasment(Assasment_ID),
  FOREIGN KEY (support_ID) REFERENCES support(support_ID)
);
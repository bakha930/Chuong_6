-- Bài 6.6: cơ sở dữ liệu AIRLINE (Hình 5.8)
CREATE TABLE AIRPORT (Airport_code CHAR(3) PRIMARY KEY, Name VARCHAR(60), City VARCHAR(40), State VARCHAR(30));
CREATE TABLE FLIGHT (Flight_number VARCHAR(8) PRIMARY KEY, Airline VARCHAR(40), Weekdays VARCHAR(20));
CREATE TABLE FLIGHT_LEG (
  Flight_number VARCHAR(8) REFERENCES FLIGHT ON DELETE CASCADE ON UPDATE CASCADE, Leg_number INT,
  Departure_airport_code CHAR(3) NOT NULL REFERENCES AIRPORT, Scheduled_departure_time TIME,
  Arrival_airport_code CHAR(3) NOT NULL REFERENCES AIRPORT, Scheduled_arrival_time TIME,
  PRIMARY KEY (Flight_number, Leg_number));
CREATE TABLE AIRPLANE_TYPE (Airplane_type_name VARCHAR(20) PRIMARY KEY, Max_seats INT, Company VARCHAR(40));
CREATE TABLE AIRPLANE (Airplane_id VARCHAR(10) PRIMARY KEY, Total_number_of_seats INT,
  Airplane_type VARCHAR(20) NOT NULL REFERENCES AIRPLANE_TYPE ON UPDATE CASCADE);
CREATE TABLE CAN_LAND (
  Airplane_type_name VARCHAR(20) REFERENCES AIRPLANE_TYPE ON DELETE CASCADE ON UPDATE CASCADE,
  Airport_code CHAR(3) REFERENCES AIRPORT ON DELETE CASCADE ON UPDATE CASCADE,
  PRIMARY KEY (Airplane_type_name, Airport_code));
CREATE TABLE LEG_INSTANCE (
  Flight_number VARCHAR(8), Leg_number INT, Date DATE, Number_of_available_seats INT CHECK (Number_of_available_seats >= 0),
  Airplane_id VARCHAR(10) REFERENCES AIRPLANE, Departure_airport_code CHAR(3) REFERENCES AIRPORT, Departure_time TIME,
  Arrival_airport_code CHAR(3) REFERENCES AIRPORT, Arrival_time TIME,
  PRIMARY KEY (Flight_number, Leg_number, Date),
  FOREIGN KEY (Flight_number, Leg_number) REFERENCES FLIGHT_LEG ON DELETE CASCADE ON UPDATE CASCADE);
CREATE TABLE FARE (Flight_number VARCHAR(8) REFERENCES FLIGHT ON DELETE CASCADE ON UPDATE CASCADE,
  Fare_code VARCHAR(5), Amount DECIMAL(10,2), Restrictions VARCHAR(100), PRIMARY KEY (Flight_number, Fare_code));
CREATE TABLE SEAT_RESERVATION (
  Flight_number VARCHAR(8), Leg_number INT, Date DATE, Seat_number VARCHAR(4),
  Customer_name VARCHAR(50) NOT NULL, Customer_phone VARCHAR(15),
  PRIMARY KEY (Flight_number, Leg_number, Date, Seat_number),
  FOREIGN KEY (Flight_number, Leg_number, Date) REFERENCES LEG_INSTANCE ON UPDATE CASCADE);

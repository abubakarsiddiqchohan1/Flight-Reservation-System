# ✈️ Flight Reservation System

A **desktop-based Flight Reservation System** developed using **Python's Tkinter GUI** and **Microsoft SQL Server**. This system allows adding passengers, making reservations, booking tickets, and displaying records — all through a user-friendly interface.

## 🧑‍🎓 About This Project

This was my **Database Management Systems (DBMS) Lab Project** during **3rd semester** of my BS in Data Science.

> 🔥 It was a huge challenge for me at that stage —  
> from building a fully interactive GUI, to connecting it with Microsoft SQL Server using `pyodbc`, and writing stored procedures, views, and joins.  
> It took a **lot of time, learning, and debugging** — but I'm proud I achieved it **above my level at that time**.

## 📌 Features

- Add new passengers via GUI
- Make flight reservations
- Book tickets by selecting available seats
- View all passenger & reservation records
- Use of stored procedures for robust database actions
- Full data integrity via SQL constraints & foreign keys
- Real airport and flight data for testing

## 🛠️ Tech Stack

| Component        | Technology                |
|------------------|----------------------------|
| **Frontend GUI** | Python + Tkinter          |
| **Database**     | Microsoft SQL Server      |
| **DB Connector** | `pyodbc`                  |
| **Backend Logic**| SQL (Views, Joins, Procedures) |

## 🧠 Project Structure

- `FlightReservationSystem.sql` – Complete SQL file with:
  - Tables & relations
  - Sample airport, flight, passenger, seat, and reservation data
  - Views (`ReservationDetails`)
  - Stored procedures (`AddPassenger`, `MakeReservation`, `BookTicket`)
- `code files` – Fully working Python Tkinter application connected to the database
- `README.md` – Documentation and project explanation
git clone https://github.com/your-username/FlightReservationSystem.git
cd FlightReservationSystem

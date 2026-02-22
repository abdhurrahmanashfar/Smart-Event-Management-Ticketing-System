# SEMTS - End-to-End Testing Guide

This guide outlines the steps to verify that your Smart Event Management & Ticketing System (SEMTS) is working correctly from start to finish.

## Phase 1: Preparation
1.  **Database**: Ensure you have executed `db/sqlserver_schema.sql` and `db/seed.sql` in **SSMS** on the `ABDHURRAHMAN\SQLEXPRESS` server.
2.  **Server**: In your terminal, navigate to the `web` folder and run `dotnet run`.
3.  **Browser**: Open `http://localhost:5000`.

---

## Phase 2: Guest User Testing (No Login)
1.  **Home Page**: Check that the hero banner and "Upcoming Highlights" are visible.
2.  **Event Discovery**: 
    - Go to **Events** in the navigation bar.
    - Use the **Category Dropdown** to filter (e.g., select "Music").
    - Enter a **Max Price** (e.g., 30) and click Search.
3.  **Inquiry Form**:
    - Go to **Inquiry** in the menu.
    - Fill in the Guest Name, Email, Subject, and Message.
    - Click **Submit**. You should see a success message.

---

## Phase 3: Member Testing (With Login)
1.  **Registration**:
    - Go to **Register**.
    - Create a new account.
2.  **Login**:
    - Go to **Login**.
    - Use your new account or the demo account: `john.doe@email.com` / `Password123`.
3.  **Ticket Booking**:
    - Go to **Events** -> **View Details** on any event.
    - You should now see the **Member Pricing Table**.
    - Click **Book Tickets Now**.
    - Select a Seat Type (VIP, Standard, etc.) and Quantity.
    - Click **Confirm Booking**. You should see a green success message.

---

## Phase 4: Documentation (Diagrams)
1.  Open the `diagrams/diagrams.html` file in your browser.
2.  Verify the **Entity Relationship Diagram (ERD)** on Page 1.
3.  Verify the **Physical DDL Diagram** on Page 2.
4.  Print to PDF for inclusion in your report.

---
**Note**: To stop the server, press `Ctrl + C` in your terminal window.

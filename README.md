# Relational Database Design & Implementation for Vanguard Industries

## 📌 Project Overview
This project involved **designing and implementing a full relational database in MySQL** from scratch for a fictional AI/Fintech company, *Vanguard Industries*.  
The goal was to create a robust, scalable data infrastructure to support **product development, sales, marketing, client management, HR, and operations**.

The work demonstrates not only schema design but also the application of **advanced database concepts** such as constraints, triggers, and analytical queries to enforce business rules and extract insights.


<img src="https://imgur.com/UUyhsKZ.png" alt="relational diagram" width="600"/>


---

## 🔍 Key Objectives
- Design a relational database that models the operations of an AI/Fintech startup.  
- Enforce **business rules** through referential integrity, constraints, and triggers.  
- Populate the database with realistic synthetic data (via Mockaroo).  
- Implement **analytical SQL queries** to generate actionable business insights.  

---

## 🛠️ Tools & Technologies
- **Database:** MySQL  
- **Modeling:** ER Diagrams, 3NF normalization  
- **Data Generation:** Mockaroo (synthetic data)  
- **Concepts Applied:**  
  - Constraints (PK, FK, CHECK, UNIQUE)  
  - **Triggers** (date validation, status-dependent updates, hire date enforcement)  
  - **Referential Integrity** across multiple entities  
  - Subqueries and aggregate queries for insights  

---

## 📂 Database Design
### Entities & Relationships
- **Clients**: Industry, contact details, revenue associations  
- **Employees**: Roles (developer, strategist, account manager), supervisors, compensation  
- **Products**: Lifecycle tracking (development → release → completion dates)  
- **Marketing Campaigns**: Budgets, engagement, strategist assignments  
- **Sales**: Transactions linking clients and products  
- **Operations**: AI automation levels, processes, statuses  

### Advanced Features
- **Triggers for Data Validation**  
  - Prevent future-dated hires and sales  
  - Enforce campaign and product completion date logic  
  - Auto-update product completion dates when status switches to *Completed*  

- **Normalization**  
  - Database structured to **3rd Normal Form (3NF)** for efficiency and scalability  
<img src="https://imgur.com/zbRrch6.png" alt="relational diagram" width="600"/>
---

## 📈 Example Queries & Insights
1. **Revenue-Driven Client and Industry Insights**  
   Identify top revenue-contributing clients and industries.  

2. **Top-Performing Marketing Campaign**  
   Find the strategist and campaign that produced the highest engagement.  

3. **Delayed Product Development**  
   Detect products that exceeded expected completion timelines.  

4. **Employee Workload Analysis**  
   Highlight employees managing the most campaigns.  

5. **Integrated Sales, Campaign, and Product Insights**  
   Combine sales, product, and campaign data for holistic revenue analysis.  

---

## ⚠️ Limitations
- Dataset used was synthetic (Mockaroo), so trends are illustrative.  
- Queries and triggers were tailored for this specific case study rather than a live production system.  

---

## 🚀 Future Directions
- Extend schema to include **financial forecasting** and **AI-driven automation monitoring**.  
- Implement stored procedures for repeatable reporting.  
- Build a **BI dashboard** (e.g., Power BI/Tableau) connected to the database.  
- Explore cloud deployment on AWS RDS or Azure SQL Database.  

---

## ✍️ Author
**Rohan Benjamin**  
- [LinkedIn](https://www.linkedin.com/in/rohanbenjamin)  


---

## 📜 License
This project is for educational and portfolio demonstration purposes. Data generated with Mockaroo.  


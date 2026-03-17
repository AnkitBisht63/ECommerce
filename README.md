E-Commerce Web Application (Spring Boot & MySQL)
This is a full-stack E-commerce application developed using Spring Boot, Spring Data JPA, and MySQL. The project focuses on building a seamless user experience by transitioning from temporary session-based storage to a fully persistent database model.

Key Features:
Persistent Shopping Cart: Implemented a MySQL-backed cart system using a CartItem entity, ensuring user selections are saved across sessions.

Asynchronous UI Updates (AJAX): Integrated the Fetch API to allow "Add to Cart" functionality without page refreshes, improving site performance and UX.

Advanced Admin Dashboard: Features full CRUD operations for inventory management, including Multipart File Handling to upload product images directly from the local system.

Global State Management: Utilized @ControllerAdvice to maintain a consistent real-time cart counter badge across all JSP views.

Tech Stack:
Backend: Java, Spring Boot, Hibernate (ORM).

Frontend: JSP, JSTL, Bootstrap, JavaScript (AJAX/Fetch).

Database: MySQL.

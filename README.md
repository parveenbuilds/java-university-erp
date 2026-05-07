<h1 align="center">🎓 Java University ERP System</h1>

<p align="center">
  A full-featured University ERP System built using Java Swing and MySQL.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-17-orange">
  <img src="https://img.shields.io/badge/MySQL-Database-blue">
  <img src="https://img.shields.io/badge/Maven-Build-red">
  <img src="https://img.shields.io/badge/Desktop-App-green">
  <img src="https://img.shields.io/badge/GitHub-Repository-black">
</p>

---

<h2>📌 Table of Contents</h2>

<ul>
  <li><a href="#overview">Overview</a></li>
  <li><a href="#business-problem">Business Problem</a></li>
  <li><a href="#features">Features</a></li>
  <li><a href="#tools-and-technologies">Tools & Technologies</a></li>
  <li><a href="#project-structure">Project Structure</a></li>
  <li><a href="#dashboards">Dashboards</a></li>
  <li><a href="#database-structure">Database Structure</a></li>
  <li><a href="#how-to-run">How To Run</a></li>
  <li><a href="#future-improvements">Future Improvements</a></li>
  <li><a href="#contact">Author & Contact</a></li>
</ul>

---

<h2 id="overview">📖 Overview</h2>

<p>
The Java University ERP System is a desktop-based application designed to manage
university operations efficiently. The system supports multiple user roles such as
Admin, Instructor, and Student with secure role-based access control.
</p>

<p>
The application handles course management, enrollment, attendance tracking,
grade computation, GPA calculation, transcript generation, and maintenance mode.
</p>

---

<h2 id="business-problem">💼 Business Problem</h2>

<p>
Managing university activities manually can lead to data inconsistency,
time consumption, and inefficient workflow management.
</p>

<p>
This ERP system solves these issues by centralizing:
</p>

<ul>
  <li>Student enrollment management</li>
  <li>Attendance tracking</li>
  <li>Course and section management</li>
  <li>Grade computation and GPA calculation</li>
  <li>Transcript generation</li>
  <li>Role-based system access</li>
</ul>

---

<h2 id="features">✨ Features</h2>

<h3>👨‍💼 Admin</h3>

<ul>
  <li>Add courses and sections</li>
  <li>Add students and instructors</li>
  <li>Assign instructors to sections</li>
  <li>Enable maintenance mode</li>
  <li>Edit course drop deadline</li>
</ul>

<h3>👨‍🏫 Instructor</h3>

<ul>
  <li>View assigned sections</li>
  <li>Record attendance</li>
  <li>Enter grades</li>
  <li>Compute final grades</li>
  <li>Export grades to CSV</li>
</ul>

<h3>👨‍🎓 Student</h3>

<ul>
  <li>Browse course catalog</li>
  <li>Register/drop courses</li>
  <li>View timetable</li>
  <li>View grades and attendance</li>
  <li>Download transcript PDF</li>
</ul>

---

<h2 id="tools-and-technologies">🛠️ Tools & Technologies</h2>

<table>
  <tr>
    <th>Technology</th>
    <th>Purpose</th>
  </tr>

  <tr>
    <td>Java Swing</td>
    <td>GUI Development</td>
  </tr>

  <tr>
    <td>MySQL</td>
    <td>Database Management</td>
  </tr>

  <tr>
    <td>Maven</td>
    <td>Build Management</td>
  </tr>

  <tr>
    <td>JDBC</td>
    <td>Database Connectivity</td>
  </tr>

  <tr>
    <td>IntelliJ IDEA</td>
    <td>Development Environment</td>
  </tr>
  <tr>
    <td>GitHub</td>
    <td>Version Control & Project Hosting</td>
  </tr>
</table>

---

<h2 id="project-structure">📁 Project Structure</h2>

<pre>
java-university-erp/
│
├── database/
│   └── schema_and_seed.sql
├── README.md
├── src/
│   └── main/
│       ├── java/
│       │   └── edu.univ.erp/
│       │       ├── access/
│       │       ├── auth/
│       │       ├── data/
│       │       ├── domain/
│       │       ├── service/
│       │       ├── ui/
│       │       │   ├── admin/
│       │       │   ├── instructor/
│       │       │   └── student/
│       │       ├── util/
│       │       └── Main.java
│       │
│       └── resources/
│           ├── images/
│           └── config.properties
│
├── Project Video Link.docx
├── Short_Report.pdf
└── Working_app.txt
</pre>

---

<h2 id="dashboards">🖥️ Dashboards</h2>

<h3>🔐 Login Page</h3>

<img src="src/main/resources/images/login.png" width="700">

<h3>👨‍💼 Admin Dashboard</h3>

<img src="src/main/resources/images/admin-dashboard.png" width="700">

<h3>👨‍🏫 Instructor Dashboard</h3>

<img src="src/main/resources/images/instructor-dashboard.png" width="700">

<h3>👨‍🎓 Student Dashboard</h3>

<img src="src/main/resources/images/student-dashboard.png" width="700">

<h3>📚 Add Course Page</h3>

<img src="src/main/resources/images/add-course.png" width="700">

<h3>📅 Timetable Page</h3>

<img src="src/main/resources/images/timetable.png" width="700">

---

<h2 id="database-structure">🗄️ Database Structure</h2>

<h3>Database Used</h3>

<ul>
  <li><b>auth_db</b></li>
  <li><b>erp_db</b></li>
</ul>

<h3>Main Tables</h3>

<ul>
  <li>users_auth</li>
  <li>courses</li>
  <li>sections</li>
  <li>enrollments</li>
  <li>attendance</li>
  <li>grades</li>
  <li>students</li>
  <li>instructors</li>
  <li>settings</li>
</ul>

---

<h2 id="how-to-run">🚀 How To Run</h2>

<h3>Requirements</h3>

<ul>
  <li>Java 17 or later</li>
  <li>MySQL Server</li>
  <li>IntelliJ IDEA (recommended)</li>
</ul>

<h3>Steps</h3>

<ol>
  <li>Clone the repository</li>
</ol>

<pre>
git clone https://github.com/parveenbuilds/java-university-erp.git
</pre>

<ol start="2">
  <li>Import the databases:</li>
</ol>

<ul>
  <li>auth_db.sql</li>
  <li>erp_db.sql</li>
</ul>

<ol start="3">
  <li>Open the project in IntelliJ IDEA</li>
  <li>Configure the main class:</li>
</ol>

<pre>
edu.univ.erp.Main
</pre>

<ol start="5">
  <li>Run the application</li>
</ol>

---

<h2 id="future-improvements">📈 Future Improvements</h2>

<ul>
  <li>Web-based ERP version</li>
  <li>Email notification system</li>
  <li>Online assignment submission</li>
  <li>Student analytics dashboard</li>
</ul>

---

<h2 id="contact">👤 Author & Contact</h2>

<p>
<b>Parveen Pal</b><br>
Computer Science Student @ IIITD<br>

</p>

<p>
📧 Email: 
<a href="mailto:parveen29092000@gmail.com">
parveen29092000@gmail.com
</a>
</p>

<p>
💻 GitHub: 
<a href="https://github.com/parveenbuilds">
parveenbuilds
</a>
</p>

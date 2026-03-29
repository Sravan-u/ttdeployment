# 🚗 ParkSmart — Smart Parking Management System

A full-stack real-time smart parking management system with:
- **User** registration, login, slot booking & live map
- **Admin** portal with full control over users, slots, and bookings
- **Interactive map** using OpenStreetMap (no API key needed!)
- **JWT authentication** with role-based access control

---

## 📁 Project Structure

```
smart-parking-system/
├── backend/                   ← Spring Boot (Java)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/parking/demo/
│       │   ├── SmartParkingApplication.java   ← Main class
│       │   ├── model/                           ← User, ParkingSlot, Booking
│       │   ├── repository/                      ← JPA Repositories
│       │   ├── controller/                      ← REST Controllers
│       │   ├── security/                        ← JWT Auth
│       │   └── config/                          ← Security, DataInitializer
│       └── resources/
│           └── application.properties           ← DB config
│
├── frontend/                  ← React App
│   ├── package.json
│   └── src/
│       ├── App.js             ← Routes
│       ├── App.css            ← All styles
│       ├── context/           ← Auth context
│       ├── services/          ← API calls (axios)
│       ├── pages/             ← Login, Register, AdminLogin, Dashboards
│       └── components/        ← ParkingMap (Leaflet)
│
└── database-setup.sql         ← MySQL commands
```

---

## ⚙️ Prerequisites

Install these before starting:

| Tool | Version | Download |
|------|---------|----------|
| Java (JDK) | 17+ | https://adoptium.net |
| Maven | 3.8+ | (included via mvnw) |
| MySQL | 8.0+ | https://dev.mysql.com/downloads |
| Node.js | 18+ | https://nodejs.org |
| Spring Tools 4 | Latest | https://spring.io/tools |

---

## 🗄️ Step 1: Setup MySQL Database

Open **MySQL Command Line Client** and run:

```sql
CREATE DATABASE smart_parking_db;
```

That's it! Spring Boot creates all tables automatically.

---

## 🔧 Step 2: Configure Database Password

Open this file:
```
backend/src/main/resources/application.properties
```

Change this line to your MySQL password:
```properties
spring.datasource.password=YOUR_MYSQL_PASSWORD_HERE
```

---

## 🚀 Step 3: Run the Backend (Spring Tool Suite)

### Option A: Using Spring Tools 4 (Recommended)
1. Open **Spring Tools 4**
2. Go to **File → Import → Maven → Existing Maven Projects**
3. Browse to the `backend/` folder → Click **Finish**
4. Wait for Maven to download dependencies
5. Right-click project → **Run As → Spring Boot App**
6. Look for this in console:
   ```
   ✅ Admin created: admin@parking.com / admin123
   ✅ 16 sample parking slots created
   🚗 Smart Parking Management System Running at http://localhost:8080
   ```

### Option B: Using Command Line
```bash
cd backend
./mvnw spring-boot:run
```

---

## 💻 Step 4: Run the Frontend (React)

Open a **new terminal** window:

```bash
cd frontend
npm install
npm start
```

Browser opens at: **http://localhost:3000**

---

## 🔑 Login Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@parking.com | admin123 |
| User | Register yourself at /register | Your password |

---

## 📱 Pages & Features

### User Side
| Page | URL | Description |
|------|-----|-------------|
| Login | /login | User sign in |
| Register | /register | Create account |
| Dashboard | /dashboard | Full parking management |

**Dashboard Tabs:**
- **🗺️ Map View** — Live OpenStreetMap with color-coded parking slots. Click green markers to book.
- **🅿️ All Slots** — Grid view of all slots with status. Click to book.
- **📋 My History** — Full booking history with timestamps.

### Admin Side
| Page | URL | Description |
|------|-----|-------------|
| Admin Login | /admin/login | Separate admin-only login |
| Admin Dashboard | /admin/dashboard | Full control panel |

**Admin Dashboard Tabs:**
- **📊 Overview** — Recent bookings + occupied slots at a glance
- **👥 Users** — All registered users, delete accounts
- **🅿️ Slots** — Add, edit, delete parking slots with GPS coordinates
- **📋 Bookings** — All booking records with full details
- **🗺️ Map** — Live map view of all slots

---

## 🗺️ Setting Your College Parking Location on Map

When adding/editing slots in the admin panel, enter your college's coordinates:

1. Go to **Google Maps** → Right-click your college parking area
2. Click the coordinates shown → they're copied
3. In Admin → Slots → Edit each slot → Enter **Latitude** and **Longitude**

Example (Hyderabad colleges):
- JNTU: Lat `17.4933`, Lng `78.3901`
- Osmania: Lat `17.4088`, Lng `78.4871`

The map uses **OpenStreetMap** — no API key needed!

---

## 🔄 Real-Time Updates

- Slot availability refreshes every **15 seconds** automatically
- No page reload needed — users see live changes

---

## 🛠️ API Endpoints Reference

### Auth
```
POST /api/auth/register        → Register user
POST /api/auth/login           → User login
POST /api/auth/admin/login     → Admin login
```

### Parking (requires login)
```
GET  /api/parking              → All slots
GET  /api/parking/available    → Available slots only
POST /api/parking/book/{id}    → Book a slot
POST /api/parking/release/{id} → Release slot
GET  /api/parking/my-booking   → My active booking
GET  /api/parking/my-history   → My booking history
```

### Admin (requires admin token)
```
GET    /api/admin/stats        → Dashboard statistics
GET    /api/admin/users        → All users
DELETE /api/admin/users/{id}   → Delete user
GET    /api/admin/slots        → All slots
POST   /api/admin/slots        → Add slot
PUT    /api/admin/slots/{id}   → Update slot
DELETE /api/admin/slots/{id}   → Delete slot
GET    /api/admin/bookings     → All bookings
```

---

## ❓ Common Issues & Fixes

**Backend won't start:**
- Check MySQL is running: Open MySQL Command Line and try connecting
- Verify password in `application.properties`
- Make sure Java 17+ is installed: `java -version`

**Frontend shows blank page:**
- Make sure backend is running first
- Check browser console for errors (F12)
- Verify `npm install` completed without errors

**Map not showing:**
- Requires internet connection (OpenStreetMap loads tiles from web)
- Check if slots have latitude/longitude set in admin panel

**"Access denied" on Admin:**
- Use `/admin/login` page, not `/login`
- Admin credentials: admin@parking.com / admin123

---

## 🎨 Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | Spring Boot 3.2, Spring Security, Spring Data JPA |
| Authentication | JWT (io.jsonwebtoken) |
| Database | MySQL 8 |
| Frontend | React 18, React Router v6 |
| HTTP Client | Axios |
| Maps | React Leaflet + OpenStreetMap |
| Styling | Custom CSS (Syne + DM Sans fonts) |

---

## 📞 Default Admin Credentials

```
Email:    admin@parking.com
Password: admin123
```

Change the password after first login for security!

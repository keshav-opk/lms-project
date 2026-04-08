# Angular Learning Management System (LMS)

## Objective

~ Build LMS Home Page as per given design
~ Use Angular + Bootstrap
~ Make it Responsive & SPA
~ Include Menu + Submenu (All Courses)
~ Integrate REST API (Axios or Angular HttpClient)

---

## Tech Stack

~ Angular
~ Bootstrap
~ Axios / Angular HttpClient
~ HTML, CSS, TypeScript

---

## Project Setup

~ Create Angular project with routing
~ Install Bootstrap and configure
~ Install axios (optional)

---

## Components

~ NavbarComponent
~ HomeComponent
~ CoursesComponent
~ RegistrationComponent
~ GalleryComponent
~ ContactComponent
~ FooterComponent

---

### Navbar (Menu)

~ Create responsive Bootstrap navbar
~ Menu items:
~ Home
~ All Courses (with submenu)
~ Registration
~ Gallery
~ Blog
~ Help
~ Contact Us

---

## Submenu (Important)

~ Under "All Courses" add dropdown
~ Example:
~ Java
~ Core Java
~ Advanced Java
~ MEAN Stack
~ RPA
~ DevOps
~ Use Bootstrap dropdown

---

## Routing (SPA)

~ Configure routes:
~ /home
~ /courses
~ /registration
~ /gallery
~ /contact
~ Use Angular Router
~ No page reload (SPA behavior)

---

## Home Page

~ Add banner image
~ Add text: "LIVE VIRTUAL CLASS"
~ Add course section
~ Match layout from image

---

## Courses Section

~ Show course cards
~ On hover show subjects
~ Example:
~ Java → Core Java, Advanced Java
~ Use *ngFor
~ Use hover effect (CSS or Angular)

---

## Registration Page

~ Create responsive form
~ Fields:
~ Name
~ Email
~ Course
~ Phone
~ Use Bootstrap form classes
~ Add basic validation

---

## Gallery Page

~ Show images grid
~ Responsive layout

---

## Contact Page

~ Show contact form/details
~ Responsive

---

## API Integration

~ Use Axios OR Angular HttpClient
~ Fetch course or registration data
~ Use GET/POST methods

---

## Responsiveness

~ Use Bootstrap grid system
~ Mobile friendly layout
~ Stack components on small screens

---

## Important Points

~ Home UI should match given design
~ Navbar must include submenu
~ Application must be SPA
~ Use reusable components
~ Clean and simple code

---

## Final Goal

~ Responsive LMS website
~ SPA navigation working
~ Menu + Submenu implemented
~ Courses hover interaction working
~ API integration completed

---

## User Management Module

~ Add new main menu: User Management
~ Add submenu:
~ Sign Up
~ Dashboard

---

## User Management Components

~ SignupComponent
~ DashboardComponent
~ UserService

---

## Routing (User Management)

~ /user/signup
~ /user/dashboard

---

## Sign Up Form

~ Create reactive form
~ Fields:
~ Name
~ Email
~ Password
~ Confirm Password

---

## Form Validation

~ All fields required
~ Email format validation
~ Password min length
~ Confirm password match
~ Disable submit if invalid

---

## Form Submission

~ On submit:
~ Store data in localStorage
~ Use key: users
~ Append if exists
~ Reset form

---

## User Service

~ getUsers()
~ addUser()
~ deleteUser()
~ updateUser()

---

## Dashboard Page

~ Fetch users from localStorage
~ Show in table

---

## Dashboard Actions

~ View
~ Edit
~ Delete

---

## Final Goal (User Management)

~ Functional signup form
~ Data stored in localStorage
~ Dashboard with users list
~ Basic CRUD working

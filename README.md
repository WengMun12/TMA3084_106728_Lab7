## Lab Task: Develop a Flutter Application with Firebase Authentication and CRUD Operations

1. Task Description

In this lab, you are required to develop a Flutter application integrated with Firebase. The application should allow users to create new accounts, log in using existing credentials, and manage service information through complete CRUD (Create, Read, Update, Delete) operations.

You will use Firebase Authentication for user account management and Cloud Firestore or Firebase Realtime Database to store and manage service information.

The objective of this task is to demonstrate your understanding of Flutter UI development, Firebase integration, user authentication, database connectivity, and CRUD functionality.

2. Application Requirements

Your application must contain the following four main components:

Page 1: Startup / Home Page

Create a home screen with two main buttons:

New User Account
Login
Functionality:

Clicking New User Account navigates to the New Account page.
Clicking Login navigates to the Login page.
Design an attractive welcome screen with an appropriate application name, icons, and visual elements.
Page 2: New Account Page

Create a registration page that allows new users to create an account.

Required Fields:

Email
Password
Confirm Password
Functionality:

Validate the email format.
Ensure all required fields are completed.
Check that Password and Confirm Password match.
Register a new user using Firebase Authentication.
Display appropriate success and error messages.
Provide an option to navigate back to the Login page.
Page 3: Login Page

Create a login interface for existing users.

Required Fields:

Email
Password
Functionality:

Validate user input.
Authenticate users using Firebase Authentication.
Display appropriate error messages if authentication fails.
Navigate to the Service Page after successful login.
Provide an option to navigate to the New Account page.
Page 4: Service Page (CRUD Operations)

Create a service management page that allows authenticated users to manage service information.

Required CRUD Operations:

A. Create

Allow users to add a new service item.
Include fields such as service title, description, and icon.
Save service information to Firebase Firestore or Realtime Database.
B. Read

Retrieve service information from Firebase.
Display all available service items in an organized list or card layout.
Show relevant service details, including title, description, and icon.
C. Update

Allow users to edit existing service information.
Provide an interface to update the service title, description, and icon.
Save the updated information to Firebase.
D. Delete

Allow users to delete an existing service item.
Provide a confirmation dialog before deletion.
Remove the selected service item from Firebase.
Additional Functionality:

Include a Logout button.
Allow users to log out of their accounts using Firebase Authentication.
Return users to the Login or Home page after logout.
Ensure service data is properly retrieved and displayed after changes.
3. Firebase Integration Requirements

You must integrate Firebase into your Flutter application.

Firebase Authentication:

Configure Firebase Authentication.
Enable Email/Password authentication.
Implement user registration.
Implement user login.
Implement user logout.
Firebase Database:

Choose ONE of the following:

Cloud Firestore
Firebase Realtime Database
Use the selected database to store, retrieve, update, and delete service information.

Ensure that your database is properly configured and that appropriate Firebase security rules are applied.

4. Design Guidelines

You must create your own application design and layout.

Follow these guidelines:

Use a creative, clean, and professional UI design.
Choose your own application name, color scheme, and layout.
Maintain consistent colors, typography, spacing, and styling throughout the application.
Use appropriate Flutter widgets, icons, and visual elements.
Ensure user-friendly navigation between all pages.
Design responsive interfaces that display properly on different screen sizes.
Validate user inputs and display appropriate success and error messages.
Organize your source code into appropriate folders and files.
Important: Do NOT copy the design or layout from today's class example. You must create your own unique application design while implementing the required functionality.

5. Technical Requirements

Framework: Flutter
Programming Language: Dart
Authentication: Firebase Authentication
Database: Cloud Firestore or Firebase Realtime Database
Development Environment: Visual Studio Code or Android Studio
Your application must demonstrate successful Firebase connectivity and working CRUD operations.

6. Submission Requirements

You are required to submit ONE PDF file through eLEAP.

Your PDF document must contain the following sections:

A. Student Information

Student Name
Student ID
Course / Subject
B. Project Information

Application Name
Brief Description of Your Application
Firebase Database Used (Firestore or Realtime Database)
C. GitHub Repository Link

Upload your complete Flutter project source code to GitHub.
Include your GitHub repository URL in the PDF.
Ensure that the repository is accessible to the lecturer.
Make sure all necessary project source code files are included.
D. Application Screenshots

Include clear screenshots demonstrating the following pages and functionalities:

Home / Startup Page
New Account Page
Login Page
Service Page
Create Service Operation
Read / Display Service Operation
Update Service Operation
Delete Service Operation
E. Firebase Screenshots

Include screenshots showing:

Firebase Authentication with registered user accounts.
Firebase Firestore or Realtime Database containing your service records.

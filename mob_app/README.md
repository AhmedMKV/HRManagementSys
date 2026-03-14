# HR Management Mobile App

A Flutter mobile application for HR Management System with role-based authentication and permissions.

## Features

- **Authentication**: JWT-based login system
- **Role-Based Access Control**: Different permissions for Admin, HR Manager, and HR Financial roles
- **Dashboard**: User profile display with permissions
- **Clean Architecture**: Separation of concerns with data, domain, and presentation layers

## Test Users

The backend provides test users with the following credentials:

### Admin User
- **Username**: `admin`
- **Password**: `admin123`
- **Role**: Admin (Full system access)
- **Permissions**: All permissions

### HR Manager User
- **Username**: `hrmanager`
- **Password**: `hr123`
- **Role**: HR Manager
- **Permissions**: view_employees, create_employee, edit_employee, manage_users

### HR Financial User
- **Username**: `hrfinancial`
- **Password**: `finance123`
- **Role**: HR Financial
- **Permissions**: view_payroll, set_salary

## Setup Instructions

### 1. Backend Setup
1. Run the .NET backend API
2. Seed test data by making a POST request to:
   ```
   POST https://localhost:7027/api/testdata/seed-data
   ```
3. Ensure the backend is running on `https://localhost:7027`

### 2. Flutter App Setup
1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Generate JSON serialization files:
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

3. Run the app on Chrome:
   ```bash
   flutter run -d chrome --web-port=3000
   ```

## Architecture

### Data Layer
- **API Service**: HTTP client for backend communication
- **Storage Service**: Secure token storage
- **Models**: Data transfer objects with JSON serialization

### Domain Layer
- **Entities**: Business objects (User)
- **Repositories**: Abstract data access contracts
- **Use Cases**: Application business logic

### Presentation Layer
- **Providers**: State management with Provider pattern
- **Screens**: UI components (Login, Dashboard)
- **Routes**: Navigation with GoRouter

## API Endpoints Used

- `POST /api/auth/login` - User authentication
- `GET /api/employee/my-info` - Get current user's employee information

## Testing

1. Start the backend API
2. Run the Flutter app with: `flutter run -d chrome --web-port=3000`
3. Use any of the test user credentials to login
4. Verify the dashboard shows user information and permissions
5. Test different roles to see permission-based UI changes

## Security Notes

- JWT tokens are stored securely using flutter_secure_storage
- HTTPS is required for API communication
- Role-based permissions control access to features
- CORS is configured to allow Flutter app on port 3000

## Dependencies

- `http`: HTTP client for API calls
- `flutter_secure_storage`: Secure token storage
- `provider`: State management
- `go_router`: Navigation
- `json_annotation`: JSON serialization
- `json_serializable`: Code generation for JSON

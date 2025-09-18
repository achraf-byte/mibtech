# 🏥 Patient Management System

## 🛠 Technology Stack

- **Backend:** PHP 7.4
- **Database:** MySQL 8.0
- **Template Engine:** Smarty 5.5.2
- **Frontend Framework:** Bootstrap 5
- **Admin Template:** AdminLTE
- **Icons:** Font Awesome 6.4.0
- **Containerization:** Docker & Docker Compose

### Access the Application
- **Main Application:** http://localhost
- **Database Admin:** http://localhost:8080 (phpMyAdmin)
  - Username: `root`
  - Password: `rootpassword`

### Start Using the System
1. Visit http://localhost to access the dashboard
2. Click "ADMIT PATIENT" to add your first patient
3. Use "PATIENT DETAILS" to view and manage all patients

## 📁 Project Structure

```
patient-management-system/
├── docker-compose.yml          # Docker orchestration
├── Dockerfile                  # PHP container configuration
├── src/
│   ├── classes/               # PHP Classes
│   │   ├── Bootstrap.php      # Application bootstrap
│   │   ├── Database.php       # Database connection
│   │   └── Patient.php        # Patient management logic
│   ├── public/                # Web accessible files
│   │   ├── index.php          # Main application controller
│   │   └── assets/            # CSS, JS, Images
│   │       ├── css/
│   │       │   └── medical-dashboard.css  # Custom medical styling
│   │       └── images/
│   └── templates/             # Smarty templates
│       ├── layout.tpl         # Base layout template
│       ├── dashboard.tpl      # Dashboard page
│       ├── patient_list.tpl   # Patient listing
│       ├── patient_form.tpl   # Patient form (create/edit)
│       └── patient_view.tpl   # Patient details view
├── database/
│   └── init.sql              # Database initialization
└── composer.json             # PHP dependencies
```

## 🗄 Database Schema

The system automatically creates the following database structure:

### `patients` Table
- `id` - Primary key (auto-increment)
- `patient_id` - Unique patient identifier (P000001, P000002...)
- `first_name` - Patient's first name
- `last_name` - Patient's last name
- `date_of_birth` - Date of birth (for age calculation)
- `gender` - Male/Female/Other
- `phone` - Contact phone number
- `email` - Email address
- `address` - Physical address
- `blood_type` - Blood type (A+, A-, B+, B-, AB+, AB-, O+, O-)
- `allergies` - Known allergies
- `current_medications` - Current medications
- `medical_history` - Medical history notes
- `emergency_contact_name` - Emergency contact person
- `emergency_contact_phone` - Emergency contact phone
- `insurance_provider` - Insurance company
- `insurance_number` - Insurance policy number
- `created_at` - Record creation timestamp
- `updated_at` - Last update timestamp

## 🎯 Usage Examples

### Adding a New Patient
1. Navigate to http://localhost
2. Click "ADMIT PATIENT" in the sidebar
3. Fill out the patient form (Patient ID is auto-generated)
4. Click "Save Patient"

### Searching for Patients
1. Go to "PATIENT DETAILS" page
2. Use the search bar to find patients by:
   - Name (first or last)
   - Patient ID
   - Phone number
   - Email address

### Editing Patient Information
1. Find the patient in the patient list
2. Click the edit (pencil) icon
3. Modify the information
4. Click "Save Patient"

## 🔧 Configuration

### Environment Variables
The application uses the following default configuration:

```yaml
Database:
  Host: mysql
  Database: patient_management
  Username: root
  Password: rootpassword
  Port: 3306

Web Server:
  Port: 80
  PHP Version: 7.4
  Document Root: /var/www/html
```

### Customizing the Application
- **Colors:** Edit `src/public/assets/css/medical-dashboard.css`
- **Logo:** Replace `src/public/assets/images/logo.png`
- **Templates:** Modify files in `src/templates/`

## 🐛 Troubleshooting

### Common Issues

**Docker containers won't start:**
```bash
docker-compose down
docker-compose up --build -d
```

**Database connection error:**
- Wait 30 seconds for MySQL to fully initialize
- Check if port 3306 is available
- Restart containers: `docker-compose restart`

**Permission issues:**
```bash
docker-compose exec web chown -R www-data:www-data /var/www/html
```

**Can't access the application:**
- Check if port 80 is available
- Try accessing http://127.0.0.1 instead of localhost
- Ensure Docker containers are running: `docker-compose ps`

## 📖 Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Dashboard view |
| GET | `/index.php?action=list` | Patient list |
| GET | `/index.php?action=create` | New patient form |
| POST | `/index.php?action=create` | Create new patient |
| GET | `/index.php?action=view&id={id}` | View patient details |
| GET | `/index.php?action=edit&id={id}` | Edit patient form |
| POST | `/index.php?action=update&id={id}` | Update patient |
| POST | `/index.php?action=delete&id={id}` | Delete patient |
| GET | `/index.php?action=search&q={term}` | Search patients |

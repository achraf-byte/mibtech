-- Create patients table
CREATE TABLE IF NOT EXISTS patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    medical_history TEXT,
    allergies TEXT,
    current_medications TEXT,
    blood_type VARCHAR(5),
    insurance_provider VARCHAR(100),
    insurance_number VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO patients (patient_id, first_name, last_name, date_of_birth, gender, phone, email, address, emergency_contact_name, emergency_contact_phone, blood_type) VALUES
('P001', 'John', 'Doe', '1985-03-15', 'Male', '+1-555-0123', 'john.doe@email.com', '123 Main St, Anytown, ST 12345', 'Jane Doe', '+1-555-0124', 'O+'),
('P002', 'Sarah', 'Smith', '1990-07-22', 'Female', '+1-555-0125', 'sarah.smith@email.com', '456 Oak Ave, Anytown, ST 12345', 'Mike Smith', '+1-555-0126', 'A-'),
('P003', 'Michael', 'Johnson', '1978-11-08', 'Male', '+1-555-0127', 'mike.johnson@email.com', '789 Pine Rd, Anytown, ST 12345', 'Lisa Johnson', '+1-555-0128', 'B+');

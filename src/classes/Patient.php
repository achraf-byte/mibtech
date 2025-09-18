<?php

class Patient {
    private $db;
    
    public function __construct($database) {
        $this->db = $database;
    }
    
    public function getAllPatients($limit = null, $offset = 0) {
        $sql = "SELECT *, 
                CASE 
                    WHEN date_of_birth IS NOT NULL 
                    THEN FLOOR(DATEDIFF(CURDATE(), date_of_birth) / 365.25)
                    ELSE NULL 
                END as age 
                FROM patients ORDER BY created_at DESC";
        if ($limit) {
            $sql .= " LIMIT " . intval($limit) . " OFFSET " . intval($offset);
        }
        return $this->db->fetchAll($sql);
    }
    
    public function getPatientById($id) {
        $sql = "SELECT *, 
                CASE 
                    WHEN date_of_birth IS NOT NULL 
                    THEN FLOOR(DATEDIFF(CURDATE(), date_of_birth) / 365.25)
                    ELSE NULL 
                END as age 
                FROM patients WHERE id = ?";
        return $this->db->fetchOne($sql, [$id]);
    }
    
    public function getPatientByPatientId($patientId) {
        $sql = "SELECT * FROM patients WHERE patient_id = ?";
        return $this->db->fetchOne($sql, [$patientId]);
    }
    
    public function createPatient($data) {
        $sql = "INSERT INTO patients (patient_id, first_name, last_name, date_of_birth, gender, phone, email, address, emergency_contact_name, emergency_contact_phone, medical_history, allergies, current_medications, blood_type, insurance_provider, insurance_number) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        $this->db->query($sql, [
            $data['patient_id'],
            $data['first_name'],
            $data['last_name'],
            $data['date_of_birth'],
            $data['gender'],
            $data['phone'] ?? null,
            $data['email'] ?? null,
            $data['address'] ?? null,
            $data['emergency_contact_name'] ?? null,
            $data['emergency_contact_phone'] ?? null,
            $data['medical_history'] ?? null,
            $data['allergies'] ?? null,
            $data['current_medications'] ?? null,
            $data['blood_type'] ?? null,
            $data['insurance_provider'] ?? null,
            $data['insurance_number'] ?? null
        ]);
        
        return $this->db->lastInsertId();
    }
    
    public function updatePatient($id, $data) {
        $sql = "UPDATE patients SET first_name = ?, last_name = ?, date_of_birth = ?, gender = ?, phone = ?, email = ?, address = ?, emergency_contact_name = ?, emergency_contact_phone = ?, medical_history = ?, allergies = ?, current_medications = ?, blood_type = ?, insurance_provider = ?, insurance_number = ? WHERE id = ?";
        
        return $this->db->query($sql, [
            $data['first_name'],
            $data['last_name'],
            $data['date_of_birth'],
            $data['gender'],
            $data['phone'] ?? null,
            $data['email'] ?? null,
            $data['address'] ?? null,
            $data['emergency_contact_name'] ?? null,
            $data['emergency_contact_phone'] ?? null,
            $data['medical_history'] ?? null,
            $data['allergies'] ?? null,
            $data['current_medications'] ?? null,
            $data['blood_type'] ?? null,
            $data['insurance_provider'] ?? null,
            $data['insurance_number'] ?? null,
            $id
        ]);
    }
    
    public function deletePatient($id) {
        $sql = "DELETE FROM patients WHERE id = ?";
        return $this->db->query($sql, [$id]);
    }
    
    public function searchPatients($searchTerm) {
        $sql = "SELECT *, 
                CASE 
                    WHEN date_of_birth IS NOT NULL 
                    THEN FLOOR(DATEDIFF(CURDATE(), date_of_birth) / 365.25)
                    ELSE NULL 
                END as age 
                FROM patients WHERE first_name LIKE ? OR last_name LIKE ? OR patient_id LIKE ? OR email LIKE ? ORDER BY created_at DESC";
        $term = '%' . $searchTerm . '%';
        return $this->db->fetchAll($sql, [$term, $term, $term, $term]);
    }
    
    public function getTotalPatientsCount() {
        $sql = "SELECT COUNT(*) as count FROM patients";
        $result = $this->db->fetchOne($sql);
        return $result['count'] ?? 0;
    }
    
    public function generatePatientId() {
        // Generate a unique patient ID
        $prefix = 'P';
        $sql = "SELECT COUNT(*) as count FROM patients";
        $result = $this->db->fetchOne($sql);
        $count = ($result['count'] ?? 0) + 1;
        return $prefix . str_pad($count, 6, '0', STR_PAD_LEFT);
    }
}
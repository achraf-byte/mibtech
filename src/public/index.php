<?php
require_once __DIR__ . '/../classes/Bootstrap.php';

// Initialize the application
$app = new Bootstrap();
$database = $app->getDatabase();
$smarty = $app->getSmarty();

// Initialize Patient class
$patientClass = new Patient($database);

// Handle different actions
$action = $_GET['action'] ?? 'dashboard';
$id = $_GET['id'] ?? null;

// Handle POST requests
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if ($action === 'create') {
        // Generate patient ID if not provided
        if (empty($_POST['patient_id'])) {
            $_POST['patient_id'] = $patientClass->generatePatientId();
        }
        
        $patientId = $patientClass->createPatient($_POST);
        header('Location: /index.php?action=view&id=' . $patientId);
        exit;
    } elseif ($action === 'update' && $id) {
        $patientClass->updatePatient($id, $_POST);
        header('Location: /index.php?action=view&id=' . $id);
        exit;
    } elseif ($action === 'delete' && $id) {
        $patientClass->deletePatient($id);
        header('Location: /index.php');
        exit;
    }
}

// Handle different pages
switch ($action) {
    case 'list':
        $patients = $patientClass->getAllPatients();
        $smarty->assign('patients', $patients);
        $smarty->assign('page_title', 'Healthcare');
        $smarty->assign('current_action', $action);
        $smarty->display('patient_list.tpl');
        break;
        
    case 'view':
        if ($id) {
            $patient = $patientClass->getPatientById($id);
            if ($patient) {
                $smarty->assign('patient', $patient);
                $smarty->assign('page_title', 'Patient Details - ' . $patient['first_name'] . ' ' . $patient['last_name']);
                $smarty->assign('current_action', $action);
                $smarty->display('patient_view.tpl');
            } else {
                header('Location: /index.php?error=Patient not found');
                exit;
            }
        } else {
            header('Location: /index.php');
            exit;
        }
        break;
        
    case 'create':
        $smarty->assign('page_title', 'Add New Patient');
        $smarty->assign('current_action', $action);
        $smarty->display('patient_form.tpl');
        break;
        
    case 'edit':
        if ($id) {
            $patient = $patientClass->getPatientById($id);
            if ($patient) {
                $smarty->assign('patient', $patient);
                $smarty->assign('page_title', 'Edit Patient - ' . $patient['first_name'] . ' ' . $patient['last_name']);
                $smarty->assign('current_action', $action);
                $smarty->display('patient_form.tpl');
            } else {
                header('Location: /index.php?error=Patient not found');
                exit;
            }
        } else {
            header('Location: /index.php');
            exit;
        }
        break;
        
    case 'search':
        $searchTerm = $_GET['q'] ?? '';
        $patients = [];
        if ($searchTerm) {
            $patients = $patientClass->searchPatients($searchTerm);
        }
        $smarty->assign('patients', $patients);
        $smarty->assign('search_term', $searchTerm);
        $smarty->assign('page_title', 'Search Results');
        $smarty->assign('current_action', $action);
        $smarty->display('patient_list.tpl');
        break;
        
    default: // dashboard
        $totalPatients = $patientClass->getTotalPatientsCount();
        $recentPatients = $patientClass->getAllPatients(5);
        
        $smarty->assign('total_patients', $totalPatients);
        $smarty->assign('recent_patients', $recentPatients);
        $smarty->assign('page_title', 'Dashboard');
        $smarty->assign('current_action', 'dashboard');
        $smarty->display('dashboard.tpl');
        break;
}
?>
{extends file="layout.tpl"}

{block name="content"}
<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">
                    <i class="fas fa-user"></i> {$patient.first_name} {$patient.last_name}
                </h3>
                <div class="card-tools">
                    <a href="/index.php?action=edit&id={$patient.id}" class="btn btn-warning btn-sm">
                        <i class="fas fa-edit"></i> Edit
                    </a>
                    <a href="/index.php?action=list" class="btn btn-secondary btn-sm">
                        <i class="fas fa-arrow-left"></i> Back to List
                    </a>
                </div>
            </div>
            
            <div class="card-body">
                <div class="row">
                    <!-- Basic Information -->
                    <div class="col-md-6">
                        <h5 class="mb-3"><i class="fas fa-user"></i> Basic Information</h5>
                        
                        <table class="table table-bordered">
                            <tr>
                                <th width="40%">Patient ID</th>
                                <td><strong class="text-primary">{$patient.patient_id}</strong></td>
                            </tr>
                            <tr>
                                <th>Full Name</th>
                                <td><strong>{$patient.first_name} {$patient.last_name}</strong></td>
                            </tr>
                            <tr>
                                <th>Date of Birth</th>
                                <td>{$patient.date_of_birth}</td>
                            </tr>
                            <tr>
                                <th>Gender</th>
                                <td>
                                    <span class="badge badge-{if $patient.gender == 'Male'}primary{elseif $patient.gender == 'Female'}info{else}secondary{/if}">
                                        {$patient.gender}
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <th>Phone</th>
                                <td>{$patient.phone|default:'-'}</td>
                            </tr>
                            <tr>
                                <th>Email</th>
                                <td>{$patient.email|default:'-'}</td>
                            </tr>
                            <tr>
                                <th>Address</th>
                                <td>{$patient.address|default:'-'|nl2br}</td>
                            </tr>
                        </table>
                    </div>
                    
                    <!-- Medical Information -->
                    <div class="col-md-6">
                        <h5 class="mb-3"><i class="fas fa-heartbeat"></i> Medical Information</h5>
                        
                        <table class="table table-bordered">
                            <tr>
                                <th width="40%">Blood Type</th>
                                <td>
                                    {if $patient.blood_type}
                                    <span class="badge badge-danger">{$patient.blood_type}</span>
                                    {else}
                                    -
                                    {/if}
                                </td>
                            </tr>
                            <tr>
                                <th>Allergies</th>
                                <td>
                                    {if $patient.allergies}
                                    <div class="alert alert-warning mb-0">
                                        {$patient.allergies|nl2br}
                                    </div>
                                    {else}
                                    <span class="text-muted">None reported</span>
                                    {/if}
                                </td>
                            </tr>
                            <tr>
                                <th>Current Medications</th>
                                <td>{$patient.current_medications|default:'None'|nl2br}</td>
                            </tr>
                            <tr>
                                <th>Medical History</th>
                                <td>{$patient.medical_history|default:'None'|nl2br}</td>
                            </tr>
                        </table>
                    </div>
                </div>
                
                <div class="row mt-4">
                    <!-- Emergency Contact -->
                    <div class="col-md-6">
                        <h5 class="mb-3"><i class="fas fa-phone"></i> Emergency Contact</h5>
                        
                        <table class="table table-bordered">
                            <tr>
                                <th width="40%">Contact Name</th>
                                <td>{$patient.emergency_contact_name|default:'-'}</td>
                            </tr>
                            <tr>
                                <th>Contact Phone</th>
                                <td>{$patient.emergency_contact_phone|default:'-'}</td>
                            </tr>
                        </table>
                    </div>
                    
                    <!-- Insurance Information -->
                    <div class="col-md-6">
                        <h5 class="mb-3"><i class="fas fa-shield-alt"></i> Insurance Information</h5>
                        
                        <table class="table table-bordered">
                            <tr>
                                <th width="40%">Provider</th>
                                <td>{$patient.insurance_provider|default:'-'}</td>
                            </tr>
                            <tr>
                                <th>Policy Number</th>
                                <td>{$patient.insurance_number|default:'-'}</td>
                            </tr>
                        </table>
                    </div>
                </div>
                
                <!-- Record Information -->
                <div class="row mt-4">
                    <div class="col-12">
                        <h5 class="mb-3"><i class="fas fa-info-circle"></i> Record Information</h5>
                        
                        <table class="table table-bordered">
                            <tr>
                                <th width="20%">Created</th>
                                <td>{$patient.created_at}</td>
                                <th width="20%">Last Updated</th>
                                <td>{$patient.updated_at}</td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>
            
            <div class="card-footer">
                <a href="/index.php?action=edit&id={$patient.id}" class="btn btn-warning">
                    <i class="fas fa-edit"></i> Edit Patient
                </a>
                <button type="button" class="btn btn-danger" onclick="deletePatient({$patient.id}, '{$patient.first_name} {$patient.last_name}')">
                    <i class="fas fa-trash"></i> Delete Patient
                </button>
                <a href="/index.php?action=list" class="btn btn-secondary">
                    <i class="fas fa-list"></i> Back to List
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Delete</h5>
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete patient <strong id="deletePatientName"></strong>?</p>
                <p class="text-danger"><small>This action cannot be undone.</small></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                <form id="deleteForm" method="POST" style="display: inline;">
                    <input type="hidden" name="action" value="delete">
                    <button type="submit" class="btn btn-danger">Delete</button>
                </form>
            </div>
        </div>
    </div>
</div>
{/block}

{block name="scripts"}
<script>
function deletePatient(id, name) {
    document.getElementById('deletePatientName').textContent = name;
    document.getElementById('deleteForm').action = '/index.php?action=delete&id=' + id;
    $('#deleteModal').modal('show');
}
</script>
{/block}
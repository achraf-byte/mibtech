{extends file="layout.tpl"}

{block name="content"}
<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">
                    {if isset($patient)}Edit Patient{else}Add New Patient{/if}
                </h3>
                <div class="card-tools">
                    <a href="/index.php?action=list" class="btn btn-secondary btn-sm">
                        <i class="fas fa-arrow-left"></i> Back to List
                    </a>
                </div>
            </div>
            
            <form method="POST" action="/index.php?action={if isset($patient)}update{else}create{/if}{if isset($patient)}&id={$patient.id}{/if}">
                <div class="card-body">
                    <div class="row">
                        <!-- Basic Information -->
                        <div class="col-md-6">
                            <h5 class="mb-3">Basic Information</h5>
                            
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="first_name">First Name *</label>
                                        <input type="text" class="form-control" id="first_name" name="first_name" 
                                               value="{if isset($patient)}{$patient.first_name}{/if}" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="last_name">Last Name *</label>
                                        <input type="text" class="form-control" id="last_name" name="last_name" 
                                               value="{if isset($patient)}{$patient.last_name}{/if}" required>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="date_of_birth">Date of Birth *</label>
                                        <input type="date" class="form-control" id="date_of_birth" name="date_of_birth" 
                                               value="{if isset($patient)}{$patient.date_of_birth}{/if}" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="gender">Gender *</label>
                                        <select class="form-control" id="gender" name="gender" required>
                                            <option value="">Select Gender</option>
                                            <option value="Male" {if isset($patient) && $patient.gender == 'Male'}selected{/if}>Male</option>
                                            <option value="Female" {if isset($patient) && $patient.gender == 'Female'}selected{/if}>Female</option>
                                            <option value="Other" {if isset($patient) && $patient.gender == 'Other'}selected{/if}>Other</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone">Phone</label>
                                        <input type="tel" class="form-control" id="phone" name="phone" 
                                               value="{if isset($patient)}{$patient.phone}{/if}">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="email">Email</label>
                                        <input type="email" class="form-control" id="email" name="email" 
                                               value="{if isset($patient)}{$patient.email}{/if}">
                                    </div>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label for="address">Address</label>
                                <textarea class="form-control" id="address" name="address" rows="3">{if isset($patient)}{$patient.address}{/if}</textarea>
                            </div>
                        </div>
                        
                        <!-- Medical Information -->
                        <div class="col-md-6">
                            <h5 class="mb-3">Medical Information</h5>
                            
                            <div class="form-group">
                                <label for="blood_type">Blood Type</label>
                                <select class="form-control" id="blood_type" name="blood_type">
                                    <option value="">Select Blood Type</option>
                                    <option value="A+" {if isset($patient) && $patient.blood_type == 'A+'}selected{/if}>A+</option>
                                    <option value="A-" {if isset($patient) && $patient.blood_type == 'A-'}selected{/if}>A-</option>
                                    <option value="B+" {if isset($patient) && $patient.blood_type == 'B+'}selected{/if}>B+</option>
                                    <option value="B-" {if isset($patient) && $patient.blood_type == 'B-'}selected{/if}>B-</option>
                                    <option value="AB+" {if isset($patient) && $patient.blood_type == 'AB+'}selected{/if}>AB+</option>
                                    <option value="AB-" {if isset($patient) && $patient.blood_type == 'AB-'}selected{/if}>AB-</option>
                                    <option value="O+" {if isset($patient) && $patient.blood_type == 'O+'}selected{/if}>O+</option>
                                    <option value="O-" {if isset($patient) && $patient.blood_type == 'O-'}selected{/if}>O-</option>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="allergies">Allergies</label>
                                <textarea class="form-control" id="allergies" name="allergies" rows="3" 
                                          placeholder="List any known allergies...">{if isset($patient)}{$patient.allergies}{/if}</textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="current_medications">Current Medications</label>
                                <textarea class="form-control" id="current_medications" name="current_medications" rows="3" 
                                          placeholder="List current medications...">{if isset($patient)}{$patient.current_medications}{/if}</textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="medical_history">Medical History</label>
                                <textarea class="form-control" id="medical_history" name="medical_history" rows="4" 
                                          placeholder="Brief medical history...">{if isset($patient)}{$patient.medical_history}{/if}</textarea>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Emergency Contact & Insurance -->
                    <div class="row">
                        <div class="col-md-6">
                            <h5 class="mb-3">Emergency Contact</h5>
                            
                            <div class="form-group">
                                <label for="emergency_contact_name">Contact Name</label>
                                <input type="text" class="form-control" id="emergency_contact_name" name="emergency_contact_name" 
                                       value="{if isset($patient)}{$patient.emergency_contact_name}{/if}">
                            </div>
                            
                            <div class="form-group">
                                <label for="emergency_contact_phone">Contact Phone</label>
                                <input type="tel" class="form-control" id="emergency_contact_phone" name="emergency_contact_phone" 
                                       value="{if isset($patient)}{$patient.emergency_contact_phone}{/if}">
                            </div>
                        </div>
                        
                        <div class="col-md-6">
                            <h5 class="mb-3">Insurance Information</h5>
                            
                            <div class="form-group">
                                <label for="insurance_provider">Insurance Provider</label>
                                <input type="text" class="form-control" id="insurance_provider" name="insurance_provider" 
                                       value="{if isset($patient)}{$patient.insurance_provider}{/if}">
                            </div>
                            
                            <div class="form-group">
                                <label for="insurance_number">Insurance Number</label>
                                <input type="text" class="form-control" id="insurance_number" name="insurance_number" 
                                       value="{if isset($patient)}{$patient.insurance_number}{/if}">
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="card-footer">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> {if isset($patient)}Update Patient{else}Save Patient{/if}
                    </button>
                    <a href="/index.php?action=list" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
{/block}
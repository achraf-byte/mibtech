{extends file="layout.tpl"}

{block name="content"}

<!-- Statistics Cards -->
<div class="container-fluid">
    <!-- Main Content Grid - Three Column Layout -->
    <div class="row">
        <!-- Left Column: Main Table -->
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title"><i class="fas fa-users"></i> Recent Patients</h3>
                    <div class="card-tools">
                        <span class="badge badge-primary">{count($recent_patients)} patients</span>
                    </div>
                </div>
                <div class="card-body">
                    {if $recent_patients}
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Phone</th>
                                    <th>Last Visit</th>
                                    <th>Department</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                {foreach $recent_patients as $patient}
                                <tr class="patient-card">
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="profile-picture bg-light rounded-circle d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                                <i class="fas fa-user text-muted"></i>
                                            </div>
                                            <div>
                                                <strong>{$patient.first_name} {$patient.last_name}</strong>
                                                <br><small class="text-muted">ID: {$patient.patient_id}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>{$patient.phone|default:'-'}</td>
                                    <td>
                                        {if $patient.age}
                                            {$patient.age} years old
                                        {elseif $patient.date_of_birth}
                                            {$patient.date_of_birth|date_format:'%B %d, %Y'}
                                        {else}
                                            N/A
                                        {/if}
                                    </td>
                                    <td><small class="text-muted">General Medicine</small></td>
                                    <td><span class="badge badge-success">Active</span></td>
                                </tr>
                                {/foreach}
                            </tbody>
                        </table>
                    </div>
                    <div class="text-center mt-3">
                        <a href="/index.php?action=list" class="btn btn-outline-primary">
                            View All Patients <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                    {else}
                    <div class="empty-state">
                        <i class="fas fa-users"></i>
                        <h4>No patients yet</h4>
                        <p>Start by adding your first patient to the system</p>
                        <a href="/index.php?action=create" class="btn btn-primary">
                            <i class="fas fa-user-plus"></i> Add First Patient
                        </a>
                    </div>
                    {/if}
                </div>
            </div>
        </div>
        
        <!-- Right Column: Statistics & Available Doctors -->
        <div class="col-lg-4">
            <!-- Quick Stats Card -->
            <div class="card mb-4">
                <div class="card-header">
                    <h3 class="card-title"><i class="fas fa-chart-line"></i> Today's Overview</h3>
                </div>
                <div class="card-body">
                    <div class="row text-center">
                        <div class="col-6 mb-3">
                            <div class="border rounded-3 p-3" style="border-color: var(--primary-teal) !important;">
                                <h3 class="text-primary mb-1">{$total_patients}</h3>
                                <small class="text-muted">Appointments</small>
                            </div>
                        </div>
                        <div class="col-6 mb-3">
                            <div class="border rounded-3 p-3" style="border-color: var(--success-green) !important;">
                                <h3 class="text-success mb-1">370</h3>
                                <small class="text-muted">Patients</small>
                            </div>
                        </div>
                        <div class="col-6 mb-3">
                            <div class="border rounded-3 p-3" style="border-color: var(--warning-orange) !important;">
                                <h3 class="text-warning mb-1">15</h3>
                                <small class="text-muted">Cancellations</small>
                            </div>
                        </div>
                        <div class="col-6 mb-3">
                            <div class="border rounded-3 p-3" style="border-color: var(--info-blue) !important;">
                                <h3 class="text-info mb-1">8.5</h3>
                                <small class="text-muted">Avg Rating</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Available Doctors Card -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title"><i class="fas fa-user-md"></i> Available Doctors</h3>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-6 mb-3 text-center">
                            <div class="profile-picture bg-primary rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2" style="width: 50px; height: 50px;">
                                <i class="fas fa-user-md text-white"></i>
                            </div>
                            <strong class="d-block">Dr. Smith</strong>
                            <small class="text-muted">Cardiology</small>
                        </div>
                        <div class="col-6 mb-3 text-center">
                            <div class="profile-picture bg-success rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2" style="width: 50px; height: 50px;">
                                <i class="fas fa-user-md text-white"></i>
                            </div>
                            <strong class="d-block">Dr. Johnson</strong>
                            <small class="text-muted">Neurology</small>
                        </div>
                        <div class="col-6 mb-3 text-center">
                            <div class="profile-picture bg-warning rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2" style="width: 50px; height: 50px;">
                                <i class="fas fa-user-md text-white"></i>
                            </div>
                            <strong class="d-block">Dr. Williams</strong>
                            <small class="text-muted">Pediatrics</small>
                        </div>
                        <div class="col-6 mb-3 text-center">
                            <div class="profile-picture bg-info rounded-circle d-flex align-items-center justify-content-center mx-auto mb-2" style="width: 50px; height: 50px;">
                                <i class="fas fa-user-md text-white"></i>
                            </div>
                            <strong class="d-block">Dr. Brown</strong>
                            <small class="text-muted">Surgery</small>
                        </div>
                    </div>
                    <div class="text-center mt-3">
                        <a href="#" class="btn btn-outline-primary btn-sm">
                            View All Doctors <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div><!-- Quick Search Modal -->
<div class="modal fade" id="searchModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-search"></i> Quick Patient Search</h5>
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <form action="/index.php" method="GET">
                    <input type="hidden" name="action" value="search">
                    <div class="form-group">
                        <label for="searchQuery">Search for patient</label>
                        <input type="text" name="q" id="searchQuery" class="form-control" placeholder="Enter patient name, ID, or phone..." autofocus>
                    </div>
                    <div class="form-group mb-0">
                        <button type="submit" class="btn btn-primary btn-block">
                            <i class="fas fa-search"></i> Search Patients
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
{/block}
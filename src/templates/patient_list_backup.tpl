{extends file="layout.tpl"}

{block name="content"}
<div class="container-fluid">
    <!-- Search and Actions -->
    <div class="search-form">
        <div class="row align-items-center">
            <div class="col-md-8">
                <form action="/index.php" method="GET" class="row">
                    <input type="hidden" name="action" value="search">
                    <div class="col-md-10">
                        <input type="text" name="q" class="form-control" placeholder="Search by name, patient ID, phone, or email..." value="{$search_term|default:''}" autofocus>
                    </div>
                    <div class="col-md-2">
                        <button class="btn btn-primary btn-block" type="submit">
                            <i class="fas fa-search"></i> Search
                        </button>
                    </div>
                </form>
            </div>
            <div class="col-md-4 text-right">
                <a href="/index.php?action=create" class="btn btn-success btn-lg">
                    <i class="fas fa-user-plus"></i> Add New Patient
                </a>
            </div>
        </div>
    </div>

    <!-- Patients Table -->
    <div class="card">
        <div class="card-header">
            <h3 class="card-title">
                <i class="fas fa-list"></i> 
                {if isset($search_term) && $search_term}
                    Search Results ({count($patients)} found)
                {else}
                    All Patients ({count($patients)} total)
                {/if}
            </h3>
            <div class="card-tools">
                {if isset($search_term) && $search_term}
                <a href="/index.php?action=list" class="btn btn-secondary btn-sm">
                    <i class="fas fa-times"></i> Clear Search
                </a>
                {/if}
            </div>
        </div>
        
        <div class="card-body">
            {if $patients}
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Patient ID</th>
                            <th>Name</th>
                            <th>Date of Birth</th>
                            <th>Gender</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Actions</th>
                    </thead>
                    <tbody>
                        {foreach $patients as $patient}
                        <tr class="patient-card">
                            <td>
                                <span class="badge badge-primary">{$patient.patient_id}</span>
                            </td>
                            <td>
                                <strong>{$patient.first_name} {$patient.last_name}</strong>
                            </td>
                            <td>{$patient.date_of_birth}</td>
                            <td>
                                <span class="badge badge-{if $patient.gender == 'Male'}primary{elseif $patient.gender == 'Female'}info{else}secondary{/if}">
                                    {$patient.gender}
                                </span>
                            </td>
                            <td>
                                {if $patient.phone}
                                    <a href="tel:{$patient.phone}" class="text-decoration-none">
                                        <i class="fas fa-phone text-success"></i> {$patient.phone}
                                    </a>
                                {else}
                                    <span class="text-muted">-</span>
                                {/if}
                            </td>
                            <td>
                                {if $patient.email}
                                    <a href="mailto:{$patient.email}" class="text-decoration-none">
                                        <i class="fas fa-envelope text-primary"></i> {$patient.email}
                                    </a>
                                {else}
                                    <span class="text-muted">-</span>
                                {/if}
                                <td>{$patient.email|default:'-'}</td>
                                <td>
                                    {if $patient.blood_type}
                                    <span class="badge badge-danger">{$patient.blood_type}</span>
                                    {else}
                                    -
                                    {/if}
                            </td>
                            <td>
                                <div class="btn-group btn-group-sm">
                                    <a href="/index.php?action=view&id={$patient.id}" class="btn btn-outline-primary" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="/index.php?action=edit&id={$patient.id}" class="btn btn-outline-warning" title="Edit Patient">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <button type="button" class="btn btn-outline-danger" title="Delete Patient" onclick="deletePatient({$patient.id}, '{$patient.first_name} {$patient.last_name}')">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        {/foreach}
                    </tbody>
                </table>
            </div>
            {else}
            <div class="text-center py-5">
                <i class="fas fa-users fa-4x text-muted mb-4"></i>
                <h4 class="text-muted mb-3">
                    {if isset($search_term) && $search_term}
                        No patients found matching "{$search_term}"
                    {else}
                        No patients yet
                    {/if}
                </h4>
                <p class="text-muted mb-4">
                    {if isset($search_term) && $search_term}
                        Try adjusting your search terms or browse all patients
                    {else}
                        Start by adding your first patient to the system
                    {/if}
                </p>
                <div>
                    {if isset($search_term) && $search_term}
                        <a href="/index.php?action=list" class="btn btn-secondary me-2">
                            <i class="fas fa-list"></i> View All Patients
                        </a>
                    {/if}
                    <a href="/index.php?action=create" class="btn btn-primary">
                        <i class="fas fa-user-plus"></i> Add New Patient
                    </a>
                </div>
            </div>
            {/if}
        </div>
    </div>
</div>
                            Try a different search term or <a href="/index.php?action=list">view all patients</a>
                        {else}
                            <a href="/index.php?action=create" class="btn btn-primary">Add your first patient</a>
                        {/if}
                    </p>
                </div>
                {/if}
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
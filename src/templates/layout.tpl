<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{$page_title|default:'Patient Management'} | {$app_name}</title>

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- AdminLTE Theme -->
    <link rel="stylesheet" href="/assets/css/adminlte.min.css">
    <!-- Custom Medical Dashboard CSS -->
    <link rel="stylesheet" href="/assets/css/medical-dashboard.css">
</head>
<body class="hold-transition sidebar-mini layout-fixed medical-dashboard">
    <div class="wrapper">

        <!-- Main Sidebar Container -->
        <aside class="main-sidebar sidebar-dark-primary elevation-4">
            <!-- Brand Logo -->
            <a href="/index.php" class="brand-link">
                <img src="/assets/images/logo.png" alt="Medical Dashboard Logo" class="brand-image" style="opacity: 1; max-height: 40px;">
            </a>

            <!-- Sidebar -->
            <div class="sidebar">
                <!-- Sidebar Menu -->
                <nav class="mt-3">
                    <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
                        <li class="nav-item">
                            <a href="/index.php" class="nav-link {if $current_action == 'dashboard' || !isset($current_action)}active{/if}">
                                <i class="nav-icon fas fa-tachometer-alt"></i>
                                <span>DASHBOARD</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="/index.php?action=list" class="nav-link {if $current_action == 'list' || $current_action == 'search'}active{/if}">
                                <i class="nav-icon fas fa-hospital-user"></i>
                                <span>PATIENT DETAILS</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="/index.php?action=create" class="nav-link {if $current_action == 'create' || $current_action == 'edit'}active{/if}">
                                <i class="nav-icon fas fa-user-plus"></i>
                                <span>ADMIT PATIENT</span>
                            </a>
                        </li>
                    </ul>
                </nav>
                <!-- /.sidebar-menu -->
            </div>
            <!-- /.sidebar -->
        </aside>

        <!-- Content Wrapper. Contains page content -->
        <div class="content-wrapper">

            <!-- Main content -->
            <section class="content">
                <div class="container-fluid">
                    {block name="content"}{/block}
                </div>
            </section>
            <!-- /.content -->
        </div>
        <!-- /.content-wrapper -->
    </div>
    <!-- ./wrapper -->

    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <!-- Bootstrap 5 -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- AdminLTE App -->
    <script src="/assets/js/adminlte.min.js"></script>

    {block name="scripts"}{/block}
</body>
</html>
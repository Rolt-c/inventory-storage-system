<%@ Page Title="About Me" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <!-- Header Section -->
    <div class="mb-4">
        <h2 class="fw-bold mb-1"><i class="bi bi-person-badge text-primary me-2"></i>About Developer & Project</h2>
        <p class="text-secondary small mb-0">Project documentation, developer details, and system architecture</p>
    </div>

    <div class="row g-4">
        <!-- Developer Profile Card -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 text-center p-4 h-100">
                <div class="mx-auto mb-3 bg-primary-subtle text-primary rounded-circle d-flex align-items-center justify-content-center" style="width: 85px; height: 85px; font-size: 2.5rem;">
                    <i class="bi bi-person-circle"></i>
                </div>
                <h4 class="fw-bold mb-1">Alwaleed Almutairi</h4>
                <p class="text-muted small mb-3">Database & Web Application Developer</p>
                
                <div class="mb-4"></div>

                <div class="border-top pt-3 text-start small text-secondary">
                    <div class="d-flex justify-content-between py-1 border-bottom">
                        <strong>Project:</strong>
                        <span>Inventory Storage System</span>
                    </div>
                    
                    <div class="d-flex justify-content-between py-1">
                        <strong>Database Used:</strong>
                        <span>Microsoft SQL Server 18</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Project Overview & Features -->
        <div class="col-lg-8">
            <!-- Project Description Card -->
            <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                <h5 class="fw-bold text-dark mb-3"><i class="bi bi-info-circle text-primary me-2"></i>Project Overview</h5>
                <p class="text-secondary mb-0">
                    The <strong>Inventory Storage System</strong> is a full-stack database Website developed to track and manage retail and warehouse stock levels in real time. The system handles automated low-stock warnings, inventory valuation, document reporting, and administrative alerts.
                </p>
            </div>

            <!-- Implemented Modules Grid -->
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <h5 class="fw-bold text-dark mb-3"><i class="bi bi-check2-circle text-success me-2"></i>Key System Features</h5>
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="p-3 bg-light rounded-3 border">
                            <h6 class="fw-bold mb-1"><i class="bi bi-database text-primary me-2"></i>CRUD Operations</h6>
                            <p class="small text-muted mb-0">Manage products, categories, and suppliers using parameterized SQL Server queries.</p>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="p-3 bg-light rounded-3 border">
                            <h6 class="fw-bold mb-1"><i class="bi bi-funnel text-primary me-2"></i>Live Inventory Filters</h6>
                            <p class="small text-muted mb-0">Instant in-memory filtering for All, Low Stock, and Out-of-Stock records.</p>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="p-3 bg-light rounded-3 border">
                            <h6 class="fw-bold mb-1"><i class="bi bi-file-earmark-excel text-success me-2"></i>Data Exporting</h6>
                            <p class="small text-muted mb-0">Dynamic export of filtered inventory datasets directly to Excel (.xls) and Word (.doc).</p>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="p-3 bg-light rounded-3 border">
                            <h6 class="fw-bold mb-1"><i class="bi bi-envelope-at text-warning me-2"></i>Automated Alerts</h6>
                            <p class="small text-muted mb-0">Dispatch stock summary alerts directly to administrators via Gmail SMTP integration.</p>
                        </div>
                    </div>
                </div>

                <!-- Technologies Used Badges -->
                <h6 class="fw-bold text-dark mt-4 mb-2">Technology Stack:</h6>
                <div class="d-flex flex-wrap gap-2">
                    <span class="badge bg-secondary-subtle text-dark border px-3 py-2">C#</span>
                    <span class="badge bg-secondary-subtle text-dark border px-3 py-2">ASP.NET Web Forms</span>
                    <span class="badge bg-secondary-subtle text-dark border px-3 py-2">Microsoft SQL Server</span>
                    <span class="badge bg-secondary-subtle text-dark border px-3 py-2">ADO.NET</span>
                    <span class="badge bg-secondary-subtle text-dark border px-3 py-2">Bootstrap 5</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
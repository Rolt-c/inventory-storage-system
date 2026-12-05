<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="InventoryStorageSystem.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Welcome Header & Badges -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 pb-2 border-bottom">
        <div>
            <h2 class="fw-bold mb-1"><i class="bi bi-speedometer2 text-primary me-2"></i>Inventory Dashboard</h2>
            <p class="text-secondary small mb-0">Overview & Key Performance Indicators</p>
        </div>
        <div class="d-flex gap-2">
            <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-3 py-2 rounded-pill">
                ASP.NET &bull; SQL Server &bull; Bootstrap 5
            </span>
        </div>
    </div>

    <!-- KPI Metric Cards -->
    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 border-start border-primary border-4">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="text-secondary small fw-semibold">TOTAL PRODUCTS</div>
                        <h3 class="fw-bold mb-0 text-dark"><asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label></h3>
                    </div>
                    <div class="bg-primary-subtle text-primary rounded-circle p-3 fs-4 d-flex align-items-center justify-content-center" style="width: 50px; height: 50px;">
                        <i class="bi bi-box-seam"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 border-start border-danger border-4">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="text-secondary small fw-semibold">LOW STOCK ALERTS</div>
                        <h3 class="fw-bold mb-0 text-danger"><asp:Label ID="lblLowStockCount" runat="server" Text="0"></asp:Label></h3>
                    </div>
                    <div class="bg-danger-subtle text-danger rounded-circle p-3 fs-4 d-flex align-items-center justify-content-center" style="width: 50px; height: 50px;">
                        <i class="bi bi-exclamation-triangle"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 border-start border-success border-4">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="text-secondary small fw-semibold">TOTAL VALUE</div>
                        <h3 class="fw-bold mb-0 text-success"><asp:Label ID="lblTotalValue" runat="server" Text="$0.00"></asp:Label></h3>
                    </div>
                    <div class="bg-success-subtle text-success rounded-circle p-3 fs-4 d-flex align-items-center justify-content-center" style="width: 50px; height: 50px;">
                        <i class="bi bi-currency-dollar"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card border-0 shadow-sm rounded-4 p-3 border-start border-info border-4">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <div class="text-secondary small fw-semibold">CATEGORIES</div>
                        <h3 class="fw-bold mb-0 text-info"><asp:Label ID="lblCategoriesCount" runat="server" Text="0"></asp:Label></h3>
                    </div>
                    <div class="bg-info-subtle text-info rounded-circle p-3 fs-4 d-flex align-items-center justify-content-center" style="width: 50px; height: 50px;">
                        <i class="bi bi-tags"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Repeater Control Section (Low Stock Alerts) -->
<div class="card border-0 shadow-sm rounded-4 mb-4">
    <div class="card-header bg-dark text-white py-3 border-0 d-flex justify-content-between align-items-center">
        <div class="hstack gap-2">
            <i class="bi bi-bell-fill text-warning"></i>
            <span class="fw-bold">Urgent Action: Low Stock Product Cards</span>
        </div>
        <span class="badge bg-secondary rounded-pill small">Repeater Control Bound</span>
    </div>
    <div class="card-body p-4">
        <div class="row g-3">
            <asp:Repeater ID="rptLowStockItems" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6">
                        <div class="p-3 border rounded-3 bg-light shadow-sm h-100 d-flex flex-column justify-content-between">
                            <div>
                                <div class="d-flex justify-content-between align-items-start mb-2">
                                    <h6 class="fw-bold text-dark mb-0"><%# Eval("ProductName") %></h6>
                                    <span class="badge bg-danger-subtle text-danger border border-danger-subtle">
                                        Stock: <%# Eval("UnitsInStock") %>
                                    </span>
                                </div>
                                <div class="small text-muted mb-2">
                                    <div><i class="bi bi-tag me-1"></i>Category: <strong><%# Eval("CategoryName") %></strong></div>
                                    <div><i class="bi bi-truck me-1"></i>Supplier: <strong><%# Eval("SupplierName") %></strong></div>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                                <span class="small text-secondary">Threshold: &le; <%# Eval("ReorderLevel") %></span>
                                <a href="Products.aspx" class="btn btn-sm btn-outline-primary py-0 px-2 small">Update</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</div>

    <!-- Main Content Area: Low Stock Watchlist & Quick Actions -->
    <div class="row g-4">
        <!-- Low Stock Watchlist -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 h-100">
                <div class="card-header bg-white border-0 py-3 d-flex justify-content-between align-items-center">
                    <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-bell text-danger me-2"></i>Critical Stock Watchlist</h5>
                    <a href="Products.aspx" class="btn btn-sm btn-outline-primary rounded-pill">Manage All</a>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <asp:GridView ID="gvLowStock" runat="server" CssClass="table table-hover align-middle mb-0" 
                            AutoGenerateColumns="false" EmptyDataText="All products have sufficient stock levels!">
                            <EmptyDataRowStyle CssClass="text-center py-4 text-muted small" />
                            <HeaderStyle CssClass="table-light border-bottom" />
                            <Columns>
                                <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                                <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                                <asp:BoundField DataField="UnitsInStock" HeaderText="Current Stock" />
                                <asp:BoundField DataField="ReorderLevel" HeaderText="Reorder Level" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class="badge bg-danger">Low Stock</span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>

        <!-- Quick Navigation & System Overview -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 mb-4">
                <div class="card-header bg-white border-0 py-3">
                    <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-lightning text-warning me-2"></i>Quick Actions</h5>
                </div>
                <div class="card-body d-flex flex-column gap-2">
                    <a href="Products.aspx" class="btn btn-outline-primary text-start fw-semibold py-2">
                        <i class="bi bi-plus-circle me-2"></i> Add / Edit Products
                    </a>
                    <a href="Reports.aspx" class="btn btn-outline-secondary text-start fw-semibold py-2">
                        <i class="bi bi-file-earmark-bar-graph me-2"></i> View Inventory Reports
                    </a>
                </div>
            </div>

            <div class="card border-0 shadow-sm rounded-4 bg-primary text-white p-4">
                <h6 class="fw-bold mb-2"><i class="bi bi-info-circle me-2"></i>System Status</h6>
                <p class="small text-white-50 mb-0">Database connection active. Inventory counts and total valuation are calculated live from Microsoft SQL Server.</p>
            </div>
        </div>
    </div>
</asp:Content>
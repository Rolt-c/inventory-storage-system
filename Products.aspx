<%@ Page Title="Products Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="InventoryStorageSystem.Products" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header Section -->
    <div class="mb-4">
        <h2 class="fw-bold mb-1"><i class="bi bi-box-seam text-primary me-2"></i>Product Inventory Management</h2>
        <p class="text-secondary small mb-0">Manage store inventory items (Insert, Update, Delete, Select)</p>
    </div>

    <!-- Product Form Card -->
    <div class="card border-0 shadow-sm rounded-4 mb-4">
        <div class="card-header bg-primary text-white fw-semibold py-3 border-0">
            <i class="bi bi-plus-circle me-2"></i>Add / Update Product
        </div>
        <div class="card-body p-4">
            <asp:HiddenField ID="hfProductID" runat="server" />
            
            <div class="row mb-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Product Name</label>
                    <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvProductName" runat="server" ControlToValidate="txtProductName" 
                        ErrorMessage="Product Name is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="ProdGroup" />
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Category</label>
                    <asp:DropDownList ID="ddlCategories" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Supplier</label>
                    <asp:DropDownList ID="ddlSuppliers" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>
            </div>

            <div class="row mb-4">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Unit Price ($)</label>
                    <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtUnitPrice" 
                        ErrorMessage="Price is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="ProdGroup" />
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Units in Stock</label>
                    <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvStock" runat="server" ControlToValidate="txtStock" 
                        ErrorMessage="Stock is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="ProdGroup" />
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Reorder Level</label>
                    <asp:TextBox ID="txtReorder" runat="server" CssClass="form-control" TextMode="Number" Text="10"></asp:TextBox>
                </div>
            </div>

            <!-- Modern Buttons with Icons -->
            <asp:LinkButton ID="btnSave" runat="server" CssClass="btn btn-primary fw-semibold px-4" OnClick="btnSave_Click" ValidationGroup="ProdGroup">
                <i class="bi bi-check-lg me-1"></i> Save Product
            </asp:LinkButton>
            <asp:LinkButton ID="btnClear" runat="server" CssClass="btn btn-outline-secondary ms-2" OnClick="btnClear_Click" CausesValidation="false">
                <i class="bi bi-arrow-counterclockwise me-1"></i> Clear
            </asp:LinkButton>
            
            <asp:Label ID="lblMsg" runat="server" CssClass="ms-3 fw-bold" EnableViewState="false"></asp:Label>
        </div>
    </div>

    <!-- Products GridView Card with Radio Filter Tabs -->
    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-header bg-dark text-white fw-semibold py-3 border-0 d-flex flex-wrap justify-content-between align-items-center gap-2">
            <div>
                <i class="bi bi-table me-2"></i>Product Inventory List
            </div>
            
            <!-- Radio Button Filter Tabs -->
            <div class="d-flex align-items-center">
                <span class="me-2 small text-light">Filter:</span>
                <asp:RadioButtonList ID="rblStockFilter" runat="server" 
                    AutoPostBack="true" 
                    OnSelectedIndexChanged="rblStockFilter_SelectedIndexChanged" 
                    RepeatDirection="Horizontal" 
                    RepeatLayout="Flow" 
                    CssClass="d-flex gap-3 text-white small">
                    <asp:ListItem Text=" All Products" Value="All" Selected="True" />
                    <asp:ListItem Text=" Low Stock" Value="LowStock" />
                    <asp:ListItem Text=" Out of Stock" Value="OutOfStock" />
                </asp:RadioButtonList>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvProducts" runat="server" CssClass="table table-hover align-middle mb-0" 
                    AutoGenerateColumns="false" DataKeyNames="ProductID,CategoryID,SupplierID" OnRowEditing="gvProducts_RowEditing" 
                    OnRowDeleting="gvProducts_RowDeleting">
                    <HeaderStyle CssClass="table-light border-bottom" />
                    <Columns>
                        <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="true" />
                        <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                        <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                        <asp:BoundField DataField="SupplierName" HeaderText="Supplier" />
                        <asp:BoundField DataField="UnitPrice" HeaderText="Price ($)" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="UnitsInStock" HeaderText="Stock" />
                        <asp:BoundField DataField="ReorderLevel" HeaderText="Reorder Level" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-outline-primary me-1" CausesValidation="false">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-sm btn-outline-danger" 
                                    OnClientClick="return confirm('Are you sure you want to delete this product?');" CausesValidation="false">
                                    <i class="bi bi-trash"></i> Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
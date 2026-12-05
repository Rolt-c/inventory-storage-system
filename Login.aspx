<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="InventoryStorageSystem.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Inventory Storage System</title>
    <link rel="icon" type="image/x-icon" href="favicon.ico" />
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons this one "don't touch it" -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
</head>
<body class="bg-body-tertiary d-flex align-items-center justify-content-center min-vh-100">

    <form runat="server" class="card border-0 shadow-lg p-4 p-sm-5 rounded-4" style="width: 100%; max-width: 400px;">
        
        <!-- Header Section -->
        <div class="text-center mb-4">
            <div class="d-inline-flex align-items-center justify-content-center bg-primary bg-opacity-10 text-primary rounded-circle mb-3" style="width: 56px; height: 56px;">
                <i class="bi bi-box-seam-fill fs-3"></i>
            </div>
            <h4 class="fw-bold mb-1">System Login</h4>
            <span class="badge bg-secondary-subtle text-secondary border border-secondary-subtle rounded-pill">
                Inventory Storage 
            </span>
        </div>

        <!-- Floating Username -->
        <div class="form-floating mb-3">
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username"></asp:TextBox>
            <label for="txtUsername"><i class="bi bi-person me-1"></i> Username</label>
        </div>

        <!-- Floating Password -->
        <div class="form-floating mb-2">
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Password"></asp:TextBox>
            <label for="txtPassword"><i class="bi bi-lock me-1"></i> Password</label>
        </div>

        <!-- Red Error Label Directly Under Password -->
        <asp:Label ID="lblError" runat="server" CssClass="text-danger mb-3 d-block small fw-semibold" EnableViewState="false"></asp:Label>

        <!-- Submit Button -->
        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary btn-lg w-100 fw-semibold shadow-sm" OnClick="btnLogin_Click" />

        <!-- Footer Info -->
        <div class="text-center mt-4 pt-3 border-top">
            <small class="text-secondary">Inventory Storage System</small>
        </div>

    </form>

    <!-- Bootstrap 5.3 JS Bundle CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
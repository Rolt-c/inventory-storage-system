<%@ Page Title="Reports & Export" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Reports.aspx.cs" Inherits="InventoryStorageSystem.Reports" EnableEventValidation="false" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header Section -->
    <div class="mb-4">
        <h2 class="fw-bold mb-1"><i class="bi bi-file-earmark-bar-graph text-primary me-2"></i>Reports, Export & Email Notifications</h2>
        <p class="text-secondary small mb-0">Export inventory data and dispatch automated stock alerts</p>
    </div>

    <!-- Export Panel -->
    <div class="card border-0 shadow-sm rounded-4 mb-4">
        <div class="card-header bg-info text-white fw-semibold py-3 border-0">
            <i class="bi bi-download me-2"></i>Export Inventory Data
        </div>
        <div class="card-body p-4">
            <p class="text-secondary mb-3">Select a format to export the current product inventory table or download this notice:</p>
            
            <!-- Export Action Buttons -->
            <div class="d-flex flex-wrap gap-2 mb-4">
                <asp:LinkButton ID="btnExportExcel" runat="server" CssClass="btn btn-success fw-semibold px-3" OnClick="btnExportExcel_Click">
                    <i class="bi bi-file-earmark-excel me-1"></i> Export Table to Excel (.xls)
                </asp:LinkButton>
                <asp:LinkButton ID="btnExportWord" runat="server" CssClass="btn btn-primary fw-semibold px-3" OnClick="btnExportWord_Click">
                    <i class="bi bi-file-earmark-word me-1"></i> Export Table to Word (.doc)
                </asp:LinkButton>
                <button type="button" class="btn btn-danger fw-semibold px-3" onclick="generatePdfNotice()">
                    <i class="bi bi-file-earmark-pdf me-1"></i> Export Notice to PDF (.pdf)
                </button>
            </div>

            <!-- Column Selection Filter -->
            <div class="pt-3 border-top">
                <label class="form-label small fw-bold text-secondary text-uppercase mb-2">
                    <i class="bi bi-layout-three-columns me-1"></i>Include Columns in Report:
                </label>
                <asp:CheckBoxList ID="cblExportColumns" runat="server" RepeatDirection="Horizontal" RepeatLayout="Flow" CssClass="d-flex flex-wrap gap-3 small text-dark">
                    <asp:ListItem Text=" Product ID" Value="ProductID" Selected="True" />
                    <asp:ListItem Text=" Product Name" Value="ProductName" Selected="True" />
                    <asp:ListItem Text=" Category" Value="CategoryName" Selected="True" />
                    <asp:ListItem Text=" Supplier" Value="SupplierName" Selected="True" />
                    <asp:ListItem Text=" Price" Value="UnitPrice" Selected="True" />
                    <asp:ListItem Text=" Stock" Value="UnitsInStock" Selected="True" />
                </asp:CheckBoxList>
            </div>
        </div>
    </div>

    <!-- SMTP Email Notification Panel -->
    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-header bg-warning text-dark fw-semibold py-3 border-0">
            <i class="bi bi-envelope-at me-2"></i>Send Inventory Alert via Gmail SMTP
        </div>
        <div class="card-body p-4">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold">Recipient Email</label>
                    <asp:TextBox ID="txtRecipient" runat="server" CssClass="form-control" Text="" placeholder="name@example.com" ClientIDMode="Static"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvRecipient" runat="server" ControlToValidate="txtRecipient" 
                        ErrorMessage="Recipient email is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="EmailGroup" />
                    <asp:RegularExpressionValidator ID="revRecipient" runat="server" ControlToValidate="txtRecipient"
                        ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                        ErrorMessage="Enter a valid email format!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="EmailGroup" />
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Subject</label>
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" Text="Low Stock Inventory Report" ClientIDMode="Static"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubject" 
                        ErrorMessage="Subject is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="EmailGroup" />
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold">Message Body</label>
                    <asp:TextBox ID="txtBody" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" ClientIDMode="Static">Hello,

Please find the updated inventory storage report below.
All inventory items are currently monitored and tracked in Microsoft SQL Server.

Thanks</asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvBody" runat="server" ControlToValidate="txtBody" 
                        ErrorMessage="Message body is required!" CssClass="text-danger small" Display="Dynamic" ValidationGroup="EmailGroup" />
                </div>

                <div class="col-12 pt-2 d-flex align-items-center">
                    <asp:LinkButton ID="btnSendEmail" runat="server" CssClass="btn btn-dark fw-semibold px-4" OnClick="btnSendEmail_Click" ValidationGroup="EmailGroup">
                        <i class="bi bi-send me-1"></i> Send Email Notification
                    </asp:LinkButton>
                    <asp:Label ID="lblEmailMsg" runat="server" CssClass="ms-3 fw-bold" EnableViewState="false"></asp:Label>
                </div>
            </div>
        </div>
    </div>

    <!-- Client-Side PDF Generation Script -->
    <script>
        function generatePdfNotice() {
            var recipient = document.getElementById('txtRecipient').value;
            var subject = document.getElementById('txtSubject').value;
            var body = document.getElementById('txtBody').value.replace(/\n/g, '<br/>');
            var currentDate = new Date().toLocaleString();

            var printWindow = window.open('', '', 'height=750,width=900');
            printWindow.document.write('<!DOCTYPE html><html><head><title>Inventory Notice - PDF</title>');
            printWindow.document.write('<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">');
            printWindow.document.write('<style>');
            printWindow.document.write('body { font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif; padding: 40px; color: #333; }');
            printWindow.document.write('.letterhead { border-bottom: 3px solid #0d6efd; padding-bottom: 15px; margin-bottom: 30px; }');
            printWindow.document.write('.meta-box { background: #f8f9fa; border: 1px solid #dee2e6; border-radius: 8px; padding: 15px; margin-bottom: 25px; }');
            printWindow.document.write('.content-box { font-size: 15px; line-height: 1.8; white-space: normal; }');
            printWindow.document.write('@media print { @page { margin: 20mm; } body { padding: 0; } }');
            printWindow.document.write('</style></head><body>');

            printWindow.document.write('<div class="letterhead d-flex justify-content-between align-items-center">');
            printWindow.document.write('<div><h2 class="text-primary fw-bold mb-0">Inventory Storage System</h2><p class="text-muted mb-0 small">Official Stock & Notification Memo</p></div>');
            printWindow.document.write('</div>');

            printWindow.document.write('<div class="meta-box">');
            printWindow.document.write('<table class="table table-borderless table-sm mb-0">');
            printWindow.document.write('<tr><td style="width: 15%;" class="fw-bold text-secondary">Recipient:</td><td>' + recipient + '</td></tr>');
            printWindow.document.write('<tr><td class="fw-bold text-secondary">Subject:</td><td><strong>' + subject + '</strong></td></tr>');
            printWindow.document.write('<tr><td class="fw-bold text-secondary">Date:</td><td>' + currentDate + '</td></tr>');
            printWindow.document.write('</table>');
            printWindow.document.write('</div>');

            printWindow.document.write('<h5 class="fw-bold border-bottom pb-2 mb-3">Notice Content</h5>');
            printWindow.document.write('<div class="content-box">' + body + '</div>');

            printWindow.document.write('</body></html>');
            printWindow.document.close();
            printWindow.focus();

            setTimeout(function () {
                printWindow.print();
                printWindow.close();
            }, 350);
        }
    </script>
</asp:Content>
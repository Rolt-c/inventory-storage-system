using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using InventoryStorageSystem.DAL;

namespace InventoryStorageSystem
{
    public partial class Products : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDropdowns();
                BindGrid();
            }
        }

        private void BindDropdowns()
        {
            DataTable dtCat = DataAccess.ExecuteQuery("sp_SelectCategories");
            ddlCategories.DataSource = dtCat;
            ddlCategories.DataTextField = "CategoryName";
            ddlCategories.DataValueField = "CategoryID";
            ddlCategories.DataBind();

            DataTable dtSup = DataAccess.ExecuteQuery("SELECT * FROM Suppliers");
            ddlSuppliers.DataSource = dtSup;
            ddlSuppliers.DataTextField = "SupplierName";
            ddlSuppliers.DataValueField = "SupplierID";
            ddlSuppliers.DataBind();
        }

        private void BindGrid()
        {
            DataTable dt = DataAccess.ExecuteQuery("sp_SelectProducts");

            if (dt != null)
            {
                DataView dv = dt.DefaultView;

                // Apply filter based on selected radio button
                if (rblStockFilter.SelectedValue == "LowStock")
                {
                    dv.RowFilter = "UnitsInStock <= ReorderLevel AND UnitsInStock > 0";
                }
                else if (rblStockFilter.SelectedValue == "OutOfStock")
                {
                    dv.RowFilter = "UnitsInStock = 0";
                }

                gvProducts.DataSource = dv;
                gvProducts.DataBind();
            }
        }

        protected void rblStockFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindGrid();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Server-side validation check
            if (string.IsNullOrWhiteSpace(txtProductName.Text) || string.IsNullOrWhiteSpace(txtUnitPrice.Text))
            {
                lblMsg.Text = "Server Error: All required fields must be filled!";
                lblMsg.CssClass = "text-danger ms-3 fw-bold";
                return;
            }

            string productName = txtProductName.Text.Trim();
            int categoryId = Convert.ToInt32(ddlCategories.SelectedValue);
            int supplierId = Convert.ToInt32(ddlSuppliers.SelectedValue);
            decimal unitPrice = Convert.ToDecimal(txtUnitPrice.Text);
            int stock = Convert.ToInt32(txtStock.Text);
            int reorder = Convert.ToInt32(txtReorder.Text);

            if (string.IsNullOrEmpty(hfProductID.Value))
            {
                // Insert
                SqlParameter[] paramsInsert = {
                    new SqlParameter("@ProductName", productName),
                    new SqlParameter("@CategoryID", categoryId),
                    new SqlParameter("@SupplierID", supplierId),
                    new SqlParameter("@UnitPrice", unitPrice),
                    new SqlParameter("@UnitsInStock", stock),
                    new SqlParameter("@ReorderLevel", reorder)
                };
                DataAccess.ExecuteNonQuery("sp_InsertProduct", paramsInsert);
                lblMsg.Text = "Product added successfully!";
            }
            else
            {
                // Update
                int productId = Convert.ToInt32(hfProductID.Value);
                SqlParameter[] paramsUpdate = {
                    new SqlParameter("@ProductID", productId),
                    new SqlParameter("@ProductName", productName),
                    new SqlParameter("@CategoryID", categoryId),
                    new SqlParameter("@SupplierID", supplierId),
                    new SqlParameter("@UnitPrice", unitPrice),
                    new SqlParameter("@UnitsInStock", stock),
                    new SqlParameter("@ReorderLevel", reorder)
                };
                DataAccess.ExecuteNonQuery("sp_UpdateProduct", paramsUpdate);
                lblMsg.Text = "Product updated successfully!";
                hfProductID.Value = "";
            }

            lblMsg.CssClass = "text-success ms-3 fw-bold";
            ClearForm();
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtProductName.Text = "";
            txtUnitPrice.Text = "";
            txtStock.Text = "";
            txtReorder.Text = "10";
            hfProductID.Value = "";

            if (ddlCategories.Items.Count > 0) ddlCategories.SelectedIndex = 0;
            if (ddlSuppliers.Items.Count > 0) ddlSuppliers.SelectedIndex = 0;

            btnSave.Text = "<i class=\"bi bi-check-lg me-1\"></i> Save Product";
        }

        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int rowIndex = e.NewEditIndex;
            GridViewRow row = gvProducts.Rows[rowIndex];

            int productId = Convert.ToInt32(gvProducts.DataKeys[rowIndex]["ProductID"]);
            hfProductID.Value = productId.ToString();

            txtProductName.Text = Server.HtmlDecode(row.Cells[1].Text);

            // Populate Category dropdown
            if (gvProducts.DataKeys[rowIndex]["CategoryID"] != null && gvProducts.DataKeys[rowIndex]["CategoryID"] != DBNull.Value)
            {
                ddlCategories.SelectedValue = gvProducts.DataKeys[rowIndex]["CategoryID"].ToString();
            }
            else
            {
                ddlCategories.ClearSelection();
                var catItem = ddlCategories.Items.FindByText(Server.HtmlDecode(row.Cells[2].Text));
                if (catItem != null) catItem.Selected = true;
            }

            // Populate Supplier dropdown
            if (gvProducts.DataKeys[rowIndex]["SupplierID"] != null && gvProducts.DataKeys[rowIndex]["SupplierID"] != DBNull.Value)
            {
                ddlSuppliers.SelectedValue = gvProducts.DataKeys[rowIndex]["SupplierID"].ToString();
            }
            else
            {
                ddlSuppliers.ClearSelection();
                var supItem = ddlSuppliers.Items.FindByText(Server.HtmlDecode(row.Cells[3].Text));
                if (supItem != null) supItem.Selected = true;
            }

            txtUnitPrice.Text = row.Cells[4].Text.Replace("$", "").Trim();
            txtStock.Text = row.Cells[5].Text;
            txtReorder.Text = row.Cells[6].Text;

            btnSave.Text = "<i class=\"bi bi-arrow-repeat me-1\"></i> Update Product";
            e.Cancel = true;
        }

        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex]["ProductID"]);
            SqlParameter[] param = { new SqlParameter("@ProductID", productId) };
            DataAccess.ExecuteNonQuery("sp_DeleteProduct", param);

            lblMsg.Text = "Product deleted successfully!";
            lblMsg.CssClass = "text-success ms-3 fw-bold";
            BindGrid();
        }
    }
}
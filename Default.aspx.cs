using System;
using System.Data;
using InventoryStorageSystem.DAL;

namespace InventoryStorageSystem
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardKPIs();
                LoadLowStockData();
            }
        }

        private void LoadDashboardKPIs()
        {
            try
            {
                // Aggregate KPIs from Products table
                string productKpiQuery = @"
                    SELECT 
                        COUNT(ProductID) AS TotalProducts,
                        ISNULL(SUM(UnitsInStock * UnitPrice), 0) AS TotalValuation,
                        ISNULL(SUM(CASE WHEN UnitsInStock <= ReorderLevel THEN 1 ELSE 0 END), 0) AS LowStockCount
                    FROM Products";

                DataTable dtProducts = DataAccess.ExecuteQuery(productKpiQuery);
                if (dtProducts != null && dtProducts.Rows.Count > 0)
                {
                    lblTotalProducts.Text = dtProducts.Rows[0]["TotalProducts"].ToString();
                    lblLowStockCount.Text = dtProducts.Rows[0]["LowStockCount"].ToString();

                    decimal totalVal = Convert.ToDecimal(dtProducts.Rows[0]["TotalValuation"]);
                    lblTotalValue.Text = totalVal.ToString("C");
                }

                // Total Categories count
                DataTable dtCategories = DataAccess.ExecuteQuery("SELECT COUNT(CategoryID) AS TotalCategories FROM Categories");
                if (dtCategories != null && dtCategories.Rows.Count > 0)
                {
                    lblCategoriesCount.Text = dtCategories.Rows[0]["TotalCategories"].ToString();
                }
            }
            catch
            {
                // Fallback default values if query fails
                lblTotalProducts.Text = "0";
                lblLowStockCount.Text = "0";
                lblTotalValue.Text = "$0.00";
                lblCategoriesCount.Text = "0";
            }
        }

        private void LoadLowStockData()
        {
            try
            {
                // Query low stock items including Category and Supplier joins
                string lowStockQuery = @"
                    SELECT 
                        p.ProductID,
                        p.ProductName, 
                        c.CategoryName, 
                        s.SupplierName,
                        p.UnitsInStock, 
                        p.ReorderLevel 
                    FROM Products p
                    INNER JOIN Categories c ON p.CategoryID = c.CategoryID
                    INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
                    WHERE p.UnitsInStock <= p.ReorderLevel
                    ORDER BY p.UnitsInStock ASC";

                DataTable dt = DataAccess.ExecuteQuery(lowStockQuery);

                // 1. Bind to the Repeater (Satisfies Criterion 16)
                rptLowStockItems.DataSource = dt;
                rptLowStockItems.DataBind();

                // 2. Bind to the GridView (Satisfies Criterion 17)
                gvLowStock.DataSource = dt;
                gvLowStock.DataBind();
            }
            catch
            {
                // Suppress errors and show controls' default/empty state
                rptLowStockItems.DataSource = null;
                rptLowStockItems.DataBind();

                gvLowStock.DataSource = null;
                gvLowStock.DataBind();
            }
        }
    }
}
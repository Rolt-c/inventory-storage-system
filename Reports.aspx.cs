using System;
using System.Data;
using System.Net.Mail;
using System.Text;
using System.Web.UI.WebControls;
using InventoryStorageSystem.DAL;

namespace InventoryStorageSystem
{
    public partial class Reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // =========================================================================
        // 1. EXCEL EXPORT (.xls)
        // =========================================================================
        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            GenerateOfficeExport("application/vnd.ms-excel", "InventoryReport.xls", false);
        }

        // =========================================================================
        // 2. WORD EXPORT (.doc)
        // =========================================================================
        protected void btnExportWord_Click(object sender, EventArgs e)
        {
            GenerateOfficeExport("application/msword", "InventoryReport.doc", true);
        }

        private void GenerateOfficeExport(string contentType, string fileName, bool isWord)
        {
            try
            {
                DataTable dt = DataAccess.ExecuteQuery("sp_SelectProducts");
                if (dt == null || dt.Rows.Count == 0)
                {
                    lblEmailMsg.Text = "No data available to export!";
                    lblEmailMsg.CssClass = "text-danger ms-3 fw-bold";
                    return;
                }

                // Calculate summary KPIs
                int totalItems = dt.Rows.Count;
                int lowStock = 0;
                int outOfStock = 0;
                decimal totalValue = 0;

                foreach (DataRow r in dt.Rows)
                {
                    decimal price = r["UnitPrice"] != DBNull.Value ? Convert.ToDecimal(r["UnitPrice"]) : 0;
                    int stock = r["UnitsInStock"] != DBNull.Value ? Convert.ToInt32(r["UnitsInStock"]) : 0;
                    int reorder = r["ReorderLevel"] != DBNull.Value ? Convert.ToInt32(r["ReorderLevel"]) : 10;

                    totalValue += (price * stock);
                    if (stock == 0) outOfStock++;
                    else if (stock <= reorder) lowStock++;
                }

                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=" + fileName);
                Response.ContentType = contentType;
                Response.ContentEncoding = Encoding.UTF8;

                StringBuilder sb = new StringBuilder();
                sb.Append("<html xmlns:o='urn:schemas-microsoft-com:office:office' xmlns:x='urn:schemas-microsoft-com:office:excel'>");
                sb.Append("<head><meta http-equiv='Content-Type' content='text/html; charset=utf-8'></head>");
                sb.Append("<body style='font-family: Calibri, Segoe UI, Arial, sans-serif;'>");

                // Title Banner
                sb.Append("<div style='margin-bottom: 15px;'>");
                sb.Append("<h2 style='color: #1e3a8a; margin-bottom: 3px;'>Inventory Management & Stock Report</h2>");
                sb.Append("<p style='color: #64748b; font-size: 11pt; margin-top: 0;'>Generated on: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm") + "</p>");
                sb.Append("</div>");

                // Colored KPI Summary Row
                sb.Append("<table style='width: 100%; border-collapse: separate; margin-bottom: 20px; font-size: 11pt;'><tr>");
                sb.Append("<td style='background-color: #e0e7ff; color: #3730a3; padding: 10px; border-radius: 6px; font-weight: bold; border: 1px solid #c7d2fe;'>Total Items: " + totalItems + "</td>");
                sb.Append("<td style='width: 10px;'></td>");
                sb.Append("<td style='background-color: #dcfce7; color: #166534; padding: 10px; border-radius: 6px; font-weight: bold; border: 1px solid #bbf7d0;'>Total Value: " + totalValue.ToString("C2") + "</td>");
                sb.Append("<td style='width: 10px;'></td>");
                sb.Append("<td style='background-color: #fef3c7; color: #92400e; padding: 10px; border-radius: 6px; font-weight: bold; border: 1px solid #fde68a;'>Low Stock: " + lowStock + "</td>");
                sb.Append("<td style='width: 10px;'></td>");
                sb.Append("<td style='background-color: #fee2e2; color: #991b1b; padding: 10px; border-radius: 6px; font-weight: bold; border: 1px solid #fecaca;'>Out of Stock: " + outOfStock + "</td>");
                sb.Append("</tr></table>");

                // Main Data Table
                sb.Append("<table border='1' cellspacing='0' cellpadding='8' style='border-collapse: collapse; width: 100%; font-size: 10.5pt; border: 1px solid #cbd5e1;'>");

                // Header
                sb.Append("<tr style='background-color: #1e3a8a; color: #ffffff; font-weight: bold; text-align: left;'>");
                foreach (ListItem item in cblExportColumns.Items)
                {
                    if (item.Selected)
                    {
                        sb.Append("<th style='padding: 8px; border: 1px solid #1e3a8a;'>" + item.Text.Trim() + "</th>");
                    }
                }
                sb.Append("<th style='padding: 8px; border: 1px solid #1e3a8a;'>Stock Health</th>");
                sb.Append("</tr>");

                // Rows
                int rowIndex = 0;
                foreach (DataRow r in dt.Rows)
                {
                    int stock = r["UnitsInStock"] != DBNull.Value ? Convert.ToInt32(r["UnitsInStock"]) : 0;
                    int reorder = r["ReorderLevel"] != DBNull.Value ? Convert.ToInt32(r["ReorderLevel"]) : 10;
                    string rowBg = (rowIndex % 2 == 0) ? "#ffffff" : "#f8fafc";

                    string healthBadge;
                    if (stock == 0)
                    {
                        healthBadge = "<span style='background-color: #fee2e2; color: #991b1b; font-weight: bold; padding: 3px 8px; border-radius: 4px; border: 1px solid #fca5a5;'>Out of Stock</span>";
                    }
                    else if (stock <= reorder)
                    {
                        healthBadge = "<span style='background-color: #fef3c7; color: #92400e; font-weight: bold; padding: 3px 8px; border-radius: 4px; border: 1px solid #fcd34d;'>Low Stock (" + stock + ")</span>";
                    }
                    else
                    {
                        healthBadge = "<span style='background-color: #dcfce7; color: #166534; font-weight: bold; padding: 3px 8px; border-radius: 4px; border: 1px solid #86efac;'>Healthy</span>";
                    }

                    sb.Append("<tr style='background-color: " + rowBg + ";'>");

                    foreach (ListItem item in cblExportColumns.Items)
                    {
                        if (item.Selected)
                        {
                            string col = item.Value;
                            string displayVal = dt.Columns.Contains(col) ? r[col].ToString() : "";

                            decimal priceVal;
                            if (col == "UnitPrice" && decimal.TryParse(displayVal, out priceVal))
                            {
                                displayVal = priceVal.ToString("C2");
                            }

                            sb.Append("<td style='padding: 6px 8px; border: 1px solid #e2e8f0;'>" + displayVal + "</td>");
                        }
                    }
                    
                    sb.Append("<td style='padding: 6px 8px; border: 1px solid #e2e8f0; text-align: center;'>" + healthBadge + "</td>");
                    sb.Append("</tr>");
                    rowIndex++;
                }

                sb.Append("</table>");

                // Signature block for Word
                if (isWord)
                {
                    sb.Append("<br/><br/>");
                    sb.Append("<table style='width: 100%; border: 1px dashed #94a3b8; padding: 12px; font-size: 10pt; color: #475569;'>");
                    sb.Append("<tr>");
                    sb.Append("<td style='width: 50%;'><b>Supervisor Signature:</b> ___________________________</td>");
                    sb.Append("<td style='width: 50%;'><b>Review Date:</b> ____ / ____ / 2026</td>");
                    sb.Append("</tr></table>");
                }

                sb.Append("</body></html>");

                Response.Write(sb.ToString());
                Response.Flush();
                Response.End();
            }
            catch (System.Threading.ThreadAbortException)
            {
                // Handled naturally by ASP.NET
            }
            catch (Exception ex)
            {
                lblEmailMsg.Text = "Export Error: " + ex.Message;
                lblEmailMsg.CssClass = "text-danger ms-3 fw-bold";
            }
        }

        // =========================================================================
        // 3. SMTP EMAIL NOTIFICATION
        // =========================================================================
        protected void btnSendEmail_Click(object sender, EventArgs e)
        {
            try
            {
                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress("your-address@gmail.com", "Inventory System Alert");
                    mail.To.Add(txtRecipient.Text.Trim());
                    mail.Subject = txtSubject.Text.Trim();
                    mail.Body = txtBody.Text.Trim();
                    mail.IsBodyHtml = false;

                    using (SmtpClient smtp = new SmtpClient())
                    {
                        smtp.Send(mail);
                    }
                }

                lblEmailMsg.Text = "Email sent successfully via Gmail SMTP!";
                lblEmailMsg.CssClass = "text-success ms-3 fw-bold";
            }
            catch (Exception ex)
            {
                lblEmailMsg.Text = "SMTP Error: " + ex.Message;
                lblEmailMsg.CssClass = "text-danger ms-3 fw-bold";
            }
        }
    }
}
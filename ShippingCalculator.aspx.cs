using System;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class ShippingCalculator : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            double weight, distance, height, length, breadth;

            if (double.TryParse(txtWeight.Text, out weight) &&
                double.TryParse(txtDistance.Text, out distance) &&
                double.TryParse(txtHeight.Text, out height) &&
                double.TryParse(txtLength.Text, out length) &&
                double.TryParse(txtBreadth.Text, out breadth))
            {
                // Industrial volumetric weight
                double volumetricWeight = (height * length * breadth) / 5000.0;
                double chargeableWeight = Math.Max(weight, volumetricWeight);

                // Cost calculation
                double weightCost = chargeableWeight * 12; // ₹12 per kg
                double distanceCost = distance * 0.6;      // ₹0.6 per km
                double totalCost = weightCost + distanceCost;

                lblResult.Text = $"<p>Weight Charge: ₹{weightCost:F2}</p>" +
                                 $"<p>Distance Charge: ₹{distanceCost:F2}</p>" +
                                 $"<p><strong>Total: ₹{totalCost:F2}</strong></p>";

                pnlResult.Visible = true;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "showResult", "showResult();", true);
            }
            else
            {
                lblResult.Text = "<p>Invalid Input! Please enter valid numbers.</p>";
                pnlResult.Visible = true;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "showResult", "showResult();", true);
            }
        }
    }
}

using System;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                AdTimer.Tick += AdTimer_Tick;
            }
        }

        protected void AdTimer_Tick(object sender, EventArgs e)
        {
            AdRotator1.DataBind();
        }
    }
}

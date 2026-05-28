using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LP32026Clase10
{
    public partial class Fetch : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [System.Web.Services.WebMethod]
        public static string GetDate()
        {
            return DateTime.Now.ToString("HH:mm:ss");
        }
        [System.Web.Services.WebMethod]
        public static string GetProductos()
        {
            List<string> productos = new List<string>
            {
                "Pan",
                "Leche",
                "Agua",
                "Arroz"
            };
            var serializer = new System.Web.Script.Serialization.JavaScriptSerializer();
            return serializer.Serialize(productos);
        }
    }
}
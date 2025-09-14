using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using MySql.Data.MySqlClient;

public partial class Calendar : System.Web.UI.Page
{
    public String JSONData = "";
    public String id = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        if (!String.IsNullOrEmpty(Request.QueryString["faculty_id"]))
        {
            this.id = Request.QueryString["faculty_id"];
        }
    }
}
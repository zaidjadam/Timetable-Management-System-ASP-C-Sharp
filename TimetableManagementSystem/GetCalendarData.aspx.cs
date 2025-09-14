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
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        GetCalendar cal = new GetCalendar();
        if (Convert.ToString(Session["login_level"]) == "2")
        {
            this.JSONData = cal.getTimeableData(Convert.ToString(Session["users_id"]));
        } 
        else
        {
            id = Request.QueryString["faculty_id"];
            this.JSONData = cal.getTimeableData(id);
        }
            
    }
}
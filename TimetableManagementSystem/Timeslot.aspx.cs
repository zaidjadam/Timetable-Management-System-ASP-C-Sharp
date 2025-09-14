using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;

public partial class Timeslot : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["timeslot_id"]))
        {
            id = Request.QueryString["timeslot_id"];
            editData(id);

        }
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM timeslot WHERE timeslot_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        timeslot_id.Text = Convert.ToString(dr["timeslot_id"]);
        timeslot_name.Text = Convert.ToString(dr["timeslot_name"]);
        timeslot_description.Text = Convert.ToString(dr["timeslot_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;

        if (!String.IsNullOrEmpty(timeslot_id.Text))
        {
            SQL = "UPDATE timeslot set timeslot_name = @0, timeslot_description = @1 WHERE timeslot_id = @2";
        }
        else
        {
            SQL = "INSERT INTO timeslot (timeslot_name, timeslot_description) VALUES(@0,@1)";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@0", timeslot_name.Text);
        insertCommand.Parameters.AddWithValue("@1", Convert.ToString(timeslot_description.Text));
        insertCommand.Parameters.AddWithValue("@2", timeslot_id.Text);
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Timeslot-report.aspx");
    }
}
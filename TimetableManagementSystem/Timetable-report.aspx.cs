using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using MySql.Data.MySqlClient;

public partial class Faculty_report : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        showDataListing();
    }

    public void showDataListing()
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM `timetable`, `subject`,`faculty`,`timeslot`, `room` WHERE timetable_room_id = room_id AND faculty_id = timetable_faculty_id AND subject_id = timetable_subject_id AND timetable_timeslot_id = timeslot_id";
        MySqlCommand cmd = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(cmd);
        adp.Fill(dt);
        DataReportListing.DataSource = dt;
        DataReportListing.DataBind();
        cn.con.Close();
    }

    protected void deleteData_Click(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        DBConnection cn = new DBConnection();
        String SQL = "DELETE FROM timetable WHERE timetable_id = @0";
        MySqlCommand cmd = new MySqlCommand(SQL, cn.con);
        cmd.Parameters.AddWithValue("@0", btn.CommandArgument);
        cmd.ExecuteNonQuery();
        showDataListing();
    }

    protected void editData_Click(object sender, EventArgs e)
    {
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;
using System.IO;

public partial class Teacher : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        if (!String.IsNullOrEmpty(Request.QueryString["timetable_id"]))
        {
            id = Request.QueryString["timetable_id"];
        }
    }
    public DataRow showTimetableDetails()
    {
        DBConnection cn = new DBConnection();
        String id = Request.QueryString["timetable_id"];
        String SQL = "SELECT * FROM `timetable`, `subject`,`faculty`,`timeslot`, `room` WHERE room_id = timetable_room_id AND faculty_id = timetable_faculty_id AND subject_id = timetable_subject_id AND timetable_timeslot_id = timeslot_id AND timetable_id = " + id ;
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
       
        cn.con.Close();
        return dr;
    }
}
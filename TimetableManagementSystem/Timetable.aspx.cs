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
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["timetable_id"]))
        {
            id = Request.QueryString["timetable_id"];
            editData(id);
        }
        if (!Page.IsPostBack)
        {
            FillFacultyListing();
            FillRoomListing();
            FillSubjectListing();
            FillTimelotListing();
        }
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM timetable WHERE timetable_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        timetable_id.Text = Convert.ToString(dr["timetable_id"]);
        timetable_faculty_id.Text = Convert.ToString(dr["timetable_faculty_id"]);
        timetable_room_id.Text = Convert.ToString(dr["timetable_room_id"]);
        timetable_subject_id.Text = Convert.ToString(dr["timetable_subject_id"]);
        timetable_from_date.Text = Convert.ToString(dr["timetable_from_date"]);
        timetable_timeslot_id.Text = Convert.ToString(dr["timetable_timeslot_id"]);
        timetable_description.Text = Convert.ToString(dr["timetable_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;

        ////Upload File to database /////
      
  
        if (!String.IsNullOrEmpty(timetable_id.Text))
        {
            SQL = "UPDATE `timetable` SET `timetable_faculty_id` = @1, `timetable_room_id` = @2, `timetable_subject_id` = @3, `timetable_from_date` = @4 ,  `timetable_to_date` = @5, `timetable_timeslot_id` = @6, `timetable_description` = @7 WHERE `timetable_id` = @8;";

        }
        else
        {
            SQL = "INSERT INTO `timetable` ( `timetable_faculty_id`, `timetable_room_id`, `timetable_subject_id`, `timetable_from_date`, `timetable_timeslot_id`, `timetable_description`) VALUES (@1, @2, @3, @4, @6, @7)";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@1", timetable_faculty_id.Text);
        insertCommand.Parameters.AddWithValue("@2", timetable_room_id.Text);
        insertCommand.Parameters.AddWithValue("@3", timetable_subject_id.Text);
        insertCommand.Parameters.AddWithValue("@4", timetable_from_date.Text);
        insertCommand.Parameters.AddWithValue("@6", timetable_timeslot_id.Text);
        insertCommand.Parameters.AddWithValue("@7", timetable_description.Text);
        insertCommand.Parameters.AddWithValue("@8", timetable_id.Text);
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Timetable-report.aspx?msg=Timetable record saved successfully !!! "); 
    }
    private void FillFacultyListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From faculty", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        timetable_faculty_id.DataValueField = "faculty_id";
        timetable_faculty_id.DataTextField = "faculty_name";
        timetable_faculty_id.DataSource = dt;
        timetable_faculty_id.DataBind();
        timetable_faculty_id.Items.Insert(0, "Please Select");
    }
    private void FillRoomListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From room", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        timetable_room_id.DataValueField = "room_id";
        timetable_room_id.DataTextField = "room_title";
        timetable_room_id.DataSource = dt;
        timetable_room_id.DataBind();
        timetable_room_id.Items.Insert(0, "Please Select");
    }
    private void FillSubjectListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From subject", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        timetable_subject_id.DataValueField = "subject_id";
        timetable_subject_id.DataTextField = "subject_title";
        timetable_subject_id.DataSource = dt;
        timetable_subject_id.DataBind();
        timetable_subject_id.Items.Insert(0, "Please Select");
    }
    private void FillTimelotListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From timeslot", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        timetable_timeslot_id.DataValueField = "timeslot_id";
        timetable_timeslot_id.DataTextField = "timeslot_name";
        timetable_timeslot_id.DataSource = dt;
        timetable_timeslot_id.DataBind();
        timetable_timeslot_id.Items.Insert(0, "Please Select");
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;

public partial class Subject : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["subject_id"]))
        {
            id = Request.QueryString["subject_id"];
            editData(id);
        }
        if (!Page.IsPostBack)
        {
            FillSubjectRecord();
        }

    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM `subject` WHERE subject_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0]; 
        subject_id.Text = Convert.ToString(dr["subject_id"]);
        subject_course_id.Text = Convert.ToString(dr["subject_course_id"]);
        subject_title.Text = Convert.ToString(dr["subject_title"]);
        subject_description.Text = Convert.ToString(dr["subject_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;
        if (!String.IsNullOrEmpty(subject_id.Text))
        {
            SQL = "UPDATE `subject` SET `subject_course_id` = @4, `subject_title`= @3, `subject_description` = @5 WHERE `subject_id` = @6;";
        }
        else
        {
            SQL = "INSERT INTO `subject` (`subject_title`, `subject_course_id`, `subject_description`) VALUES (@3, @4, @5);";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;
        insertCommand.Parameters.AddWithValue("@3", subject_title.Text);
        insertCommand.Parameters.AddWithValue("@4", subject_course_id.Text);
        insertCommand.Parameters.AddWithValue("@5", subject_description.Text);
        insertCommand.Parameters.AddWithValue("@6", subject_id.Text);
        
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Subject-report.aspx");
    }
   
    private void FillSubjectRecord()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From course", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        subject_course_id.DataValueField = "course_id";
        subject_course_id.DataTextField = "course_name";
        subject_course_id.DataSource = dt;
        subject_course_id.DataBind();
        subject_course_id.Items.Insert(0, "Please Select");
    }
} 
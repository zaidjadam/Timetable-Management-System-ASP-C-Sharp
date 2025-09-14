using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;

public partial class Course : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["course_id"]))
        {
            id = Request.QueryString["course_id"];
            editData(id);

        }
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM course WHERE course_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        course_id.Text = Convert.ToString(dr["course_id"]);
        course_name.Text = Convert.ToString(dr["course_name"]);
        course_description.Text = Convert.ToString(dr["course_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;

        if (!String.IsNullOrEmpty(course_id.Text))
        {
            SQL = "UPDATE course set course_name = @0, course_description = @1 WHERE course_id = @2";
        }
        else
        {
            SQL = "INSERT INTO course (course_name, course_description) VALUES(@0,@1)";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@0", course_name.Text);
        insertCommand.Parameters.AddWithValue("@1", Convert.ToString(course_description.Text));
        insertCommand.Parameters.AddWithValue("@2", course_id.Text);
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Course-report.aspx");
    }
}
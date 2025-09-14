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
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["faculty_id"]))
        {
            id = Request.QueryString["faculty_id"];
            editData(id);
        }
        if (!Page.IsPostBack)
        {
            FillCityListing();
            FillStateListing();
            FillCountryListing();
        }
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM faculty WHERE faculty_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        faculty_id.Text = Convert.ToString(dr["faculty_id"]);
        faculty_username.Text = Convert.ToString(dr["faculty_name"]);
        faculty_password.Text = Convert.ToString(dr["faculty_add1"]);
        faculty_name.Text = Convert.ToString(dr["faculty_name"]);
        faculty_add1.Text = Convert.ToString(dr["faculty_add1"]);
        faculty_add2.Text = Convert.ToString(dr["faculty_add2"]);
        faculty_city.Text = Convert.ToString(dr["faculty_city"]);
        faculty_state.Text = Convert.ToString(dr["faculty_state"]);
        faculty_country.Text = Convert.ToString(dr["faculty_country"]);
        faculty_email.Text = Convert.ToString(dr["faculty_email"]);
        faculty_mobile.Text = Convert.ToString(dr["faculty_mobile"]);
        faculty_gender.Text = Convert.ToString(dr["faculty_gender"]);
        faculty_dob.Text = Convert.ToString(dr["faculty_dob"]);
        faculty_details.Text = Convert.ToString(dr["faculty_details"]);
        upload_file.Text = Convert.ToString(dr["faculty_photo"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;
        string fileName = upload_file.Text;

        ////Upload File to database /////
        if (faculty_photo.HasFile)
        {
            fileName = Path.GetFileName(faculty_photo.PostedFile.FileName);
            faculty_photo.PostedFile.SaveAs(Server.MapPath("uploads/") + fileName);
        }

        if (!String.IsNullOrEmpty(faculty_id.Text))
        {
            SQL = "UPDATE `faculty` SET `faculty_username`= @18, `faculty_password`= @19, `faculty_photo` = @17, `faculty_name` = @5, `faculty_add1` = @6, `faculty_add2` = @7, `faculty_city` = @8, `faculty_state` = @9, `faculty_country` = @10, `faculty_email` = @11, `faculty_mobile` = @12, `faculty_gender` = @13, `faculty_dob` = @14, `faculty_details` = @15 WHERE `faculty_id` = @16";
        }
        else
        {
            SQL = "INSERT INTO `faculty` (`faculty_username`, `faculty_password`, `faculty_name`, `faculty_add1`, `faculty_add2`, `faculty_city`, `faculty_state`, `faculty_country`, `faculty_email`, `faculty_mobile`, `faculty_gender`, `faculty_dob`, `faculty_details`, `faculty_photo`) VALUES (@18, @19, @5, @6, @7, @8, @9, @10, @11, @12, @13, @14, @15, @17)";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@5", faculty_name.Text);
        insertCommand.Parameters.AddWithValue("@6", faculty_add1.Text);
        insertCommand.Parameters.AddWithValue("@7", faculty_add2.Text);
        insertCommand.Parameters.AddWithValue("@8", faculty_city.Text);
        insertCommand.Parameters.AddWithValue("@9", faculty_state.Text);
        insertCommand.Parameters.AddWithValue("@10", faculty_country.Text);
        insertCommand.Parameters.AddWithValue("@11", faculty_email.Text);
        insertCommand.Parameters.AddWithValue("@12", faculty_mobile.Text);
        insertCommand.Parameters.AddWithValue("@13", faculty_gender.Text);
        insertCommand.Parameters.AddWithValue("@14", faculty_dob.Text);
        insertCommand.Parameters.AddWithValue("@15", faculty_details.Text);
        insertCommand.Parameters.AddWithValue("@17", fileName);
        insertCommand.Parameters.AddWithValue("@16", faculty_id.Text);
        insertCommand.Parameters.AddWithValue("@18", faculty_username.Text);
        insertCommand.Parameters.AddWithValue("@19", faculty_password.Text);
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Faculty-report.aspx?msg=Faculty record saved successfully !!! "); 
    }
    private void FillCityListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From city", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        faculty_city.DataValueField = "city_id";
        faculty_city.DataTextField = "city_name";
        faculty_city.DataSource = dt;
        faculty_city.DataBind();
        faculty_city.Items.Insert(0, "Please Select");
    }
    private void FillStateListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From state", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        faculty_state.DataValueField = "state_id";
        faculty_state.DataTextField = "state_name";
        faculty_state.DataSource = dt;
        faculty_state.DataBind();
        faculty_state.Items.Insert(0, "Please Select");
    }
    private void FillCountryListing()
    {
        DBConnection cn = new DBConnection();
        MySqlCommand cmd;
        cmd = new MySqlCommand("Select * From country", cn.con);
        cmd.CommandType = CommandType.Text;
        MySqlDataAdapter sda = new MySqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        faculty_country.DataValueField = "country_id";
        faculty_country.DataTextField = "country_name";
        faculty_country.DataSource = dt;
        faculty_country.DataBind();
        faculty_country.Items.Insert(0, "Please Select");
    }
}
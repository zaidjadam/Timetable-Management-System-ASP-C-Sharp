using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;

public partial class Contact : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM contact WHERE contact_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        contact_id.Text = Convert.ToString(dr["contact_id"]);
        contact_name.Text = Convert.ToString(dr["contact_name"]);
        contact_no.Text = Convert.ToString(dr["contact_no"]);
        contact_subject.Text = Convert.ToString(dr["contact_subject"]);
        contact_description.Text = Convert.ToString(dr["contact_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;

        SQL = "INSERT INTO `contact` (`contact_name`, `contact_email`, `contact_no`, `contact_subject`, `contact_description`) VALUES (@1, @2, @3, @4, @5);";

        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@1", contact_name.Text);
        insertCommand.Parameters.AddWithValue("@2", contact_email.Text);
        insertCommand.Parameters.AddWithValue("@3", contact_no.Text);
        insertCommand.Parameters.AddWithValue("@4", contact_subject.Text);
        insertCommand.Parameters.AddWithValue("@5", contact_description.Text);

        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Contact.aspx?msg=We have received your message. We will contact you soon !!!");
    }
}
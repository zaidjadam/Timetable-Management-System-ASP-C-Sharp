using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Data;

public partial class Room : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String id;
        if (Convert.ToString(Session["login"]) != "1")
        {
            Response.Redirect("Login.aspx?msg=Login to your accout. To access the page !!!");
        }
        if (!Page.IsPostBack && !String.IsNullOrEmpty(Request.QueryString["room_id"]))
        {
            id = Request.QueryString["room_id"];
            editData(id);

        }
    }
    public void editData(String id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM room WHERE room_id = '" + id + "'";
        MySqlCommand command = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(command);
        adp.Fill(dt);
        DataRow dr = dt.Rows[0];
        room_id.Text = Convert.ToString(dr["room_id"]);
        room_title.Text = Convert.ToString(dr["room_title"]);
        room_description.Text = Convert.ToString(dr["room_description"]);
        cn.con.Close();
    }
    protected void save_data_Click(object sender, EventArgs e)
    {
        DBConnection cn = new DBConnection();
        String SQL;

        if (!String.IsNullOrEmpty(room_id.Text))
        {
            SQL = "UPDATE room set room_title = @0, room_description = @1 WHERE room_id = @2";
        }
        else
        {
            SQL = "INSERT INTO room (room_title, room_description) VALUES(@0,@1)";
        }
        MySqlCommand insertCommand = new MySqlCommand(SQL, cn.con);
        insertCommand.CommandType = CommandType.Text;

        insertCommand.Parameters.AddWithValue("@0", room_title.Text);
        insertCommand.Parameters.AddWithValue("@1", Convert.ToString(room_description.Text));
        insertCommand.Parameters.AddWithValue("@2", room_id.Text);
        insertCommand.ExecuteNonQuery();
        cn.con.Close();
        Response.Redirect("Room-report.aspx");
    }
}
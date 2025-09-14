using System;

using System.Collections.Generic;
using System.Web.Script.Serialization;
using System.Data;
using MySql.Data.MySqlClient;

/// <summary>
/// Summary description for DBConnection
/// </summary>
public class GetCalendar
{
    public MySqlConnection con;
    public String conString;

   
    public String getTimeableData(String faculty_id)
    {
        DBConnection cn = new DBConnection();
        String SQL = "SELECT * FROM `timetable`, `subject`,`faculty`,`timeslot` WHERE faculty_id = timetable_faculty_id AND subject_id = timetable_subject_id AND timetable_timeslot_id = timeslot_id AND faculty_id = "+ faculty_id;
        MySqlCommand cmd = new MySqlCommand(SQL, cn.con);
        DataTable dt = new DataTable();
        MySqlDataAdapter adp = new MySqlDataAdapter(cmd);
        adp.Fill(dt);

        /// Create JSON ///
        var calendarData = new List<object>();
        
        foreach (DataRow row in dt.Rows)
        {
            calendarData.Add(new {
                title = "Subject "+row["subject_title"]+" Faculty "+row["faculty_name"],
                start = row["timetable_from_date"]+"T"+row["timeslot_name"],
                color = "#257e4a",
                url = "Timetable-details.aspx?timetable_id=" + row["timetable_id"]
            });
        }

        return new JavaScriptSerializer().Serialize(calendarData);
    }
}


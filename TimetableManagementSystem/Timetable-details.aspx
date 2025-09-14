<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Timetable-details.aspx.cs" Inherits="Teacher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<script>
  jQuery(function() {
      jQuery("#MainContent_timetable_from_date").datepicker({
          changeMonth: true,
          changeYear: true,
           yearRange: "-0:+1",
           dateFormat: 'yy-mm-dd'
      });
  });
</script>
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div id="comments" style="width: 70%; float:left; margin-right:30px">
      <h2>Details of Timetable</h2>
           <%     
               System.Data.DataRow dr = this.showTimetableDetails ();
          %>
          <table>
              <tr>
                  <th>Faculty Name</th>
                  <td><%=dr["faculty_name"]%></td>
              </tr>
               <tr>
                  <th>Subject</th>
                  <td><%=dr["subject_title"]%></td>
              </tr>
               <tr>
                  <th>Room</th>
                  <td><%=dr["room_title"]%></td>
              </tr>
               <tr>
                  <th>Date</th> 
                  <td><%=dr["timetable_from_date"]%></td>
              </tr>
               <tr>
                  <th>Time</th>
                  <td><%=dr["timeslot_name"]%></td>
              </tr>
          </table>
        </div>
        <div style="float:right">
          <h2>Timetable Management</h2>
          <img src="images/save_2.jpg" style="width:250px;"/><br />
          <img src="images/save_1.jpg" style="width:250px;"/>
      </div>
    </main>
  </div>
</div>
</asp:Content>
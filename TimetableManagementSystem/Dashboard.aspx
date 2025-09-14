<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeFile="Dashboard.aspx.cs" Inherits="Dashboard" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div style="width: 70%; float:left; margin-right:30px" id="login-home">
      <h2>Timetable Management System</h2>
      <% if (Convert.ToInt32(Session["login_level"]) == 1)
          { %>
	    <ul>
            <li><a href="Faculty.aspx">Add Faculty</a></li>
            <li><a href="Course.aspx">Add Course</a></li>
            <li><a href="Subject.aspx">Add Subject</a></li>
            <li><a href="Timeslot.aspx">Add Timeslot</a></li>
            <li><a href="Timetable.aspx">Add Timetable</a></li>
            <li><a href="Room.aspx">Add Room</a></li>
            <li><a href="Faculty-report.aspx">Faculty Report</a></li>
            <li><a href="Course-report.aspx">Course Report</a></li>
            <li><a href="Subject-report.aspx">Subject Report</a></li>
            <li><a href="Timeslot-report.aspx">Timeslot Report</a></li>
            <li><a href="Timetable-report.aspx">Timetable Report</a></li>
            <li><a href="Room-report.aspx">Room Report</a></li>
		</ul>
      <% }  %>
          <% if (Convert.ToInt32(Session["login_level"]) == 2)
          { %>
	    <ul>
             <li><a href="Dashboard.aspx">Dashboard</a></li>
		    <li><a href="Calendar.aspx">My Timetable</a></li>
		</ul>
      <% }  %>
      
      </div>
    </main>
  </div>
</div>
</asp:Content>

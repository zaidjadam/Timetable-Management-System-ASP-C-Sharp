<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Timetable.aspx.cs" Inherits="Teacher" %>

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
      <h2>Add Timetable Record</h2>
            <div class="half_width">
                <label for="email">Select Faculty<span>*</span></label>
                <asp:DropDownList ID="timetable_faculty_id" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">Select Room<span>*</span></label>
                <asp:DropDownList ID="timetable_room_id" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">Select Subject<span>*</span></label>
                <asp:DropDownList ID="timetable_subject_id" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">Select Timeslot<span>*</span></label>
                <asp:DropDownList ID="timetable_timeslot_id" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">From Date<span>*</span></label>
                <asp:TextBox ID="timetable_from_date" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div>
                <label for="email">Description<span>*</span></label>
                <asp:TextBox ID="timetable_description" runat="server" required TextMode="MultiLine" style="width:300px; height:100px"></asp:TextBox>
            </div>
            <div>
                <asp:TextBox ID="upload_file" runat="server" Visible="False"></asp:TextBox>
                <asp:TextBox ID="timetable_id" runat="server" Visible="False"></asp:TextBox>
                <asp:Button ID="Button1" runat="server" Text="Save Timetable" onclick="save_data_Click" />
            </div>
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
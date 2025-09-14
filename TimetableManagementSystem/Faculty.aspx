<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Faculty.aspx.cs" Inherits="Teacher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<script>
  jQuery(function() {
      jQuery("#MainContent_faculty_dob").datepicker({
      changeMonth: true,
      changeYear: true,
       yearRange: "-50:-18",
       dateFormat: 'd MM,yy'
    });
  });
</script>
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div id="comments" style="width: 70%; float:left; margin-right:30px">
      <h2>Faculty Login Record</h2>
          <div class="half_width">
                <label for="email">Login ID<span>*</span></label>
                <asp:TextBox ID="faculty_username" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Password <span>*</span></label>
                <asp:TextBox ID="faculty_password" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
      <h2>Add Faculty Record</h2>
            <div class="half_width">
                <label for="email">Name<span>*</span></label>
                <asp:TextBox ID="faculty_name" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Email<span>*</span></label>
                <asp:TextBox ID="faculty_email" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Gender<span>*</span></label>
                <asp:TextBox ID="faculty_gender" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Date of Birth<span>*</span></label>
                <asp:TextBox ID="faculty_dob" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Contact Number<span>*</span></label>
                <asp:TextBox ID="faculty_mobile" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Address 1<span>*</span></label>
                <asp:TextBox ID="faculty_add1" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">Address 2<span>*</span></label>
                <asp:TextBox ID="faculty_add2" runat="server" required style="width:300px;"></asp:TextBox>
            </div>
            <div class="half_width">
                <label for="email">City<span>*</span></label>
                <asp:DropDownList ID="faculty_city" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">State<span>*</span></label>
                <asp:DropDownList ID="faculty_state" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">Country<span>*</span></label>
                <asp:DropDownList ID="faculty_country" runat="server" CssClass="select-box" style="width:300px;" required></asp:DropDownList>
            </div>
            <div class="half_width">
                <label for="email">Upload Photo<span>*</span></label>
                <asp:FileUpload ID="faculty_photo" runat="server" />
            </div>
            <div>
                <label for="email">Description<span>*</span></label>
                <asp:TextBox ID="faculty_details" runat="server" required TextMode="MultiLine" style="width:300px; height:100px"></asp:TextBox>
            </div>
            <div>
                <asp:TextBox ID="upload_file" runat="server" Visible="False"></asp:TextBox>
                <asp:TextBox ID="faculty_id" runat="server" Visible="False"></asp:TextBox>
                <asp:Button ID="Button1" runat="server" Text="Save Faculty" onclick="save_data_Click" />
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
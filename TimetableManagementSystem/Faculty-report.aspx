<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Faculty-report.aspx.cs" Inherits="Faculty_report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div class="scrollable">
        <h2>Faculty Report</h2>
        <asp:GridView ID="DataReportListing" runat="server" AutoGenerateColumns="false">
            <Columns>
                <asp:BoundField DataField="faculty_id" HeaderText="ID" />
                <asp:TemplateField>
                    <ItemTemplate>
                            <center><img src="uploads/<%# Eval("faculty_photo") %>" alt="" style="height:50px"></center>  
                    </ItemTemplate>
                     <HeaderTemplate>
                        Logo
                    </HeaderTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="faculty_name" HeaderText="Name" />
                <asp:BoundField DataField="city_name" HeaderText="City" />
                <asp:BoundField DataField="faculty_dob" HeaderText="Date of Birth" />
                <asp:BoundField DataField="faculty_mobile" HeaderText="Contact No."/>
                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:HyperLink runat="server" NavigateUrl='<%# "Calendar.aspx?faculty_id=" + Eval("faculty_id") %>'>Timetable</asp:HyperLink>| 
                        <asp:HyperLink runat="server" NavigateUrl='<%# "Faculty.aspx?faculty_id=" + Eval("faculty_id") %>'>Details</asp:HyperLink>| 
                        <asp:LinkButton ID="deleteData" onclick="deleteData_Click" runat="server" CommandArgument='<%# Eval("faculty_id") %>'>Delete</asp:LinkButton> 
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
     </div>
    </main>
  </div>
</div>
</asp:Content>


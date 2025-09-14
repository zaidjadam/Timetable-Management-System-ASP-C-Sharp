<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Timetable-report.aspx.cs" Inherits="Faculty_report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div class="scrollable">
        <h2>Faculty Timetable Report</h2>
        <asp:GridView ID="DataReportListing" runat="server" AutoGenerateColumns="false">
            <Columns>
                <asp:BoundField DataField="timetable_id" HeaderText="ID" />
                <asp:TemplateField>
                    <ItemTemplate>
                            <center><img src="uploads/<%# Eval("faculty_photo") %>" alt="" style="height:50px"></center>  
                    </ItemTemplate>
                     <HeaderTemplate>
                        Logo
                    </HeaderTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="faculty_name" HeaderText="Faculty Name" />
                <asp:BoundField DataField="room_title" HeaderText="Room Number" />
                <asp:BoundField DataField="subject_title" HeaderText="Subject" />
                <asp:BoundField DataField="timeslot_name" HeaderText="Timeslot"/>
                <asp:BoundField DataField="timetable_from_date" HeaderText="Date"/>
                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:HyperLink runat="server" NavigateUrl='<%# "Timetable.aspx?timetable_id=" + Eval("timetable_id") %>'>Details</asp:HyperLink>| 
                        <asp:LinkButton ID="deleteData" onclick="deleteData_Click" runat="server" CommandArgument='<%# Eval("timetable_id") %>'>Delete</asp:LinkButton> 
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
     </div>
    </main>
  </div>
</div>
</asp:Content>


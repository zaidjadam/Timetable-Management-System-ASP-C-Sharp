<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Subject-report.aspx.cs" Inherits="Subject_report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div class="scrollable">
        <h2>All of the Subject Listing</h2>
        <asp:GridView ID="DataReportListing" runat="server" AutoGenerateColumns="false">
            <Columns>
                <asp:BoundField DataField="subject_id" HeaderText="ID" />
                <asp:BoundField DataField="course_name" HeaderText="Course Name" />
                <asp:BoundField DataField="subject_title" HeaderText="Subject Name" />
                <asp:TemplateField>
                    <ItemTemplate>
                        <% if (Convert.ToInt32(Session["login_level"]) == 1)
                    { %>
                        <asp:HyperLink runat="server" NavigateUrl='<%# "Subject.aspx?subject_id=" + Eval("subject_id") %>'>Edit</asp:HyperLink>| 
                        <asp:LinkButton ID="deleteData" onclick="deleteData_Click" runat="server" CommandArgument='<%# Eval("subject_id") %>'>Delete</asp:LinkButton> 
                    <% } else { %>
                        <asp:HyperLink runat="server" NavigateUrl='<%# "Subject-details.aspx?subject_id=" + Eval("subject_id") %>'>View Details</asp:HyperLink>
                    <% } %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        </div>
    </main>
  </div>
</div>
</asp:Content>


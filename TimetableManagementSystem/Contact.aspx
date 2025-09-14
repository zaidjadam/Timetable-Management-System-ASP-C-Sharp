
<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<div class="wrapper row3">
  <div class="rounded">
    <main class="container clear"> 
      <!-- main body --> 
      <div id="comments" style="width: 70%; float:left; margin-right:30px">
      <h2>Contact Us</h2>
              <% if (Request.QueryString["msg"] != "" && Request.QueryString["msg"] != null)
                 { %>
              <div align="center" class="msg"><%=Request.QueryString["msg"]%></div>
              <%} %>
            <div>
                <label for="email">Name<span>*</span></label>
                    <asp:TextBox ID="contact_name" runat="server" required></asp:TextBox>
            </div>
            <div>
                <label for="email">Email<span>*</span></label>
                    <asp:TextBox ID="contact_email" runat="server" required></asp:TextBox>
            </div>
            <div>
                <label for="email">Contact No<span>*</span></label>
                    <asp:TextBox ID="contact_no" runat="server" required></asp:TextBox>
            </div>
            <div>
                <label for="email">Subject<span>*</span></label>
                    <asp:TextBox ID="contact_subject" runat="server" required></asp:TextBox>
            </div>
            <div>
                <label for="email">Message<span>*</span></label>
                <asp:TextBox ID="contact_description" runat="server" required TextMode="MultiLine"></asp:TextBox>
            </div>
            <div>
                <asp:TextBox ID="contact_id" runat="server" Visible="False"></asp:TextBox>
                <asp:Button ID="Button1" runat="server" Text="Send Contact" />
            </div>
        </div>
    </main>
  </div>
</div>
</asp:Content>


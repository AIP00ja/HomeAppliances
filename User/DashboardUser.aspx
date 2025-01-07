<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DashboardUser.aspx.cs" Inherits="WebApplication1.User.DashboardUser" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../bootstrap/css/style.css" rel="stylesheet" />
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
<style>
 .transparent-card {
    background-color: rgba(255, 255, 255, 0.1);
    border: none; 
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.5); 
    backdrop-filter: blur(10px); 
}
 .text-black {
    color: #000 !important;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="d-flex justify-content-between mb-4 fixed-header">
            <asp:Button ID="CheckDetails" runat="server" CssClass="btn btn-outline-primary" Text="Check Profile" OnClick="CheckDetails_Click" />
                <asp:Button ID="LogOut" runat="server" CssClass="btn btn-outline-danger" OnClick="LogOut_Click" Text="Log Out" />
        </div>
        <div class="container-fluid mt-1 pt-1">
            <div class="card p-4 mt-5 transparent-card">
                <h3 class="text-center mb-4 text-white">User Dashboard</h3>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered table-hover" CellPadding="4">
                    <Columns>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate>
                                <asp:Label ID="LabelName" runat="server" Text='<%# Eval("Name")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate>
                                <asp:Label ID="LabelEmail" runat="server" Text='<%# Eval("Email")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Password">
                            <ItemTemplate>
                                <asp:Label ID="LabelPassword" runat="server" Text='<%# Eval("Password")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Mobile">
                            <ItemTemplate>
                                <asp:Label ID="LabelMobile" runat="server" Text='<%# Eval("Mobile")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Gender">
                            <ItemTemplate>
                                <asp:Label ID="LabelGender" runat="server" Text='<%# Eval("Gender")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="User Type">
                            <ItemTemplate>
                                <asp:Label ID="LabelUserType" runat="server" Text='<%# Eval("UserType")%>' CssClass="text-black"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Profile Image">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" Height="60" Width="60" CssClass="img-fluid rounded-circle" ImageUrl='<%# Eval("ProfileImage")%>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle CssClass="bg-info text-white" />
                    <HeaderStyle CssClass="bg-dark text-white" />
                    <RowStyle CssClass="bg-white" />
                    <AlternatingRowStyle CssClass="bg-light" />
                    <PagerStyle CssClass="bg-info text-white" HorizontalAlign="Left" />
                </asp:GridView>
            </div>

        </div>
    </form>
    <div id='stars'></div>
    <div id='stars2'></div>
    <div id='stars3'></div>
</body>
</html>

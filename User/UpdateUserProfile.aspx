<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateUserProfile.aspx.cs" Inherits="WebApplication1.User.UpdateUserProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../bootstrap/css/UserUpdate.css" rel="stylesheet" />
     <script type="text/javascript">
         function isNumberKey(evt) {
             var charCode = (evt.which) ? evt.which : evt.keyCode;
             if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                 return false;
             }
             return true;
         }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="fixed-header">
            <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/User/UserProfile.aspx">Back to Page</asp:LinkButton>
        </div>
        <div class="container">
            <div class="register">
                <h2>User Profile</h2>
                <div class="form-content">
                    <div class="input-container">
                        <label>Name :</label>
                        <asp:TextBox ID="Name" runat="server" CssClass="form-control" placeholder="Enter your name" ReadOnly="True"></asp:TextBox>
                    </div>
                    <div class="input-container">
                        <label>Email :</label>
                        <asp:TextBox ID="Email" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter your email" ControlToValidate="Email" Display="Dynamic" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Invalid Email Id" ControlToValidate="Email" Display="Dynamic" ForeColor="Red" SetFocusOnError="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    </div>
                    <div class="input-container">
                        <label>Mobile :</label>
                        <asp:TextBox ID="Mobile" runat="server" CssClass="form-control" placeholder="Enter your mobile number" TextMode="Phone" MaxLength="10" onkeypress="return isNumberKey(event);"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter your mobile no." ControlToValidate="Mobile" Display="Dynamic" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Invalid mobile number. It should be 10 digits." ControlToValidate="Mobile" Display="Dynamic" ForeColor="Red" SetFocusOnError="True" ValidationExpression="^\d{10}$"></asp:RegularExpressionValidator>
                    </div>
                    <div class="input-container">
                        <label>Gender :</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" ValidationGroup="Gender" CssClass="form-control">
                            <asp:ListItem>Select Gender</asp:ListItem>
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Gender" ControlToValidate="DropDownList1" Display="Dynamic" ForeColor="Red" InitialValue="Select Gender" SetFocusOnError="True"></asp:RequiredFieldValidator>
                    </div>
                    <div class="buttons-container">
                        <asp:Button ID="Update" runat="server" Text="Update" CssClass="btn btn-outline-success" OnClick="Update_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>
    <div id='stars'></div>
    <div id='stars2'></div>
    <div id='stars3'></div>
    
</body>
</html>

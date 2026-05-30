<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="SESSION_STATE.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 65%;
        }
        .auto-style2 {
            width: 180px;
        }
        .auto-style3 {
            width: 180px;
            height: 29px;
        }
        .auto-style4 {
            height: 29px;
            width: 398px;
        }
        .auto-style5 {
            width: 398px;
        }
        .auto-style6 {
            width: 180px;
            height: 64px;
        }
        .auto-style7 {
            width: 398px;
            height: 64px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table cellpadding="3" cellspacing="3" class="auto-style1">
            <tr>
                <td class="auto-style6">
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
                </td>
                <td class="auto-style7">
                </td>
            </tr>
            <tr>
                <td class="auto-style3">USERNAME</td>
                <td class="auto-style4">
                    <asp:TextBox ID="userTextBox" runat="server" Width="150px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="userTextBox" Display="Dynamic" ErrorMessage="Please Enter Your Name" SetFocusOnError="True" ForeColor="Red">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Button ID="submitButton" runat="server" OnClick="submitButton_Click" Text="SUBMIT" Width="83px" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>

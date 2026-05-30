<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ValidationForm.aspx.cs" Inherits="VALIDATION_CONTROLS.ValidationForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 69%;
        }
        .auto-style2 {
            width: 102px;
        }
        .auto-style3 {
            margin-left: 120px;
        }
        .auto-style4 {
            width: 102px;
            height: 26px;
        }
        .auto-style5 {
            height: 26px;
        }
        .auto-style6 {
            width: 102px;
            height: 25px;
        }
        .auto-style7 {
            height: 25px;
        }
        .auto-style10 {
            width: 101px;
            height: 23px;
        }
        .auto-style11 {
            height: 23px;
        }
        .auto-style12 {
            width: 101px;
        }
        .auto-style13 {
            width: 102px;
            height: 28px;
        }
        .auto-style14 {
            height: 28px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>REGISTRATION FORM</h2>
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" BackColor="#66FFFF" Font-Size="Large" ForeColor="Black" Width="515px" />
        </div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style13">NAME</td>
                <td class="auto-style14">
                    <asp:TextBox ID="Name" runat="server" Width="207px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="Name" ErrorMessage="Enter Your Name" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">PH NO</td>
                <td>
                    <asp:TextBox ID="PhNo" runat="server" Width="207px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="PhNo" ErrorMessage="Enter Youe PH NO" ForeColor="Red" SetFocusOnError="True">**</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">MAIL ID</td>
                <td class="auto-style5">
                    <asp:TextBox ID="MailID" runat="server" Width="207px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="MailID" Display="Dynamic" ErrorMessage="Enter Your MAIL ID" ForeColor="Red" SetFocusOnError="True">***</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="MailID" Display="Dynamic" ErrorMessage="Enter Correct Email ID" ForeColor="#0033CC" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">***</asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style6">ADD</td>
                <td class="auto-style7">
                    <asp:TextBox ID="Add" runat="server" Width="207px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="Add" ErrorMessage="Enter Your Address" ForeColor="Red" SetFocusOnError="True">****</asp:RequiredFieldValidator>
                </td>
            </tr>
        </table>
        <table class="auto-style1">
            <tr>
                <td class="auto-style10">RE-ENTER PH NO</td>
                <td class="auto-style11">
                    <asp:TextBox ID="SMPHNO" runat="server" Width="206px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="PhNo" Display="Dynamic" ErrorMessage="RE-Enter PH NO" ForeColor="Red" SetFocusOnError="True">**</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator2" runat="server" ControlToCompare="PhNo" ControlToValidate="SMPHNO" Display="Dynamic" ErrorMessage="PH NO IS NOT SAME" ForeColor="#3399FF" SetFocusOnError="True">**</asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style12">RE-ENTER MAIL ID</td>
                <td>
                    <asp:TextBox ID="TextBox3" runat="server" Width="202px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="MailID" Display="Dynamic" ErrorMessage="RE-Enter MAIL ID" ForeColor="Red" SetFocusOnError="True">***</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" BorderStyle="None" ControlToCompare="MailID" ControlToValidate="TextBox3" Display="Dynamic" ErrorMessage="EMAIL IS NOT SAME" ForeColor="#3399FF" SetFocusOnError="True">***</asp:CompareValidator>
                </td>
            </tr>
        </table>
        <p class="auto-style3">
            <asp:Button ID="Submit" runat="server" BackColor="#FFFFCC" ForeColor="#009933" Height="34px" OnClick="Button1_Click" Text="Submit" Width="99px" />
        </p>
        <p class="auto-style3">
            &nbsp;</p>
    </form>
</body>
</html>

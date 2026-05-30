<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegisratrationFrom.aspx.cs" Inherits="VALIDATIONMY.RegisratrationFrom" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            margin-left: 280px;
        }
        .auto-style2 {
            width: 79%;
            margin-right: 0px;
        }
        .auto-style3 {
            width: 165px;
        }
        .auto-style5 {
            margin-left: 400px;
        }
        .auto-style6 {
            width: 165px;
            height: 30px;
        }
        .auto-style7 {
            height: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 class="auto-style1">CANDIDATE REGISTRATION FORM</h1>
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" BackColor="Gray" Font-Size="Large" ForeColor="Red" />
        </div>
        <table class="auto-style2">
            <tr>
                <td colspan="2"></td>
            </tr>
            <tr>
                <td class="auto-style3">NAME</td>
                <td>
                    <asp:TextBox ID="Name" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="Name" Display="Dynamic" ErrorMessage="Enter Your Name" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">PH NO</td>
                <td>
                    <asp:TextBox ID="PhNo" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="PhNo" Display="Dynamic" ErrorMessage="Please Enter Your PH NO" ForeColor="Red" SetFocusOnError="True">**</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">RE-ENTER PH NO</td>
                <td>
                    <asp:TextBox ID="REPhNo" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="PhNo" Display="Dynamic" ErrorMessage="Please Re_Enter Your PH NO" ForeColor="Red" SetFocusOnError="True">**</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator2" runat="server" ControlToCompare="PhNo" ControlToValidate="REPhNo" ErrorMessage="PH NO NOT SAME" ForeColor="Red" SetFocusOnError="True">**</asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">EMAIL ID</td>
                <td>
                    <asp:TextBox ID="EmailID" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" Display="Dynamic" ErrorMessage="Please Enter Your Email ID" ForeColor="Red" SetFocusOnError="True" ControlToValidate="EmailID">***</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="EmailID" Display="Dynamic" ErrorMessage="Please Enter Valid MAILID" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">***</asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style6">RE-ENTER EMAIL ID</td>
                <td class="auto-style7">
                    <asp:TextBox ID="REEmailID" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Display="Dynamic" ErrorMessage="Please Re_Enter Your Email ID" ForeColor="Red" SetFocusOnError="True" ControlToValidate="EmailID">***</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="EmailID" ControlToValidate="REEmailID" Display="Dynamic" ErrorMessage="MAILID Not Same" ForeColor="Red" SetFocusOnError="True">***</asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">ADDRESS</td>
                <td>
                    <asp:TextBox ID="Address" runat="server" Height="40px" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" Display="Dynamic" EnableViewState="False" ErrorMessage="Please Enter Your Address" ForeColor="Red" SetFocusOnError="True" ControlToValidate="Address">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">CLASS</td>
                <td>
                    <asp:TextBox ID="Class" runat="server" Width="220px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="Class" Display="Dynamic" ErrorMessage="Please Enter Your CLASS" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="Class" Display="Dynamic" ErrorMessage="Class Should Be 5 to 12" ForeColor="Red" MaximumValue="12" MinimumValue="5" SetFocusOnError="True" Type="Integer">*</asp:RangeValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">GENDER</td>
                <td>
                    <asp:RadioButton ID="MALERadioButton" runat="server" GroupName="GENDERGROUP" Text="MALE" />
                    <asp:RadioButton ID="FEMALERadioButton" runat="server" GroupName="GENDERGROUP" Text="FEMALE" />
                    <asp:RadioButton ID="TRANSRadioButton" runat="server" GroupName="GENDERGROUP" Text="TRANSGENDER" />
                    <asp:CustomValidator ID="Gender" runat="server" ErrorMessage="Please Select Your Gender" ForeColor="Red" OnServerValidate="Gender_ServerValidate" SetFocusOnError="True">*</asp:CustomValidator>
                </td>
            </tr>
        </table>
        <p class="auto-style5">
            <asp:Button ID="Button1" runat="server" Height="29px" OnClick="Button1_Click" Text="SUBMIT" Width="114px" ForeColor="Black" />
        </p>
    </form>
</body>
</html>

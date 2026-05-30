<style type="text/css">
    .auto-style1 {
        width: 76%;
    }
    .auto-style2 {
        width: 243px;
    }
</style>
\<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Custom_Validator.aspx.cs" Inherits="CUSTOM_VARIABLE.Custom_Validator" %>

<!DOCTYPE html><html xmlns="http://www.w3.org/1999/xhtml"><head runat="server"><title></title></head><body style="margin-top: 74px"><form id="form1" runat="server">
        <div>
        </div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style2">ENTER EVEN NUMBER</td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server" Width="160px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" Display="Dynamic" ErrorMessage="Please Enter A Number" ForeColor="Red" SetFocusOnError="True"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="TextBox1" Display="Dynamic" ErrorMessage="Please Enter Even Number" ForeColor="Red" OnServerValidate="CustomValidator1_ServerValidate" SetFocusOnError="True"></asp:CustomValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>
                    <asp:Button ID="Button1" runat="server" Text="SUBMIT" Width="74px" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>

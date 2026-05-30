<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="ListBoxASP.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            margin-left: 80px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:ListBox ID="ListBox1" runat="server" BackColor="Black" Font-Bold="True" Font-Italic="True" Font-Size="Medium" ForeColor="#CC33FF" SelectionMode="Multiple">
               <%-- <asp:ListItem Value="1">INDIA</asp:ListItem>
                <asp:ListItem Value="2">RUSSIA</asp:ListItem>
                <asp:ListItem Value="3">PAKISTAN</asp:ListItem>
                <asp:ListItem Value="4">BANGLADESH</asp:ListItem>
                <asp:ListItem Value="5">SRILANKA</asp:ListItem>
                <asp:ListItem Value="6">MAYANMAR</asp:ListItem>
                <asp:ListItem Value="7">CANADA</asp:ListItem>
                <asp:ListItem Value="8">AUSTRALIA</asp:ListItem>--%>
            </asp:ListBox>
        </div>
        <p class="auto-style1">
            &nbsp;<asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="SUBMIT" />
        </p>
    </form>
</body>
</html>

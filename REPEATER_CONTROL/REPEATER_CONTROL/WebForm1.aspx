<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="REPEATER_CONTROL.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            height: 386px;
        }
        .auto-style2 {
            width: 370px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2">
                        <asp:GridView ID="GridView1" AutoGenerateColumns="false" runat="server" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" GridLines="None" ShowHeader="False">
                            <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                            <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                            <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                            <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                            <SortedAscendingCellStyle BackColor="#FFF1D4" />
                            <SortedAscendingHeaderStyle BackColor="#B95C30" />
                            <SortedDescendingCellStyle BackColor="#F1E5CE" />
                            <SortedDescendingHeaderStyle BackColor="#93451F" />
                            <Columns>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <table border="1" height="100" width="250">
                               <tr>
                                   <td>
                                       <h5>ID</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label1" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>NAME</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label2" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>GENDER</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label3" runat="server" Text='<%# Eval("Gender") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>CITY</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label4" runat="server" Text='<%# Eval("City") %>'></asp:Label>
                               </td>
                               </tr>
                           </table>
                                        <br />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </td>
                    <td>
                        <asp:Repeater ID="Repeater1" runat="server">
                       <ItemTemplate>
                           <table border="1" height="100" width="250">
                               <tr>
                                   <td>
                                       <h5>ID</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label1" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>NAME</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label2" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>GENDER</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label3" runat="server" Text='<%# Eval("Gender") %>'></asp:Label>
                               </td>
                               </tr>
                               <tr>
                                   <td>
                                       <h5>CITY</h5>
                                   </td>
                               <td>
                                   <asp:Label ID="Label4" runat="server" Text='<%# Eval("City") %>'></asp:Label>
                               </td>
                               </tr>
                           </table>
                       </ItemTemplate>
                            <SeparatorTemplate>
                                <br />
                            </SeparatorTemplate>
                            </asp:Repeater>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MantCompania.aspx.cs" Inherits="MantCompania" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body bgcolor="#0099cc">
    <form id="form1" runat="server">
    <div style="text-align: center">
        <b style="font-size: medium; color: #FFFFFF; font-family: 'Arial Black'">
        Compañia<br />
        <br />
        Ingrese los siguientes datos para 
        comenzar el proceso<br />
        </b>
        <table align="center" style="width: 63%;">
            <tr>
                <td class="style1" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Nombre</td>
                <td class="style5">
                    <asp:TextBox ID="txtNombre" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px; height: 21px">
                    <asp:Button ID="btnBuscarComp" runat="server" Font-Bold="True" 
                        Text="Buscar" OnClick="btnBuscar_Click" /></td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Direccion</td>
                <td class="style6">
                    <asp:TextBox ID="txtDireccion" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px">
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Telefono</td>
                <td align="center" class="style6">
                    <asp:TextBox ID="txtTelefono" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td align="center" style="width: 100px">
                </td>
            </tr>
            </table>
        <br />
        <asp:Button ID="btnAgregarComp" runat="server" Text="Agregar" />
&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnModificarComp" runat="server" Text="Modificar" />
        &nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnEliminarComp" runat="server" Text="Eliminar" />
        <br />
        <br />
        <asp:Label ID="lblError" runat="server"></asp:Label>&nbsp;<br />
        <br />
        <asp:LinkButton ID="lnkBtnVolver" runat="server" PostBackUrl="~/Default.aspx">Volver</asp:LinkButton>
    
        <br />
    
    </div>
    </form>
</body>
</html>

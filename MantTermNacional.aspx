<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MantTermNacional.aspx.cs" Inherits="MantTermNacional" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            height: 21px;
        }
        .style2
        {
            width: 100px;
            height: 21px;
        }
    </style>
</head>
<body bgcolor="#0099cc">
    <form id="form1" runat="server">
    <div style="text-align: center">
        <b style="font-size: medium; color: #FFFFFF; font-family: 'Arial Black'">
        Terminal Nacional<br />
        <br />
        Ingrese los siguientes datos para 
        comenzar el proceso<br />
        </b>
        <table align="center" style="width: 63%; height: 83px;">
            <tr>
                <td class="style1" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Codigo</td>
                <td class="style1">
                    <asp:TextBox ID="txtCodigo" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td class="style2">
                    <asp:Button ID="btnBuscarNacional" runat="server" Font-Bold="True" 
                        Text="Buscar" OnClick="btnBuscar_Click" /></td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Ciudad</td>
                <td class="style6">
                    <asp:TextBox ID="txtCiudad" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px">
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Taxi</td>
                <td align="center" class="style6">
                    <asp:CheckBox ID="chkTaxi" runat="server" />
                </td>
                <td align="center" style="width: 100px">
                </td>
            </tr>
            </table>
        <br />
        <asp:Button ID="btnAgregarNacional" runat="server" Text="Agregar" />
&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnModificarNacional" runat="server" Text="Modificar" />
        &nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnEliminarNacional" runat="server" Text="Eliminar" />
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

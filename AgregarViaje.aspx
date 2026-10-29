<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AgregarViaje.aspx.cs" Inherits="AgregarViaje" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            height: 21px;
            width: 156px;
        }
        .style2
        {
            width: 156px;
        }
        .style3
        {
            width: 156px;
            height: 23px;
        }
        .style4
        {
            width: 100px;
            height: 23px;
        }
        .style5
        {
            height: 21px;
            width: 90px;
        }
        .style6
        {
            width: 90px;
        }
        .style7
        {
            width: 90px;
            height: 23px;
        }
    </style>
</head>
<body bgcolor="#0099cc">
    <form id="form1" runat="server">
    <div style="text-align: center">
        <b style="font-size: medium; color: #FFFFFF; font-family: 'Arial Black'">Viajes<br />
        <br />
        Ingrese los siguientes datos para finalizar el proceso<br />
        </b>
        <table align="center" style="width: 63%;">
            <tr>
                <td class="style1" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Compañia</td>
                <td class="style5">
                    <asp:TextBox ID="txtComp" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px; height: 21px">
                    <asp:Button ID="btnBuscarComp" runat="server" Font-Bold="True" 
                        Text="Buscar" OnClick="btnBuscar_Click" /></td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Terminal</td>
                <td class="style6">
                    <asp:TextBox ID="txtTerm" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px">
                    <asp:Button ID="btnBuscarTerm" runat="server" Font-Bold="True" 
                        Text="Buscar" OnClick="btnBuscar_Click" />
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Fecha de salida</td>
                <td class="style6">
                    <asp:TextBox ID="txtFechaSal" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td style="width: 100px">
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Hora de salida</td>
                <td align="center" class="style6">
                    <asp:TextBox ID="txtHoraSal" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td align="center" style="width: 100px">
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Fecha de llegada</td>
                <td align="center" class="style6">
                    <asp:TextBox ID="txtFechaLleg" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td align="center" style="width: 100px">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Hora de llegada</td>
                <td align="center" class="style6">
                    <asp:TextBox ID="txtHoraLleg" runat="server" Height="25px" Width="130px"></asp:TextBox>
                </td>
                <td align="center" style="width: 100px">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style3" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Cantidad de pasajeros</td>
                <td align="center" class="style7">
                    <asp:TextBox ID="txtCantPasa" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td align="center" class="style4">
                </td>
            </tr>
            <tr>
                <td class="style3" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Precio del pasaje</td>
                <td align="center" class="style7">
                    <asp:TextBox ID="txtPrecio" runat="server" Height="25px" 
                        ontextchanged="txtFormato2_TextChanged" Width="130px"></asp:TextBox></td>
                <td align="center" class="style4">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style3" style="font-size: small; font-family: Arial; color: #FFFFFF">
                    Anden</td>
                <td align="center" class="style7">
                    <asp:TextBox ID="txtAnden" runat="server" Height="25px" Width="130px"></asp:TextBox></td>
                <td align="center" class="style4">
                    &nbsp;</td>
            </tr>
            </table>
        <br />
        <asp:Button ID="btnAgregar_Viaje" runat="server" Text="Agregar" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnModificarViaje" runat="server" Text="Modificar" />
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

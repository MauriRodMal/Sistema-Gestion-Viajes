<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListadoViajesTerminalMesAño.aspx.cs" Inherits="ListadoViajesTerminalMesAño" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .style1
        {
            width: 138px;
        }
    </style>
</head>
<body bgcolor="#0099cc">
    <form id="form1" runat="server">
    <div align="center" 
        style="font-size: medium; color: #FFFFFF; font-family: 'Arial Black'">
        <br />
        Listado de Terminales Mes - Año<br />
        <br />
        <table style="width: 26%;">
            <tr>
                <td class="style1">
                    Terminal</td>
                <td>
                    <asp:TextBox ID="txtTerminal" runat="server" Height="20px" Width="130px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="style1">
                    Mes</td>
                <td>
                    <asp:TextBox ID="txtMes" runat="server" Height="20px" Width="130px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="style1">
                    Año</td>
                <td>
                    <asp:TextBox ID="txtAño" runat="server" Height="20px" Width="130px"></asp:TextBox>
                </td>
            </tr>
        </table>
        <br />
        <asp:Button ID="btnBuscar" runat="server" Text="Buscar" />
        <br />
        <br />
        <asp:GridView ID="gvTerminalesma" runat="server" AutoGenerateColumns="False" 
            CellPadding="4" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:BoundField DataField="viaje" HeaderText="Viaje" />
                <asp:BoundField DataField="compañia" HeaderText="Compañia" />
                <asp:BoundField DataField="terminal" HeaderText="Terminal" />
                <asp:BoundField DataField="fechasalida" HeaderText="Fecha de salida" />
                <asp:BoundField DataField="horasalida" HeaderText="Hora de salida" />
                <asp:BoundField DataField="fechallegada" HeaderText="Fecha de llegada" />
                <asp:BoundField DataField="horallegada" HeaderText="Hora de llegada" />
                <asp:BoundField DataField="cantpasajeros" HeaderText="Cantidad de pasajeros" />
                <asp:BoundField DataField="precio" HeaderText="Precio" />
                <asp:BoundField DataField="anden" HeaderText="Anden" />
            </Columns>
            <EditRowStyle BackColor="#7C6F57" />
            <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#E3EAEB" />
            <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#F8FAFA" />
            <SortedAscendingHeaderStyle BackColor="#246B61" />
            <SortedDescendingCellStyle BackColor="#D4DFE1" />
            <SortedDescendingHeaderStyle BackColor="#15524A" />
        </asp:GridView>
        <br />
    </div>

</html>

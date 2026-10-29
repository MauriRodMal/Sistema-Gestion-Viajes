<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sistema Gestión Viajes</title>
</head>
<body bgcolor="#33ccff">
    <form id="form1" runat="server">
    <div>
     <div style="text-align: center">
        <span style="font-size: medium; line-height: 115%; font-family: 'Arial Black'; color: #FFFFFF;">
            <strong>MENÚ PRINCIPAL</strong>
            <br />
            <br />
            <br />
            <asp:LinkButton ID="lnkBtnComp" runat="server" 
             PostBackUrl="~/MantCompania.aspx" Font-Size="Small">Mantenimiento Compania</asp:LinkButton>
         <br />
         <br />            
            <asp:LinkButton ID="lnkBtnTermNac" runat="server" 
             PostBackUrl="~/MantTermNacional.aspx" Font-Size="Small">Mantenimiento Terminal Nacional</asp:LinkButton>
         <br />
         <br />
            <asp:LinkButton ID="lnkBtnTermInt" runat="server" 
             PostBackUrl="~/MantTermInternacional.aspx" Font-Size="Small">Mantenimiento Terminal Internacional</asp:LinkButton>
         <br />
         <br />
         <asp:LinkButton ID="LinkButton1" runat="server" Font-Size="Small">Agregar Viaje</asp:LinkButton>
         <br />
         <br />
         <asp:LinkButton ID="LinkButton2" runat="server" Font-Size="Small">Listado de compañias</asp:LinkButton>
         <br />
         <br />
        
         <asp:LinkButton ID="LinkButton3" runat="server" Font-Size="Small">Listado de Terminales</asp:LinkButton>
         <br />
         <br />
         <asp:LinkButton ID="LinkButton4" runat="server" Font-Size="Small">Listado de Viajes</asp:LinkButton>
         <br />
         <br />
        
        </span>

    </div>
    </form>
</body>
</html>

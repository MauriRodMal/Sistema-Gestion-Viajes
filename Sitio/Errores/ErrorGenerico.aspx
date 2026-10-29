<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ErrorGenerico.aspx.cs" Inherits="Errores_ErrorGenerico" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <div align="center">
            Sugio un Error a la hora de la ejecucion.<br />
            <br />
            <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/Default.aspx">Volver</asp:LinkButton>
        </div>
    
    </div>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListadoViajesTerminalMesAño.aspx.cs" Inherits="ListadoViajesTerminalMesAño" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Listado de viajes por terminal, mes y año</title>

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f1f3f5;
            color: #263238;
        }

        .encabezado {
            background-color: #17324d;
            color: white;
            padding: 24px 20px;
            text-align: center;
            border-bottom: 4px solid #d5a84f;
        }

        .logo {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            margin-bottom: 10px;
            border-radius: 12px;
            background-color: #d5a84f;
            color: #17324d;
            font-size: 25px;
            font-weight: bold;
        }

        .encabezado h1 {
            margin: 0;
            font-size: 26px;
        }

        .encabezado p {
            margin: 9px 0 0;
            color: #dbe4ec;
            font-size: 14px;
        }

        .contenedor {
            width: 94%;
            max-width: 1200px;
            margin: 35px auto;
        }

        .panel {
            background-color: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(23, 50, 77, 0.10);
        }

        .titulo-panel {
            margin: 0 0 8px;
            color: #17324d;
            font-size: 21px;
        }

        .descripcion {
            margin: 0 0 25px;
            color: #667580;
            font-size: 14px;
            line-height: 1.5;
        }

        .filtros {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 24px;
        }

        .campo {
            min-width: 0;
        }

        .campo label {
            display: block;
            margin-bottom: 8px;
            color: #34495e;
            font-size: 14px;
            font-weight: bold;
        }

        .entrada {
            display: block;
            width: 100%;
            min-height: 42px;
            padding: 10px 12px;
            border: 1px solid #cbd3da;
            border-radius: 6px;
            background-color: white;
            color: #263238;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 14px;
        }

        .entrada:focus {
            outline: none;
            border-color: #2d668f;
            box-shadow: 0 0 0 3px rgba(45, 102, 143, 0.12);
        }

        .botones {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 28px;
        }

        .boton {
            min-height: 40px;
            padding: 10px 22px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .primario {
            background-color: #17324d;
            color: white;
        }

        .primario:hover {
            background-color: #254b6d;
        }

        .tabla-contenedor {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #dce2e7;
            border-radius: 7px;
        }

        .tabla {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }

        .tabla th {
            padding: 13px 12px;
            background-color: #17324d;
            color: white;
            text-align: left;
            font-weight: bold;
            white-space: nowrap;
        }

        .tabla td {
            padding: 12px;
            border-bottom: 1px solid #e5e9ed;
            color: #34495e;
            white-space: nowrap;
        }

        .tabla tr:nth-child(even) td {
            background-color: #f5f7f9;
        }

        .tabla tr:last-child td {
            border-bottom: none;
        }

        .mensaje {
            display: block;
            margin-top: 18px;
            line-height: 1.5;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .pie {
            margin-top: 22px;
            text-align: left;
        }

        .volver {
            color: #285d82;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .volver:hover {
            text-decoration: underline;
        }

        @media (max-width: 650px) {
            .panel {
                padding: 22px 16px;
            }

            .filtros {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .encabezado h1 {
                font-size: 22px;
            }

            .boton {
                width: 100%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="encabezado">
            <div class="logo">V</div>
            <h1>Listado de viajes por terminal, mes y año</h1>
            <p>Gestión de viajes y servicios de transporte</p>
        </header>

        <main class="contenedor">
            <section class="panel">

                <h2 class="titulo-panel">Consultar viajes</h2>

                <p class="descripcion">
                    Seleccioná una terminal, un mes y un año para consultar
                    los viajes registrados durante ese período.
                </p>

                <div class="filtros">
                    <div class="campo">
                        <label for="ddlTerminales">Terminal</label>
                        <asp:DropDownList
                            ID="ddlTerminales"
                            runat="server"
                            CssClass="entrada">
                        </asp:DropDownList>
                    </div>

                    <div class="campo">
                        <label for="ddlmes">Mes</label>
                        <asp:DropDownList
                            ID="ddlmes"
                            runat="server"
                            CssClass="entrada">
                            <asp:ListItem Value="1">Enero</asp:ListItem>
                            <asp:ListItem Value="2">Febrero</asp:ListItem>
                            <asp:ListItem Value="3">Marzo</asp:ListItem>
                            <asp:ListItem Value="4">Abril</asp:ListItem>
                            <asp:ListItem Value="5">Mayo</asp:ListItem>
                            <asp:ListItem Value="6">Junio</asp:ListItem>
                            <asp:ListItem Value="7">Julio</asp:ListItem>
                            <asp:ListItem Value="8">Agosto</asp:ListItem>
                            <asp:ListItem Value="9">Setiembre</asp:ListItem>
                            <asp:ListItem Value="10">Octubre</asp:ListItem>
                            <asp:ListItem Value="11">Noviembre</asp:ListItem>
                            <asp:ListItem Value="12">Diciembre</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="campo">
                        <label for="txtAño">Año</label>
                        <asp:TextBox
                            ID="txtAño"
                            runat="server"
                            CssClass="entrada"
                            MaxLength="4">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="botones">
                    <asp:Button
                        ID="btnBuscar"
                        runat="server"
                        Text="Buscar viajes"
                        CssClass="boton primario"
                        OnClick="btnBuscar_Click1" />
                </div>

                <div class="tabla-contenedor">
                    <asp:GridView
                        ID="gvViajes"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="tabla"
                        GridLines="None"
                        CellPadding="0"
                        BorderWidth="0"
                        EmptyDataText="No hay viajes para mostrar.">

                        <Columns>
                            <asp:BoundField
                                DataField="CodViaje"
                                HeaderText="Viaje" />

                            <asp:TemplateField HeaderText="Compañía">
                                <ItemTemplate>
                                    <%# Eval("Compania.Nombre") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Terminal">
                                <ItemTemplate>
                                    <%# Eval("Terminal.NombreCiudad") %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField
                                DataField="FechHorSalida"
                                HeaderText="Salida"
                                DataFormatString="{0:dd/MM/yyyy HH:mm}" />

                            <asp:BoundField
                                DataField="FechHorLlegada"
                                HeaderText="Llegada"
                                DataFormatString="{0:dd/MM/yyyy HH:mm}" />

                            <asp:BoundField
                                DataField="CantPasajeros"
                                HeaderText="Pasajeros" />

                            <asp:BoundField
                                DataField="PrecioBoleto"
                                HeaderText="Precio"
                                DataFormatString="{0:N2}" />

                            <asp:BoundField
                                DataField="Anden"
                                HeaderText="Andén" />
                        </Columns>

                    </asp:GridView>
                </div>

                <asp:Label
                    ID="lblError"
                    runat="server"
                    CssClass="mensaje">
                </asp:Label>

            </section>

            <div class="pie">
                <asp:HyperLink
                    ID="Volver"
                    runat="server"
                    NavigateUrl="~/Default.aspx"
                    CssClass="volver">← Volver al menú principal</asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>
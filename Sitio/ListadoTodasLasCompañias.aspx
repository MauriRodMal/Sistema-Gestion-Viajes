
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ListadoTodasLasCompañias.aspx.cs" Inherits="ListadoTodasLasCompañias" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Listado de compañías</title>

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
            width: 92%;
            max-width: 1000px;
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
            margin: 0 0 24px;
            color: #667580;
            font-size: 14px;
            line-height: 1.5;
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
            font-size: 14px;
        }

        .tabla th {
            padding: 14px 16px;
            background-color: #17324d;
            color: white;
            text-align: left;
            font-weight: bold;
            white-space: nowrap;
        }

        .tabla td {
            padding: 13px 16px;
            border-bottom: 1px solid #e5e9ed;
            color: #34495e;
            overflow-wrap: anywhere;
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

        @media (max-width: 600px) {
            .panel {
                padding: 22px 16px;
            }

            .encabezado h1 {
                font-size: 22px;
            }

            .tabla th,
            .tabla td {
                padding: 11px 12px;
            }
        }
    </style>
</head>

<body>
    <form id="Form1" runat="server">

        <header class="encabezado">
            <div class="logo">V</div>
            <h1>Listado de compañías</h1>
            <p>Gestión de viajes y servicios de transporte</p>
        </header>

        <main class="contenedor">
            <section class="panel">

                <h2 class="titulo-panel">Compañías registradas</h2>

                <p class="descripcion">
                    Consultá las compañías registradas en el sistema,
                    junto con sus direcciones y teléfonos de contacto.
                </p>

                <div class="tabla-contenedor">
                    <asp:GridView
                        ID="gvCompanias"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="tabla"
                        GridLines="None"
                        CellPadding="0"
                        BorderWidth="0"
                        EmptyDataText="No hay compañías para mostrar.">

                        <Columns>
                            <asp:BoundField
                                DataField="Nombre"
                                HeaderText="Nombre" />

                            <asp:BoundField
                                DataField="Direccion"
                                HeaderText="Dirección" />

                            <asp:BoundField
                                DataField="Telefono"
                                HeaderText="Teléfono" />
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
                    ID="volver"
                    runat="server"
                    NavigateUrl="~/Default.aspx"
                    CssClass="volver">← Volver al menú principal</asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>

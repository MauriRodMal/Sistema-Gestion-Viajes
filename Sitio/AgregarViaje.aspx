
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AgregarViaje.aspx.cs" Inherits="AgregarViaje" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Agregar viaje</title>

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
            max-width: 700px;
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

        .campo {
            margin-bottom: 18px;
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

        .fila {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .botones {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 26px;
        }

        .boton {
            min-height: 40px;
            padding: 10px 20px;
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

        .secundario {
            background-color: #e5ebf0;
            color: #263f53;
        }

        .secundario:hover {
            background-color: #d4dde5;
        }

        .mensaje {
            display: block;
            margin-top: 20px;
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

        @media (max-width: 520px) {
            .panel {
                padding: 22px 18px;
            }

            .fila {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .botones {
                flex-direction: column;
            }

            .boton {
                width: 100%;
            }

            .encabezado h1 {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="encabezado">
            <div class="logo">V</div>
            <h1>Agregar viaje</h1>
            <p>Gestión de viajes y servicios de transporte</p>
        </header>

        <main class="contenedor">
            <section class="panel">
                <h2 class="titulo-panel">Datos del viaje</h2>

                <p class="descripcion">
                    Completá los datos de la compañía, la terminal, los horarios
                    y las características del viaje para registrarlo.
                </p>

                <div class="campo">
                    <label for="ddlCompania">Compañía</label>
                    <asp:DropDownList
                        ID="ddlCompania"
                        runat="server"
                        CssClass="entrada">
                    </asp:DropDownList>
                </div>

                <div class="campo">
                    <label for="ddlTerminal">Terminal</label>
                    <asp:DropDownList
                        ID="ddlTerminal"
                        runat="server"
                        CssClass="entrada">
                    </asp:DropDownList>
                </div>

                <div class="fila">
                    <div class="campo">
                        <label for="txtFechaSal">Fecha de salida</label>
                        <asp:TextBox
                            ID="txtFechaSal"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>

                    <div class="campo">
                        <label for="txtHoraSal">Hora de salida</label>
                        <asp:TextBox
                            ID="txtHoraSal"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="fila">
                    <div class="campo">
                        <label for="txtFechaLleg">Fecha de llegada</label>
                        <asp:TextBox
                            ID="txtFechaLleg"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>

                    <div class="campo">
                        <label for="txtHoraLleg">Hora de llegada</label>
                        <asp:TextBox
                            ID="txtHoraLleg"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="fila">
                    <div class="campo">
                        <label for="txtCantPasa">Cantidad de pasajeros</label>
                        <asp:TextBox
                            ID="txtCantPasa"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>

                    <div class="campo">
                        <label for="txtAnden">Andén</label>
                        <asp:TextBox
                            ID="txtAnden"
                            runat="server"
                            CssClass="entrada">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="campo">
                    <label for="txtPrecio">Precio del pasaje</label>
                    <asp:TextBox
                        ID="txtPrecio"
                        runat="server"
                        CssClass="entrada">
                    </asp:TextBox>
                </div>

                <div class="botones">
                    <asp:Button
                        ID="btnAgregar_Viaje"
                        runat="server"
                        CssClass="boton primario"
                        Text="Agregar viaje"
                        OnClick="btnAgregar_Viaje_Click" />

                    <asp:Button
                        ID="btnLimpiarForm"
                        runat="server"
                        CssClass="boton secundario"
                        Text="Limpiar"
                        OnClick="btnLimpiarForm_Click" />
                </div>

                <asp:Label
                    ID="lblError"
                    runat="server"
                    CssClass="mensaje">
                </asp:Label>
            </section>

            <div class="pie">
                <asp:HyperLink
                    ID="lnkBtnVolver"
                    runat="server"
                    NavigateUrl="~/Default.aspx"
                    CssClass="volver">
                    ← Volver al menú principal
                </asp:HyperLink>
            </div>
        </main>

    </form>
</body>
</html>

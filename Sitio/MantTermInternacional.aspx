
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MantTermInternacional.aspx.cs" Inherits="MantTermInternacional" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Mantenimiento de Terminales Internacionales</title>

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
            max-width: 650px;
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
            margin-bottom: 20px;
        }

        .campo label {
            display: block;
            margin-bottom: 8px;
            color: #34495e;
            font-size: 14px;
            font-weight: bold;
        }

        .entrada {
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

        .fila-codigo {
            display: flex;
            align-items: flex-end;
            gap: 12px;
        }

        .fila-codigo .campo {
            flex: 1;
            min-width: 0;
        }

        .botones {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 26px;
        }

        .boton {
            min-height: 40px;
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .boton:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }

        .primario {
            background-color: #17324d;
            color: white;
        }

        .primario:hover:not(:disabled) {
            background-color: #254b6d;
        }

        .secundario {
            background-color: #e5ebf0;
            color: #263f53;
        }

        .secundario:hover:not(:disabled) {
            background-color: #d4dde5;
        }

        .modificar {
            background-color: #d5a84f;
            color: #17324d;
        }

        .modificar:hover:not(:disabled) {
            background-color: #c3973e;
        }

        .eliminar {
            background-color: #b83b45;
            color: white;
        }

        .eliminar:hover:not(:disabled) {
            background-color: #982d36;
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

            .fila-codigo {
                flex-direction: column;
                align-items: stretch;
                gap: 0;
            }

            .fila-codigo .campo {
                width: 100%;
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
            <div class="logo">T</div>
            <h1>Terminal Internacional</h1>
            <p>Gestión de terminales y destinos internacionales</p>
        </header>

        <main class="contenedor">
            <section class="panel">
                <h2 class="titulo-panel">Mantenimiento de terminales</h2>

                <p class="descripcion">
                    Ingresá el código de la terminal para buscarla. Podés consultar
                    sus datos, modificarlos o registrar una nueva terminal.
                </p>

                <div class="fila-codigo">
                    <div class="campo">
                        <label for="txtCodigo">Código de terminal</label>
                        <asp:TextBox
                            ID="txtCodigo"
                            runat="server"
                            CssClass="entrada"
                            MaxLength="6">
                        </asp:TextBox>
                    </div>

                    <asp:Button
                        ID="btnBuscarInter"
                        runat="server"
                        CssClass="boton primario"
                        Text="Buscar"
                        OnClick="btnBuscar_Click" />
                </div>

                <div class="campo">
                    <label for="txtCiudad">Ciudad</label>
                    <asp:TextBox
                        ID="txtCiudad"
                        runat="server"
                        CssClass="entrada"
                        MaxLength="50">
                    </asp:TextBox>
                </div>

                <div class="campo">
                    <label for="txtPais">País</label>
                    <asp:TextBox
                        ID="txtPais"
                        runat="server"
                        CssClass="entrada"
                        MaxLength="20">
                    </asp:TextBox>
                </div>

                <div class="botones">
                    <asp:Button
                        ID="btnAgregarInter"
                        runat="server"
                        CssClass="boton primario"
                        Text="Agregar"
                        OnClick="btnAgregarInter_Click" />

                    <asp:Button
                        ID="btnModificarInter"
                        runat="server"
                        CssClass="boton modificar"
                        Text="Modificar"
                        OnClick="btnModificarInter_Click" />

                    <asp:Button
                        ID="btnEliminarInter"
                        runat="server"
                        CssClass="boton eliminar"
                        Text="Eliminar"
                        OnClick="btnEliminarInter_Click"
                        OnClientClick="return confirm('¿Está seguro de que desea eliminar esta terminal?');" />

                    <asp:Button
                        ID="btnLimpiar"
                        runat="server"
                        CssClass="boton secundario"
                        Text="Limpiar"
                        OnClick="btnLimpiar_Click1" />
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

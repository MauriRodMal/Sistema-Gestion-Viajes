
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MantCompania.aspx.cs" Inherits="MantCompania" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Mantenimiento de Compañías</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f3f5f9;
            color: #25334a;
        }

        .encabezado {
            background: #192e50;
            color: #ffffff;
            padding: 22px 30px;
        }

        .encabezado-contenido {
            max-width: 1000px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .logo {
            width: 44px;
            height: 44px;
            flex-shrink: 0;
            border-radius: 10px;
            background: #efb34e;
            color: #192e50;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            font-weight: bold;
        }

        .encabezado h1 {
            margin: 0;
            font-size: 21px;
            font-weight: 600;
        }

        .encabezado p {
            margin: 5px 0 0;
            color: #cbd5e1;
            font-size: 13px;
        }

        .contenedor {
            max-width: 850px;
            margin: 0 auto;
            padding: 35px 22px;
        }

        .introduccion {
            margin-bottom: 24px;
        }

        .introduccion span {
            color: #b8791c;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        .introduccion h2 {
            margin: 8px 0;
            color: #192e50;
            font-size: 28px;
        }

        .introduccion p {
            margin: 0;
            color: #68758a;
            font-size: 14px;
            line-height: 1.6;
        }

        .panel {
            background: #ffffff;
            border: 1px solid #e4e9f0;
            border-radius: 14px;
            padding: 28px;
            box-shadow: 0 4px 15px rgba(25, 46, 80, 0.05);
        }

        .panel h3 {
            margin: 0 0 7px;
            color: #192e50;
            font-size: 18px;
        }

        .descripcion {
            margin: 0 0 25px;
            color: #7b8798;
            font-size: 13px;
        }

        .campo {
            margin-bottom: 20px;
        }

        .etiqueta {
            display: block;
            margin-bottom: 8px;
            color: #34445d;
            font-size: 13px;
            font-weight: 600;
        }

        .entrada {
            width: 100%;
            max-width: 100%;
            height: 42px;
            padding: 9px 12px;
            border: 1px solid #d6deea;
            border-radius: 7px;
            background: #ffffff;
            color: #25334a;
            font-family: "Segoe UI", Arial, sans-serif;
            font-size: 14px;
        }

        .entrada:focus {
            outline: none;
            border-color: #6a8dbb;
            box-shadow: 0 0 0 3px rgba(74, 119, 176, 0.12);
        }

        .entrada:disabled {
            background: #f0f2f6;
            color: #69758a;
            cursor: not-allowed;
        }

        .fila-busqueda {
            display: grid;
            grid-template-columns: minmax(0, 1fr) auto;
            align-items: end;
            gap: 12px;
        }

        .fila-busqueda .campo {
            min-width: 0;
            margin-bottom: 20px;
        }

        .boton {
            min-height: 40px;
            padding: 10px 19px;
            border: none;
            border-radius: 7px;
            font-family: "Segoe UI", Arial, sans-serif;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s, transform 0.2s;
        }

        .boton:hover {
            transform: translateY(-1px);
        }

        .boton:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
        }

        .boton-buscar {
            background: #192e50;
            color: #ffffff;
        }

        .boton-buscar:hover {
            background: #29466f;
        }

        .botones {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 8px;
            padding-top: 22px;
            border-top: 1px solid #e8edf3;
        }

        .boton-agregar {
            background: #e6f4eb;
            color: #21663a;
        }

        .boton-agregar:hover {
            background: #d3ebdc;
        }

        .boton-modificar {
            background: #fff0d3;
            color: #895b13;
        }

        .boton-modificar:hover {
            background: #f9e2b3;
        }

        .boton-eliminar {
            background: #fce8e8;
            color: #a52f35;
        }

        .boton-eliminar:hover {
            background: #f7d5d6;
        }

        .boton-limpiar {
            background: #e9edf4;
            color: #43516a;
        }

        .boton-limpiar:hover {
            background: #dce3ed;
        }

        .resultado {
            display: block;
            margin-top: 20px;
            padding: 0;
            font-size: 13px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .volver {
            display: inline-block;
            margin-top: 22px;
            color: #345982;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .volver:hover {
            color: #b8791c;
            text-decoration: underline;
        }

        .pie {
            padding: 20px;
            color: #8490a1;
            font-size: 12px;
            text-align: center;
        }

        @media (max-width: 520px) {
            .encabezado {
                padding: 18px;
            }

            .encabezado h1 {
                font-size: 17px;
            }

            .contenedor {
                padding: 25px 14px;
            }

            .introduccion h2 {
                font-size: 24px;
            }

            .panel {
                padding: 20px;
            }

            .fila-busqueda {
                grid-template-columns: minmax(0, 1fr);
                gap: 0;
            }

            .boton-buscar {
                width: 100%;
                margin-bottom: 20px;
            }

            .botones .boton {
                flex: 1 1 40%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="encabezado">
            <div class="encabezado-contenido">
                <div class="logo">C</div>
                <div>
                    <h1>Sistema de Gestión de Viajes</h1>
                    <p>Administración de compañías y terminales</p>
                </div>
            </div>
        </div>

        <div class="contenedor">

            <div class="introduccion">
                <span>Administración</span>
                <h2>Mantenimiento de compañías</h2>
                <p>
                    Registrá nuevas compañías, consultá sus datos
                    o modificá y eliminá compañías existentes.
                </p>
            </div>

            <div class="panel">

                <h3>Datos de la compañía</h3>
                <p class="descripcion">
                    Ingresá el nombre para buscar una compañía o completar
                    los datos para agregar una nueva.
                </p>

                <div class="fila-busqueda">
                    <div class="campo">
                        <asp:Label ID="lblNombre" runat="server"
                            AssociatedControlID="txtNombre"
                            CssClass="etiqueta"
                            Text="Nombre de la compañía">
                        </asp:Label>

                        <asp:TextBox ID="txtNombre" runat="server"
                            CssClass="entrada"
                            MaxLength="20">
                        </asp:TextBox>
                    </div>

                    <asp:Button ID="btnBuscarComp" runat="server"
                        CssClass="boton boton-buscar"
                        Text="Buscar"
                        OnClick="btnBuscar_Click" />
                </div>

                <div class="campo">
                    <asp:Label ID="lblDireccion" runat="server"
                        AssociatedControlID="txtDireccion"
                        CssClass="etiqueta"
                        Text="Dirección">
                    </asp:Label>

                    <asp:TextBox ID="txtDireccion" runat="server"
                        CssClass="entrada"
                        MaxLength="50">
                    </asp:TextBox>
                </div>

                <div class="campo">
                    <asp:Label ID="lblTelefono" runat="server"
                        AssociatedControlID="txtTelefono"
                        CssClass="etiqueta"
                        Text="Teléfono">
                    </asp:Label>

                    <asp:TextBox ID="txtTelefono" runat="server"
                        CssClass="entrada"
                        MaxLength="9">
                    </asp:TextBox>
                </div>

                <div class="botones">
                    <asp:Button ID="btnAgregarComp" runat="server"
                        CssClass="boton boton-agregar"
                        Text="Agregar"
                        OnClick="btnAgregarComp_Click" />

                    <asp:Button ID="btnModificarComp" runat="server"
                        CssClass="boton boton-modificar"
                        Text="Modificar"
                        OnClick="btnModificarComp_Click" />

                    <asp:Button ID="btnEliminarComp" runat="server"
                        CssClass="boton boton-eliminar"
                        Text="Eliminar"
                        OnClick="btnEliminarComp_Click"
                        OnClientClick="return confirm('¿Está seguro de que desea eliminar esta compañía?');" />

                    <asp:Button ID="btnLimpiar" runat="server"
                        CssClass="boton boton-limpiar"
                        Text="Limpiar"
                        CausesValidation="false"
                        OnClick="btnLimpiar_Click1" />
                </div>

                <asp:Label ID="lblError" runat="server"
                    CssClass="resultado"
                    role="status">
                </asp:Label>

            </div>

            <asp:HyperLink ID="lnkBtnVolver" runat="server"
                CssClass="volver"
                NavigateUrl="~/Default.aspx">
                &#8592; Volver al menú principal
            </asp:HyperLink>

        </div>

        <div class="pie">
            Sistema de Gestión de Viajes
        </div>

    </form>
</body>
</html>

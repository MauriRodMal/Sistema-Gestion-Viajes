
<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sistema de Gestión de Viajes</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f3f5f9;
            color: #25334a;
        }

        .header {
            background: #192e50;
            color: white;
            padding: 22px 30px;
        }

        .header-inner {
            max-width: 1120px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .logo {
            width: 46px;
            height: 46px;
            flex-shrink: 0;
            border-radius: 10px;
            background: #efb34e;
            color: #192e50;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 25px;
            font-weight: bold;
        }

        .header h1 {
            font-size: 21px;
            margin: 0;
            font-weight: 600;
        }

        .header p {
            font-size: 13px;
            color: #cbd5e1;
            margin: 5px 0 0;
        }

        .container {
            width: 100%;
            max-width: 1120px;
            margin: 0 auto;
            padding: 34px 25px;
        }

        .welcome {
            margin-bottom: 26px;
        }

        .eyebrow {
            color: #b8791c;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        .welcome h2 {
            color: #192e50;
            font-size: 28px;
            margin: 8px 0;
        }

        .welcome p {
            color: #68758a;
            font-size: 14px;
            line-height: 1.6;
            margin: 0;
        }

        .content {
            display: grid;
            grid-template-columns: minmax(0, 1.6fr) minmax(260px, 0.9fr);
            gap: 22px;
            align-items: stretch;
        }

        .menu-panel {
            background: white;
            border: 1px solid #e4e9f0;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 4px 15px rgba(25, 46, 80, 0.05);
        }

        .panel-heading {
            margin-bottom: 20px;
        }

        .panel-heading h3 {
            color: #192e50;
            font-size: 18px;
            margin: 0 0 6px;
        }

        .panel-heading p {
            color: #7b8798;
            font-size: 13px;
            margin: 0;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
        }

        .menu-card {
            min-width: 0;
            min-height: 88px;
            padding: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #25334a;
            background: #f8fafc;
            border: 1px solid #e3e9f1;
            border-radius: 10px;
            transition: background 0.2s, border-color 0.2s,
                        transform 0.2s;
        }

        .menu-card:hover {
            background: #fff9ed;
            border-color: #e8bd73;
            transform: translateY(-2px);
        }

        .menu-card:focus {
            outline: 2px solid #c58a2c;
            outline-offset: 2px;
        }

        .card-icon {
            width: 40px;
            height: 40px;
            flex: 0 0 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 9px;
            background: #fff0d3;
            color: #946015;
            font-size: 17px;
            font-weight: bold;
        }

        .card-text {
            min-width: 0;
        }

        .card-title {
            display: block;
            font-size: 13px;
            font-weight: 650;
            line-height: 1.4;
        }

        .card-description {
            display: block;
            margin-top: 5px;
            font-size: 11px;
            color: #7b8798;
            line-height: 1.4;
        }

        .info-panel {
            background: #192e50;
            color: white;
            border-radius: 14px;
            padding: 25px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-width: 0;
        }

        .info-panel .eyebrow {
            color: #efbd69;
        }

        .info-panel h3 {
            font-size: 23px;
            line-height: 1.4;
            margin: 12px 0;
        }

        .info-panel p {
            color: #d0d9e7;
            font-size: 13px;
            line-height: 1.7;
            margin: 0;
        }

        .bus-image {
            display: block;
            width: 100%;
            max-width: 270px;
            max-height: 190px;
            height: auto;
            object-fit: contain;
            margin: 22px auto;
        }

        .info-note {
            padding-top: 15px;
            border-top: 1px solid #40516d;
            color: #cbd5e1;
            font-size: 12px;
        }

        .footer {
            text-align: center;
            color: #8490a1;
            font-size: 12px;
            padding: 20px;
        }

        @media (max-width: 800px) {
            .content {
                grid-template-columns: 1fr;
            }

            .info-panel {
                min-height: 300px;
            }

            .bus-image {
                max-width: 240px;
                max-height: 150px;
            }
        }

        @media (max-width: 520px) {
            .header {
                padding: 18px;
            }

            .header h1 {
                font-size: 17px;
            }

            .container {
                padding: 25px 14px;
            }

            .welcome h2 {
                font-size: 24px;
            }

            .menu-panel,
            .info-panel {
                padding: 18px;
            }

            .menu-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="header">
            <div class="header-inner">
                <div class="logo">V</div>
                <div>
                    <h1>Sistema de Gestión de Viajes</h1>
                    <p>Administración de compañías y terminales</p>
                </div>
            </div>
        </header>

        <main class="container">

            <section class="welcome">
                <div class="eyebrow">Inicio</div>
                <h2>Menú principal</h2>
                <p>
                    Seleccioná una opción para administrar la información
                    y consultar los viajes registrados.
                </p>
            </section>

            <div class="content">

                <section class="menu-panel">
                    <div class="panel-heading">
                        <h3>Operaciones del sistema</h3>
                        <p>Acceso a las funcionalidades disponibles.</p>
                    </div>

                    <div class="menu-grid">

                        <a class="menu-card" href="MantCompania.aspx">
                            <span class="card-icon">C</span>
                            <span class="card-text">
                                <span class="card-title">Mantenimiento de compañías</span>
                                <span class="card-description">Administrar compañías</span>
                            </span>
                        </a>

                        <a class="menu-card" href="MantTermNacional.aspx">
                            <span class="card-icon">N</span>
                            <span class="card-text">
                                <span class="card-title">Terminales nacionales</span>
                                <span class="card-description">Gestionar terminales nacionales</span>
                            </span>
                        </a>

                        <a class="menu-card" href="MantTermInternacional.aspx">
                            <span class="card-icon">I</span>
                            <span class="card-text">
                                <span class="card-title">Terminales internacionales</span>
                                <span class="card-description">Gestionar terminales internacionales</span>
                            </span>
                        </a>

                        <a class="menu-card" href="AgregarViaje.aspx">
                            <span class="card-icon">+</span>
                            <span class="card-text">
                                <span class="card-title">Agregar viaje</span>
                                <span class="card-description">Registrar un nuevo viaje</span>
                            </span>
                        </a>

                        <a class="menu-card" href="ListadoTodasLasCompañias.aspx">
                            <span class="card-icon">L</span>
                            <span class="card-text">
                                <span class="card-title">Listado de compañías</span>
                                <span class="card-description">Consultar las compañías</span>
                            </span>
                        </a>

                        <a class="menu-card" href="ListadoTerminales.aspx">
                            <span class="card-icon">T</span>
                            <span class="card-text">
                                <span class="card-title">Listado de terminales</span>
                                <span class="card-description">Consultar las terminales</span>
                            </span>
                        </a>

                        <a class="menu-card" href="ListadoViajesTerminalMesAño.aspx">
                            <span class="card-icon">V</span>
                            <span class="card-text">
                                <span class="card-title">Listado de viajes</span>
                                <span class="card-description">Consultar viajes por período</span>
                            </span>
                        </a>

                    </div>
                </section>

                <aside class="info-panel">
                    <div>
                        <div class="eyebrow">Gestión de transporte</div>
                        <h3>Todo organizado en un solo lugar.</h3>
                        <p>
                            Administrá compañías, terminales y viajes
                            desde un menú claro y sencillo.
                        </p>
                    </div>

                    <asp:Image ID="Image1" runat="server"
                        CssClass="bus-image"
                        AlternateText="Ómnibus de transporte"
                        ImageUrl="~/Imagenes/1.png" />

                    <div class="info-note">
                        Sistema de Gestión de Viajes
                    </div>
                </aside>

            </div>
        </main>

        <footer class="footer">
            Sistema de Gestión de Viajes
        </footer>

    </form>
</body>
</html>

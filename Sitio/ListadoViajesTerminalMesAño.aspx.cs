using System;
using System.Collections.Generic;
using System.Drawing;
using System.Web.UI;
using System.Web.UI.WebControls;
using Modelo;
using Negocio;

public partial class ListadoViajesTerminalMesAño : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblError.Text = "";
            gvViajes.DataSource = null;
            gvViajes.DataBind();

            CargoDatos();
        }
    }

    private void CargoDatos()
    {
        try
        {
            List<Terminal> colTerminales =
                NegocioTerminal.ListadoTerminales();

            ddlTerminales.Items.Clear();

            if (colTerminales != null && colTerminales.Count > 0)
            {
                ddlTerminales.DataSource = colTerminales;
                ddlTerminales.DataTextField = "Codigo";
                ddlTerminales.DataValueField = "Codigo";
                ddlTerminales.DataBind();

                ddlTerminales.Items.Insert(
                    0, new ListItem("Seleccionar terminal", ""));
            }
            else
            {
                ddlTerminales.Items.Add(
                    new ListItem("No hay terminales disponibles", ""));

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No existen terminales disponibles.";

                ddlTerminales.Enabled = false;
                ddlmes.Enabled = false;
                txtAño.Enabled = false;
                btnBuscar.Enabled = false;
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;

            ddlTerminales.Enabled = false;
            ddlmes.Enabled = false;
            txtAño.Enabled = false;
            btnBuscar.Enabled = false;
        }
    }

    protected void btnBuscar_Click1(object sender, EventArgs e)
    {
        try
        {
            lblError.Text = "";

            gvViajes.DataSource = null;
            gvViajes.DataBind();

            if (ddlTerminales.SelectedIndex <= 0 ||
                string.IsNullOrWhiteSpace(ddlTerminales.SelectedValue))
            {
                throw new Exception("Seleccione una terminal.");
            }

            int mes;

            if (!int.TryParse(ddlmes.SelectedValue, out mes) ||
                mes < 1 || mes > 12)
            {
                throw new Exception("Seleccione un mes válido.");
            }

            int año;

            if (!int.TryParse(txtAño.Text.Trim(), out año) ||
                año < 1753 || año > 9999)
            {
                throw new Exception(
                    "Ingrese un año válido entre 1753 y 9999.");
            }

            string codigoTerminal = ddlTerminales.SelectedValue;

            List<Viajes> colViajesTMA =
                NegocioViaje.ListadoVMA(codigoTerminal, mes, año);

            if (colViajesTMA != null && colViajesTMA.Count > 0)
            {
                gvViajes.DataSource = colViajesTMA;
                gvViajes.DataBind();
            }
            else
            {
                lblError.ForeColor = Color.Blue;
                lblError.Text =
                    "No hay viajes para la terminal y el período indicados.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }
}
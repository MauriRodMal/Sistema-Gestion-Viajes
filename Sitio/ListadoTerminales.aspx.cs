using System;
using System.Collections.Generic;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class ListadoTerminales : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblError.Text = "";
            gvTerminales.DataSource = null;
            gvTerminales.DataBind();
        }
    }

    protected void ddlOpciones_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            lblError.Text = "";

            List<Terminal> colTerminales = new List<Terminal>();

            switch (ddlOpciones.SelectedValue)
            {
                case "TODAS":
                    colTerminales = NegocioTerminal.ListadoTerminales();
                    break;

                case "NACIONALES":
                    colTerminales.AddRange(
                        DatosTerminalesNacionales());
                    break;

                case "INTERNACIONALES":
                    colTerminales.AddRange(
                        DatosTerminalesInternacionales());
                    break;

                default:
                    gvTerminales.DataSource = null;
                    gvTerminales.DataBind();
                    return;
            }

            if (colTerminales.Count > 0)
            {
                gvTerminales.DataSource = colTerminales;
                gvTerminales.DataBind();
            }
            else
            {
                gvTerminales.DataSource = null;
                gvTerminales.DataBind();

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No hay terminales para la opción seleccionada.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    private List<Terminal> DatosTerminalesNacionales()
    {
        return NegocioTerminal.ListadoTerminales()
            .FindAll(t => t is TermNacional);
    }

    private List<Terminal> DatosTerminalesInternacionales()
    {
        return NegocioTerminal.ListadoTerminales()
            .FindAll(t => t is TermInternacional);
    }
    protected string ObtenerMostrar(object item)
    {
        Terminal terminal = item as Terminal;

        if (terminal == null)
            return "";

        return terminal.Mostrar;
    }
}

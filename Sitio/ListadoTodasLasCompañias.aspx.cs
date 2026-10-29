using System;
using System.Collections.Generic;
using System.Drawing;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class ListadoTodasLasCompañias : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            CargarCompanias();
        }
    }

    private void CargarCompanias()
    {
        try
        {
            lblError.Text = "";

            List<Compania> colCompanias =
                NegocioCompania.ListarCompania();

            Session["ListadoCompañias"] = colCompanias;

            if (colCompanias != null && colCompanias.Count > 0)
            {
                gvCompanias.DataSource = colCompanias;
                gvCompanias.DataBind();
            }
            else
            {
                gvCompanias.DataSource = null;
                gvCompanias.DataBind();

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No hay compañías registradas.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }
}

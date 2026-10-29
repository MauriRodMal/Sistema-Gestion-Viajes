
using System;
using System.Drawing;
using System.Text.RegularExpressions;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class MantTermNacional : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblError.Text = "";

        if (!IsPostBack)
            LimpioFormulario();
    }

    private void LimpioFormulario()
    {
        Session["TerminalNacional"] = null;

        btnAgregarNacional.Enabled = false;
        btnEliminarNacional.Enabled = false;
        btnModificarNacional.Enabled = false;
        btnBuscarNacional.Enabled = true;

        txtCiudad.Text = "";
        txtCiudad.Enabled = false;

        txtCodigo.Text = "";
        txtCodigo.Enabled = true;

        chkTaxi.Checked = false;
        chkTaxi.Enabled = false;
    }

    private void ActivarBotones(bool activo)
    {
        btnBuscarNacional.Enabled = false;
        btnAgregarNacional.Enabled = activo;
        btnEliminarNacional.Enabled = !activo;
        btnModificarNacional.Enabled = !activo;

        txtCiudad.Enabled = true;
        txtCodigo.Enabled = false;
        chkTaxi.Enabled = true;
    }

    protected void btnLimpiar_Click(object sender, EventArgs e)
    {
        LimpioFormulario();
        lblError.Text = "";
    }

    protected void btnBuscar_Click(object sender, EventArgs e)
    {
        try
        {
            Session["TerminalNacional"] = null;

            string codigo = txtCodigo.Text.Trim();

            if (codigo == "")
                throw new Exception("El código no puede estar vacío.");

            if (!Regex.IsMatch(codigo, "^[a-z]{6}$"))
                throw new Exception("El código debe contener exactamente 6 letras minúsculas.");

            Terminal terminal = NegocioTerminal.BuscarTerm(codigo);

            if (terminal is TermNacional)
            {
                TermNacional terminalNacional = (TermNacional)terminal;

                txtCiudad.Text = terminalNacional.NombreCiudad;
                chkTaxi.Checked = terminalNacional.Taxi;

                ActivarBotones(false);
                Session["TerminalNacional"] = terminalNacional;

                lblError.ForeColor = Color.Green;
                lblError.Text = "Terminal nacional encontrada.";
            }
            else if (terminal is TermInternacional)
            {
                lblError.ForeColor = Color.Red;
                lblError.Text = "El código corresponde a una terminal internacional, no nacional.";

                btnBuscarNacional.Enabled = true;
                btnAgregarNacional.Enabled = false;
                btnEliminarNacional.Enabled = false;
                btnModificarNacional.Enabled = false;

                txtCodigo.Enabled = true;
                txtCiudad.Enabled = false;
                chkTaxi.Enabled = false;

                txtCiudad.Text = "";
                chkTaxi.Checked = false;
            }
            else
            {
                txtCiudad.Text = "";
                chkTaxi.Checked = false;

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No existe una terminal con ese código. Podés agregar una terminal nacional.";

                ActivarBotones(true);
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnAgregarNacional_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtCodigo.Text.Trim();
            string ciudad = txtCiudad.Text.Trim();
            bool taxi = chkTaxi.Checked;

            TermNacional terminal = new TermNacional(codigo, ciudad, taxi);

            NegocioTerminal.AgregarTerm(terminal);

            LimpioFormulario();

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se agregó correctamente la terminal " + codigo + ".";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnModificarNacional_Click(object sender, EventArgs e)
    {
        try
        {
            TermNacional terminal = Session["TerminalNacional"] as TermNacional;

            if (terminal == null)
                throw new Exception("Primero debés buscar una terminal nacional para modificarla.");

            terminal.NombreCiudad = txtCiudad.Text.Trim();
            terminal.Taxi = chkTaxi.Checked;

            NegocioTerminal.ModificarTerm(terminal);

            string codigo = terminal.Codigo;

            LimpioFormulario();

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se modificó correctamente la terminal " + codigo + ".";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnEliminarNacional_Click(object sender, EventArgs e)
    {
        try
        {
            TermNacional terminal = Session["TerminalNacional"] as TermNacional;

            if (terminal == null)
                throw new Exception("Primero debés buscar una terminal nacional para eliminarla.");

            string codigo = terminal.Codigo;

            NegocioTerminal.EliminarTerm(terminal);

            LimpioFormulario();

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se eliminó correctamente la terminal " + codigo + ".";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }
}

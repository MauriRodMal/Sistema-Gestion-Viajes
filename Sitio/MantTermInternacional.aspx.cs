
using System;
using System.Drawing;
using System.Text.RegularExpressions;
using System.Web.UI;
using Modelo;
using Negocio;

public partial class MantTermInternacional : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblError.Text = "";

        if (!IsPostBack)
            LimpioFormulario();
    }

    private void LimpioFormulario()
    {
        Session["TerminalInternacional"] = null;

        btnAgregarInter.Enabled = false;
        btnEliminarInter.Enabled = false;
        btnModificarInter.Enabled = false;
        btnBuscarInter.Enabled = true;

        txtCiudad.Text = "";
        txtCiudad.Enabled = false;

        txtCodigo.Text = "";
        txtCodigo.Enabled = true;

        txtPais.Text = "";
        txtPais.Enabled = false;
    }

    private void ActivarBotones(bool activo)
    {
        btnBuscarInter.Enabled = false;
        btnAgregarInter.Enabled = activo;
        btnEliminarInter.Enabled = !activo;
        btnModificarInter.Enabled = !activo;

        txtCiudad.Enabled = true;
        txtCodigo.Enabled = false;
        txtPais.Enabled = true;
    }

    protected void btnLimpiar_Click1(object sender, EventArgs e)
    {
        LimpioFormulario();
        lblError.Text = "";
    }

    protected void btnBuscar_Click(object sender, EventArgs e)
    {
        try
        {
            Session["TerminalInternacional"] = null;

            string codigo = txtCodigo.Text.Trim();

            if (codigo == "")
                throw new Exception("El código no puede estar vacío.");

            if (!Regex.IsMatch(codigo, "^[a-z]{6}$"))
                throw new Exception("El código debe contener exactamente 6 letras minúsculas.");

            Terminal terminal = NegocioTerminal.BuscarTerm(codigo);

            if (terminal is TermInternacional)
            {
                TermInternacional terminalInternacional =
                    (TermInternacional)terminal;

                txtCiudad.Text = terminalInternacional.NombreCiudad;
                txtPais.Text = terminalInternacional.Pais;

                ActivarBotones(false);

                Session["TerminalInternacional"] = terminalInternacional;

                lblError.ForeColor = Color.Green;
                lblError.Text = "Terminal internacional encontrada.";
            }
            else if (terminal is TermNacional)
            {
                btnBuscarInter.Enabled = true;
                btnAgregarInter.Enabled = false;
                btnModificarInter.Enabled = false;
                btnEliminarInter.Enabled = false;

                txtCodigo.Enabled = true;

                txtCiudad.Text = "";
                txtCiudad.Enabled = false;

                txtPais.Text = "";
                txtPais.Enabled = false;

                lblError.ForeColor = Color.Red;
                lblError.Text = "El código corresponde a una terminal nacional, no internacional.";
            }
            else
            {
                ActivarBotones(true);

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No existe una terminal con ese código. Podés agregar una terminal internacional.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnAgregarInter_Click(object sender, EventArgs e)
    {
        try
        {
            string codigo = txtCodigo.Text.Trim();
            string ciudad = txtCiudad.Text.Trim();
            string pais = txtPais.Text.Trim();

            TermInternacional terminal =
                new TermInternacional(codigo, ciudad, pais);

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

    protected void btnModificarInter_Click(object sender, EventArgs e)
    {
        try
        {
            TermInternacional terminal =
                Session["TerminalInternacional"] as TermInternacional;

            if (terminal == null)
                throw new Exception("Primero debés buscar una terminal internacional para modificarla.");

            terminal.NombreCiudad = txtCiudad.Text.Trim();
            terminal.Pais = txtPais.Text.Trim();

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

    protected void btnEliminarInter_Click(object sender, EventArgs e)
    {
        try
        {
            TermInternacional terminal =
                Session["TerminalInternacional"] as TermInternacional;

            if (terminal == null)
                throw new Exception("Primero debés buscar una terminal internacional para eliminarla.");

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

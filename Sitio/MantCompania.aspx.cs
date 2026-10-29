
using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Drawing;
using Modelo;
using Negocio;

public partial class MantCompania : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        lblError.Text = "";

        if (!IsPostBack)
            LimpiarForm();
    }

    protected void btnBuscar_Click(object sender, EventArgs e)
    {
        try
        {
            Session["UnaComp"] = null;

            string nomComp = txtNombre.Text.Trim();

            if (nomComp == "")
                throw new Exception("El nombre no puede estar vacío.");

            Compania objComp = NegocioCompania.BuscarCompania(nomComp);

            if (objComp != null)
            {
                txtNombre.Text = objComp.Nombre;
                txtDireccion.Text = objComp.Direccion;
                txtTelefono.Text = objComp.Telefono;

                ActivoBoton();
                Session["UnaComp"] = objComp;

                lblError.ForeColor = Color.Green;
                lblError.Text = "Compañía encontrada. Podés modificar sus datos o eliminarla.";
            }
            else
            {
                txtDireccion.Text = "";
                txtTelefono.Text = "";

                lblError.ForeColor = Color.Blue;
                lblError.Text = "No existe una compañía con ese nombre. Podés agregarla.";

                ActivoBoton(true);
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnAgregarComp_Click(object sender, EventArgs e)
    {
        try
        {
            string nomComp = txtNombre.Text.Trim();
            string dirComp = txtDireccion.Text.Trim();
            string telComp = txtTelefono.Text.Trim();

            Compania objComp = new Compania(nomComp, dirComp, telComp);

            NegocioCompania.AgregarCompania(objComp);

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se agregó correctamente la compañía " + nomComp + ".";

            LimpiarForm();
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnModificarComp_Click(object sender, EventArgs e)
    {
        try
        {
            Compania objComp = Session["UnaComp"] as Compania;

            if (objComp == null)
                throw new Exception("Primero debés buscar una compañía para modificarla.");

            objComp.Direccion = txtDireccion.Text.Trim();
            objComp.Telefono = txtTelefono.Text.Trim();

            NegocioCompania.ModificarCompania(objComp);

            string nombre = objComp.Nombre;

            LimpiarForm();

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se modificó correctamente la compañía " + nombre + ".";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    protected void btnEliminarComp_Click(object sender, EventArgs e)
    {
        try
        {
            Compania objComp = Session["UnaComp"] as Compania;

            if (objComp == null)
                throw new Exception("Primero debés buscar una compañía para eliminarla.");

            string nombre = objComp.Nombre;

            NegocioCompania.EliminarCompania(objComp);

            LimpiarForm();

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se eliminó correctamente la compañía " + nombre + ".";
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    private void ActivoBoton(bool pActivo = false)
    {
        btnBuscarComp.Enabled = false;
        btnEliminarComp.Enabled = !pActivo;
        btnModificarComp.Enabled = !pActivo;
        btnAgregarComp.Enabled = pActivo;

        txtNombre.Enabled = false;
        txtDireccion.Enabled = true;
        txtTelefono.Enabled = true;
    }

    private void LimpiarForm()
    {
        Session["UnaComp"] = null;

        btnBuscarComp.Enabled = true;
        btnEliminarComp.Enabled = false;
        btnAgregarComp.Enabled = false;
        btnModificarComp.Enabled = false;

        txtNombre.Text = "";
        txtNombre.Enabled = true;

        txtDireccion.Text = "";
        txtDireccion.Enabled = false;

        txtTelefono.Text = "";
        txtTelefono.Enabled = false;
    }

    protected void btnLimpiar_Click1(object sender, EventArgs e)
    {
        LimpiarForm();
        lblError.Text = "";
    }
}

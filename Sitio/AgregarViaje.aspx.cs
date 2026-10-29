
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Globalization;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using Modelo;
using Negocio;

public partial class AgregarViaje : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblError.Text = "";
            Datos();
            FechaForm();
        }
    }

    protected void btnAgregar_Viaje_Click(object sender, EventArgs e)
    {
        try
        {
            lblError.Text = "";

            if (ddlCompania.SelectedIndex <= 0)
                throw new Exception("Debe seleccionar una compañía.");

            if (ddlTerminal.SelectedIndex <= 0)
                throw new Exception("Debe seleccionar una terminal.");

            List<Compania> colComp = Session["Compania"] as List<Compania>;
            List<Terminal> colTerm = Session["Terminal"] as List<Terminal>;

            if (colComp == null || colTerm == null)
                throw new Exception(
                    "No se pudieron recuperar los datos. Vuelva a cargar la página.");

            Compania comp = colComp.Find(
                c => c.Nombre == ddlCompania.SelectedValue);

            if (comp == null)
                throw new Exception("La compañía seleccionada no es válida.");

            Terminal term = colTerm.Find(
                t => t.Codigo == ddlTerminal.SelectedValue);

            if (term == null)
                throw new Exception("La terminal seleccionada no es válida.");

            DateTime fHSal = ConvertirFecha(true);
            DateTime fHLleg = ConvertirFecha(false);

            int cantP = ConvertirEntero(
                txtCantPasa.Text, "cantidad de pasajeros");

            double precio = ConvertirDecimal(
                txtPrecio.Text, "precio");

            int anden = ConvertirEntero(
                txtAnden.Text, "andén");

            Viajes viaje = new Viajes(
                0, cantP, anden, fHSal, fHLleg, precio, term, comp);

            NegocioViaje.AgregarViaje(viaje);

            lblError.ForeColor = Color.Green;
            lblError.Text = "Se agregó el viaje correctamente.";

            LimpiaForm();
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    private void Datos()
    {
        try
        {
            List<Compania> colComp = NegocioCompania.ListarCompania();
            List<Terminal> colTerm = NegocioTerminal.ListadoTerminales();

            Session["Compania"] = colComp;
            Session["Terminal"] = colTerm;

            ddlCompania.Items.Clear();
            ddlTerminal.Items.Clear();

            ddlCompania.Items.Add(
                new ListItem("Seleccionar compañía", ""));

            ddlTerminal.Items.Add(
                new ListItem("Seleccionar terminal", ""));

            if (colComp != null && colComp.Count > 0)
            {
                ddlCompania.DataSource = colComp;
                ddlCompania.DataTextField = "Nombre";
                ddlCompania.DataValueField = "Nombre";
                ddlCompania.DataBind();

                ddlCompania.Items.Insert(
                    0, new ListItem("Seleccionar compañía", ""));
            }

            if (colTerm != null && colTerm.Count > 0)
            {
                ddlTerminal.DataSource = colTerm;
                ddlTerminal.DataTextField = "Codigo";
                ddlTerminal.DataValueField = "Codigo";
                ddlTerminal.DataBind();

                ddlTerminal.Items.Insert(
                    0, new ListItem("Seleccionar terminal", ""));
            }

            if (colComp == null || colComp.Count == 0)
            {
                lblError.ForeColor = Color.Red;
                lblError.Text = "No hay compañías dadas de alta.";
            }
            else if (colTerm == null || colTerm.Count == 0)
            {
                lblError.ForeColor = Color.Red;
                lblError.Text = "No hay terminales dadas de alta.";
            }
        }
        catch (Exception ex)
        {
            lblError.ForeColor = Color.Red;
            lblError.Text = ex.Message;
        }
    }

    private void LimpiaForm()
    {
        ddlCompania.SelectedIndex = 0;
        ddlTerminal.SelectedIndex = 0;

        txtAnden.Text = "";
        txtCantPasa.Text = "";
        txtPrecio.Text = "";

        FechaForm();
    }

    private void FechaForm()
    {
        txtFechaSal.Attributes["type"] = "date";
        txtHoraSal.Attributes["type"] = "time";
        txtFechaLleg.Attributes["type"] = "date";
        txtHoraLleg.Attributes["type"] = "time";

        txtFechaSal.Text = DateTime.Now.ToString("yyyy-MM-dd");
        txtHoraSal.Text = DateTime.Now.ToString("HH:mm");

        txtFechaLleg.Text = DateTime.Now.ToString("yyyy-MM-dd");
        txtHoraLleg.Text = DateTime.Now.ToString("HH:mm");
    }

    private DateTime ConvertirFecha(bool esSalida)
    {
        string fecha = esSalida
            ? txtFechaSal.Text.Trim()
            : txtFechaLleg.Text.Trim();

        string hora = esSalida
            ? txtHoraSal.Text.Trim()
            : txtHoraLleg.Text.Trim();

        string nombreCampo = esSalida
            ? "fecha y hora de salida"
            : "fecha y hora de llegada";

        if (string.IsNullOrWhiteSpace(fecha) ||
            string.IsNullOrWhiteSpace(hora))
        {
            throw new Exception(
                "Debe completar la " + nombreCampo + ".");
        }

        DateTime fechaHora;

        bool valido = DateTime.TryParseExact(
            fecha + " " + hora,
            new string[]
            {
                "yyyy-MM-dd HH:mm",
                "dd/MM/yyyy HH:mm"
            },
            CultureInfo.InvariantCulture,
            DateTimeStyles.None,
            out fechaHora);

        if (!valido)
        {
            throw new Exception(
                "La " + nombreCampo +
                " no tiene un formato válido.");
        }

        return fechaHora;
    }

    private int ConvertirEntero(string dato, string nombreCampo)
    {
        dato = dato.Trim();

        if (string.IsNullOrWhiteSpace(dato))
        {
            throw new Exception(
                "El campo " + nombreCampo.ToUpper() +
                " no puede estar vacío.");
        }

        if (!Regex.IsMatch(dato, @"^[0-9]+$"))
        {
            throw new Exception(
                "El campo " + nombreCampo.ToUpper() +
                " debe contener solamente números enteros.");
        }

        int valor;

        if (!int.TryParse(dato, out valor))
        {
            throw new Exception(
                "El valor del campo " + nombreCampo.ToUpper() +
                " no es válido.");
        }

        return valor;
    }

    private double ConvertirDecimal(string dato, string nombreCampo)
    {
        dato = dato.Trim();

        if (string.IsNullOrWhiteSpace(dato))
        {
            throw new Exception(
                "El campo " + nombreCampo.ToUpper() +
                " no puede estar vacío.");
        }

        double valor;

        bool valido = double.TryParse(
            dato,
            NumberStyles.Number,
            CultureInfo.CurrentCulture,
            out valor);

        if (!valido)
        {
            valido = double.TryParse(
                dato,
                NumberStyles.Number,
                CultureInfo.InvariantCulture,
                out valor);
        }

        if (!valido || double.IsNaN(valor) ||
            double.IsInfinity(valor))
        {
            throw new Exception(
                "El campo " + nombreCampo.ToUpper() +
                " debe contener un número válido.");
        }

        return valor;
    }

    protected void btnLimpiarForm_Click(object sender, EventArgs e)
    {
        LimpiaForm();
        lblError.Text = "";
    }
}

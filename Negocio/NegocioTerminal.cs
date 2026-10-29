using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Datos;
using Modelo;

namespace Negocio
{
    public class NegocioTerminal
    {
        public static void AgregarTerm(Terminal pTerm)
        {
            if (pTerm is TermInternacional)
                DatosTermInternacional.AgregarTermInt((TermInternacional)pTerm);
            else
                DatosTermNacional.AgregarTermNac((TermNacional)pTerm);
        }

        public static void ModificarTerm(Terminal pTerm)
        {
            if (pTerm is TermInternacional)
                DatosTermInternacional.ModificarTermInt((TermInternacional)pTerm);
            else
                DatosTermNacional.ModificarTermNac((TermNacional)pTerm);
        }

        public static void EliminarTerm(Terminal pTerm)
        {
            if (pTerm is TermInternacional)
                DatosTermInternacional.EliminarTermInt((TermInternacional)pTerm);
            else
                DatosTermNacional.EliminarTermNac((TermNacional)pTerm);
        }

        public static Terminal BuscarTerm(string pTerm)
        {
            Terminal terminal = DatosTermInternacional.BuscarTermInt(pTerm);

            if (terminal == null)
                terminal = DatosTermNacional.BuscaTermNac(pTerm);

            return terminal;
        }

        public static List<Terminal> ListadoTerminales()
        {
            List<Terminal> terminal = new List<Terminal>();
            terminal.AddRange(DatosTermInternacional.ListarTermInt());
            terminal.AddRange(DatosTermNacional.ListarTermNac());

            return terminal;
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Datos;
using Modelo;

namespace Negocio
{
    public class NegocioCompania
    {
        public static void AgregarCompania(Compania pCompania)
        {
            DatosCompania.AgregarCompania(pCompania);
        }

        public static void ModificarCompania(Compania pCompania)
        {
            DatosCompania.ModificarCompania(pCompania);
        }

        public static void EliminarCompania(Compania pCompania)
        {
            DatosCompania.EliminarCompania(pCompania);
        }

        public static Compania BuscarCompania(string pCompania)
        {
            Compania compania = DatosCompania.BuscarCompania(pCompania);
            return compania;
        }

        public static List<Compania> ListarCompania()
        {
            List<Compania> colecCompania = DatosCompania.ListarCompania();
            return colecCompania;
        }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using Datos;
using Modelo;

namespace Negocio
{
    public class NegocioViaje
    {
        public static void AgregarViaje(Viajes pViaje)
        {
            if (pViaje.FechHorSalida <= DateTime.Now)
                throw new Exception(
                    "La fecha y hora de salida deben ser posteriores a las actuales.");

            if (pViaje.FechHorLlegada <= pViaje.FechHorSalida)
                throw new Exception(
                    "La fecha de llegada debe ser mayor a la fecha de salida.");

            DatosViajes.AgregarViaje(pViaje);
        }

        public static List<Viajes> ListadoVMA(string pTerminal, int pMes, int pAño)
        {
            return DatosViajes.ListadoVMA(pTerminal, pMes, pAño);
        }
    }
}
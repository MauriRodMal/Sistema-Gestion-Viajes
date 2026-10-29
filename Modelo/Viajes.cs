using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Modelo
{
    public class Viajes
    {
        int codViaje, cantPasajeros, anden;
        DateTime fechHorSalida, fechHorLlegada;
        double precioBoleto;

        Terminal terminal;
        Compania compania;

        #region Propiedades

        public int CodViaje
        {
            get { return codViaje; }
            set { codViaje = value; }
        }

        public int CantPasajeros
        {
            get { return cantPasajeros; }
            set
            {
                if (value >= 1 && value <= 50)
                    cantPasajeros = value;
                else
                    throw new Exception("Cantidad de pasajeros: Mínimo 1 / Máximo 50");
            }
        }

        public int Anden
        {
            get { return anden; }
            set
            {
                if (value >= 1 && value <= 35)
                    anden = value;
                else
                    throw new Exception("Cantidad de andenes: Mínimo 1 / Máximo 35");
            }
        }

        public DateTime FechHorSalida
        {
            get { return fechHorSalida; }
            set
            {
                fechHorSalida = value;
            }
        }

        public DateTime FechHorLlegada
        {
            get { return fechHorLlegada; }
            set
            {
                fechHorLlegada = value;
            }
        }

        public double PrecioBoleto
        {
            get { return precioBoleto; }
            set
            {
                if (value > 0)
                    precioBoleto = value;
                else
                    throw new Exception("El precio del boleto debe ser mayor a cero");
            }
        }

        public Terminal Terminal
        {
            get { return terminal; }
            set
            {
                if (value != null)
                    terminal = value;
                else
                    throw new Exception("Ingresar una Terminal valida");
            }
        }

        public Compania Compania
        {
            get { return compania; }
            set
            {
                if (value != null)
                    compania = value;
                else
                    throw new Exception("Ingresar una Compañía valida");
            }
        }

        #endregion

        #region Constructores

        public Viajes(int pCodViaje, int pCantPasajeros, int pAnden, DateTime pFechHorSalida, DateTime pFechHorLlegada, double pPrecioBoleto, Terminal pTerminal, Compania pCompania)
        {
            codViaje = pCodViaje;
            CantPasajeros = pCantPasajeros;
            Anden = pAnden;
            FechHorSalida = pFechHorSalida;
            FechHorLlegada = pFechHorLlegada;
            PrecioBoleto = pPrecioBoleto;
            Terminal = pTerminal;
            Compania = pCompania;
        }

        #endregion

        #region Metodos

        public override string ToString()
        {
            return (CodViaje + " - " + Compania.Nombre + "\t" + Terminal.Codigo + "\t" + FechHorSalida + "\t" + FechHorLlegada + "\t" + Anden + "\t" + CantPasajeros);
        }

        #endregion
    }
}
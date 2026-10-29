using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Drawing;

namespace Modelo
{
    public class TermNacional : Terminal
    {
        bool taxi;

        #region Propiedades

        public bool Taxi
        {
            get { return taxi; }
            set { taxi = value; }
        }

        #endregion

        #region Constructores

        public TermNacional(string pCodigoTer, string pNombreCiudadTerm, bool pTaxi)
            : base(pCodigoTer, pNombreCiudadTerm)
        {
            Taxi = pTaxi;
        }

        #endregion

        #region Extra

        public override string Mostrar
        {
            get
            {                
                if (Taxi)
                   return  "SI";
                else
                    return "NO";
            }
        }

        #endregion
    }
}

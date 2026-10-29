using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;


namespace Modelo
{
    public class TermInternacional : Terminal
    {
        string pais;

        #region Propiedades

        public string Pais
        {
            get { return pais; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new Exception("El nombre del País no puede estar vacío!");

                else if (value.Length > 20)
                    throw new Exception("El nombre del País no puede superar los 25 caracteres!");

                pais = value;
            }
        }

        #endregion

        #region Constructores

        public TermInternacional(string pCodigoTer, string pNombreCiudadTerm, string pPais)
            : base(pCodigoTer, pNombreCiudadTerm)
        {
            Pais = pPais;
        }

        #endregion

        #region Extra

        public override string Mostrar
        {
            get { return pais; }
        }

        #endregion
    }
}

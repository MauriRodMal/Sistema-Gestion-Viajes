using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;


namespace Modelo
{
    public abstract class Terminal
    {
        string codigo, nombreCiudad;

        #region Propiedades

        public string Codigo
        {
            get { return codigo; }
            set
            {
                if (value == null || !Regex.IsMatch(value, "^[a-z]{6}$"))
                    throw new Exception("El código debe contener exactamente 6 letras minúsculas.");

                codigo = value;
            }
        }

        public string NombreCiudad
        {
            get { return nombreCiudad; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new Exception("El nombre de la ciudad no puede estar vacío!");

                else if (value.Length > 50)
                    throw new Exception("El nombre de la ciudad no puede superar los 50 caracteres!");

                nombreCiudad = value;
            }
        }

        #endregion

        #region Constructores

        public Terminal(string pCodigoTer, string pNombreCiudadTerm)
        {
            Codigo = pCodigoTer;
            NombreCiudad = pNombreCiudadTerm;
        }
       
        #endregion

        #region Extra

        public virtual string Mostrar
        {
            get { return "D"; }
        }

        #endregion
    }
}

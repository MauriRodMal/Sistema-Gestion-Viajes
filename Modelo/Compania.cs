using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Modelo
{
    public class Compania
    {
        private string nombre, direccion;
        private string telefono;

        #region Propiedades

        public string Nombre
        {
            get { return nombre; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new Exception("El nombre de la Compañía no puede estar vacío");

                else if (value.Trim().Length > 20)
                    throw new Exception("El nombre de la Compañía no puede superar los 30 caracteres");

                nombre = value.Trim();
            }
        }

        public string Direccion
        {
            get { return direccion; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new Exception("La dirección de la Compañia no puede estar vacía");

                else if (value.Length > 50)
                    throw new Exception("La dirección de la Compañia no puede superar los 50 caracteres");

                direccion = value;
            }
        }

        public string Telefono
        {
            get { return telefono; }
            set
            {
                if (string.IsNullOrWhiteSpace(value) || (value.Length != 8 && value.Length != 9) || !System.Text.RegularExpressions.Regex.IsMatch(value, @"^[0-9]+$"))
                {
                    throw new Exception("Debe contener 8 dígitos (fijo) o 9 dígitos (móvil)");
                }

                telefono = value;
            }
        }

        #endregion

        #region Constructores

        public Compania(string pNombre, string pDireccion, string pTelefono)
        {
            Nombre = pNombre;
            Direccion = pDireccion;
            Telefono = pTelefono;
        }

        #endregion
    }
}

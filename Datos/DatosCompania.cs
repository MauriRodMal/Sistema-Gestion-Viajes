using Modelo;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Runtime.Remoting.Messaging;
using System.Text;

namespace Datos
{
    public class DatosCompania
    {
        public static void AgregarCompania(Compania pCompania)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("AgregarCompañia", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@Nombre", pCompania.Nombre);
            Comando.Parameters.AddWithValue("@Direccion", pCompania.Direccion);
            Comando.Parameters.AddWithValue("@Telefono", pCompania.Telefono);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("La Compañía ya existe");
                else if (resultado == -2)
                    throw new Exception("Ocurrió un error en la ejecución");
            }
            catch
            {
                throw;
            }
            finally
            {
                conexion.Close();
            }
        }

        public static void ModificarCompania(Compania pCompania)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("ModificarCompañia", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@Nombre", pCompania.Nombre);
            Comando.Parameters.AddWithValue("@Direccion", pCompania.Direccion);
            Comando.Parameters.AddWithValue("@Telefono", pCompania.Telefono);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("No existe una Compañía para modificar");
                else if (resultado == -2)
                    throw new Exception("Ocurrió un error en la ejecución");
            }
            catch
            {
                throw;
            }
            finally
            {
                conexion.Close();
            }
        }

        public static void EliminarCompania(Compania pCompania)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("EliminarCompañia", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@Nombre", pCompania.Nombre);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("No existe una Compañía con dicho nombre");
                else if (resultado == -2)
                    throw new Exception("La Compañia tiene viajes asociados, no es posible eliminarla");
                else if (resultado == -3)
                    throw new Exception("Ocurrió un error en la ejecución");
            }
            catch
            {
                throw;
            }
            finally
            {
                conexion.Close();
            }
        }

        public static Compania BuscarCompania(string pCompania)
        {
            string direccion;
            string telefono;
            Compania compañia = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarCompañia", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@Nombre", pCompania);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        direccion = reader["Direccion"].ToString();
                        telefono = reader["Telefono"].ToString();

                        compañia = new Compania(pCompania, direccion, telefono);
                    }
                }
                reader.Close();
            }
            catch
            {
                throw;
            }
            finally
            {
                if (reader != null && !reader.IsClosed)
                    reader.Close();

                conexion.Close();
            }

            return compañia;
        }

        public static List<Compania> ListarCompania()
        {
            SqlConnection objConexion = new SqlConnection(Conexion.conexion);
            SqlCommand objComando = new SqlCommand("ListadoCompañias", objConexion);
            objComando.CommandType = CommandType.StoredProcedure;

            List<Compania> colecCompania = new List<Compania>();
            SqlDataReader objReader = null;

            try
            {
                objConexion.Open();
                objReader = objComando.ExecuteReader();

                if (objReader.HasRows)
                {
                    while (objReader.Read())
                    {
                        string nombre = objReader["Nombre"].ToString();
                        string direccion = objReader["Direccion"].ToString();
                        string telefono = objReader["Telefono"].ToString();

                        Compania objCompania = new Compania(nombre, direccion, telefono);

                        colecCompania.Add(objCompania);
                    }
                }
                objReader.Close();
            }
            catch
            {
                throw;
            }
            finally
            {
                if (objReader != null && !objReader.IsClosed)
                    objReader.Close();

                objConexion.Close();
            }

            return colecCompania;
        }
    }
}

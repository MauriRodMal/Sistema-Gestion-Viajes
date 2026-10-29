using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosTermNacional
    {
        public static void AgregarTermNac(TermNacional pTermNac)
        { 
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("AgregarTerminalNacional", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermNac.Codigo);
            Comando.Parameters.AddWithValue("@ciudad", pTermNac.NombreCiudad);
            Comando.Parameters.AddWithValue("@taxi", pTermNac.Taxi);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("La Terminal ya existe");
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

        public static void ModificarTermNac(TermNacional pTermNac)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("ModificarTerminalNacional", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermNac.Codigo);
            Comando.Parameters.AddWithValue("@ciudad", pTermNac.NombreCiudad);
            Comando.Parameters.AddWithValue("@taxi", pTermNac.Taxi);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("No existe una Terminal con dicho código");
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

        public static void EliminarTermNac(TermNacional pTermNac) 
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("EliminarTerminal", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermNac.Codigo);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                int resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("No existe una Terminal con dicho código");
                else if (resultado == -2)
                    throw new Exception("La Terminal tiene viajes asociados, no es posible eliminarla");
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

        public static TermNacional BuscaTermNac(string pTerNac)
        {
            string ciudad;
            bool taxi;
            TermNacional terminal = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarTerminalNacional", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@codigo", pTerNac);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        ciudad = reader["NombreCiudad"].ToString();
                        taxi = Convert.ToBoolean(reader["Taxi"]);

                        terminal = new TermNacional(pTerNac, ciudad, taxi);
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

            return terminal; 
        }

        public static List<TermNacional> ListarTermNac()
        {
            SqlConnection objConexion = new SqlConnection(Conexion.conexion);
            SqlCommand objComando = new SqlCommand("ListadoTerminalesNacionales", objConexion);
            objComando.CommandType = CommandType.StoredProcedure;

            List<TermNacional> colTermNacional = new List<TermNacional>();
            SqlDataReader objReader = null;

            try
            {
                objConexion.Open();
                objReader = objComando.ExecuteReader();

                if (objReader.HasRows)
                {
                    while (objReader.Read())
                    {
                        string nombre = objReader["CodTermnac"].ToString();
                        string direccion = objReader["NombreCiudad"].ToString();
                        bool taxi = Convert.ToBoolean(objReader["Taxi"]);

                        TermNacional objTermNacional = new TermNacional(nombre, direccion, taxi);

                        colTermNacional.Add(objTermNacional);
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

            return colTermNacional;
        }
    }
}

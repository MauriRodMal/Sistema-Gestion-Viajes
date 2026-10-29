using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosTermInternacional
    {
        public static void AgregarTermInt(TermInternacional pTermInt)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("AgregarTerminalInternacional", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermInt.Codigo);
            Comando.Parameters.AddWithValue("@ciudad", pTermInt.NombreCiudad);
            Comando.Parameters.AddWithValue("@pais", pTermInt.Pais);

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

        public static void ModificarTermInt(TermInternacional pTermInt)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("ModificarTerminalInternacional", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermInt.Codigo);
            Comando.Parameters.AddWithValue("@ciudad", pTermInt.NombreCiudad);
            Comando.Parameters.AddWithValue("@pais", pTermInt.Pais);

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

        public static void EliminarTermInt(TermInternacional pTermInt)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("EliminarTerminal", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@codigo", pTermInt.Codigo);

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

        public static TermInternacional BuscarTermInt(string pTermInt)
        {
            string ciudad;
            string pais;
            TermInternacional terminal = null;
            SqlDataReader reader = null;

            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand comando = new SqlCommand("BuscarTerminalInternacional", conexion);
            comando.CommandType = CommandType.StoredProcedure;

            comando.Parameters.AddWithValue("@codigo", pTermInt);

            try
            {
                conexion.Open();
                reader = comando.ExecuteReader();

                if (reader.HasRows)
                {
                    if (reader.Read())
                    {
                        ciudad = reader["NombreCiudad"].ToString();
                        pais = reader["Pais"].ToString();

                        terminal = new TermInternacional(pTermInt, ciudad, pais);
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

        public static List<TermInternacional> ListarTermInt()
        {
            SqlConnection objConexion = new SqlConnection(Conexion.conexion);
            SqlCommand objComando = new SqlCommand("ListadoTerminalesInternacionales", objConexion);
            objComando.CommandType = CommandType.StoredProcedure;

            List<TermInternacional> colTermInt = new List<TermInternacional>();
            SqlDataReader objReader = null;

            try
            {
                objConexion.Open();
                objReader = objComando.ExecuteReader();

                if (objReader.HasRows)
                {
                    while (objReader.Read())
                    {
                        string codigo = objReader["CodTermint"].ToString();
                        string nomCiudad = objReader["NombreCiudad"].ToString();
                        string pais = (objReader["Pais"]).ToString();

                        TermInternacional objTermInt = new TermInternacional(codigo, nomCiudad, pais);

                        colTermInt.Add(objTermInt);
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

            return colTermInt;
        }
    }
}

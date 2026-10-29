using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data.SqlClient;
using System.Data;
using Modelo;

namespace Datos
{
    public class DatosViajes
    {
        public static void AgregarViaje(Viajes pViaje)
        {
            SqlConnection conexion = new SqlConnection(Conexion.conexion);
            SqlCommand Comando = new SqlCommand("AgregarViaje", conexion);
            Comando.CommandType = CommandType.StoredProcedure;

            Comando.Parameters.AddWithValue("@FechHorSalida", pViaje.FechHorSalida);
            Comando.Parameters.AddWithValue("@FechHorLlegada", pViaje.FechHorLlegada);
            Comando.Parameters.AddWithValue("@CantPasajeros", pViaje.CantPasajeros);
            Comando.Parameters.AddWithValue("@Precio", pViaje.PrecioBoleto);
            Comando.Parameters.AddWithValue("@Anden", pViaje.Anden);
            Comando.Parameters.AddWithValue("@NomCompania", pViaje.Compania.Nombre);
            Comando.Parameters.AddWithValue("@CodTerminal", pViaje.Terminal.Codigo);

            SqlParameter retorno = new SqlParameter("@Return", SqlDbType.Int);
            retorno.Direction = ParameterDirection.ReturnValue;
            Comando.Parameters.Add(retorno);

            int resultado;

            try
            {
                conexion.Open();
                Comando.ExecuteNonQuery();

                resultado = (int)retorno.Value;

                if (resultado == -1)
                    throw new Exception("No existe una Compañía asociada");
                else if (resultado == -2)
                    throw new Exception("No existe una Terminal asociada");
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

        public static List<Viajes> ListadoVMA(string pTerminal, int pMes, int pAño)
        {
            string pCompania, codTerminal;
            int codViaje, cantPasajeros, anden;
            DateTime fechHorSalida, fechHorLlegada;
            double precioBoleto;
            SqlDataReader oReader = null;

            List<Viajes> ViajesTerm = new List<Viajes>();

            SqlConnection oConexion = new SqlConnection(Conexion.conexion);
            SqlCommand oComando = new SqlCommand("ListadoVMA", oConexion);
            oComando.CommandType = CommandType.StoredProcedure;

            oComando.Parameters.AddWithValue("@CodTerminal", pTerminal);
            oComando.Parameters.AddWithValue("@mes", pMes);
            oComando.Parameters.AddWithValue("@año", pAño);

            try
            {
                oConexion.Open();
                oReader = oComando.ExecuteReader();

                if (oReader.HasRows)
                {
                    while (oReader.Read())
                    {
                        codViaje = Convert.ToInt32(oReader["idViaje"]);
                        pCompania = oReader["NomCompania"].ToString();
                        codTerminal = oReader["CodTerminal"].ToString();
                        fechHorSalida = Convert.ToDateTime(oReader["FechHorSalida"]);
                        fechHorLlegada = Convert.ToDateTime(oReader["FechHorLlegada"]);
                        cantPasajeros = Convert.ToInt32(oReader["CantPasajeros"]);
                        precioBoleto = Convert.ToDouble(oReader["Precio"]);
                        anden = Convert.ToInt32(oReader["Anden"]);

                        Terminal oTerminal = DatosTermNacional.BuscaTermNac(codTerminal);

                        if (oTerminal == null)
                            oTerminal = DatosTermInternacional.BuscarTermInt(codTerminal);

                        Compania oCompania = DatosCompania.BuscarCompania(pCompania);

                        Viajes oViaje = new Viajes(codViaje, cantPasajeros, anden, fechHorSalida, fechHorLlegada, precioBoleto, oTerminal, oCompania);
                        ViajesTerm.Add(oViaje);
                    }
                }
                oReader.Close();

                }
                catch
                {
                    throw;
                }
                finally
                {
                    if (oReader != null && !oReader.IsClosed)
                    oReader.Close();

                    oConexion.Close();
                }

                return ViajesTerm;
        }
    }
}

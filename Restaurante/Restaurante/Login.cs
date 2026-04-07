using System;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Windows.Forms;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.Button;

namespace Restaurante
{ //Prueba de commit
    public partial class Login : Form
    {
        private readonly string cadenaConexion = @"Server=(localdb)\MSSQLLocalDB;Database=RestauranteDB;Integrated Security=True;";
        public Login()

        {
            InitializeComponent();
        }

       //--------------EVENTOS CREADOS POR ERROR EN EL DISEÑADOR 💀----------------------
        private void label2_Click(object sender, EventArgs e)
        {
            //Ignorar
        }
        //------------------------------------------------------------------------------    




        // ---------------------------BOTON DE INGRESAR---------------------------------------
        private void ingresar_Click(object sender, EventArgs e)
        {

            string usuario = textBox1.Text.Trim();

            if (string.IsNullOrWhiteSpace(usuario))
            {
                MessageBox.Show("Ingrese por favor sus datos correspondientes.", "Campos vacíos", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            try
            {
                using (SqlConnection conexion = new SqlConnection(cadenaConexion))
                {
                    // Verificar si el usuario existe
                    string sqlCount = "SELECT COUNT(*) FROM tb_clientes WHERE nombre = @nombre";
                    using (SqlCommand comando = new SqlCommand(sqlCount, conexion))
                    {
                        comando.Parameters.AddWithValue("@nombre", usuario);
                        conexion.Open();
                        int existe = Convert.ToInt32(comando.ExecuteScalar());

                        if (existe > 0)
                        {
                            // Obtener el id_cliente y nombre completo
                            string sqlDatos = "SELECT id_cliente, nombre FROM tb_clientes WHERE nombre = @nombre";
                            using (SqlCommand cmdDatos = new SqlCommand(sqlDatos, conexion))
                            {
                                cmdDatos.Parameters.AddWithValue("@nombre", usuario);
                                using (SqlDataReader dr = cmdDatos.ExecuteReader())
                                {
                                    if (dr.Read())
                                    {
                                        Almacenamiento_temporal.IdCliente = dr.GetInt32(0);
                                        Almacenamiento_temporal.NombreCliente = dr.GetString(1);
                                    }
                                }
                            }

                            MessageBox.Show("BIENVENIDO A LA ESQUINA DEL SABOR", "Acceso concedido", MessageBoxButtons.OK, MessageBoxIcon.Information);
                            this.Hide();
                            Menú newForm = new Menú();
                            newForm.ShowDialog();
                            this.Close();
                        }
                        else
                        {
                            MessageBox.Show("Introduzca su nombre correcto.", "Acceso denegado", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error al conectarse: " + ex.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
        //--------------------------------------------------------------------------------------


        //--------------EVENTOS CREADOS POR ERROR EN EL DISEÑADOR 💀----------------------

        private void radioButton1_CheckedChanged(object sender, EventArgs e)
        {
            //ignorar
        }

        private void checkBox1_CheckedChanged(object sender, EventArgs e)
        {
            
            
        }
        //------------------------------------------------------------------------------    



        //-----------------------------BOTON DE REGISTRARSE 🚹---------------------------------
        private void Registrarse_LinkClicked(object sender, LinkLabelLinkClickedEventArgs e)
        {
            this.Hide();
            Registro newForm = new Registro();
            newForm.ShowDialog();
        }
        //--------------------------------------------------------------------------------------


        //-----------------------------BOTON DE SALIR ❌---------------------------------
        private void button7_Click(object sender, EventArgs e)
        {
         
            DialogResult resultado = MessageBox.Show(
                "¿Estás seguro de que deseas salir?",
                "Confirmar salida",
                MessageBoxButtons.YesNo,
                MessageBoxIcon.Question
            );

            
            if (resultado == DialogResult.Yes)
            {
               
                Application.Exit();
              
            }
            
        }
        //--------------------------------------------------------------------------------------
    }
}

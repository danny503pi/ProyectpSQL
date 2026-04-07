using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using static System.Windows.Forms.VisualStyles.VisualStyleElement;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.Button;

namespace Restaurante
{
    public partial class Registro : Form
    {
        // Cadena de conexión a SQL Server (LocalDB)
        private readonly string cadenaConexion = @"Server=(localdb)\MSSQLLocalDB;Database=RestauranteDB;Integrated Security=True;";
        public Registro()
        {
            InitializeComponent();
           
        }

        private void Ingresar_l_LinkClicked(object sender, LinkLabelLinkClickedEventArgs e)
        {
            this.Hide();
            Login newForm = new Login();
            newForm.ShowDialog();
        }

        private void Registrar_Click(object sender, EventArgs e)
        {
            string usuario = txtUsuario.Text.Trim();
            string correo = txtCorreo.Text.Trim();

            // Validaciones básicas
            if (string.IsNullOrWhiteSpace(usuario))
            {
                MessageBox.Show("El nombre de usuario es obligatorio.", "Campo vacío", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }
            if (string.IsNullOrWhiteSpace(correo))
            {
                MessageBox.Show("El correo electrónico es obligatorio.", "Campo vacío", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            try
            {
                using (SqlConnection conexion = new SqlConnection(cadenaConexion))
                {
                    conexion.Open();

                    // Verificar si el usuario ya existe (por nombre)
                    string consultaVerificar = "SELECT COUNT(*) FROM tb_clientes WHERE nombre = @nombre";
                    using (SqlCommand cmdVerificar = new SqlCommand(consultaVerificar, conexion))
                    {
                        cmdVerificar.Parameters.AddWithValue("@nombre", usuario);
                        int existe = (int)cmdVerificar.ExecuteScalar();

                        if (existe > 0)
                        {
                            MessageBox.Show("El nombre de usuario ya existe. Por favor, elige otro.", "Usuario existente", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                            return;
                        }
                    }

                    // Insertar nuevo cliente
                    string consultaInsert = "INSERT INTO tb_clientes (nombre, correo) VALUES (@nombre, @correo)";
                    using (SqlCommand cmdInsert = new SqlCommand(consultaInsert, conexion))
                    {
                        cmdInsert.Parameters.AddWithValue("@nombre", usuario);
                        cmdInsert.Parameters.AddWithValue("@correo", correo);

                        int filas = cmdInsert.ExecuteNonQuery();
                        if (filas > 0)
                        {
                            MessageBox.Show("Registro exitoso. Ahora puedes iniciar sesión.", "Éxito", MessageBoxButtons.OK, MessageBoxIcon.Information);
                            txtUsuario.Clear();
                            txtCorreo.Clear();

                            this.Hide();
                            Login newForm = new Login();
                            newForm.ShowDialog();
                            this.Close();
                        }
                        else
                        {
                            MessageBox.Show("No se pudo completar el registro.", "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                MessageBox.Show("Error de base de datos: " + ex.Message, "Error SQL", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error inesperado: " + ex.Message, "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }






        //----------------EVENTOS CREADOS POR ERROR EN EL DISEÑADOR 💀----------------
        private void button1_Click(object sender, EventArgs e)
        {
            
        }

        private void Ver_contra_CheckedChanged(object sender, EventArgs e)
        {
            
        }
        //-----------------------------------------------------------------------------



        //-------------------BOTON DE SALIDA DEL PROGRAMA ❌----------------------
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
        //-------------------------------------------------------------------------
    }
}

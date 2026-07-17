using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace Clientes_SaintExp
{
    public partial class Form1 : Form
    {
        // Variables para arrastrar la ventana
        private bool dragging = false;
        private Point dragCursorPoint;
        private Point dragFormPoint;

        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            // Hacer el PictureBox redondo
            MakePictureBoxCircular(picAvatar);
        }

        // Evento Paint del panel principal - dibuja el fondo dividido
        private void panelPrincipal_Paint(object sender, PaintEventArgs e)
        {
            Graphics g = e.Graphics;
            Rectangle rect = panelPrincipal.ClientRectangle;

            // Lado izquierdo - Diseño Art Deco (gradiente dorado/crema)
            LinearGradientBrush leftBrush = new LinearGradientBrush(
                new Rectangle(0, 0, rect.Width / 2, rect.Height),
                Color.FromArgb(245, 240, 220),
                Color.FromArgb(210, 180, 140),
                LinearGradientMode.Vertical);
            g.FillRectangle(leftBrush, 0, 0, rect.Width / 2, rect.Height);

            // Lado derecho - Foto de evento (gradiente azul oscuro)
            LinearGradientBrush rightBrush = new LinearGradientBrush(
                new Rectangle(rect.Width / 2, 0, rect.Width / 2, rect.Height),
                Color.FromArgb(0, 102, 153),
                Color.FromArgb(0, 51, 102),
                LinearGradientMode.Vertical);
            g.FillRectangle(rightBrush, rect.Width / 2, 0, rect.Width / 2, rect.Height);

            // Decoración Art Deco simple en el lado izquierdo
            Pen decoPen = new Pen(Color.FromArgb(180, 150, 100), 2);
            g.DrawLine(decoPen, 20, 50, 20, rect.Height - 50);
            g.DrawLine(decoPen, 20, 50, 100, 50);
            g.DrawLine(decoPen, 20, rect.Height - 50, 100, rect.Height - 50);

            // Texto decorativo
            Font titleFont = new Font("Times New Roman", 24, FontStyle.Bold);
            SolidBrush textBrush = new SolidBrush(Color.FromArgb(100, 80, 60));
            g.DrawString("Saint Experiences", titleFont, textBrush, 30, 80);
        }

        // Evento Paint del panel de registro - dibuja tarjeta con esquinas redondeadas
        private void panelRegistro_Paint(object sender, PaintEventArgs e)
        {
            Graphics g = e.Graphics;
            Rectangle rect = panelRegistro.ClientRectangle;
            g.SmoothingMode = SmoothingMode.AntiAlias;

            // Crear camino con esquinas redondeadas
            GraphicsPath path = new GraphicsPath();
            int radius = 20;
            path.AddArc(rect.X, rect.Y, radius * 2, radius * 2, 180, 90);
            path.AddArc(rect.Right - radius * 2, rect.Y, radius * 2, radius * 2, 270, 90);
            path.AddArc(rect.Right - radius * 2, rect.Bottom - radius * 2, radius * 2, radius * 2, 0, 90);
            path.AddArc(rect.X, rect.Bottom - radius * 2, radius * 2, radius * 2, 90, 90);
            path.CloseAllFigures();

            // Relleno con transparencia (Alpha 220)
            SolidBrush fillBrush = new SolidBrush(Color.FromArgb(220, 255, 255, 255));
            g.FillPath(fillBrush, path);

            // Borde sutil
            Pen borderPen = new Pen(Color.FromArgb(200, 200, 200), 1);
            g.DrawPath(borderPen, path);

            // Dibujar líneas debajo de los TextBox
            Pen linePen = new Pen(Color.FromArgb(0, 102, 153), 2);
            g.DrawLine(linePen, 30, 165, 310, 165); // Debajo de Nombre
            g.DrawLine(linePen, 30, 225, 310, 225); // Debajo de Correo
            g.DrawLine(linePen, 30, 285, 310, 285); // Debajo de Usuario
            g.DrawLine(linePen, 30, 345, 310, 345); // Debajo de Contraseña
        }

        // Hacer PictureBox redondo
        private void MakePictureBoxCircular(PictureBox pb)
        {
            GraphicsPath path = new GraphicsPath();
            path.AddEllipse(0, 0, pb.Width, pb.Height);
            pb.Region = new Region(path);
        }

        // Eventos para arrastrar la ventana
        private void Form1_MouseDown(object sender, MouseEventArgs e)
        {
            dragging = true;
            dragCursorPoint = Cursor.Position;
            dragFormPoint = this.Location;
        }

        private void Form1_MouseMove(object sender, MouseEventArgs e)
        {
            if (dragging)
            {
                Point dif = Point.Subtract(Cursor.Position, new Size(dragCursorPoint));
                this.Location = Point.Add(dragFormPoint, new Size(dif));
            }
        }

        private void Form1_MouseUp(object sender, MouseEventArgs e)
        {
            dragging = false;
        }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyMovies
{
    public partial class Login : System.Web.UI.Page
    {

        protected void Button1_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            for (int i = 0; i < GridView1.Rows.Count; i++)
            {
                // Correct indices: Username = Cell[1], Password = Cell[2]
                string gridUsername = GridView1.Rows[i].Cells[1].Text.Trim();
                string gridPassword = GridView1.Rows[i].Cells[2].Text.Trim();

                if (username == gridUsername && password == gridPassword)
                {
                    Response.Redirect("Index.aspx");
                    return;
                }
            }

            lblMessage.Text = "Invalid username or password.";
        }
    }
}

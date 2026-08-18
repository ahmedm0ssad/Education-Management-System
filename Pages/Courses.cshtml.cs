using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using System.Data.SqlClient;

namespace Project.Pages
{
    public class CoursesModel : PageModel
    {
        [BindProperty]
        public Models.Course temp_Course { get; set; }
        public void OnGet()
        {

        }
        public void OnPost()
        {
            string ConString = @"Data Source=MOSAD;Initial Catalog=project;Integrated Security=True";
            SqlConnection con = new SqlConnection(ConString);
            string querystring = "insert into Course(Course_name,Course_ID,Instrucror) Values(@Course_name,@Course_ID,@Instructor)";
            try
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(querystring, con);
                cmd.Parameters.AddWithValue("@Course_name", temp_Course.Course_Name);
                cmd.Parameters.AddWithValue("@Course_ID", temp_Course.Course_Id);
                cmd.Parameters.AddWithValue("@Instructor", temp_Course.Instructor);

                cmd.ExecuteNonQuery();
                Console.WriteLine("Course Added Successfully");
            }
            catch (SqlException ex)
            {
                Console.WriteLine(ex.ToString());
            }
            finally
            {
                con.Close();

            }

        }
    }
}


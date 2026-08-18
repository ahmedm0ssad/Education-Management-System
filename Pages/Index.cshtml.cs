using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using System.Data.SqlClient;

namespace Project.Pages
{
	public class IndexModel : PageModel
	{
		private readonly ILogger<IndexModel> _logger;

		public IndexModel(ILogger<IndexModel> logger)
		{
			_logger = logger;
		}
		[BindProperty]
		public Models.Student temp_student { get; set; }
		public void OnGet()
		{
			temp_student = new Models.Student();
		}

		public void OnPost()
		{
			string ConString = @"Data Source=MOSAD;Initial Catalog=project;Integrated Security=True";
			SqlConnection con = new SqlConnection(ConString);
			string querystring = "insert into Student(first_name,last_name,Student_Id,Email,student_pass) Values(@first_name,@last_name,@Student_Id,@Email,@student_pass)";
			try
			{
				SqlCommand cmd = new SqlCommand(querystring, con);

					cmd.Parameters.AddWithValue("@last_name", temp_student.Last_Name);
				
				cmd.Parameters.AddWithValue("@first_name", temp_student.First_Name);
				cmd.Parameters.AddWithValue("@Student_Id", temp_student.Student_Id);
				cmd.Parameters.AddWithValue("@Email", temp_student.Email);
				cmd.Parameters.AddWithValue("@student_pass", temp_student.Password);
				con.Open();
				cmd.ExecuteNonQuery();
				Console.WriteLine("User Added Successfully");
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

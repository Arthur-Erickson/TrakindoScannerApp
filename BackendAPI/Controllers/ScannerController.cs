using Microsoft.AspNetCore.Mvc;
using MySqlConnector;
using Dapper;
using BackendAPI.Models;
using Microsoft.Extensions.Configuration;

namespace BackendAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ScannerController : ControllerBase
    {
        private readonly string _connectionString;

        public ScannerController(IConfiguration configuration)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection");
        }

        [HttpGet("{barcode}")]
        public async Task<IActionResult> GetLicense(string barcode)
        {
            using (var connection = new MySqlConnection(_connectionString))
            {
                var parameters = new { SearchTerm = barcode };

                // Query langsung menembak ke tabel yang sudah ada datanya
                string sqlQuery = "SELECT * FROM EmployeeLicenses WHERE IdNo = @SearchTerm OR KimperNo = @SearchTerm";

                var licenses = await connection.QueryAsync<EmployeeLicense>(
                    sqlQuery,
                    parameters
                );

                if (!licenses.Any())
                {
                    return NotFound(new { message = "Data lisensi tidak ditemukan untuk barcode ini." });
                }

                return Ok(licenses);
            }
        }
    }
}

using Microsoft.AspNetCore.Mvc;
using MySqlConnector;
using Dapper;
using System.Data;
using BackendAPI.Models;
using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Connections;

namespace BackendAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ScannerController : ControllerBase
    {
        private readonly string _connectionString;

        // Ambil connection string dari appsettings.json
        public ScannerController(IConfiguration configuration)
        {
            _connectionString = "Server=localhost;Database=TrakindoDB;Uid=root;Pwd=;";
        }
        // endpoint yg dipanggil Flutter
        [HttpGet("{nik}")]
        public async Task<IActionResult> GetKaryawan(string nik)
        {
            using (var connection = new MySqlConnection(_connectionString))
            {

                // p_NIK sama dengan nama parameter yg di store di procedurenya sql=
                var parameters = new { p_NIK = nik };

                // jalankan stored procedure pake dapper
                var karyawan = await connection.QueryFirstOrDefaultAsync<Karyawan>(
                    "sp_getKaryawanByNIK",
                    parameters,
                    commandType: CommandType.StoredProcedure
                );

                // jika nik tidak ditemukan di DB
                if (karyawan == null)
                {
                    return NotFound(new { message = $"Data Karyawan dengan NIK {nik} tidak ditemukan." });
                }

                // Jika sukses balikin data ke bentuk json
                return Ok(karyawan);
            }
        }
    }
}
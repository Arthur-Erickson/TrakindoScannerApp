var builder = WebApplication.CreateBuilder(args);

// 1. TAMBAHKAN INI: Memberi izin agar Flutter Web bisa masuk
builder.Services.AddCors(options =>
{
    options.AddPolicy("IzinkanSemua",
        policy => policy.AllowAnyOrigin()
                        .AllowAnyMethod()
                        .AllowAnyHeader());
});

builder.Services.AddControllers();

var app = builder.Build();

// 2. TAMBAHKAN INI JUGA: Mengaktifkan izinnya
app.UseCors("IzinkanSemua");

app.MapControllers();

app.Run();

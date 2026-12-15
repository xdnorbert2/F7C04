using Hangbolt.API.Services;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllers();
builder.Services.AddScoped<IHangeszkozService, HangeszkozService>();

builder.Services.AddCors(options =>
{
    options.AddPolicy("Frontend", policy =>
    {
        policy.AllowAnyOrigin()
              .WithMethods("GET")
              .AllowAnyHeader();
    });
});

var app = builder.Build();

app.UseCors("Frontend");
app.MapControllers();

app.Run("http://localhost:4000");

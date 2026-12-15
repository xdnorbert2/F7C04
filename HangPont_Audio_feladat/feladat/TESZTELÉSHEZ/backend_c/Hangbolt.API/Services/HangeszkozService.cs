using Hangbolt.API.Models;
using MySqlConnector;

namespace Hangbolt.API.Services;

public class HangeszkozService : IHangeszkozService
{
    private readonly string _connectionString;

    public HangeszkozService(IConfiguration configuration)
    {
        _connectionString = configuration.GetConnectionString("MariaDB")!;
    }

    public List<Hangeszkoz> GetAll()
    {
        var hangeszkozok = new List<Hangeszkoz>();

        using var connection = new MySqlConnection(_connectionString);
        connection.Open();

        const string sql = "SELECT id, nev, ar, kategoria, leiras, kep FROM hangeszkozok ORDER BY id";
        using var command = new MySqlCommand(sql, connection);
        using var reader = command.ExecuteReader();

        while (reader.Read())
        {
            hangeszkozok.Add(new Hangeszkoz
            {
                Id = reader.GetInt32(0),
                Nev = reader.GetString(1),
                Ar = reader.GetInt32(2),
                Kategoria = reader.GetString(3),
                Leiras = reader.GetString(4),
                Kep = reader.GetString(5)
            });
        }

        return hangeszkozok;
    }
}

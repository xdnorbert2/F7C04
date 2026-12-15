using Hangbolt.API.Services;
using Microsoft.AspNetCore.Mvc;

namespace Hangbolt.API.Controllers;

[ApiController]
[Route("api/hangeszkozok")]
public class HangeszkozController : ControllerBase
{
    private readonly IHangeszkozService _hangeszkozService;

    public HangeszkozController(IHangeszkozService hangeszkozService)
    {
        _hangeszkozService = hangeszkozService;
    }

    [HttpGet]
    public IActionResult Get()
    {
        return Ok(_hangeszkozService.GetAll());
    }
}

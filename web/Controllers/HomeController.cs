using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SEMTS.Models;
using System.Diagnostics;

namespace SEMTS.Controllers
{
    public class HomeController : Controller
    {
        private readonly SemtsDbContext _context;

        public HomeController(SemtsDbContext context)
        {
            _context = context;
        }

        public IActionResult Index()
        {
            ViewData["Title"] = "Home";
            return View();
        }

        [HttpGet]
        public IActionResult Admin()
        {
            // Inquiry Management
            ViewBag.Inquiries = _context.Inquiries.OrderByDescending(i => i.InquiryDate).ToList();

            // Capacity Report (Query 4 logic)
            var report = _context.Events
                .Include(e => e.Venue)
                .Select(e => new {
                    e.Title,
                    e.Venue.Capacity,
                    TicketsSold = _context.BookingLines.Where(bl => bl.EventID == e.EventID).Sum(bl => (int?)bl.Quantity) ?? 0
                }).ToList()
                .Select(x => new {
                    x.Title,
                    x.Capacity,
                    x.TicketsSold,
                    Status = x.TicketsSold >= x.Capacity ? "Full" : (x.TicketsSold >= x.Capacity * 0.8 ? "Near Capacity" : "Available")
                }).ToList();

            ViewBag.CapacityReport = report;
            return View();
        }

        [HttpGet]
        public IActionResult Inquiry()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Inquiry(Inquiry model)
        {
            if (ModelState.IsValid)
            {
                _context.Inquiries.Add(model);
                _context.SaveChanges();
                TempData["Message"] = "Thank you for your inquiry. We will get back to you soon.";
                return RedirectToAction("Index");
            }
            return View(model);
        }
    }
}

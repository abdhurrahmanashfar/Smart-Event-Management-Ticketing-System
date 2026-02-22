using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore; // Added for .Include()
using SEMTS.Models;

namespace SEMTS.Controllers
{
    public class EventsController : Controller
    {
        private readonly SemtsDbContext _context;

        public EventsController(SemtsDbContext context)
        {
            _context = context;
        }

        public IActionResult Index(int? categoryId, decimal? minPrice, decimal? maxPrice)
        {
            var events = _context.Events.Include(e => e.Category).Include(e => e.Venue).AsQueryable();

            if (categoryId.HasValue)
                events = events.Where(e => e.CategoryID == categoryId.Value);
            
            if (minPrice.HasValue)
                events = events.Where(e => e.BasePrice >= minPrice.Value);

            if (maxPrice.HasValue)
                events = events.Where(e => e.BasePrice <= maxPrice.Value);

            ViewBag.Categories = _context.Categories.ToList();
            return View(events.ToList());
        }

        public IActionResult Details(int id)
        {
            var ev = _context.Events
                .Include(e => e.Category)
                .Include(e => e.Venue)
                .FirstOrDefault(e => e.EventID == id);

            if (ev == null) return NotFound();

            // Fetch real reviews
            ViewBag.Reviews = _context.Reviews
                .Include(r => r.Member)
                .Where(r => r.EventID == id)
                .OrderByDescending(r => r.ReviewDate)
                .ToList();
            
            // Check if user is logged in for "Pro" details
            ViewBag.IsMember = HttpContext.Session.GetString("UserEmail") != null;
            return View(ev);
        }
    }
}

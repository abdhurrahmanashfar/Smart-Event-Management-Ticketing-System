using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SEMTS.Models;

namespace SEMTS.Controllers
{
    public class BookingsController : Controller
    {
        private readonly SemtsDbContext _context;

        public BookingsController(SemtsDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Create(int eventId)
        {
            if (HttpContext.Session.GetString("UserEmail") == null)
                return RedirectToAction("Login", "Account");

            ViewBag.EventID = eventId;
            return View();
        }

        [HttpPost]
        public IActionResult Create(BookingLine line)
        {
            var email = HttpContext.Session.GetString("UserEmail");
            if (string.IsNullOrEmpty(email))
                return RedirectToAction("Login", "Account");

            if (ModelState.IsValid)
            {
                var member = _context.Members.FirstOrDefault(m => m.Email == email);
                if (member == null)
                {
                    HttpContext.Session.Clear();
                    return RedirectToAction("Login", "Account");
                }

                // Capacity Validation (Query 4 logic)
                var ev = _context.Events.Include(e => e.Venue).FirstOrDefault(e => e.EventID == line.EventID);
                var ticketsSold = _context.BookingLines
                    .Where(bl => bl.EventID == line.EventID)
                    .Sum(bl => (int?)bl.Quantity) ?? 0;

                if (ticketsSold + line.Quantity > ev.Venue.Capacity)
                {
                    TempData["Error"] = $"Booking failed! Only {ev.Venue.Capacity - ticketsSold} tickets remaining for this venue.";
                    return RedirectToAction("Details", "Events", new { id = line.EventID });
                }

                var booking = new Booking
                {
                    MemberID = member.MemberID,
                    BookingDate = DateTime.Now,
                    TotalAmount = line.LineTotal
                };

                _context.Bookings.Add(booking);
                _context.SaveChanges();

                line.BookingID = booking.BookingID;
                _context.BookingLines.Add(line);
                _context.SaveChanges();

                TempData["Success"] = "Tickets booked successfully!";
                return RedirectToAction("Index", "Events");
            }
            return View(line);
        }
    }
}

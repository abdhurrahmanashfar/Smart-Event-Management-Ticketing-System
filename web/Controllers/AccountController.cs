using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SEMTS.Models;

namespace SEMTS.Controllers
{
    public class AccountController : Controller
    {
        private readonly SemtsDbContext _context;

        public AccountController(SemtsDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Login() => View();

        [HttpPost]
        public IActionResult Login(string email, string password)
        {
            // Note: In a real app, use password hashing
            var user = _context.Members.FirstOrDefault(m => m.Email == email && m.Password == password);

            if (user != null)
            {
                HttpContext.Session.SetString("UserEmail", user.Email);
                HttpContext.Session.SetString("UserName", $"{user.FirstName} {user.LastName}");
                return RedirectToAction("Index", "Home");
            }

            ViewBag.Error = "Invalid credentials";
            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Clear();
            return RedirectToAction("Index", "Home");
        }

        [HttpGet]
        public IActionResult Register() => View();

        [HttpGet]
        public IActionResult Profile()
        {
            var email = HttpContext.Session.GetString("UserEmail");
            if (string.IsNullOrEmpty(email)) return RedirectToAction("Login");

            var member = _context.Members
                .FirstOrDefault(m => m.Email == email);

            if (member == null) return NotFound();

            // Fetch booking history (Query 3)
            ViewBag.Bookings = _context.Bookings
                .Where(b => b.MemberID == member.MemberID)
                .OrderByDescending(b => b.BookingDate)
                .ToList();

            // Also join with BookingLines and Events for a better display
            ViewBag.BookingDetails = _context.BookingLines
                .Include(bl => bl.Event)
                .Where(bl => _context.Bookings.Where(b => b.MemberID == member.MemberID).Select(b => b.BookingID).Contains(bl.BookingID))
                .ToList();

            return View(member);
        }

        [HttpPost]
        public IActionResult Register(Member member)
        {
            if (ModelState.IsValid)
            {
                _context.Members.Add(member);
                _context.SaveChanges();
                return RedirectToAction("Login");
            }
            return View(member);
        }
    }
}

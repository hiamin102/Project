using System.Linq;
using System.Web.Mvc;

namespace WebTraSua.Controllers
{
    public class UserController : Controller
    {
        Entities d = new Entities();

        [HttpGet]
        public ActionResult Register()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Register(UsersDb user)
        {
            if (string.IsNullOrEmpty(user.Username) || string.IsNullOrEmpty(user.Password))
            {
                ViewBag.Error = "Vui lòng nhập đầy đủ Tên đăng nhập và Mật khẩu!";
                return View();
            }

            string tenDangNhap = user.Username.Trim();
            var daTonTai = d.UsersDbs.FirstOrDefault(u => u.Username == tenDangNhap);
            if (daTonTai != null)
            {
                ViewBag.Error = "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!";
                return View();
            }

            user.Username = tenDangNhap;
            user.Role = "Customer";
            d.UsersDbs.Add(user);
            d.SaveChanges();

            Session["UserId"] = user.UserId;
            Session["Username"] = user.Username;
            Session["FullName"] = user.FullName;
            Session["Role"] = user.Role;

            return RedirectToAction("Index", "Home");
        }

        [HttpGet]
        public ActionResult Login()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Login(string Username, string Password)
        {
            if (string.IsNullOrEmpty(Username) || string.IsNullOrEmpty(Password))
            {
                ViewBag.Error = "Vui lòng nhập đầy đủ Tên đăng nhập và Mật khẩu!";
                return View();
            }

            var user = d.UsersDbs.FirstOrDefault(u => u.Username == Username.Trim() && u.Password == Password.Trim());
            if (user == null)
            {
                ViewBag.Error = "Tên đăng nhập hoặc mật khẩu không đúng!";
                return View();
            }

            Session["UserId"] = user.UserId;
            Session["Username"] = user.Username;
            Session["FullName"] = user.FullName;
            Session["Role"] = user.Role;

            return RedirectToAction("Index", "Home");
        }

        public ActionResult Logout()
        {
            Session.Clear();
            return RedirectToAction("Index", "Home");
        }
    }
}
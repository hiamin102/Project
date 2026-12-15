using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using WebTraSua.Models;

namespace WebTraSua.Controllers
{
    public class CartController : Controller
    {
        Entities d = new Entities();

        private List<CartItem> GetCart()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null)
            {
                cart = new List<CartItem>();
                Session["Cart"] = cart;
            }
            return cart;
        }

        [HttpGet]
        public ActionResult Index()
        {
            List<CartItem> cart = GetCart();
            ViewBag.TongTien = cart.Sum(x => x.Total);
            return View(cart);
        }

        public ActionResult AddToCart(int id, string size = "Size M", string ice = "100% Đá", string sugar = "100% Đường")
        {
            List<CartItem> cart = GetCart();
            var item = cart.FirstOrDefault(x => x.ProductId == id);

            if (item != null)
            {

                item.Quantity++;
            }
            else
            {

                var sp = d.ProductsDbs.FirstOrDefault(x => x.ProductId == id);
                if (sp != null)
                {
                    int giaBan = Convert.ToInt32(sp.Price);
                    if (size == "Size L")
                    {
                        giaBan += 5000;
                    }

                    CartItem monMoi = new CartItem();
                    monMoi.ProductId = sp.ProductId;
                    monMoi.ProductName = sp.ProductName;
                    monMoi.Price = giaBan;
                    monMoi.Quantity = 1;
                    monMoi.Size = size;
                    monMoi.Ice = ice;
                    monMoi.Sugar = sugar;

                    cart.Add(monMoi);
                }
            }

            if (Request.UrlReferrer != null)
            {
                return Redirect(Request.UrlReferrer.ToString());
            }
            return RedirectToAction("Index", "Home");
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult UpdateCart(int productId, int quantity)
        {
            List<CartItem> cart = GetCart();
            var item = cart.FirstOrDefault(x => x.ProductId == productId);

            if (item != null)
            {
                if (quantity >= 1)
                    item.Quantity = quantity;
                else
                    cart.Remove(item);
            }

            return RedirectToAction("Index");
        }

        public ActionResult RemoveFromCart(int id)
        {
            List<CartItem> cart = GetCart();
            var item = cart.FirstOrDefault(x => x.ProductId == id);

            if (item != null)
            {
                cart.Remove(item);
            }

            return RedirectToAction("Index");
        }
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Checkout()
        {
            List<CartItem> cart = GetCart();
            if (cart.Count == 0)
            {
                return RedirectToAction("Index", "Home");
            }

            if (Session["UserId"] == null)
            {
                return RedirectToAction("Login", "User");
            }

            int userId = (int)Session["UserId"];
            var userDb = d.UsersDbs.FirstOrDefault(u => u.UserId == userId);
            if (userDb == null)
            {
                return RedirectToAction("Login", "User");
            }

            OrdersDb donHang = new OrdersDb();
            donHang.UserId = userDb.UserId;
            donHang.CustomerName = string.IsNullOrEmpty(userDb.FullName) ? userDb.Username : userDb.FullName;
            donHang.CustomerPhone = userDb.Phone;
            donHang.ShippingAddress = userDb.Address;
            donHang.OrderDate = DateTime.Now;
            donHang.TotalAmount = cart.Sum(x => x.Total);
            donHang.PaymentMethod = "Tiền mặt (COD)";
            donHang.OrderStatus = "Đã thanh toán";

            d.OrdersDbs.Add(donHang);
            d.SaveChanges();

            foreach (var item in cart)
            {
                OrderDetailsDb ct = new OrderDetailsDb();
                ct.OrderId = donHang.OrderId;
                ct.ProductId = item.ProductId;
                ct.Quantity = item.Quantity;
                ct.UnitPrice = item.Price;
                ct.Size = (item.Size != null && item.Size.Contains("L")) ? "L" : "M";

                d.OrderDetailsDbs.Add(ct);
            }
            d.SaveChanges();

            Session["Cart"] = null;
            return RedirectToAction("Invoice", new { id = donHang.OrderId });
        }

        public ActionResult Invoice(int? id)
        {
            var donHang = d.OrdersDbs.FirstOrDefault(o => o.OrderId == id);
            if (donHang == null)
            {
                return RedirectToAction("Index", "Home");
            }

            ViewBag.ChiTiet = d.OrderDetailsDbs.Where(ct => ct.OrderId == id).ToList();
            ViewBag.ProductNames = d.ProductsDbs.ToDictionary(p => p.ProductId, p => p.ProductName);

            return View(donHang);
        }
    }
}
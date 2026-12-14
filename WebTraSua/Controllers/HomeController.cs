using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using WebTraSua.Models;

namespace WebTraSua.Controllers
{
    public class HomeController : Controller
    {
        Entities d = new Entities();

        [HttpGet]
        public ActionResult Index(int? categoryId)
        {
            List<ProductsDb> listDB;

            if (categoryId != null)
            {
                listDB = d.ProductsDbs.Where(x => x.CategoryId == categoryId).ToList();
            }
            else
            {
                listDB = d.ProductsDbs.ToList();
            }

            List<Product> dsMon = new List<Product>();
            foreach (var item in listDB)
            {
                Product sp = new Product();
                sp.ProductId = item.ProductId;
                sp.ProductName = item.ProductName;
                sp.Price = Convert.ToInt32(item.Price);
                sp.Description = item.Description;
                sp.Image = item.Image;
                sp.CategoryId = Convert.ToInt32(item.CategoryId);

                dsMon.Add(sp);
            }

            ViewBag.CurrentCategory = categoryId;
            return View(dsMon);
        }

        [HttpGet]
        public ActionResult Details(int id)
        {
            var item = d.ProductsDbs.FirstOrDefault(x => x.ProductId == id);
            if (item == null)
            {
                return RedirectToAction("Index");
            }

            Product sp = new Product();
            sp.ProductId = item.ProductId;
            sp.ProductName = item.ProductName;
            sp.Price = Convert.ToInt32(item.Price);
            sp.Description = item.Description;
            sp.Image = item.Image;
            sp.CategoryId = Convert.ToInt32(item.CategoryId);

            return View(sp);
        }
    }
}
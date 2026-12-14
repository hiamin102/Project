using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace WebTraSua.Models
{
    public class Product
    {
        public int ProductId { get; set; }
        [Display(Name = "Tên món")]
        public string ProductName { get; set; }
        [Display(Name = "Giá bán")]
        public int Price { get; set; }
        [Display(Name = "Mô tả")]
        public string Description { set; get; }
        [Display(Name = "Hình ảnh")]
        public string Image { set; get; }
        public int CategoryId { set; get; }
    }
}
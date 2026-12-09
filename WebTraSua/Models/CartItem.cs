using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebTraSua.Models
{
    public class CartItem
    {
        public int ProductId { set; get; }
        public string ProductName { set; get; }
        public int Price { set; get; }
        public int Quantity { set; get; }
        public int Total
        {
            get { return Price * Quantity; }
        }
        public string Size { get; set; }
        public string Ice { get; set; }
        public string Sugar { get; set; }
    }
}
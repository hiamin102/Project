using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebTraSua.Models
{
    public class OrderDetail
    {
        public int OrderDetailId { set; get; }
        public int OrderId { set; get; }
        public int ProductId { set; get; }
        public int Quantity { set; get; }
        public int UnitPrice { set; get; }
        public string Size { set; get; }
    }
}
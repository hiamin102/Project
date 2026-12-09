using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebTraSua.Models
{
    public class Order
    {
        public int OrderId { set; get; }
        public int UserId { set; get; }
        public DateTime OrderDate { set; get; }
        public int TotalAmount { set; get; }
        public string OrderStatus { set; get; }
    }
}
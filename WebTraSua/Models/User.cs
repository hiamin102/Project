using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace WebTraSua.Models
{
    public class User
    {
        public int UserId { get; set; }
        [Display(Name = "Tài khoản")]
        public string Username { get; set; }
        [Display(Name = " Mật khẩu")]
        public string Password { get; set; }
        [Display(Name = "Họ tên")]
        public string Fullname { get; set; }
        [Display(Name = "Số điện thoại")]
        public string Phone { get; set; }
        [Display(Name = "Địa Chỉ")]
        public string Address { get; set; }
        public string Role { get; set; }
    }
}
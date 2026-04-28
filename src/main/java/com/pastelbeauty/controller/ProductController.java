package com.pastelbeauty.controller;

import com.pastelbeauty.model.Product;
import com.pastelbeauty.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    @GetMapping("/product/add")
    public String showAddProductForm(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/user/login";
        }
        return "product-form";
    }

    @PostMapping("/product/add")
    public String addProduct(@ModelAttribute Product product, 
                             HttpServletRequest request, 
                             HttpSession session) throws IOException {
        
        // Manual extraction to prevent 400 error
        MultipartFile[] imageFiles = null;
        if (request instanceof org.springframework.web.multipart.MultipartHttpServletRequest) {
            org.springframework.web.multipart.MultipartHttpServletRequest multipartRequest = (org.springframework.web.multipart.MultipartHttpServletRequest) request;
            List<MultipartFile> files = multipartRequest.getFiles("imageFiles");
            if (files != null && !files.isEmpty()) {
                imageFiles = files.toArray(new MultipartFile[0]);
            }
        }
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/user/login";
        }
        productService.saveProduct(product, imageFiles, request);
        session.setAttribute("lastProduct", product);
        return "redirect:/product/summary";
    }

    @GetMapping({"/", "/home"})
    public String showHomePage(Model model) {
        List<Product> products = productService.getAllProducts();
        model.addAttribute("products", products);
        return "index";
    }

    @GetMapping("/product/summary")
    public String showProductSummary(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/user/login";
        }
        Product product = (Product) session.getAttribute("lastProduct");
        model.addAttribute("product", product);
        return "product-summary";
    }

    @GetMapping("/checkout")
    public String checkoutSummary(@RequestParam("id") int id, Model model) {
        Product product = productService.getProductById(id);
        model.addAttribute("product", product);
        return "checkout-summary";
    }

    @GetMapping("/product/reset")
    public String resetProducts() {
        productService.deleteAllProducts();
        return "redirect:/home";
    }
}

package com.pastelbeauty.service;

import com.pastelbeauty.model.Product;
import org.springframework.web.multipart.MultipartFile;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.List;

public interface ProductService {
    void saveProduct(Product product, MultipartFile[] imageFiles, HttpServletRequest request) throws IOException;
    List<Product> getAllProducts();
    Product getProductById(int id);
    void deleteAllProducts();
}

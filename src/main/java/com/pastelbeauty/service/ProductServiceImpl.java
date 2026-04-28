package com.pastelbeauty.service;

import com.pastelbeauty.dao.ProductDAO;
import com.pastelbeauty.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import jakarta.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@Service
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductDAO productDAO;

    @Override
    public void saveProduct(Product product, MultipartFile[] imageFiles, HttpServletRequest request) throws IOException {
        StringBuilder imagePaths = new StringBuilder();
        if (imageFiles != null && imageFiles.length > 0) {
            String uploadsDir = request.getServletContext().getRealPath("/uploads");
            File dir = new File(uploadsDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            for (MultipartFile file : imageFiles) {
                if (!file.isEmpty()) {
                    String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
                    File dest = new File(dir, fileName);
                    file.transferTo(dest);
                    if (imagePaths.length() > 0) {
                        imagePaths.append(",");
                    }
                    imagePaths.append("/uploads/").append(fileName);
                }
            }
            product.setImagePath(imagePaths.toString());
        }
        productDAO.saveProduct(product);
    }

    @Override
    public List<Product> getAllProducts() {
        return productDAO.getAllProducts();
    }

    @Override
    public Product getProductById(int id) {
        return productDAO.getProductById(id);
    }
    
    @Override
    public void deleteAllProducts() {
        productDAO.deleteAllProducts();
    }
}

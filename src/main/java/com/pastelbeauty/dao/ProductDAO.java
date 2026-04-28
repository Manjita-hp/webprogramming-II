package com.pastelbeauty.dao;

import com.pastelbeauty.model.Product;
import java.util.List;

public interface ProductDAO {
    void saveProduct(Product product);
    List<Product> getAllProducts();
    Product getProductById(int id);
    void deleteAllProducts();
}

package com.pastelbeauty.dao;

import com.pastelbeauty.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public void saveProduct(Product product) {
        String sql = "INSERT INTO `product` (name, description, price, offer_price, image_path, category, how_to_use, highlights, shade_variants, size_options, ingredients, skin_type, free_from_tags, badge, avg_rating, review_count, stock_status, quick_info, is_non_toxic, is_vegan, is_cruelty_free) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, product.getName(), product.getDescription(), product.getPrice(),
                product.getOfferPrice(), product.getImagePath(), product.getCategory(), product.getHowToUse(),
                product.getHighlights(), product.getShadeVariants(), product.getSizeOptions(), product.getIngredients(),
                product.getSkinType(), product.getFreeFromTags(), product.getBadge(), product.getAvgRating(),
                product.getReviewCount(), product.getStockStatus(), product.getQuickInfo(), product.isNonToxic(),
                product.isVegan(), product.isCrueltyFree());
    }

    @Override
    public List<Product> getAllProducts() {
        String sql = "SELECT * FROM `product`";
        return jdbcTemplate.query(sql, new RowMapper<Product>() {
            @Override
            public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
                Product product = new Product();
                product.setId(rs.getInt("id"));
                product.setName(rs.getString("name"));
                product.setDescription(rs.getString("description"));
                product.setPrice(rs.getDouble("price"));
                product.setOfferPrice(rs.getDouble("offer_price"));
                product.setImagePath(rs.getString("image_path"));
                product.setCategory(rs.getString("category"));
                product.setHowToUse(rs.getString("how_to_use"));
                product.setHighlights(rs.getString("highlights"));
                product.setShadeVariants(rs.getString("shade_variants"));
                product.setSizeOptions(rs.getString("size_options"));
                product.setIngredients(rs.getString("ingredients"));
                product.setSkinType(rs.getString("skin_type"));
                product.setFreeFromTags(rs.getString("free_from_tags"));
                product.setBadge(rs.getString("badge"));
                product.setAvgRating(rs.getDouble("avg_rating"));
                product.setReviewCount(rs.getInt("review_count"));
                product.setStockStatus(rs.getString("stock_status"));
                product.setQuickInfo(rs.getString("quick_info"));
                product.setNonToxic(rs.getBoolean("is_non_toxic"));
                product.setVegan(rs.getBoolean("is_vegan"));
                product.setCrueltyFree(rs.getBoolean("is_cruelty_free"));
                product.setWishlistCount(rs.getInt("wishlist_count"));
                return product;
            }
        });
    }

    @Override
    public Product getProductById(int id) {
        String sql = "SELECT * FROM `product` WHERE id = ?";
        return jdbcTemplate.queryForObject(sql, new Object[] { id }, new RowMapper<Product>() {
            @Override
            public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
                Product product = new Product();
                product.setId(rs.getInt("id"));
                product.setName(rs.getString("name"));
                product.setDescription(rs.getString("description"));
                product.setPrice(rs.getDouble("price"));
                product.setOfferPrice(rs.getDouble("offer_price"));
                product.setImagePath(rs.getString("image_path"));
                product.setCategory(rs.getString("category"));
                product.setHowToUse(rs.getString("how_to_use"));
                product.setHighlights(rs.getString("highlights"));
                product.setShadeVariants(rs.getString("shade_variants"));
                product.setSizeOptions(rs.getString("size_options"));
                product.setIngredients(rs.getString("ingredients"));
                product.setSkinType(rs.getString("skin_type"));
                product.setFreeFromTags(rs.getString("free_from_tags"));
                product.setBadge(rs.getString("badge"));
                product.setAvgRating(rs.getDouble("avg_rating"));
                product.setReviewCount(rs.getInt("review_count"));
                product.setStockStatus(rs.getString("stock_status"));
                product.setQuickInfo(rs.getString("quick_info"));
                product.setNonToxic(rs.getBoolean("is_non_toxic"));
                product.setVegan(rs.getBoolean("is_vegan"));
                product.setCrueltyFree(rs.getBoolean("is_cruelty_free"));
                product.setWishlistCount(rs.getInt("wishlist_count"));
                return product;
            }
        });
    }

    @Override
    public void deleteAllProducts() {
        String sql = "DELETE FROM `product`";
        jdbcTemplate.update(sql);
    }
}

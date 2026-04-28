package com.pastelbeauty.model;

import org.springframework.web.multipart.MultipartFile;

public class Product {
    private int id;
    private String name;
    private String description;
    private double price;
    private Double offerPrice;
    private String imagePath;
    // private MultipartFile[] imageFiles; // Removed to prevent automatic 400 Bad Request
    private String category;
    private String howToUse;
    private String highlights;
    private String shadeVariants;
    private String sizeOptions;
    private String ingredients;
    private String skinType;
    private String freeFromTags;
    private String badge;
    private double avgRating;
    private int reviewCount;
    private String stockStatus;
    private String quickInfo;
    private boolean isNonToxic;
    private boolean isVegan;
    private boolean isCrueltyFree;
    private int wishlistCount;

    public Product() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public Double getOfferPrice() {
        return offerPrice;
    }

    public void setOfferPrice(Double offerPrice) {
        this.offerPrice = offerPrice;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    /*
    public MultipartFile[] getImageFiles() {
        return imageFiles;
    }
    */

    /*
    public void setImageFiles(MultipartFile[] imageFiles) {
        this.imageFiles = imageFiles;
    }
    */

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getHowToUse() {
        return howToUse;
    }

    public void setHowToUse(String howToUse) {
        this.howToUse = howToUse;
    }

    public String getHighlights() {
        return highlights;
    }

    public void setHighlights(String highlights) {
        this.highlights = highlights;
    }

    public String getShadeVariants() {
        return shadeVariants;
    }

    public void setShadeVariants(String shadeVariants) {
        this.shadeVariants = shadeVariants;
    }

    public String getSizeOptions() {
        return sizeOptions;
    }

    public void setSizeOptions(String sizeOptions) {
        this.sizeOptions = sizeOptions;
    }

    public String getIngredients() {
        return ingredients;
    }

    public void setIngredients(String ingredients) {
        this.ingredients = ingredients;
    }

    public String getSkinType() {
        return skinType;
    }

    public void setSkinType(String skinType) {
        this.skinType = skinType;
    }

    public String getFreeFromTags() {
        return freeFromTags;
    }

    public void setFreeFromTags(String freeFromTags) {
        this.freeFromTags = freeFromTags;
    }

    public String getBadge() {
        return badge;
    }

    public void setBadge(String badge) {
        this.badge = badge;
    }

    public double getAvgRating() {
        return avgRating;
    }

    public void setAvgRating(double avgRating) {
        this.avgRating = avgRating;
    }

    public int getReviewCount() {
        return reviewCount;
    }

    public void setReviewCount(int reviewCount) {
        this.reviewCount = reviewCount;
    }

    public String getStockStatus() {
        return stockStatus;
    }

    public void setStockStatus(String stockStatus) {
        this.stockStatus = stockStatus;
    }

    public String getQuickInfo() {
        return quickInfo;
    }

    public void setQuickInfo(String quickInfo) {
        this.quickInfo = quickInfo;
    }

    public boolean isNonToxic() {
        return isNonToxic;
    }

    public void setNonToxic(boolean isNonToxic) {
        this.isNonToxic = isNonToxic;
    }

    public boolean isVegan() {
        return isVegan;
    }

    public void setVegan(boolean isVegan) {
        this.isVegan = isVegan;
    }

    public int getWishlistCount() {
        return wishlistCount;
    }

    public void setWishlistCount(int wishlistCount) {
        this.wishlistCount = wishlistCount;
    }

    public boolean isCrueltyFree() {
        return isCrueltyFree;
    }

    public void setCrueltyFree(boolean crueltyFree) {
        isCrueltyFree = crueltyFree;
    }
}

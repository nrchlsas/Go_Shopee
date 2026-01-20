package controllers

import (
	"net/http"

	"goBackendShopee/config"
	"goBackendShopee/models"

	"github.com/gin-gonic/gin"
)

// GetProducts godoc
// @Summary      Get all products
// @Description  Ambil semua produk Shopee
// @Tags         Products
// @Accept       json
// @Produce      json
// @Success      200 {array} models.Product
// @Failure      500 {object} map[string]string
// @Router       /products [get]
func GetProducts(c *gin.Context) {
	var products []models.Product

	if err := config.DB.Preload("Shop").Find(&products).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": "Gagal mengambil data produk",
		})
		return
	}

	c.JSON(http.StatusOK, products)
}

// CreateProduct godoc
// @Summary      Create a product
// @Description  Buat produk baru di Shopee
// @Tags         Products
// @Accept       json
// @Produce      json
// @Param        req  body      models.Product  true  "Product request"
// @Success      201 {object} models.Product
// @Failure      400 {object} map[string]string
// @Router       /products [post]
func CreateProduct(c *gin.Context) {
	var product models.Product

	if err := c.ShouldBindJSON(&product); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	if err := config.DB.Create(&product).Error; err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Gagal membuat produk"})
		return
	}

	if product.ShopID != 0 {
		config.DB.Preload("Shop").First(&product, "id = ?", product.ID)
	}

	c.JSON(http.StatusCreated, product)
}

// SearchProductsByTitle godoc
// @Summary      Search products by title
// @Description  Cari produk berdasarkan judul
// @Tags         Products
// @Accept       json
// @Produce      json
// @Param        title  query     string  true  "Judul produk"
// @Success      200 {array} models.Product
// @Failure      400 {object} map[string]string
// @Failure      500 {object} map[string]string
// @Router       /products/search [post]
func SearchProductsByTitle(c *gin.Context) {
	title := c.Query("title")
	if title == "" {
		title = c.PostForm("title")
	}
	if title == "" {
		c.JSON(http.StatusBadRequest, gin.H{"error": "title wajib diisi"})
		return
	}

	var products []models.Product
	if err := config.DB.Preload("Shop").
		Where("title LIKE ?", "%"+title+"%").
		Find(&products).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Gagal mencari produk"})
		return
	}

	c.JSON(http.StatusOK, products)
}

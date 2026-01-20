package controllers

import (
	"net/http"

	"goBackendShopee/config"
	"goBackendShopee/models"

	"github.com/gin-gonic/gin"
)

// GetFeatures godoc
// @Summary      Get all features
// @Description  Ambil semua fitur Shopee
// @Tags         Features
// @Accept       json
// @Produce      json
// @Success      200 {array} models.Feature
// @Failure      500 {object} map[string]string
// @Router       /features [get]
func GetFeatures(c *gin.Context) {
	var features []models.Feature

	if err := config.DB.Find(&features).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": "Gagal mengambil data fitur",
		})
		return
	}

	c.JSON(http.StatusOK, features)
}

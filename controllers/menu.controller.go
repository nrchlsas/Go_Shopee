package controllers

import (
	"net/http"

	"goBackendShopee/config"
	"goBackendShopee/models"

	"github.com/gin-gonic/gin"
)

// GetMenus godoc
// @Summary      Get all menus
// @Description  Ambil semua menu Shopee
// @Tags         Menus
// @Accept       json
// @Produce      json
// @Success      200 {array} models.Menu
// @Failure      500 {object} map[string]string
// @Router       /menus [get]
func GetMenus(c *gin.Context) {
	var menus []models.Menu

	if err := config.DB.Find(&menus).Error; err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": "Gagal mengambil data menu",
		})
		return
	}

	c.JSON(http.StatusOK, menus)
}

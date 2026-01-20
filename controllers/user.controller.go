package controllers

import (
	"net/http"

	"goBackendShopee/config"
	"goBackendShopee/models"

	"github.com/gin-gonic/gin"
)

// GetUsers godoc
// @Summary      Get all users
// @Description  Ambil semua pengguna Shopee
// @Tags         Users
// @Accept       json
// @Produce      json
// @Success      200 {array} models.User
// @Failure      500 {object} map[string]string
// @Router       /users [get]
func GetUsers(c *gin.Context) {
	var users []models.User
	config.DB.Find(&users)
	c.JSON(http.StatusOK, users)
}

func CreateUser(c *gin.Context) {
	var user models.User

	if err := c.ShouldBindJSON(&user); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	config.DB.Create(&user)
	c.JSON(http.StatusCreated, user)
}

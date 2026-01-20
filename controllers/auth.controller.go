package controllers

import (
	"net/http"

	"goBackendShopee/config"
	"goBackendShopee/models"
	"goBackendShopee/utils"

	"github.com/gin-gonic/gin"
	"golang.org/x/crypto/bcrypt"
)

type AuthRequest struct {
	Email    string `json:"email"`
	Password string `json:"password"`
}

// Register godoc
// @Summary      Register user
// @Description  Register user baru ke Shopee
// @Tags         Auth
// @Accept       json
// @Produce      json
// @Param        req  body      AuthRequest  true  "Register request"
// @Success      201  {object}  map[string]string
// @Failure      400  {object}  map[string]string
// @Router       /register [post]
func Register(c *gin.Context) {
	var req AuthRequest
	var user models.User

	if err := c.ShouldBindJSON(&req); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	// 🔐 HASH PASSWORD
	hashedPassword, err := bcrypt.GenerateFromPassword(
		[]byte(req.Password),
		bcrypt.DefaultCost,
	)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Gagal hash password"})
		return
	}

	user.Email = req.Email
	user.Password = string(hashedPassword)

	if err := config.DB.Create(&user).Error; err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Email sudah terdaftar"})
		return
	}

	c.JSON(http.StatusCreated, gin.H{"message": "Register berhasil"})
}

// Login godoc
// @Summary      Login user
// @Description  Login user ke Shopee
// @Tags         Auth
// @Accept       json
// @Produce      json
// @Param        req  body      AuthRequest  true  "Login request"
// @Success      200  {object}  map[string]string
// @Failure      400  {object}  map[string]string
// @Router       /login [post]
func Login(c *gin.Context) {
	var req AuthRequest
	var user models.User

	if err := c.ShouldBindJSON(&req); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	if err := config.DB.Where("email = ?", req.Email).First(&user).Error; err != nil {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "Email tidak ditemukan"})
		return
	}

	if err := bcrypt.CompareHashAndPassword([]byte(user.Password), []byte(req.Password)); err != nil {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "Password salah"})
		return
	}

	token, _ := utils.GenerateToken(user.ID)

	c.JSON(http.StatusOK, gin.H{
		"token": token,
	})
}

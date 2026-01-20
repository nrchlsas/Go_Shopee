package routes

import (
	"goBackendShopee/controllers"

	"github.com/gin-gonic/gin"
)

func SetupRoutes(r *gin.Engine) {
	api := r.Group("/api")
	{
		api.POST("/register", controllers.Register)
		api.POST("/login", controllers.Login)
		api.GET("/features", controllers.GetFeatures)
		api.GET("/menus", controllers.GetMenus)
		api.GET("/products", controllers.GetProducts)
		api.POST("/products", controllers.CreateProduct)
		api.POST("/products/search", controllers.SearchProductsByTitle)

		user := api.Group("/users")
		{
			user.GET("", controllers.GetUsers)
			user.POST("", controllers.CreateUser)
		}
	}
}

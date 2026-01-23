package models

type Product struct {
	ID          string  `gorm:"primaryKey" json:"id"`
	Title       string  `json:"title"`
	Price       string  `json:"price"`
	Rating      float64 `json:"rating"`
	RatingCount int     `json:"ratingCount"`
	Sold        int     `json:"sold"`
	Image       string  `json:"image"`

	IsMall      bool   `json:"isMall"`
	IsOri       bool   `json:"isOri"`
	IsFavorite  bool   `json:"isFavorite"`
	Coin        string `json:"coin"`
	Status      string `json:"status"`
	Diskon      string `json:"diskon"`
	Category    string `json:"category"`
	Description string `json:"description"`
	Shipping    string `json:"shipping"`
	Promo       string `json:"promo"`
	CreatedAt   string `json:"createdAt"`
	Kota        string `json:"kota"`
	Durasi      string `json:"durasi"`

	Shop   Shop `gorm:"foreignKey:ShopID" json:"shopDetail"`
	ShopID uint
}

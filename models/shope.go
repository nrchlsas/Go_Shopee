package models

type Shop struct {
	ID             uint    `json:"-"`
	Name           string  `json:"name"`
	Rating         float64 `json:"rating"`
	ProductCount   int     `json:"productCount"`
	ChatPercentage int     `json:"chatPercentage"`
	Location       string  `json:"location"`
}

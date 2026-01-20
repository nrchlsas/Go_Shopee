package models

type Feature struct {
	ID       string `gorm:"primaryKey" json:"id"`
	Title    string `json:"title"`
	Subtitle string `json:"subtitle,omitempty"`
	Amount   string `json:"amount,omitempty"`
	Icon     string `json:"icon"`
}

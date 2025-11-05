package model;

import java.math.BigDecimal;
import java.util.List;

public class Goods {
	private String id;
    private String name;
    private BigDecimal price;
    private String description;
    private String image;
    
    public Goods(String id, String name, BigDecimal price, String description, String imageUrl) {
        this.id = id;
        this.name = name;
        this.price = price;
        this.description = description;
        this.image = imageUrl;
        
    }
    
    public Goods() {
		// TODO Auto-generated constructor stub
	}
    
	public void setId(String id) {
		this.id = id;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public void setImage(String image) {
		this.image = image;
	}

	public String getId() { return id; }
    public String getName() { return name; }
    public BigDecimal getPrice() { return price; }
    public String getDescription() { return description; }
    public String getImage() { return image; }
}

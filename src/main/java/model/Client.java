package model;

import java.util.Date;

public class Client extends Member {
	public Client(String id, String name, String address, String username, String password, String dob,
			String phoneNumber) {
		super(id, name, address, username, password, dob, phoneNumber);
	}
	
	public Client() {
		super();
	}

	public boolean isActive() {
		return active;
	}

	public void setActive(boolean active) {
		this.active = active;
	}

	private boolean active;
    
}

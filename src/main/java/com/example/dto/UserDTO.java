package com.example.dto;

public class UserDTO {

    private Long   id;
    private String name;
    private String email;
    private String address;
    private String contact;
    private String password;

    public UserDTO() {}

    public UserDTO(String name, String email, String address, String contact, String password) {
        this.name = name;
        this.email     = email;
        this.address = address;
        this.contact = contact;
        this.password  = password;
    }

    public UserDTO(Long id, String name, String email, String address, String contact, String password) {
        this.id        = id;
        this.name = name;
        this.email     = email;
        this.address = address;
        this.contact = contact;
        this.password  = password;
    }

    public Long   getId()        { return id; }
    public void   setId(Long id) { this.id = id; }

    public String getName()              { return name; }
    public void   setName(String v)      { this.name = v; }

    public String getEmail()                  { return email; }
    public void   setEmail(String v)          { this.email = v; }

    public String getAddress()               { return address; }
    public void   setAddress(String v)       { this.address = v; }

    public String getContact()                  { return contact; }
    public void   setContact(String v)          { this.contact = v; }

    public String getPassword()               { return password; }
    public void   setPassword(String v)       { this.password = v; }

    @Override
    public String toString() {
        return "UserDTO{id=" + id + ", name='" + name + "', email='" + email + "', address='" + address + "', contact='" + contact + "'}";
    }
}
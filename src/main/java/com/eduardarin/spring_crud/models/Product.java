package com.eduardarin.spring_crud.models;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name="Products")
@Data
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String nameProduct;
    private double priceProduct;
    private String description;

}

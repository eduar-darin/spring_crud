package com.eduardarin.spring_crud.services;

import com.eduardarin.spring_crud.models.Product;

import java.util.List;
import java.util.Optional;

public interface ProductService {

    Optional<Product> findById(Long id);
    List<Product> findAllProducts();
    Product updateProduct(Product product);
    void deleteProduct(Long idProduct);

}

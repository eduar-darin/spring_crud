package com.eduardarin.spring_crud.repositories;

import com.eduardarin.spring_crud.models.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProductRepository extends JpaRepository<Product,Long> {
    Long id(Long id);
}

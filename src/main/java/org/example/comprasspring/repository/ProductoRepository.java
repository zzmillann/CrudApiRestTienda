package org.example.comprasspring.repository;

import org.example.comprasspring.entity.Producto;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductoRepository extends JpaRepository<Producto,Long> {


}

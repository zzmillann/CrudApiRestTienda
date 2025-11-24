package org.example.comprasspring.mapper;

import org.example.comprasspring.DTO.ProductoDTO;
import org.example.comprasspring.entity.Producto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import java.util.List;


@Mapper(componentModel = "spring")
public interface ProductoMapper {

    ProductoDTO toDto(Producto entity);

    Producto toEntity(ProductoDTO dto);

    List<ProductoDTO> toDtos(List<Producto> entity);
    List<Producto> toEntities(List<ProductoDTO> dtos);
}

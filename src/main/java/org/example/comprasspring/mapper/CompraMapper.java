package org.example.comprasspring.mapper;

import org.example.comprasspring.DTO.CompraDTO;
import org.example.comprasspring.DTO.ProductoDTO;
import org.example.comprasspring.entity.Compra;
import org.example.comprasspring.entity.Producto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import java.util.List;

@Mapper(componentModel = "spring")
public interface CompraMapper {

    CompraDTO toDto(Compra entity);

    Compra toEntity(CompraDTO dto);

    List<CompraDTO> toDtos(List<Compra> entity);
    List<Compra> toEntities(List<CompraDTO> dtos);
}

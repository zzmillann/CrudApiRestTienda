package org.example.comprasspring.service;

import lombok.RequiredArgsConstructor;
import org.example.comprasspring.DTO.CompraDTO;
import org.example.comprasspring.DTO.ProductoDTO;
import org.example.comprasspring.entity.Compra;
import org.example.comprasspring.entity.Producto;
import org.example.comprasspring.exception.IdNotFoundException;
import org.example.comprasspring.mapper.CompraMapper;
import org.example.comprasspring.repository.CompraRepository;
import org.example.comprasspring.repository.ProductoRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)

public class CompraService {


    private final CompraRepository compraRepository;
    private final CompraMapper compraMapper;
    private final ProductoRepository productoRepository;


    public List<CompraDTO>  findAll() {
        List<Compra>  compras = compraRepository.findAll();
      return compraMapper.toDtos(compras);

    }

    public CompraDTO findById(Long id) {

    Compra compraS = compraRepository.findById(id)
               .orElseThrow(() -> new IdNotFoundException("Compra con id " + id + " no encontrada"));

         return compraMapper.toDto(compraS);

       }
    }




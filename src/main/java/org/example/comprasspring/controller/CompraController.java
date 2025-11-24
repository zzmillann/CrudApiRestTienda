package org.example.comprasspring.controller;

import lombok.RequiredArgsConstructor;
import org.example.comprasspring.DTO.CompraDTO;
import org.example.comprasspring.service.CompraService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Optional;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/compras")
public class CompraController {


    private final CompraService compraService;


    @GetMapping
    public ResponseEntity<List<CompraDTO>> getAll() {
        List<CompraDTO> list = compraService.findAll();
        return ResponseEntity.ok(list);


    }

    @GetMapping("/{id}")
    public ResponseEntity<CompraDTO> getById(@PathVariable Long id) {

       CompraDTO compraDTO = compraService.findById(id);

        return ResponseEntity.ok(compraDTO);
    }


}

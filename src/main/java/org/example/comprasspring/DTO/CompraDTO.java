package org.example.comprasspring.DTO;


import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

@Data
public class CompraDTO {

    private Long id;
    private String cliente;
    private LocalDateTime fecha;
    private double total;
}

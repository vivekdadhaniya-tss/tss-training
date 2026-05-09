package com.tss.hibernate.dto;

import com.tss.hibernate.entity.Student;
import lombok.Builder;
import lombok.Data;
import lombok.RequiredArgsConstructor;

import java.util.List;

@Data
@Builder
public class StudentPageResponseDto {
    private List<StudentResponseDto> content;
    private int numberOfElements;
    private long totalElements;
    private int totalPages;
    private boolean first;
    private boolean last;
}

package com.caseflow.dto.task;

import com.caseflow.entity.enums.PriorityLevel;
import com.caseflow.entity.enums.TaskStatus;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TaskDto {
    private Long id;

    @NotNull
    private Long caseId;

    private String caseNumber;
    private String caseTitle;
    private Long assignedAdvocateId;
    private String assignedAdvocateName;

    @NotBlank
    private String title;

    private String description;

    private PriorityLevel priority;

    @NotNull
    private TaskStatus status;

    @NotNull
    private LocalDate dueDate;

    private boolean overdue;
    private LocalDateTime completedAt;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}

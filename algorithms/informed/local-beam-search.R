# =========================================================================
# Local Beam Search
# =========================================================================

local.beam.search <- function(problem, beams = 3, max_iterations = 50) {
  name_method <- paste0("Local Beam Search (", beams, " beams)")
  start_time <- Sys.time()
  
  # 1. Inicializa tantos estados actuales como valor de beams
  current_nodes <- list()
  for (i in 1:beams) {
    # Usamos un sample del estado inicial para asegurar diversidad en cada beam
    random_state <- sample(problem$state_initial)
    current_nodes[[i]] <- list(state = random_state, 
                               evaluation = get.evaluation(random_state, problem))
  }
  
  count <- 1
  end_reason <- "Iterations"
  
  while (count <= max_iterations) {
    all_successors <- list()
    
    # 2. Generar los sucesores de TODOS los estados actuales y meterlos en una única lista
    for (node in current_nodes) {
      successors <- local.expand.node(node, problem$actions_possible, problem)
      all_successors <- c(all_successors, successors)
    }
    
    if (length(all_successors) == 0) {
      end_reason <- "Dead_End"
      break
    }
    
    # 3. Ordenar la lista de todos los sucesores (de menor a mayor coste)
    evals <- sapply(all_successors, function(x) x$evaluation)
    sorted_indices <- order(evals)
    all_successors_sorted <- all_successors[sorted_indices]
    
    # 4. Seleccionar los primeros (los mejores) y reemplazar todos los estados actuales
    best_successors <- all_successors_sorted[1:min(beams, length(all_successors_sorted))]
    
    # Criterio de parada: Si el mejor de los sucesores NO es mejor que el mejor de los actuales
    best_current_eval <- min(sapply(current_nodes, function(x) x$evaluation))
    if (best_successors[[1]]$evaluation >= best_current_eval) {
      end_reason <- "Local_Best"
      break
    }
    
    # Reemplazar
    current_nodes <- best_successors
    
    count <- count + 1
  }
  
  end_time <- Sys.time()
  
  # Extraer la mejor solución absoluta de los beams finales
  best_idx <- which.min(sapply(current_nodes, function(x) x$evaluation))
  best_final_node <- current_nodes[[best_idx]]
  
  result <- list()
  result$name       <- name_method
  result$runtime    <- end_time - start_time
  result$node_final <- best_final_node
  result$end_reason <- end_reason
  
  return(result)
}
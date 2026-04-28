# =========================================================================
# Random Restart Hill Climbing
# =========================================================================

random.restart.hill.climbing <- function(file, restarts = 5, max_iterations = 50) {
  name_method <- paste0("Random Restart HC (", restarts, " restarts)")
  start_time <- Sys.time()
  
  best_global_node <- NULL
  
  for (i in 1:restarts) {
    # en cada iteración se inicializa el problema (estado aleatorio nuevo)
    problem <- initialize.problem(file)
    
    # se invoca al algoritmo Hill Climbing básico
    # (Silenciamos los prints de iteraciones internas pasándole un count_print alto)
    result_hc <- hill.climbing.search(problem, max_iterations = max_iterations, count_print = max_iterations + 1)
    
    node_result <- result_hc$node_final
    
    # nos quedamos con la "mejor" solución de todos los reinicios
    if (is.null(best_global_node) || node_result$evaluation < best_global_node$evaluation) {
      best_global_node <- node_result
    }
  }
  
  end_time <- Sys.time()
  
  result <- list()
  result$name       <- name_method
  result$runtime    <- end_time - start_time
  result$node_final <- best_global_node
  
  return(result)
}
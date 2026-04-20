# =========================================================================
# Stochastic Random Restart Hill Climbing
# =========================================================================

stochastic.random.restart <- function(file, restarts = 5, max_iterations = 50) {
  name_method <- paste0("Stochastic Random Restart (", restarts, " restarts)")
  start_time <- Sys.time()
  
  best_global_node <- NULL
  
  # Bucle de reinicios
  for (i in 1:restarts) {
    # Llamamos a nuestro Stochastic HC (que se encarga internamente de inicializar el problema)
    result_stoch <- stochastic.hill.climbing(file, max_iterations)
    
    node_result <- result_stoch$node_final
    
    # Actualizamos el mejor nodo global si encontramos uno de menor coste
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
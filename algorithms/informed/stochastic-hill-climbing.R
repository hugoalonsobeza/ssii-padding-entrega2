# =========================================================================
# Stochastic Hill Climbing
# =========================================================================

stochastic.hill.climbing <- function(file, max_iterations = 50) {
  # Inicializamos el problema desde el fichero
  problem <- initialize.problem(file)
  
  name_method      <- "Stochastic Hill Climbing"
  state_initial    <- problem$state_initial
  actions_possible <- problem$actions_possible
  
  start_time <- Sys.time()
  
  # Nodo inicial
  node_current <- list(state = state_initial,
                       evaluation = get.evaluation(state_initial, problem))
  
  count <- 1
  end_reason <- "Iterations"
  
  while (count <= max_iterations) {
    # generar todos los sucesores
    successor_nodes <- local.expand.node(node_current, actions_possible, problem)
    
    if (length(successor_nodes) == 0) {
      end_reason <- "Dead_End"
      break
    }
    
    # quedarnos solo con los que MEJORAN el nodo actual (menor coste)
    better_successors <- list()
    for (node in successor_nodes) {
      if (node$evaluation < node_current$evaluation) {
        better_successors[[length(better_successors) + 1]] <- node
      }
    }
    
    # comprobar si hay mejora
    if (length(better_successors) == 0) {
      end_reason <- "Local_Best" # optimo local alcanzado
      break
    }
    
    # elegir uno al azar entre los mejores
    random_index <- sample(1:length(better_successors), 1)
    node_current <- better_successors[[random_index]]
    
    count <- count + 1
  }
  
  end_time <- Sys.time()
  
  result <- list()
  result$name       <- name_method
  result$runtime    <- end_time - start_time
  result$node_final <- node_current
  result$end_reason <- end_reason
  
  return(result)
}
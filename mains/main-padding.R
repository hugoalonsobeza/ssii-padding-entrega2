# =========================================================================
# SCRIPT PRINCIPAL: main.R
# =========================================================================

# 1. Cargar dependencias
source("../problems/padding.R")
source("../algorithms/informed/hill-climbing-search.R")
source("../algorithms/informed/stochastic-hill-climbing.R")
source("../algorithms/informed/random-restart-hill-climbing.R")
source("../algorithms/informed/stochastic-random-restart.R")
source("../algorithms/informed/local-beam-search.R")

# --- FUNCION AUXILIAR ---
local.expand.node <- function(node_current, actions_possible, problem) {
  successors <- list()
  for (i in 1:nrow(actions_possible)) {
    action <- actions_possible$action[i]
    if (is.applicable(node_current$state, action, problem)) {
      new_state <- effect(node_current$state, action, problem)
      new_node <- list(state = new_state,
                       evaluation = get.evaluation(new_state, problem))
      successors[[length(successors) + 1]] <- new_node
    }
  }
  return(successors)
}
# -------------------------------------------------------------------------------

run_experiments <- function(filename) {
  print(paste("=== PROCESANDO INSTANCIA:", filename, "==="))
  
  # inicializamos problemas
  algorithms <- list(
    list(name="Basic HC", func=function(f) { p <- initialize.problem(f); hill.climbing.search(p, max_iterations=50, count_print=100) }),
    list(name="Stoch HC", func=function(f) { stochastic.hill.climbing(f, max_iterations=50) }),
    list(name="RR HC (5)", func=function(f) { random.restart.hill.climbing(f, restarts=5, max_iterations=50) }),
    list(name="RR HC (15)", func=function(f) { random.restart.hill.climbing(f, restarts=15, max_iterations=50) }),
    list(name="RR HC (30)", func=function(f) { random.restart.hill.climbing(f, restarts=30, max_iterations=50) })
    #list(name="RR Stoch HC (5)", func=function(f) { stochastic.random.restart(f, restarts=5, max_iterations=50) }),
    #list(name="RR Stoch HC (15)", func=function(f) { stochastic.random.restart(f, restarts=15, max_iterations=50) }),
    #list(name="RR Stoch HC (30)", func=function(f) { stochastic.random.restart(f, restarts=30, max_iterations=50) }),
    #list(name="Beam Search (3)", func=function(f) { p <- initialize.problem(f); local.beam.search(p, beams=3, max_iterations=50) }),
    #list(name="Beam Search (5)", func=function(f) { p <- initialize.problem(f); local.beam.search(p, beams=5, max_iterations=50) }),
    #list(name="Beam Search (10)", func=function(f) { p <- initialize.problem(f); local.beam.search(p, beams=10, max_iterations=50) })
  )
  
  # Ejecutar 10 veces cada algoritmo 
  n_runs <- 10
  
  for (algo in algorithms) {
    evals <- numeric(n_runs)
    times <- numeric(n_runs)
    
    for (i in 1:n_runs) {
      # capture.output silencia los prints internos para que la consola quede limpia
      capture.output(res <- algo$func(filename)) 
      
      evals[i] <- res$node_final$evaluation
      times[i] <- as.numeric(res$runtime, units="secs")
    }
    
    best_eval <- min(evals)
    mean_eval <- mean(evals)
    mean_time <- mean(times)
    
    # Imprime los resultados tabulados por consola 
    cat(sprintf("%-20s | Best: %8.2f | Mean: %8.2f | Time(s): %6.3f\n", 
                algo$name, best_eval, mean_eval, mean_time))
  }
  print("==================================================")
}

archivos <- c("../data/padding/basic.txt", 
              "../data/padding/difficult.txt", 
              "../data/padding/optim.txt", 
              "../data/padding/scenery.txt", 
              "../data/padding/super.txt", 
              "../data/padding/trade.txt")

# experimento para cada fichero
for (file in archivos) {
  if (file.exists(file)) {
    run_experiments(file)
  } else {
    print(paste("No se encontró el fichero:", file, "-> Comprueba la ruta."))
  }
}
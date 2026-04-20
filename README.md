# Batch Padding Optimization using Local Search

Este repositorio contiene la implementación de varios algoritmos de **Búsqueda Local** desarrollados en R para resolver un problema de optimización de *padding* en GPUs/TPUs. 

Este proyecto forma parte de la asignatura de Intelligent Systems de la Universidad de Deusto.

## Descripción del Problema
En el procesamiento de tensores (ej. inferencia de LLMs), las peticiones dentro de un mismo batch deben tener la misma longitud. Las secuencias más cortas se rellenan (*padding*) hasta igualar a la más larga, lo que genera cómputo inútil. 

El objetivo es agrupar peticiones secuenciales en batches minimizando una función de coste que balancea:
1. El total de *padding* generado (cómputo desperdiciado).
2. La latencia total (tiempo de espera de las peticiones).

## Algoritmos Implementados
Se han implementado y comparado empíricamente los siguientes algoritmos de Búsqueda Local:
- **Hill Climbing Search** (Steepest Ascent)
- **Stochastic Hill Climbing**
- **Random Restart Hill Climbing** (con 5, 15 y 30 reinicios)
- **Stochastic Random Restart** (con 5, 15 y 30 reinicios)
- **Local Beam Search** (con 3, 5 y 10 beams)

## Estructura del Repositorio
* `/problems`: Formulación del problema (estado inicial, función de coste, transiciones).
* `/algorithms`: Implementación de los algoritmos de búsqueda local.
* `/mains`: Script principal de ejecución y evaluación.
* `/data`: Instancias de prueba con diferentes niveles de complejidad topológica.

## Cómo ejecutarlo
Para ejecutar la batería de experimentos que prueba todos los algoritmos 10 veces sobre cada conjunto de datos:

1. Clona el repositorio.
2. Abre la carpeta principal en RStudio (estableciéndola como directorio de trabajo).
3. Ejecuta el archivo `mains/main.R` (Source).
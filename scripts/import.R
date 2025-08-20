library(tidyverse)
library(lubridate)
library(janitor)



archivos_path <- "./data"
vector_path <- list.files(path = archivos_path, full.names = TRUE) #Esto me devuelve un vector con las direcciones de cada archivo

#armar una lista de tablas usando la funcion lapply en donde se le pasa el vecor de direcciones y a ese vector se le aplica la funcion read.csv para que nos devuelva un dt de cada tabla
lista_tablas <- lapply(vector_path, read.csv) 

#se le extraen los nombres de los archivos sin las direcciones ni extensiones
nombres <- tools::file_path_sans_ext(basename(vector_path))

#se asigna a la lista de df los distintos nombres para que sea mas facil luego usar lenguaje sql
names(lista_tablas) <- nombres



### FUNÇÕES BÁSICAS DE CONSTRUÇÃO E MANIPULAÇÃO DO VETOR Z

# Constrói Z verdadeiro para simulações a partir do número de vértices por classe e do número de classes K
construir_Z = function(npc, K){
  Z = numeric(0)

  for(i in 1:K){
    Z = append(Z, rep(i, npc[i]))
  }

  return(Z)
}

# Encontra Z como rotulagem a partir de tau
transform_Z =  function(tau){
  n <- dim(tau)[1]
  row_max <- apply(tau,1,max)
  Z <- vector()
  for(i in 1:n){
    Z[i] <- which(tau[i,] == row_max[i], arr.ind = TRUE)
  }
  return(Z)
}

# Obtém a forma vetorial de Z, como no relatório 
vetorizar_Z  = function(Z_rot){
  Z = matrix(0, 90, 3)

  for(i in 1:length(Z_ver)){
      if(Z_ver[i] == 1){Z[i, ] = c(1,0,0)}
      else if(Z_ver[i] == 2){Z[i, ] = c(0,1,0)}
      else{Z[i, ] = c(0,0,1)}
  }

  return(Z)
}

#
#
#

### FUNÇÕES PARA SIMULAÇÃO
# Simulações de desbalanceamento
simular_casos_desb = function(npc, K, rep) {
  Z_ver = construir_Z(npc, K)
  

}

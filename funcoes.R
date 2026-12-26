### FUNÇÕES BÁSICAS DE CONSTRUÇÃO E MANIPULAÇÃO DO VETOR Z

# Constrói Z verdadeiro para simulações a partir do número de vértices por classe e do número de classes K
construir_Z = function(npc){
  K = length(npc) #num comunidades
  Z = numeric(0)
  
# preenchimento dos rótulos fixos
  for(i in 1:K){
    Z = append(Z, rep(i, npc[i]))
  }

  return(Z)
}

#

# Encontra Z como rotulagem a partir de tau
transform_Z =  function(tau){
  n = dim(tau)[1] 
  row_max = apply(tau,1,max)
  Z = vector()

  # maximização para encontrar os rótulos correspondentes
  for(i in 1:n){
    Z[i] = which(tau[i,] == row_max[i], arr.ind = TRUE)
  }
  return(Z)
}

#

# Obtém a forma vetorial de Z
vetorizar_Z = function(Z_rot, K) {
  n = length(Z_rot)
  Z = matrix(0, nrow = n, ncol = K)
  
  for (i in 1:n) {
    Z[i, Z_rot[i]] = 1
  }
  return(Z)
}

#
#
#

### FUNÇÕES PARA SIMULAÇÃO
## Caso frequentista (REQUER PACOTES blockmodels, randnet)
# Simulações de aumento da NMI conforme aumento da identificabilidade das comunidades sob diferentes casos de balanceamento
simular_freq_bal = function(npc, rep) {
  n = sum(npc)
  K = length(npc) # K é fixo.
  Z_ver = construir_Z(npc)
  
  nmi.medios = c()
  b = 0.5 #probabilidade de ligação entre comunidades diferentes (varia)
  
  set.seed(412)
  
  while(b < 1) {
    nmi.vec <- vector()
    for(i in 1:rep){
      Z = vetorizar_Z(Z_ver, K) # Z como matriz com "vetores indicadores"
      
      a <- 0.5 #probabilidade de ligação dentro das comunidades (fixa)
      P <- rbind(c(a,b,b),c(b,a,b),c(b,b,a)) #matriz de probabilidades de ligação
      M <- 1*(matrix(runif(n*n),n,n) < Z%*%P%*%t(Z))  #matriz de adjacência simulada
      M[lower.tri(M)] <- t(M)[lower.tri(M)]
      
      my_model <- blockmodels::BM_bernoulli("SBM_sym", M, verbosity = 0, plotting = "") #modelo
      my_model$estimate() #estimativas
      tau <- my_model$memberships[[K]]$Z #taus (probs estimadas de pertencimento dos vértices às comunidades)
  
      Z_hat <- transform_Z(tau) # "estimativas" das comunidades
      nmi.vec[i] <- NMI(Z_hat, Z_ver) #atualização do vetor de NMI's
      cat("b atual:", b, 'iteração:', i, '\n') # retorno visual
    }
    nmi.medios = append(nmi.medios, mean(nmi.vec)) #acrescentando a média das réplicas ao vetor de NMI's médias
    b = b + 0.01

  }
  
  return(nmi.medios)
}

#

# Simulações de diminuição na NMI conforme diminuição da densidade de conexões da rede
simular_freq_esp = function(npc, rep) {
  n = sum(npc)
  K = length(npc)
  Z_ver = construir_Z(npc)
  Z = vetorizar_Z(Z_ver, K)
  
  nmi.medios = c()
  a <- 4
  b <- 2
  S <- rbind(c(a, b, b), c(b, a, b), c(b, b, a))
  rho <- seq(0.125, 0.005, -0.005) # multiplicador que reduz densidade da matriz
  
  set.seed(412)
  
  for(j in 1:length(rho)) {
    nmi.vec <- vector()
    for(i in 1:rep) {
      # gerar a matriz
      P <- rho[j] * S # ponderação da matriz pelo multiplicador para controlar densidade
      M <- 1 * (matrix(runif(n*n), n, n) < Z %*% P %*% t(Z))
      M[lower.tri(M)] <- t(M)[lower.tri(M)]
      
      # estimation
      my_model <- blockmodels::BM_bernoulli("SBM_sym", M, verbosity = 0, plotting = "")
      my_model$estimate()
      tau <- my_model$memberships[[K]]$Z
      
      Z_hat <- transform_Z(tau)
      nmi.vec[i] <- NMI(Z_hat, Z_ver)
    }
    nmi.medios = append(nmi.medios, mean(nmi.vec))
    
    cat("rho atual:", rho[j], "passo:", j, "de", length(rho), "\n") 
  }
  
  return(nmi.medios)
}

#
#

## Caso bayesiano (REQUER PACOTE mixer, OBSOLETO - VIDE README - E VERSÃO ANTIGA DO PACOTE randnet)
# Simulações de aumento da NMI conforme aumento da identificabilidade das comunidades sob diferentes casos de balanceamento
simular_bayes_bal = function(npc, rep) {
  n = sum(npc)
  K = length(npc) # novamente, K fixo.
  Z_ver = construir_Z(npc)
  
  nmi.medios = c()
  a = 0.5
  b = 0.5
  
  set.seed(412)
  
  while (b < 1) {
    nmi.vec = numeric(rep)
    
    for (i in 1:rep) {
      P0 = matrix(b, nrow = K, ncol = K) 
      diag(P0) = a # Matriz de probabilidades de ligação inicial
   
      x = sample.g(P0, Z_ver, n) # amostragem da matriz de adjacência verdadeira
      
      aprox = mixer::mixer(x, qmin = K, qmax = K, method = "bayesian") # estimação dos parâmetros, incluindo os taus
      tau = aprox$output[[1]]$Taus # obtenção dos taus, cada coluna é um vértice.
      
      Z_hat = numeric(ncol(tau))
      for (j in 1:ncol(tau)) {      # obtenção dos rótulos estimados
        Z_hat[j] = which.max(tau[, j])
      } 
      
      nmi.vec[i] = randnet::NMI(Z_hat, Z_ver)
    }
    
    nmi.medios = append(nmi.medios, mean(nmi.vec)) # cálculo e inclusão do NMI médio
    cat("b atual:", round(b, 2), "| NMI médio:", round(mean(nmi.vec), 4), "\n") # retorno visual
    b = b + 0.01
  }
  
  return(nmi.medios)
}

#

# Simulações de diminuição na NMI conforme diminuição da densidade de conexões da rede
simular_bayes_esp = function(npc, rep) {
  n = sum(npc)
  K = length(npc)
  Z_ver = construir_Z(npc)
  
  nmi.medios = c()
  a = 4
  b = 2
  S = matrix(b, nrow = K, ncol = K)
  diag(S) = a
  
  rho = seq(0.125, 0.005, -0.005)
  
  set.seed(412)
  
  for (j in 1:length(rho)) {
    nmi.vec = numeric(rep)
    P0 = rho[j] * S # ponderação da matriz base por rho para controle de densidade
    
    for (i in 1:rep) {
      x = sample.g(P0, Z_ver, n)
      
      aprox = mixer::mixer(x, qmin = K, qmax = K, method = "bayesian")
      tau = aprox$output[[1]]$Taus
      
      Z_hat = numeric(ncol(tau))
      for (v in 1:ncol(tau)) {
        Z_hat[v] = which.max(tau[, v])
      }
      
      nmi.vec[i] = randnet::NMI(Z_hat, Z_ver)
    }
    
    nmi.medios = append(nmi.medios, mean(nmi.vec))
    cat("rho atual:", rho[j], "| passo:", j, "de", length(rho), "| NMI médio:", round(mean(nmi.vec), 4), "\n")
  }
  
  return(nmi.medios)
}


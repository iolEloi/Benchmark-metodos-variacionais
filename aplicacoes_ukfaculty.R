#install.packages('igraph')
#install.packages('igraphdata')
#install.packages('drat')
#drat::addRepo("schochastics")
#install.packages('networkdata')
#install.packages('randnet')
#install.packages('blockmodels')

library(networkdata)
library(igraph)
library(igraphdata)
require("blockmodels")
require(randnet)

transform_Z <- function(tau){
  n <- dim(tau)[1]
  row_max <- apply(tau,1,max)
  Z <- vector()
  for(i in 1:n){
    Z[i] <- which(tau[i,] == row_max[i], arr.ind = TRUE)
  }
  return(Z)
}


data('UKfaculty')
adj = as.matrix(as_adj(UKfaculty))

Z_ver <- vertex_attr(UKfaculty, index = V(UKfaculty))$Group

isSymmetric(adj)
#

modelo = BM_bernoulli('SBM', adj)
# é simétrica porque é uma rede social simples.

modelo$estimate()
which.max(modelo$ICL)
# Q = 3 maximiza o ICL (coincidência interessante)


modelo$membership_name

tau <- modelo$memberships[[6]]$Z

Z_hat <- transform_Z(tau)
NMI(Z_hat,Z_ver)
# NMI dando perfeito denovo. Exemplo um tanto quanto conveniente.

###
###
###

####### Sem direção
#Vamos trabalhar com essa rede SEM DIREÇÃO e SEM PESOS
un.UKfaculty <- as_undirected(UKfaculty, mode = c("collapse"))

adj = as.matrix(as_adj(un.UKfaculty))

isSymmetric(adj)

modelo = BM_bernoulli('SBM_sym', adj) #simétrica por não ser direcionada

set.seed(412)
modelo$estimate() #estimar parâmetros

which.max(modelo$ICL)#estimar número de comunidades pelo ICL

tau_freq <- modelo$memberships[[4]]$Z #taus estimados
Z_hat <- transform_Z(tau_freq) #seleção de comunidades com base nos taus


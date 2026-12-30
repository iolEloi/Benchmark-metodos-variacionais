## Aplicação de Métodos Variacionais em Detecção de Comunidades (WIP)

Este foi um projeto de Iniciação Científica desenvolvido com o apoio da Fundação de Apoio à Pesquisa do Estado de São Paulo - FAPESP, com a orientação da Professora Doutora Andressa Cerqueira, na Universidade Federal de São Carlos.

Neste repositório, são encontrados códigos para simulações e aplicações relativas aos Métodos Variacionais _frequentista_ e _bayesiano_ para Detecção de Comunidades em redes complexas modeladas pelo Modelo Estocástico de Blocos, com o número de comunidades estando fixo. Comparamos os resultados por meio da _Normalized Mutual Information_ (NMI), chegando a alguns indícios de características específicas de cada método.

O projeto foi desenvolvido em linguagem R. O arquivo _funcoes.R_ traz a estruturação de quaisquer funções construídas fora de um pacote que precisem ser utilizadas, e os demais arquivos de código trazem os códigos para o desenvolvimento de cada parte no estudo - em _simulacoes.R_, encontra-se o código usado para obter as NMI's médias das redes simuladas para medir performance e comparar entre modelos (frequentista e bayesiano); em _aplicacoes.R_, encontram-se as aplicações à rede UKFaculty, do pacote _igraph_, que traz relações de amizade entre docentes e técnicos administrativos em uma universidade no Reino Unido, em uma versão não direcionada e sem pesos.

<br>

### OBS:
Para as simulações e aplicações do caso bayesiano, é necessário o uso de um pacote "obsoleto"; sendo assim, é necessário inicializar o R na versão 3.6 ou em uma mais antiga, e, então, pode-se executar: <br>

options(repos = c(CRAN = "https://packagemanager.posit.co/cran/2020-04-01"))<br>

install.packages(c(<br>
  "remotes", "Rcpp", "RcppEigen", "RSpectra", "Matrix",<br>
  "irlba", "poweRlaw", "pracma", "nnls", "entropy", "AUC", "data.table"<br>
))<br>
<br>
remotes::install_version("mixer", version = "1.9", upgrade = "never")<br>
<br>
remotes::install_version(<br>
  "randnet",<br>
  version = "0.5",<br>
  repos = "https://cloud.r-project.org",<br>
  upgrade = "never"<br>
)<br>
<br>
require("mixer")<br>
library(randnet)<br>
<br>

Assim, tanto o pacote _mixer_ quanto a versão adequada do pacote _randnet_ serão instalados.

Para a inicialização do R em versões mais antigas, pode-se instalar o R 3.6 diretamente do repositório do CRAN e abrir, no Windows, e, no caso do Linux, podem-se ser utilizados ferramentas como o _docker_ para a inicialização de versões paralelas.

<br><br>

O leitor não _precisará_ fazer as simulações por conta própria, uma vez que os resultados obtidos estão nos arquivos _vem-freq.zip_ e _vem-bayes.zip_, e podem ser baixados e descompactados para uso direto.

Agradeço à FAPESP e à minha orientadora pelo projeto, bem como ao leitor, pela atenção. 

Elói Beijamin da Silva, discente na UFSCar.

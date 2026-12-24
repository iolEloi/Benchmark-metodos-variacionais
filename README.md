## Aplicação de Métodos Variacionais em Detecção de Comunidades (WIP)

Este foi um projeto de Iniciação Científica desenvolvido com o apoio da Fundação de Apoio à Pesquisa do Estado de São Paulo - FAPESP, com a orientação da Professora Doutora Andressa Cerqueira, na Universidade Federal de São Carlos.

Neste repositório, são encontrados códigos para simulações e aplicações relativas aos Métodos Variacionais _frequentista_ e _bayesiano_ para Detecção de Comunidades em redes complexas modeladas pelo Modelo Estocástico de Blocos, com o número de comunidades estando fixo. Comparamos os resultados por meio da _Normalized Mutual Information_ (NMI), chegando a alguns indícios de características específicas de cada método.

O projeto foi desenvolvido em linguagem R. O arquivo _funcoes.R_ traz a estruturação de quaisquer funções construídas fora de um pacote que precisem ser utilizadas, e os demais arquivos de código trazem os códigos para o desenvolvimento de cada parte no estudo - em _sim-aplic-frequentista.R_, encontram-se as simulações e a aplicação na rede UKFaculty, feitas com o modelo frequentista; em _sim-aplic-bayesiano.R_, encontram-se o mesmo tipo de simulações e a aplicação à rede UKFaculty sob o modelo bayesiano e, por fim, _comparacao-perspec.R_ traz os gráficos feitos cruzando os resultados de ambos os métodos, por fins de comparação.

O leitor não _precisará_ fazer as simulações por conta própria, uma vez que os resultados obtidos estão nos arquivos _vem-freq.zip_ e _vem-bayes.zip_, e podem ser baixados e descompactados para uso direto.

Por fim, vale citar que, em cada um dos arquivos de códigos para simulação e aplicação, haverá um pequeno trecho relativo à inicialização (com os relativos à instalação comentados) de bibliotecas, a fim de tornar viável executá-los em qualquer ordem que for preferível. 

Agradeço à FAPESP e a minha orientadora pelo projeto, e ao leitor pela atenção. 

Elói Beijamin da Silva, discente na UFSCar.

## Aqui vou os exercicios do livro R for Data Science, segunda edição de 2023, capitulo 1 A lista de pacotes que o livro 
# sugere no inicio pois caso haja mensagem de erro por não possuir o pacote que foi chamado, o mesmo deve estar nesta lista :)

------------------------------------------------------------------------------------------------------------------------------

## install.packages(c("arrow", "babynames", "curl", "duckdb", "gapminder",
# "ggrepel",
# "ggridges", "ggthemes", "hexbin", "janitor", "Lahman", "leaflet", "maps",
# "nycflights13", "openxlsx", "palmerpenguins", "repurrrsive", "tidymodels",
# "writexl"))

  
-------------------------------------------------------------------------------------------------------------------------------
#CARREGUE OS PACOTES A SEGUIR ANTES DE INICIAR AS ATIVIDADES
library(tidyverse)  
library(palmerpenguins)
library(ggthemes)
...

-------------------------------------------------------------------------------------------------------------------------------
#### Capitulo 1 - Visualização de dados (paginas 24 a 39) #####
  
library(tidyverse) # Esse pacote carrega outros varios que é de uso diario
library(palmerpenguins) # Esse eu ja tinha instalado, está no pacotes do inicio
library(ggthemes) #Paletas de cores amigaveis

# Primeiros passos, Penguins com nadadeiras maiores pesam mais do que penguins que tem nadadeiras menores ?
# como deve ser essa relação ? não sei. Vamos analisar e ver visualmente para respónder essa pergunta

palmerpenguins::penguins # data frame
glimpse(penguins) # forma alternativa de visualizar, agora consigo ver as 8 colunas

# Criando o ggplot
ggplot(data = penguins) # Cria um grafico vazio, use como inspiração kk
# Vamos dar as informações necessarioas de como os dados devem ser representados visualmente
# Usando a função "Mapping" para definir as variaveis para o plot
# a função mapping é definida pela aes(), que é o eixo x e y

# Logo:
ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g)
)

# Veja que agora tem algo! Mas os dados dos penhuins em si ainda não estão no plot, para isso usaremos 
# o "geom", que é o objeto geometrico que o plot usa para representar os dados.

# barras = geom_bar() , linhas - Geom_line() , Boxplot = Geom_boxplot() e pontos - Geom_point()

# Logo usaremos os pontos por hora
ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g)
) +
  geom_point() #Removed 2 rows containing missing values or values outside the scale
# range (`geom_point()`).

# temos uma relação agora, mas veja que eu não sei qual especie é qual! com isso eu falo que há relação
# com a pergunta acima, mas não é bem assim.

#Logo: 
ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g, colour = species) #Cor nas diferentes especies
) +
  geom_point()

## Agora eu categorizei e vejo que a relação está mais entre as especies, porem calma, não responde
# a pergunta, vamos colocar linhas de tendencias para ter certeza!

ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g, colour = species)
) +
  geom_point() +
  geom_smooth(method = "lm") # metodo linear

## Agora a nivel global caso não queira uma linha em cada especie
#Logo: 

ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g)
) +
  geom_point(mapping = aes(colour = species)) +
  geom_smooth(method = "lm")

# Agora que diferentes formatos para representar as minhas especies
#Logo:

ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g)
) +
  geom_point(mapping = aes(colour = species, shape = species)) +
  geom_smooth(method = "lm")

# Perceba que o grafico ainda está cru, não há informações no mesmo, cade o titulo? subtitulo ?
# vamos deixar com mais cara de grafico bonito e simples de ser interpretado, usando o "labs"
# Essa função coloca as etiquetas do plot

#Logo:
ggplot(
  data = penguins,
  mapping = aes(x=flipper_length_mm, y=body_mass_g)
) +
  geom_point(mapping = aes(colour = species)) +
  geom_smooth(method = "lm") +
  labs(
    title = "Massa corporal por comprimento de nadadeiras",
    subtitle = "Dimensões de Adelie, Chinstrao e Penguins de Gentoo",
    x = "Comprimento de nadadeiras (mm)", y = "Massa corporal (g)",
    color = "Especies", shape = "Especies"
  ) +
  scale_color_colorblind() # Cores amigaveis

#### Exercicios capitulo 1 PRIMEIROS PASSOS ####

# 1 - How many rows are in penguins ? How many columns?
glimpse(penguins) # tenho de ativar o pacote do tidy e usar o glimpse
# Linhas = 344
# Colunas = 8

# 2- What does the bill_depth_mm variable in the penguins data frame describe? Read the help for ?penguins to find out.
?penguins
# O culmem é a parte superior do bico da ave, sua extensão desde a base da testa até a ponta do bico
# uma pena eu não estar conseguindo visualizar as imagens do pacote

# 3 -  Make a scatterplot of bill_depth_mm versus bill_length_mm . That is, make a scatterplot with bill_depth_mm 
# on the y-axis and bill_length_mm on the x-axis. Describe the relationship between these two variables.

ggplot(
  data = penguins,
  mapping = aes(x=bill_len, y=bill_dep)
) +
  geom_point(mapping = aes(colour = species, shape = species)) +
  geom_smooth(method = "lm") +
labs(
  x = "Bill Depth (mm)", y = "Bill Lebght (g)",
  color = "Especies", shape = "Especies"
) +
  scale_color_colorblind()

# relação negativa com ressalvas, os pontos estão bem espalhados, quando fazemos a regressão global temos essa ideia.
# irei fazer por especie

ggplot(
  data = penguins,
  mapping = aes(x=bill_len, y=bill_dep, colour = species) 
) +
  geom_smooth(method = "lm") +
  geom_point() +
  labs(
    x = "Bill Depth (mm)", y = "Bill Lebght (g)",
    color = "Especies", shape = "Especies"
  ) +
  scale_color_colorblind()

# Agora a tendencia por especie fica positiva!

# 4 - What happens if you make a scatterplot of species versus bill_depth_mm ? What might be a better choice of geom?
ggplot(
  data = penguins,
  mapping = aes(x=bill_dep, y=species, colour = species) 
) +
  geom_point()

# Basicamente o inverso, mas ainda assim não sei se é a melhor forma de visualizar, estou limitado hoje

# 5 -  Why does the following give an error, and how would you fix it? 
ggplot(data = penguins) +  
  geom_point()

# eu não coloquei o meu x e y, como consta no aviso, esse é o erro e vou colocar um aleatorio para solucionalo
ggplot(data = penguins,
       mapping = aes(x = year, y = body_mass, colour = species)
       ) +  
  geom_point()

# ficou uma merda mas deu certo.

# 6 -  What does the na.rm argument do in geom_point() ? What is the default value of the argument? 
# Create a scatterplot where you successfully use this argument set to TRUE .
ggplot(data = penguins,
       mapping = aes(x = year, y = body_mass, colour = species)
) +  
  geom_point(na.rm = TRUE)

# Ele remove os NAs dos seus dados que está usando. Assim não aparece a mensagem de aviso

# 7 - Add the following caption to the plot you made in the previous exercise: 
# “Data come from the palmerpenguins package.” Hint: Take a look at the documentation for labs() .

ggplot(data = penguins,
       mapping = aes(x = year, y = body_mass, colour = species)
) +  
  geom_point(na.rm = TRUE) +
  labs(caption = "Data come from the palmerpenguins package")

# 8 -  Re-create the following visualization. What aesthetic should bill_depth_mm be mapped to? 
# And should it be mapped at the global level or at the geom level?

#Primeira parte
ggplot(
  data = penguins,
  mapping = aes(x = flipper_length_mm, y = body_mass_g)
) +
  geom_point(na.rm = TRUE, mapping = aes(colour = bill_depth_mm)) +
  geom_smooth(method = "auto") +
  labs(
    title = "Massa corporal por comprimento das nadadeiras",
    subtitle = "Dimensões de Adelie, Chinstrap e Gentoo",
    x = "Comprimento das nadadeiras (mm)",
    y = "Massa corporal (g)",
    colour = "Profundidade do bico (mm)"
  )
?geom_smooth() # usei o metodo "auto" e está como o do livro
# A variável `bill_depth_mm` deve ser mapeada para a estética de cor no nível da `geom`, 
# Pois o objetivo é diferenciar os pontos de acordo com a profundidade do bico, sem 
# afetar a aparência da linha de suavização.

# 9 -  Run this code in your head and predict what the output will look like. 
# Then, run the code in R and check your predictions.

ggplot( 
  data = penguins, 
  mapping = aes(x = flipper_length_mm, y = body_mass_g, color = island) 
  ) + 
  geom_point() + 
  geom_smooth(se = FALSE)
?geom_smooth()

# imaginei que o grafico ficaria como ficou em relação as ilhas e as cores dos pontos.
# Mas não entendi o tal do se = false, então fui pesquisar e é " A faixa de intervalo 
# de confiança da linha de tendência, que nesse caso não será exibida no gráfico"

# 10 - Will these two graphs look different? Why/why not?

# antes de rodar o codigo, digo que não.

ggplot( 
  data = penguins, 
  mapping = aes(x = flipper_length_mm, y = body_mass_g) 
  ) + 
  geom_point() + 
  geom_smooth() 

-------------------------------------------------------------------------------#

Pggplot() + 
  geom_point( 
    data = penguins, 
    mapping = aes(x = flipper_length_mm, y = body_mass_g) 
    ) + 
  geom_smooth( 
    data = penguins, 
    mapping = aes(x = flipper_length_mm, y = body_mass_g) 
    )

# Por que ? Os dois gráficos apresentam a mesma visualização, pois utilizam a 
# mesma base de dados (penguins) e os mesmos mapeamentos estéticos para os eixos X e Y. 
# A diferença está na forma como essas informações são declaradas: no primeiro gráfico, 
# os dados e os mapeamentos são definidos globalmente em ggplot(), sendo herdados pelas camadas; 
# no segundo, são definidos individualmente em cada camada (geom_point() e geom_smooth()).
#### Capitulo 1 - GGplots (40 a 41) ####

# Os primeiros dois argumentos do ggplot são os mais importantes, sendo esses o "data" e o "mapping"
ggplot(
  data = penguins,
  mapping = aes(x = flipper_length_mm, y = body_mass_g)
) +
  geom_point()
# E o mesmo pode ser mais curto, como: 
ggplot(penguins, aex(x = flipper_lenght_mm, y = body_mass_g)) +
  geom_point()
# Futuramente sera mostrado o mesmo usando o pipe -> |> que vai permitir criar um plot assim:
penguins |>
  ggplot(penguins, aex(x = flipper_lenght_mm, y = body_mass_g)) +
  geom_point()

#### Capitulo 1 - Visualizando as distribuições (41 a 45) ####

# a forma que voce ira visualizar certa informação depende do tipo de variavel, sendo categorica 
# ou numerica. 

# Primeiro falaremos sobre a variavel categorica - Com um pequeno conjunto de valores, essa varaivel
# pode ser vista por grafico de barra, por exemplo a seguir, que as barras apontam pro numero de 
# observações ocorridas em cada valor de x

ggplot(penguins,aes(x=species)) +
  geom_bar()

# É preferivel que seja ordenado por onde de contagem, da mais freuqnete para a menos, como a função
# "fct_infreq()" que será melhor explicada no capitulo 16

ggplot(penguins,aes(x= fct_infreq(species))) +
  geom_bar()

# Agora para uma variavel numerica ou quantitativa se neste ultimo caso voce ter uma boa gama de valores 
# numericos que podem ser trabalhados. As variaveis numericas podem ser continuam ou discretas
# A visualização mais comum para as continuas é a de histograma, por exemplo a seguir

ggplot(penguins, aes(x=body_mass_g)) +
  geom_histogram(binwidth = 100)
# Observação, eu Gabriel sei que tem outras formas de fazer isso, de forma mais simples, mas o livro foca
# no uso do ggplot, que é o que estou aprendendo

# seguindo... "bindwidth" nos fornece os intervalos dos histograma com esse argumento, que mensura as
# unidades por intervalo, caso eu trabalhe com histograma, eu devo explorar os valores desse argumento para
# ver o que se encaixa melhor em meus dados. Pois ele muda muita coisa

# Uma visualização alterantiva é por densidade, que mostra uma distribuição mais continua em linha, por exemplo
# É como se a linha ficasse apoiada no topo dos blocos, no geral esse grafico é menos informativo, mas mostra moda
# e Assimetria 

ggplot(penguins, aes(x = body_mass_g)) +
  geom_density()

#### Exercicios capitulo 1 Visualizando as distribuições ####

# 1- Make a bar plot of species of penguins, where you assign species
# to the y aesthetic. How is this plot different?

ggplot(penguins, aes(y = species)) +
  geom_bar()

# Basicamente inverteu, agora o eixo x é a contagem de visualizações, claramente não é a forma mais
# tradicional de um histograma

# 2 - How are the following two plots different? Which aesthetic, color or
# fill, is more useful for changing the color of bars?

ggplot(penguins, aes(x = species)) +
  geom_bar(color = "red")

# esse de cima é que o contorno das barras ficou vermelho, pode ser melhor usado quando
# as barras estão muito juntas

ggplot(penguins, aes(x = species)) +
  geom_bar(fill = "red")

# esse de cima é que as barras ficaram vermelhas, neste caso, ela toda e assim vejo que
# é uma escolha estetica e também caso eu queira diferenciar o que cada barra representa

# 3 - What does the bins argument in geom_histogram() do
ggplot(penguins, aes(x=body_mass_g)) +
  geom_histogram(bins = 2000)

# parece que p invero do "binwidth" , eu não entendi muito bem
# ... "O argumento bins determina em quantas classes (intervalos) os dados serão divididos 
# para construir o histograma, ou seja, o numero deles. Já o binwidth é a largura desses intervalo

ggplot(penguins, aes(x=body_mass_g)) +
  geom_histogram(binwidth = 10, bins = 2000)

# 4 - Make a histogram of the carat variable in the diamonds dataset that is
# available when you load the tidyverse package. Experiment with
# different binwidth values. What value reveals the most interesting
# patterns?

ggplot(diamonds, aes(x=carat))+
  geom_histogram(binwidth = 0.010)

# Eu não sei o que é carat, mas tem que diminuir muito a largura das barras para visualizar os padrões
# que por exemplo, entre 0 e 1, 1 e 2, 2 e 3 há contagens muito altas no inicio dos intervalos e os
# os mesmos diminuem ao fim do intervalo, e o padrão se repete


#### Capitulo 1 bins = #### Capitulo 1 - Visualizando as Relações (46 a 55) ####

# Para visualizar relações, deve se ter pelo menos duas variaveis mapeadas (mapped) no
# plot (aesthetics) Aqui será apresentados plots gerais para essas visualizações

# Variavel numerica e categorica
# Neste caso pode ser usado box-plots lado a lado com pontos de medidas (percentiles) que 
# vai descrever a distribuição

# IQR - distancia do alcance dos dados, como por exemplo o bloco do box-plot
# indo de 25 -> 50 -> 75. Quanto um ponto esta a 1.5 de distancia do seu IQR, é considerado 
# um outlier. A linha representa a distribuição dos pontos

# Vamos seguir usando o "geom_boxplot()"

ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot()

# Agora de forma alternativa o "geom_density()"

ggplot(penguins, aes(x = body_mass_g, colour = species)) +
  geom_density(linewidth = 0.75) # aletrado a espessura da linha

# Podemos também pintar as partes de baixo da linha, deixando mais transparente (0) ou opaca (0.5)
# Usando o "fill"

ggplot(penguins, aes(x = body_mass_g, colour = species, fill = species)) +
  geom_density(alpha = 0.5)

# Duas variaveis categoricas no qual pode ser feito a visualização em barras entre as duas variaveis. 
# Por exemplo entre ilhas e speceis, ou seja, a distribuição de especies em cada ilha.

ggplot(penguins, aes(x = island, fill = species)) +
  geom_bar()

# agora deixando um pouco mais complexo, o proximo é de frequencia, criado pela "position = fill"
# Com esse, conseguimos visualiar suas proporções nas ilhas, como por exemplo o Gentoo que representa
# quase 75% da contagem na ilha Biscoe

ggplot(penguins, aes(x=island, fill = species))+
  geom_bar(position = "fill")

# tres ou mais variavies, nos vimos que adicionando esthetics e layers, podemos incorporar mais varaveis
# em nosso plot, adicionando aesthetics adicionais, por exemplo a seguir:

ggplot(penguins, aes(x = flipper_length_mm, y=body_mass_g)) +
  geom_point(aes(colour = species, shape = island))

# as vezes assim fica dificil de entender, assim outra opção util para variaveis categoricas é
# dividir o grafico em "facets", por exemplo: "facet_wrap()". 
# Para isso, o primeiro argumento do mesmo é na formula segundo de um " ~ " que é uma variavel categorica
# Neste caso, as ilhas.
# Logo:

ggplot(penguins, aes(x = flipper_length_mm, y = body_mass_g)) +
  geom_point(aes(colour = species, shape = species)) +
  facet_wrap(~island)

#### Exercicios capitulo 1 Visualizando as relações ####

# 1- The mpg data frame that is bundled with the ggplot2 package contains 234 observations collected by the US Environmental Protection Agency 
# on 38 car models. Which variables in mpg are categorical? Which variables are numerical? (Hint: Type ?mpg to read the documentation for the dataset.) 
# How can you see this information when you run mpg ?

print(mpg)
# para mim as categoricas são : manufacturer,model,trans, drv, fl e class 
# Para mim as numericas são : displ,  year,   cyl, cty e hwy

?mpg # vejo apenas o que cada coluna é sem as abreviações e brevemente o que significam

# 2 - Make a scatterplot of hwy versus displ using the mpg data frame. 
# Next, map a third, numerical variable to color , then size , then both color and size , and then shape . 
# How do these aesthetics behave differently for categorical versus numerical variables?

ggplot(
  data = mpg,
  mapping = aes(x = hwy , y= displ)) + # aqui errei, x e y são o inverso
  geom_point() # relação negativa de quanto maior a cc do motor, menor o a distancia percorrida por galão

ggplot(
  data = mpg,
  mapping = aes(x= hwy, y = displ, colour = class))+
  geom_point()

# Dessa forma a legenda mudou, para agora categoricas, no qual por exemplo suv e pickup tem maior displaciment e maior consumo
# diferente de subcompacto e compacto, que é o inverso

ggplot(
  data = mpg,
  mapping = aes(x= hwy, y = displ, shape = cty))+
  geom_point()

# neste ultimo deu erro e aviso, que para o mesmo deve se usar outro comando para o plto, como "scale_f()" e
# sugere usar um "Choose a different aesthetic or use `scale_shape_binned()`"

# no fim o ggplot muda só o que está se comparando em cada caso e como as formsa desses pontos mudam, em cor, tamanho, forma e 
# etc. Além de claro mudar o que voce está comparando. 

# 3 - In the scatterplot of hwy versus displ , what happens if you map a third variable to linewidth ?

ggplot(
  data = mpg,
  mapping = aes(x = hwy, y = displ))+
  geom_point() # Rodei o linewidth e nada mudou, é uma propriedade de linha, não de ponto, logo devo usar
# geom_density ? Não deu nenhuma mensagem de aviso e os pontos se manteram, nada muda.
# Geom_density não é a solução, se é um propriedade de linhas, então uso um geom de linhas, que é o
# Gem_smooth, logo:

ggplot(data = mpg, aes(x = displ, y = hwy))+ # mudou a sequencia para melhor visualização da linha
  geom_point() + # Aqui para manter os pontos
  geom_smooth(mapping = aes(linewidth = cty)) # aqui para a linha da minha Variavel em relação ao x e y.
# Oq ue acontece com a linha ? ela tem uma espessura unica mas há a variação entorno da mesma em cinza, e ela segue uma curva
# que desce e depois sobe, formando um "U", ou seja, muda ao longo do grafico. Apareceu uma mensagem de uso de metodo loess
# que foi escolhido automaticamente pois não especifiquei o meu metodo. Além disso a legenda cty apareceu sim

ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  geom_smooth(linewidth = 3) # a espessua mudou

# 4 - What happens if you map the same variable to multiple aesthetics?

ggplot(
  data = mpg,
  mapping = aes(y = hwy, x = displ, colour = cty, size = cty))+
  geom_point() # Neste caso as duas estão dizendo a mesma coisa, o grafico de certa forma, no visual recebe coisa nova
# mas está repetindo a informação, para mim. Sobre as legendas, uma fica com a bola maior conforme o consumo na cidade  
# diminui e a outra fica com a cor mais claro conforme o menor consumo e aparecem duas legendas sim. 
# Cprreção: aqui eu vejo legendas diferentes também pois serem guias diferentes.

ggplot(
  data = mpg,
  mapping = aes(y = hwy, x = displ, colour = cty, size = cty, shape = class))+
  geom_point()# Agora com shape = class informa que a paleta pode lidar com no maximo 6 valores discretos, e que aqui há 7, Alem disso
# foi removido 62 linhas que haviam valores perdidos ou fora do alcance, deve ser aquele 1 valor discreto que passou o 
# limite da função. 

count(mpg, class) # Isso, os valores removidos foram dos SUVs, total de 62.

# 5 - Make a scatterplot of bill_depth_mm versus bill_length_mm and
# color the points by species. What does adding coloring by species
# reveal about the relationship between these two variables? What about
# faceting by species?

ggplot(data = penguins, aes(x = bill_length_mm, y = bill_depth_mm))+
  geom_point() # padrão claro, nenhum, mas a duas nuvens de pontos mais conjuntas, nos quais elas aumentam em 
# bill depth mm conforme o bill lenght mm aumenta. 
  
ggplot(data = penguins, aes(x = bill_length_mm, y = bill_depth_mm, colour = species))+
  geom_point() # agora consigo vizualizar quais pontos são cada especie, azul gentoo, verde chinstrap e vermelho adelie
# assim também identificar as nuvens de pontos se separam um pouco, formando 3, separando as especies
# No geral a relação delas são iguais. 

ggplot(data = penguins, aes(x = bill_length_mm, y = bill_depth_mm, colour = species))+
  geom_point() +
  facet_wrap(~species) # esse deixa melhor a visualização dentro de cada especie, pois as separam em cada painel
# sendo assim mais limpo a visualização.

# 6 - Why does the following yield two separate legends? How would you
# fix it to combine the two legends? 

ggplot(data = penguins,
  mapping = aes(x = bill_length_mm, y = bill_depth_mm,
    color = species, shape = species)) +
  geom_point() +
  labs(color = "Species") # o que mudou no titulo para mim é que uma está em maiuscula a primeira letra e a outra não
# o outro titulo é "especies" . Elas vestem a mesma variavel mas uma trata apenas cores doferentes e a outra formas 
# diferentes, no qual agora cada especies tem sua cor e forma distinta. 

ggplot(data = penguins,
       mapping = aes(x = bill_length_mm, y = bill_depth_mm,
                     color = species, shape = species)) +
  geom_point() +
  labs(color = "Species", shape = "Species") # Fiz assim e juntou as duas legendas agora
  
# 7 - Create the two following stacked bar plots. Which question can you
# answer with the first one? Which question can you answer with the
# second one?

ggplot(penguins, aes(x = island, fill = species)) +
  geom_bar(position = "fill") # esse é o grafico de cada ilha e sua proporção de especies
# ilha Biscoe 74% de Gento e 26% Adelie. Ilha Dream, 53% de chistrap e 47% de Adelie. 
# Ilha Torgersen 100% de Adelie
ggplot(penguins, aes(x = species, fill = island)) +
  geom_bar(position = "fill") # Esse é o inverso do anterior, para cada especie sua proporção
# por ilha, logo: Especie Adelie tem 33% em Torgensen, 40% em Dream e 27% em Biscoe
# Chinstrap tem 100% em Dream e Gento 100% em Biscoe.

# Pra mim o primeiro grafico responde melhor a pergunta "quais espécies vivem na ilha Biscoe?"
# e o segundo "o"nde está concentrada a espécie Gentoo?"

#### Final de capitulo 1 ####

## Salvando meus plots ##
# usando o ggsave() 

# por exemplo:

ggplot(data = penguins,
       mapping = aes(x = bill_length_mm, y = bill_depth_mm,
                     color = species, shape = species)) +
  geom_point() +
  labs(color = "Species", shape = "Species")
ggsave(filename = "penguin-plot.png") # vai salvar de acordo com o tamanho de minha aba de plots, eh mole ? kkkk
#Isso acontece pq eu não estou especificando o "width" e o "height"

# 1- Run the following lines of code. Which of the two plots is saved as
# mpg-plot.png ? Why?

ggplot(mpg, aes(x = class)) + 
  geom_bar()
ggplot(mpg, aes(x = cty, y = hwy)) + 
  geom_point()
ggsave("mpg-plot.png")

# o ultimo é salvo, pois são dois grafico diferentes e eu criei apenas um png de salvamento, Na verdade pode ser por 
# diversos fatores que eu ainda não sei bem, ma

# 2- What do you need to change in the previous code to save the plot as a
# PDF instead of a PNG? How could you find out what types of image
# files would work in ggsave()?

# acho que só trocando png por pdf, deixa eu ver
ggplot(mpg, aes(x = cty, y = hwy)) + 
  geom_point()
ggsave("mpg-plot.pdf") # isso mesmo
# a pergunta é "files would work in ggsave()?" e eu digo, usando o ?ggsave e lendo o help
?ggsave # aqui ja me diz que posso trabalhar além do png os seguintes: "eps", "ps", "tex" (pictex), "pdf", "jpeg", 
# "tiff", "png", "bmp", "svg" or "wmf"

# finalizado o capitulo 1

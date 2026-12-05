## Aqui vou os exercicios do livro R for Data Science, segunda edição de 2023, A lista de pacotes que o livro 
# sugere no inicio pois caso haja mensagem de erro por não possuir o pacote que foi chamado, o mesmo deve estar nesta lista :)

------------------------------------------------------------------------------------------------------------------------------

## install.packages(c("arrow", "babynames", "curl", "duckdb", "gapminder",
# "ggrepel",
# "ggridges", "ggthemes", "hexbin", "janitor", "Lahman", "leaflet", "maps",
# "nycflights13", "openxlsx", "palmerpenguins", "repurrrsive", "tidymodels",
# "writexl"))

-------------------------------------------------------------------------------------------------------------------------------

#### Capitulo 1 - Visualização de dados (paginas 24 a 58) #####
  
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

#### Exercicios capitulo 1 ####


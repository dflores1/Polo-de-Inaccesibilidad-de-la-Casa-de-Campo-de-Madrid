# Polo de Inaccesibilidad de la Casa de Campo de Madrid

**Autor:** David Flores Santa Cruz  
**Fecha:** 2026  

## Introducción
Siempre he tenido curiosidad por conocer cual es el punto más central de un territorio y de cómo se calcula. Esta pregunta volvía a surgir cuando visitaba la madrileña Casa de Campo en la forma de "¿Estoy ahora en el punto más alejado de sus bordes"? Evidentemente siempre se puede hacer una estimación usando Google Maps u otra aplicación, pero nunca va a ser precisa sino orientativa. Más aún teniendo que el contorno de cualquier parque, bosque, país, etc.. tiende a ser irregular y no existe una solución analítica.

### El polo de inacesibilidad
Investigando como calcular ese punto, uno pronto descubre que es un problema matemático conocido llamado el polo de inacesibilida (PIA). Se define como el lugar que ofrece una máxima distancia o dificultad de acceso. Posiblemente uno de los PIAs más famosos es el punto Nemo en el Pacífico Sur. Es el lugar donde fuerzan el retorno de los satélites artificiales en desuso ya que es el más alejado de cualquier superficie terrestre.

## Calculando el polo de inacesibilidad en R
Tuve que hacer algo de investigación para obtener el contorno de la Casa de Campo. Después de varios días de prueba y error, encontré la que creo que es la mejor y más fácil forma de hacerlo:

1. Navega con el mapa de openstreetmap hasta la Casa de Campo
2. Pulsa con el botón derecho dentro de su área
3. Selecciona "consultar elementos!"
4. Verás una entrada que pone "Bosque Casa de Campo". Seleccionalá
5. Verás un número llamado relación de esta guisa: 1946885
6. Forma esta URL con dicho número: https://www.openstreetmap.org/api/0.6/relation/1946885/full
7. Bájate el fichero de ésa URL y llámalo 1946885.osm

Los ficheros OSM (OpenStreetMap) son ficheros XML que pueden ser leidos con el paquete Simple Features (sf) en R. Éste paquete permite manejar información espacial en formato de data frames. Lo cual es muy conveniente.

Tal vez vea en la página de openstreetmap un enlace para bajarse el fichero en XML directamente. No lo uses, ese fichero no contiene toda la información necesaria ya que está simplificado.

Evidentemente, este proceso debería ser posible de adaptar a cualquier otro parque, bosque, ciudad, país, etc.. que se desee con pequeñas modificaciones. Una vez cargado en R es posible ver su contorno:

![Contorno de la Casa de Campo](casa_de_campo_contorno.png)

De ahí se normaliza el contorno y corrige posibles errores. En OSM los polígonos suelen tener información incorrecta y los polígonos no son cerrados. Una vez corregido, se puede fusionar todas las geometrías en una sola.

## Calcular polo de inacesibilidad
Usando otro paquete en R llamado _polylabelr_, podemos utilizar la tabla con el polígono para calcular el polo con una precisión de un metro.

## Mapa
Veamos dónde está.
![Polo de Inacesibilidad](polo_inaccesibilidad.png)
No demasiado lejos de la estación del teleférico. Ciertamente mi intuición fallaba porque lo situaba más al suroeste.
Algo interesante que se puede observar es que hay algunos agujeros en el mapa, los más grandes corresponden al Zoo y al Parque de Atracciones, aparte de otros huecos más pequeños. Esos huecos van a desplazar el polo considerablemente, así que tal vez, mi intuición no estaba tan equivocada.

# Enlaces para navegación
Con el enlace a google maps, uno puede cargarlo en su teléfono móvil y "navegar" hasta el punto. También pongo el de bing, porque ¿Por qué no?.

https://www.google.com/maps?q=40.422986,-3.756434
https://www.bing.com/maps?cp=40.422986~-3.756434&lvl=17

Si abres el fichero html o el Rmd podrás ver el código utilizado para calcular el punto y crear los gráficos.

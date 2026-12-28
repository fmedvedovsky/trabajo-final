#import "settings.typ": settings
#show: settings

#outline()

#pagebreak()
#set page(numbering: "1", number-align: right)

= Introducción
Durante las últimas décadas, el desarrollo de software ha visto un aumento en la complejidad de los sistemas desarrollados y la variedad de los requerimientos que los mismos deben cumplir. Debido a esto, desarrollar software utilizando un único lenguaje de programación es cada vez más complicado, ya que los mismos son diseñados para resolver eficientemente un conjunto determinado de problemas, ofreciendo características limitadas para resolver aquellos problemas fuera del conjunto. Entonces al no existir un lenguaje de programación perfecto @brooks1987no, los desarrolladores han tenido que buscar un enfoque de desarrollo que permita utilizar las herramientas adecuadas para los problemas a resolver, este enfoque se conoce como programación políglota.

La programación políglota, programación multilenguaje @fjeldberg2008polyglot, composición de lenguajes @grimmer2015high o desarrollo de software multilenguaje @mayer2017multi es una práctica de desarrollo de software prevalente en la actualidad @mayer2017multi @li2024multilingual, que consiste en el uso de dos o más lenguajes de programación, sean de propósito general o particular, para desarrollar los componentes de un sistema. La misma es muy relevante ya que permite que se aprovechen las características de los lenguajes para resolver los problemas para los que fueron diseñados, se trate código heredado mediante migraciones graduales o extensiones en nuevos lenguajes y se reutilice código fuente existente @grimmer2015high. A pesar de las ventajas mencionadas, la programación multilenguaje aumenta la complejidad del desarrollo y mantenimiento de los sistemas y cuenta con desafíos que aún no se han resuelto, como la falta de una terminología unificada, la falta de estrategias para realizar combinaciones de lenguajes, entre otros aspectos.

El objetivo de este trabajo es analizar los aspectos a considerar al momento de adoptar un enfoque políglota y las situaciones en las que resulta conveniente su uso. El mismo cuenta con dos capítulos: el primero que introduce aspectos relacionados a la programación políglota como el concepto, la importancia y las desventajas, los mecanismos de interoperabilidad, etc;  y el segundo que detalla los aspectos a considerar y las recomendaciones a la hora de adoptar un enfoque políglota.

#pagebreak()

= Programación políglota
== Concepto
La programación políglota, programación multilenguaje @fjeldberg2008polyglot, composición de lenguajes @grimmer2015high o desarrollo de software multilenguaje @mayer2017multi es una práctica de desarrollo de software prevalente en la actualidad @mayer2017multi @li2024multilingual, que consiste en el uso de dos o más lenguajes de programación, sean de propósito general o particular, para desarrollar los componentes de un sistema.

Dentro del ámbito académico el concepto es bastante reciente, en 2008 Hans-Christian Fjeldberg @fjeldberg2008polyglot en su tésis de maestría define a la programación políglota como: "programar en más de un lenguaje dentro de un mismo contexto, donde el contexto es dentro de un equipo o de varios, donde la integración entre las aplicaciones resultantes requiere de conocimiento acerca de los lenguajes involucrados". Esta definición resalta la importancia de que los desarrolladores conozcan los lenguajes de programación involucrados en la integración de las aplicaciones ya que de otro modo podrían considerarse como sistemas separados que simplemente interoperan.

Otra definición que complementa la dada por Fjeldberg es la escrita por Phillip Merlin Uesbeck @uesbeck2019human en su teśis de 2019, quién describe a la programación multilenguaje como: "una actividad de desarrollo de software que requiere el conocimiento de dos o más lenguajes de programación, así como la capacidad de alternar entre ellos, con el fin de comprender, modificar o crear código informático". Esta definición es más amplia que la anterior, incorporando tanto el acto de leer y comprender el código como el acto de programar en sí. Por último, a diferencia de la definición de Fjeldberg, la definición de Uesbeck no se encuentra enfocada en un contexto empresarial, lo que permite que la misma abarque contextos educativos, recreativos e incluso contextos donde una sola persona se encuentra trabajando en el código.

Cubierto el concepto de programación políglota, se continuará con la importancia y las desventajas del uso de la misma.

== Importancia y desventajas
La programación políglota es importante en la actualidad debido a tres grandes ventajas @grimmer2015high @chaudhary2025modern:
- Permite utilizar los lenguajes cuyas características mejor se ajusten a cada problema. Un ejemplo de esto es lo que ocurre con las librerías de aprendizaje automático @nguyen2022programming que ofrecen interfaces de programación de aplicaciones en Python, aún cuando las mismas son escritas en otros lenguajes, permitiendo que sean utilizadas desde un lenguaje amigable e implementadas en lenguajes eficientes como C++.
- Permite tratar código heredado a través de migraciones graduales o extensiones en otro lenguajes. Por ejemplo si tuvieramos un proyecto implementado en un lenguaje como COBOL, podríamos intentar modernizarlo realizando una migración gradual de los módulos a un lenguaje moderno o podríamos extender el sistema en un nuevo lenguaje a través de \"puentes\" que unan el código COBOL con el del lenguaje nuevo.
- Permite reutilizar código, habilitando el uso de librerías robustas y probadas y evitando reinventar la rueda. Por ejemplo, llamar una librería para el desarrollo de videojuegos como Raylib la cuál se encuentra escrita en C, desde un lenguaje como Ada.

Por otro lado, el desarrollo multilenguaje también cuenta con desventajas a considerar tales como:
- El aumento en el conocimiento requerido por parte del desarrollador para desenvolverse dentro del proyecto @fjeldberg2008polyglot.
- La disminución de la cantidad de desarrolladores capaces de mantener el sistema con cada nuevo lenguaje añadido al mismo @fjeldberg2008polyglot.
- El aumento de dificultad en la comprensión del sistema @mayer2017multi.
- El aumento de dificultad en la modificación del sistema @mayer2017multi.
- El aumento del esfuerzo requerido para la configuración del proyecto para su compilación @mayer2017multi.
- Entre otras desventajas.

A continuación se describirán algunos de los mecanismos por los cuáles se logra la programación multilenguaje.

== Mecanismos de interoperabilidad
Para utilizar más de un lenguaje en el desarrollo de un sistema, es necesaria la utilización de un mecanismo que facilite la interoperabilidad entre los lenguajes seleccionados. A continuación se describen algunos de ellos, aunque en este trabajo no se busca realizar un listado exhaustivo de los mismos.

=== Invocación de funciones foráneas (FFI)
La invocación de funciones foráneas (Foreign Function Invocation - FFI) @li2022vulnerability es una de las principales formas de establecer una interfaz entre los lenguajes de programación más populares, mediante la cual el lenguaje anfitrión proporciona una interfaz de funciones externas para adaptar su semántica y sus convenciones de invocación a las del lenguaje invitado. Un ejemplo de interoperabilidad por FFI es la invocación explícita de una función definida en un lenguaje secundario o invitado como (Rust) desde un lenguaje principal o anfitrión como C.

=== Invocación implícita (IMI)
La invocación implícita (Implicit Invocation - IMI) @li2022vulnerability es un mecanismo mediante el cual los componentes de software escritos en lenguajes diferentes interactúan de forma implícita a través de la comunicación entre procesos (Inter-Process Communication - IPC), por ejemplo, el intercambio de mensajes basado en sockets. Este mecanismo suele observarse comúnmente en sistemas distribuidos multilingües.

=== Encarnación (EBD)
La encarnación (Embodiment - EBD) @li2022vulnerability es un mecanismo en el cual los lenguajes implicados no interactúan mediante invocaciones explícitas o implícitas, sino a través de la incorporación de uno en el otro; la interacción real suele tener lugar dentro del sistema de ejecución subyacente (por ejemplo, el motor de un navegador web) que ejecuta el programa multilenguaje. Por lo general, estos lenguajes son interdependientes entre sí e incluso coexisten. Un ejemplo de EBD es la interacción entre HTML, CSS y JavaScript observada en las aplicaciones web.

=== Interacción oculta (HIT)
La interacción oculta (Hidden Interaction - HIT) @li2022vulnerability es un mecanismo en el cual no hay ningún indicio a nivel de código de conexión, ni siquiera implícita, entre los lenguajes. La interacción suele llevarse a cabo mediante el intercambio de datos externos. Por ejemplo, un componente de Python descarga datos de la web que sirven como entradas para un analizador escrito en C.

=== Representación intermedia común (IR)
Los programas escritos en lenguajes de alto nivel suelen traducirse a código máquina que pueda ser ejecutado por el hardware utilizado @nguyen2022programming. Sin embargo, cada arquitectura de procesador tiene su propio conjunto de instrucciones de lenguaje ensamblador. Por lo tanto, para para que un programa se pueda ejecutar directamente en *K* arquitecturas diferentes, el lenguaje fuente del mismo debe ser traducido a *K* tipos de lenguaje ensamblador. Esto significa que se necesitan *H* \* *K* traducciones para traducir *H* lenguajes y adaptarlos a *K* arquitecturas.

Para resolver este problema, los compiladores introducen un tercer lenguaje como representación intermedia (IR). Este lenguaje intermedio es independiente del lenguaje fuente y del lenguaje de destino, y debe diseñarse de tal forma que permita abstraer el código ensamblador de la arquitectura de destino, sin dejar de ser capaz de capturar los metadatos necesarios del lenguaje fuente. Al compilar *H* lenguajes a una mismo lenguaje IR y, posteriormente, compilar dicho lenguaje IR a *K* tipos de lenguaje ensamblador, podemos reducir significativamente el número de implementaciones de *H* \* *K* implementaciones a *H* + *K* implementaciones.

Los componentes de software escritos en diferentes lenguajes de programación que son traducidos a la misma representación intermedia pueden interactuar entre sí siempre que cumplan con el mismo contrato de interfaz binaria de aplicaciones (ABI). Este contrato establece varios aspectos de bajo nivel, como las convenciones de llamada a métodos, la estructura de los datos y la modificación de nombres, que los compiladores de los distintos lenguajes deben respetar para generar código de bajo nivel interoperable.

Ejemplos de este mecanismo de interoperabilidad son: los lenguajes que interactúan entre sí sobre la JVM o variantes de la misma @fjeldberg2008polyglot @grimmer2015high @nguyen2022programming @garn2023generating y los lenguajes que interactúa entre sí en el entorno de ejecución de .NET llamado Common Language Runtime (CLR) @fjeldberg2008polyglot @malone2014interoperability.

A continuación se mencionarán algunos ejemplos del uso de programación políglota en el desarrollo de software moderno.


== Ejemplos actuales
Algunos ejemplos actuales de la aplicación del enfoque políglota en el desarrollo de software son:
- El desarrollo de páginas web, donde se utilizan dos lenguajes de propósito específico (HTML y CSS) y un lenguaje de propósito general (JavaScript).
- El kernel de Linux, el cuál recientemente añadió soporte para el desarrollo de drivers en Rust @gonzalez2023takeaways.
- Motores de desarrollo de videojuegos como Godot Engine, el cuál se encuentra desarrollado en C++ y cuyos usuarios al programar sus juegos tienen múltiples opciones de lenguajes como GDScript (propio del motor) o C\# #footnote("https://godotengine.org/es/ y https://github.com/godotengine/godot").
- El navegador web en desarrollo Ladybird, construido en C++ y Rust #footnote("https://github.com/LadybirdBrowser/ladybird").

En la siguiente sección, se cubrirán los desafíos que aún no se han resuelto relacionados a la programación políglota.

== Desafíos
En su trabajo de 2024, Mussbacher et al. @mussbacher2024polyglot describen los desafíos sin resolver a los que se enfrenta la programación multilenguaje, agrupándolos en desafíos técnicos, desafíos relacionados a los procesos, desafíos educativos y desafíos comunitarios. Los mismos se presentan a continuación.

=== Desafíos técnicos
Dentro de esta categoría de desafíos se encuentran:
- El desarrollo de herramientas y técnicas para la comprensión, análisis y documentación del software políglota.
- El desarrollo de herramientas y técnicas para la puesta a prueba de los programas políglotas y sus diferentes interacciones.
- La revisión de las técnicas de seguridad del software en el contexto del desarrollo políglota.
- La generación de código para programas políglotas que incluya la lógica de integración.
- La capitalización de los LLMs entrenados en múltiples lenguajes.

=== Desafíos relacionados a los procesos
Dentro de esta categoría de desafíos se encuentran:
- El desarrollo de estrategias para determinar la combinación más apropiada de lenguajes a usar para un problema dado.
- La identificación de antipatrones de combinaciones de lenguajes en base a proyectos fallidos.
- El desarrollo de una teoría de ventajas y desventajas (tradeoffs) entre productividad y complejidad involucradas en la programación políglota.
- El desarrollo de herramientas y técnicas para el análisis del impacto políglota que permitan realizar razonamientos en varios lenguajes a la vez.

=== Desafíos educativos
Dentro de esta categoría se encuentran:
- Encontrar formas para transmitir las complejidades políglotas de la vida real a los estudiantes, que están acostumbrados a proyectos de laboratorio.
- Enriquecer las prácticas docentes con ejemplos de actividades y técnicas de desarrollo políglota, con el fin de ofrecer una visión más integral del desarrollo de software en la vida real.

=== Desafíos comunitarios
Dentro de esta categoría se encuentran:
- La identificación de similitudes y diferencias en la terminología relacionada al desarrollo políglota utilizada por diferentes comunidades.
- La fomentación del intercambio de ideas entre comunidades, con el objetivo de romper el aislamiento a la hora de trabajar en programación políglota.
- La elaboración de una terminología unificada relacionada al desarrollo multilenguaje.

Para cerrar el capítulo se realizará un resumen en la siguiente sección.

== Resumen
Resumiendo, la programación políglota es un enfoque prevalente dentro del desarrollo de software moderno que permite aprovechar los lenguajes de programación para resolver los problemas para los que fueron diseñados, tratar bases de código heredadas y reutilizar código existente a cambio de una mayor complejidad en el desarrollo y mantenimiento del proyecto. Para lograr este enfoque se utilizan mecanismos de interoperabilidad variados como el FFI, IMI, EBD, entre otros mecanismos. El enfoque políglota está presente en una gran variedad de softwares actuales como las páginas web que visitamos, el kernel de linux y motores de desarrollo de videojuegos como Godot. Por último, la programación multilenguaje cuenta con desafíos que aún no se han resuelto como la falta de una terminología unificada. A continuación se encuentra el siguiente capítulo del trabajo que cubrirá los aspectos a considerar al momento de adoptar el enfoque políglota y las recomendaciones que se realizan al respecto.

#pagebreak()

= Adopción del enfoque políglota
== Aspectos a considerar
A la hora de decidir por la utilización de la programación políglota dentro de un proyecto de desarrollo de software es necesario tener en claro los beneficios que la misma aporta al proyecto y que estos superen las desventajas que trae consigo su aplicación. Para esto, es importante considerar y analizar varios aspectos que se detallan a continuación.

=== Dominio de aplicación
El dominio de aplicación es uno de los principales aspectos a tener en cuenta a la hora del desarrollo de un proyecto y, por ende, de la aplicación de la programación políglota. Es el segmento de la realidad para el cuál el software es desarrollado. Del mismo se extraen los requerimientos y es a partir de los mismos que se determinan los lenguajes que mejor se ajustan para su desarrollo. Además, dependiendo del dominio de aplicación es más probable la utilización de la programación políglota para el desarrollo del sistema, por ejemplo: en un contexto de desarrollo web moderno, la programación multilenguaje es ineludible debido al funcionamiento de los navegadores y los lenguajes utilizados para el desarrollo de las aplicaciones (HTML, CSS y JavaScript).

=== Restricción del mínimo común denominador (MCD)
La restricción del mínimo común denominador (MCD) @malone2014interoperability hace referencia al mayor subconjunto de conceptos (tipos de datos, estructuras de datos, etc) que pueden ser traducidos y utilizados a través de los lenguajes seleccionados. A veces la traducción de un concepto desde un lenguaje a otro no es posible o no es fácil de realizar y en algunos casos conseguir la traducción puede significar pérdida de información.

=== Soporte estandarizado para la interoperabilidad
Es importante que se tenga en cuenta la existencia del soporte estandarizado para la interoperabilidad entre los lenguajes seleccionados. Esto se debe a que si la interoperabilidad entre los lenguajes utilizados no se encuentra estandarizada, se deberá recurrir a soluciones alternativas que resultan en un empeoramiento del código, afectando a características como la portabilidad. Esto ocurrió, por ejemplo, en el caso de interoperabilidad entre C y Fortran estudiado en el trabajo de Sultana et al. @sultana2016understanding.

=== Soporte basado en herramientas para la programación políglota
La presencia de herramientas que soporten la programación políglota es otro aspecto a considerar a la hora de utilizar este enfoque. Las herramientas que dan soporte al resaltado de código, al cambio de identificadores, a la navegación del código y al marcado de errores @mayer2017multi son fundamentales para que el desarrollador pueda desenvolverse de forma eficiente, siendo estas últimas de marcado de errores las más importantes ya que facilitan la detección de fallas en el software que se encuentran en la frontera entre los lenguajes y que usualmente no son detectadas por los traductores de los mismos.

=== Aumento del esfuerzo para la configuración y compilación del proyecto
Al combinar lenguajes dentro de un mismo proyecto, los desarrolladores ya no solo deben ocuparse de la configuración de las herramientas para la compilación de cada lenguaje sino que deben integrarlas en un proceso ordenado y automatizado. Por ejemplo, en el caso de proyectos que combinen C y Rust a través del mecanismo de interoperabilidad de FFI, el código escrito en el lenguaje secundario cuyas funciones son llamadas desde el código escrito en el lenguaje principal deberá ser compilado como librería previo a la compilación del código del lenguaje principal ya que esta librería tendrá que ser enlazada al momento de la compilación. Este tema se ve cubierto en detalle en el trabajo realizado por von Perponcher-Sedlnitzki y Christian @von2024integrating.

=== Motivación para la adopción
Otro elemento importante a la hora de considerar la adopción de la programación multilenguaje es el motivo por el que se quiere tomar el enfoque. Como se comentó previamente en la sección 2.2, la programación políglota presenta grandes ventajas aunque aumentando la complejidad del desarrollo y mantenimiento del sistema. Por lo anterior, es necesario tener clara la razón por la que se quiere utilizar más de un lenguaje dentro de un mismo sistema, ya que, en caso contrario, se estaría aumentando el riesgo al fracaso del proyecto sin ningún beneficio claro.

=== Tamaño del proyecto
El tamaño del proyecto es otro aspecto a considerar, si el mismo es reducido es muy probable que los problemas puedan solucionarse utilizando un solo lenguaje de programación, por lo que la programación políglota no aportaría ventajas. Por otro lado, si el proyecto es grande con un gran abanico de problemas a resolver, es más probable que puedan utilizarse múltiples lenguajes de programación para solucionarlos.

=== Conocimiento y experiencia de los desarrolladores
Un factor crucial a la hora de adoptar un enfoque políglota es el conocimiento y experiencia de los desarrolladores involucrados.  Es de vital importancia que los desarrolladores tengan un buen nivel de conocimiento y experiencia lidiando con los lenguajes seleccionados para desenvolverse con fluidez en el desarrollo del proyecto. En caso contrario, pueden ocurrir situaciones en las que algunos miembros del equipo de desarrollo solo puedan trabajar de manera limitada en el proyecto sobre aquellos módulos implementados en los lenguajes que dominan, haciendo que decaiga la productividad.

=== Rotación de personal
A medida que un proyecto de software es mantenido y perdura en el tiempo existe la posibilidad de que el equipo de desarrollo original abandone el proyecto y deban buscarse reemplazos. El uso de la programación multilenguaje provoca que la búsqueda de reemplazos sea más difícil ya que a medida que se añaden lenguajes al proyecto el conjunto de los desarrolladores con los conocimientos suficientes para mantener el código disminuye. Además, para lograr una integración de personal efectiva al proyecto es necesaria la existencia de una documentación detallada de las decisiones que se han ido tomando por el camino tales como el mecanismo de interoperabilidad seleccionado y el motivo de tal selección, los lenguajes de programación utilizados y los motivos de su selección, entre otras decisiones.

=== Fechas límite del proyecto
Las fechas límite del proyecto son otro factor relevante a tener en consideración al momento de aplicar programación multilenguaje. La programación multilenguaje puede presentar problemas ubicados en la frontera entre los lenguajes que son díficiles de solucionar si no se cuenta con el conocimiento suficiente para entender qué está produciendo el fallo y que usualmente no son detectados por los traductores de los lenguajes.


== Recomendaciones
== Resumen

= Conclusiones

#bibliography("sources.bib", style: "ieee")

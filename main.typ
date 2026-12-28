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
- Motores de desarrollo de videojuegos como Godot Engine, el cuál se encuentra desarrollado en C++ y cuyos usuarios al programar sus juegos tienen múltiples opciones de lenguajes como GDScript (propio del motor), C\# o C++.
- El navegador web en desarrollo Ladybird, construido en C++ y Rust.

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
Resumiendo, la programación políglota es un enfoque prevalente dentro del desarrollo de software moderno que permite aprovechar los lenguajes de programación para resolver los problemas para los que fueron diseñados, tratar bases de código heredadas y reutilizar código existente a cambio de una mayor complejidad en el desarrollo y mantenimiento del proyecto. Para lograr este enfoque se utilizan mecanismos de interoperabilidad variados como el FFI, IMI, EBD, entre otros mecanismos. El enfoque políglota está presente en una gran variedad de softwares actuales como las páginas web que visitamos, el kernel de linux y motores de desarrollo de videojuegos como Godot. Por último, la programación multilenguaje cuenta con desafíos que aún no se han resuelto como la falta de una terminología unificada. A continuación se encuentra el siguiente capítulo de trabajo que cubrirá los aspectos a considerar al momento de adoptar el enfoque políglota y las recomendaciones que realizamos al respecto.

#pagebreak()

= Adopción del enfoque políglota
== Aspectos a considerar
@sultana2016understanding
@von2024integrating


== Recomendaciones
== Resumen

= Conclusiones

#bibliography("sources.bib", style: "ieee")

#import "settings.typ": settings
#show: settings

#outline()

#pagebreak()
#set page(numbering: "1", number-align: right)

= Introducción
La programación políglota (también encontrada en la literatura como programación multilenguaje @fjeldberg2008polyglot, composición de lenguajes @grimmer2015high o desarrollo de software multilenguaje @mayer2017multi) es una práctica dentro del desarrollo de software que consiste en la utilización de dos o más lenguajes de programación para desarrollar los componentes de un sistema. La misma opera bajo la idea de que no existe una única herramienta que resuelva eficientemente el desarrollo de software @brooks1987no y busca aumentar la productividad del desarrollador permitiendo que este: utilice el mejor lenguaje para cada requerimiento, migre gradualmente proyectos existentes de un lenguaje a otro y reuse código fuente existente @grimmer2015high.

La aparición en la literatura de la programación políglota es bastante reciente, con una de sus primeras definiciones escritas en el año 2008 en la tesis de maestría de Fjeldberg @fjeldberg2008polyglot donde se la describe como: "programar en más de un lenguaje dentro de un mismo contexto, donde el contexto es dentro de un equipo o de varios, donde la integración entre las aplicaciones resultantes requiere de conocimiento acerca de los lenguajes involucrados". Esta recencia viene acompañada de desafíos que aún no se han resuelto como la falta de unificación en la terminología, la falta de estrategias para realizar combinaciones de lenguajes, entre otros @mussbacher2024polyglot.

El objetivo de este trabajo es detallar los aspectos a tener en cuenta a la hora de utilizar la programación multilenguaje y realizar recomendaciones de cuales situaciones utilizarla y en cuales no. Para esto, se examinó la literatura relacionada a la programación políglota y se elaboró un documento en español comprendiendo el concepto, la importancia, los mecanismos por los cuáles se logra, su uso en la actualidad, los aspectos a tener en cuenta en su aplicación y las recomendaciones en base a los mismos y los desafíos que se presentan relacionados a la programación multilenguaje.

= Programación políglota
== Concepto
La programación políglota (también encontrada en la literatura como programación multilenguaje @fjeldberg2008polyglot, composición de lenguajes @grimmer2015high o desarrollo de software multilenguaje @mayer2017multi) es una práctica dentro del desarrollo de software que consiste en la utilización de dos o más lenguajes de programación para desarrollar los componentes de un sistema. La misma opera bajo la idea de que no existe una única herramienta que resuelva eficientemente el desarrollo de software @brooks1987no y busca aumentar la productividad del desarrollador permitiendo que este: utilice el mejor lenguaje para cada requerimiento, migre gradualmente proyectos existentes de un lenguaje a otro y reuse código fuente existente @grimmer2015high.

Una de las primeras definiciones académicas de programación multilenguaje apareció en 2008 en la tesis de maestría de Fjeldberg @fjeldberg2008polyglot donde se la describe como: "programar en más de un lenguaje dentro de un mismo contexto, donde el contexto es dentro de un equipo o de varios, donde la integración entre las aplicaciones resultantes requiere de conocimiento acerca de los lenguajes involucrados". Esta definición resalta la importancia de que los desarrolladores conozcan los lenguajes de programación involucrados en la integración de las aplicaciones ya que de otro modo podrían considerarse como sistemas separados que simplemente interoperan.
[COMPLETAR]

== Importancia
La programación políglota es una pŕactica importante ya que facilita la escritura de código y el mantenimiento de los programas @fjeldberg2008polyglot a los desarrolladores de software. La programación multilenguaje debe su relevancia a tres motivos principales los cuáles se describen en esta sección.

=== Sacar ventaja de las características de los lenguajes
El primer motivo de la importancia de la programación políglota es sacar ventaja de las características de los lenguajes. La programación multilenguaje permite utilizar los lenguajes cuyas características se ajusten para resolver los requerimientos de la aplicación @grimmer2015high. Utilizar lenguajes de programación adecuados para un requerimiento permite generar soluciones más simples y cortas gracias a los patrones propios del lenguaje lo que aumenta la productividad y facilita el mantenimiento de las aplicaciones @fjeldberg2008polyglot. Un ejemplo de esto podría ser el caso de que una aplicación desarrollada en un lenguaje como Java que necesita incorporar un módulo que haga procesamiento de archivos XML y en lugar de utilizar una librería de XML para cumplir con los requerimientos se utilice un lenguaje que tenga soporte nativo para XML como lo es Scala @fjeldberg2008polyglot.


=== Tratamiento de proyectos existentes
El segundo motivo de la importancia de la programación políglota es el tratamiento de proyectos existentes. Con tratamiento de proyectos existentes hacemos referencia a la utilización de programación políglota para la extensión o migración gradual de sistemas ya hechos en un lenguaje dado @grimmer2015high @malone2014interoperability. Ejemplos de esta forma de utilización de la programación multilenguaje son:
- Un ejemplo de extensión podría ser la extensión de un sistema heredado que fue programado en COBOL al que se le quiere añadir una interfaz web y cuyo equipo de desarrollo original ya no se encuentra trabajando en la organización. En este caso podría ser más rápido y/o menos costoso que el equipo actual utilice programación multilenguaje para desarrollar un puente al código COBOL en un lenguaje que conozcan y que la interfaz web interactúe con dicho puente @malone2014interoperability.
- Un ejemplo de migración gradual podría ser un sistema hecho íntegramente en Python y que el equipo de desarrollo responsable del mismo quiera migrar a un lenguaje más rápido como lo puede ser C para mejorar el rendimiento de la aplicación. Entonces para evitar el costo de reescribir todo el sistema de una vez, el equipo puede utilizar programación multilenguaje tomando de a un módulo por vez para realizar la migración del mismo hasta que no queden módulos para migrar. En caso de que la utilización del nuevo lenguaje falle, el equipo no invirtió excesivos recursos en el intento.


=== Reutilización de código
El tercer y último gran motivo de la importancia de la programación políglota es la reutilización de código fuente. La programación multilenguaje permite que los programadores accedan a una gran variedad de librerías robustas y completas de funciones que de otro modo no se encontrarían disponibles en el lenguaje que se encuentran utilizando. Ejemplo de este uso de la programación políglota es cuando un desarrollador utiliza una librería como raylib (librería orientada al desarrollo de videojuegos) desde un lenguaje que no cuenta con la misma ni con alternativas serias como puede ser Ada.

== Mecanismos de interoperabilidad
Esta sección describe algunos de los mecanismos de interoperabilidad entre lenguajes más comunes. La misma se basa en la taxonomía presentada por Li W., Li L. y Cai H. @li2022vulnerability en 2022 consistente de 4 mecanismos de interoperabilidad (FFI, IMI, EBD, HIT) a la cuál se le adiciona la utilización de máquinas virtuales (VMs).

=== Invocación de funciones foráneas (FFI)
La invocación de funciones foráneas (Foreign Function Invocation - FFI) @li2022vulnerability es una de las principales formas de establecer una interfaz entre los lenguajes de programación más populares, mediante la cual el lenguaje anfitrión proporciona una interfaz de funciones externas para adaptar su semántica y sus convenciones de invocación a las del lenguaje invitado. Un ejemplo de interoperabilidad por FFI es la invocación explícita de una función definida en un lenguaje secundario o invitado como (Rust) desde un lenguaje principal o anfitrión como C.

=== Invocación implícita (IMI)
La invocación implícita (Implicit Invocation - IMI) @li2022vulnerability es un mecanismo mediante el cual los componentes de software escritos en lenguajes diferentes interactúan de forma implícita a través de la comunicación entre procesos (Inter-Process Communication - IPC), por ejemplo, el intercambio de mensajes basado en sockets. Este mecanismo suele observarse comúnmente en sistemas distribuidos multilingües.

=== Encarnación (EBD)
La encarnación (Embodiment - EBD) @li2022vulnerability es un mecanismo en el cual los lenguajes implicados no interactúan mediante invocaciones explícitas o implícitas, sino a través de la incorporación de uno en el otro; la interacción real suele tener lugar dentro del sistema de ejecución subyacente (por ejemplo, el motor de un navegador web) que ejecuta el programa multilenguaje. Por lo general, estos lenguajes son interdependientes entre sí e incluso coexisten. Un ejemplo de EBD es la interacción entre HTML, CSS y JavaScript observada en las aplicaciones web.

=== Interacción oculta (HIT)
La interacción oculta (Hidden Interaction - HIT) @li2022vulnerability es un mecanismo en el cual no hay ningún indicio a nivel de código de conexión, ni siquiera implícita, entre los lenguajes. La interacción suele llevarse a cabo mediante el intercambio de datos externos. Por ejemplo, un componente de Python descarga datos de la web como entradas para un analizador escrito en C.

=== Máquinas virtuales (VMs)
@grimmer2015high


== Programación políglota en la actualidad
@gonzalez2023takeaways

== Aspectos a considerar al aplicar programación políglota
@fjeldberg2008polyglot
@malone2014interoperability
@sultana2016understanding
@chaudhary2025modern
@von2024integrating

== Desafíos de la programación políglota
En un trabajo de 2024 @mussbacher2024polyglot, se describen los desafíos que todavía no se han resuelto de la programación políglota, agrupándolos en desafíos técnicos, desafíos relacionados a los procesos, desafíos educativos y desafíos comunitarios. Los mismos sirven para identificar líneas de investigación relacionadas a la programación multilenguaje y se presentan a continuación.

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

= Conclusiones

#bibliography("sources.bib", style: "ieee")

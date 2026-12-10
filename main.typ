#import "settings.typ": settings
#show: settings

#outline()

#pagebreak()
#set page(numbering: "1", number-align: right)

= Introducción
La programación políglota o programación multilenguaje es una práctica dentro del desarrollo de software que consiste en la utilización de dos o más lenguajes de programación para desarrollar los componentes de un sistema. La misma opera bajo la idea de que no existe una única herramienta que resuelva eficientemente el desarrollo de software @brooks1987no y busca aumentar la productividad del desarrollador permitiendo que este: utilice el mejor lenguaje para cada requerimiento, migre gradualmente proyectos existentes de un lenguaje a otro y reuse código fuente existente @grimmer2015high.

La aparición formal de la programación políglota es bastante reciente, con una de sus primeras definiciones escritas en el año 2008 en la tesis de maestría de Fjeldberg @fjeldberg2008polyglot donde se la describe como: "programar en más de un lenguaje dentro de un mismo contexto, donde el contexto es dentro de un equipo o de varios, donde la integración entre las aplicaciones resultantes requiere de conocimiento acerca de los lenguajes involucrados". Esta recencia viene acompañada de desafíos que aún no se han resuelto como la falta de unificación en la terminología, la falta de estrategias para realizar combinaciones de lenguajes, entre otros @mussbacher2024polyglot.

El objetivo de este trabajo es examinar la literatura relacionada a la programación políglota y elaborar un documento en español sobre el tema, comprendiendo el concepto, la importancia, los mecanismos por los cuáles se logra, su uso en la actualidad, los aspectos a tener en cuenta en su aplicación y los desafíos que se presentan relacionados a la misma. [Hacer énfasis en el detalle de los aspectos a tener en cuenta]

= Programación políglota
== Concepto
@brooks1987no
@fjeldberg2008polyglot


== Importancia
@fjeldberg2008polyglot
@malone2014interoperability
@grimmer2015high

== Mecanismos de interoperabilidad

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
@mussbacher2024polyglot

= Conclusiones

#bibliography("sources.bib", style: "ieee")

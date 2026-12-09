# Auditoría visual — SB Estudio

Dec 9, 2026 · @Onze

## Resumen

El sitio tiene una base sólida de paleta, tipografía y texto, pero no muestra el moodboard que presenta como su método, y la vista de proyecto es una plantilla con galerías vacías.

Tres prioridades:

1. **Hacer visible el moodboard.** Hoy aparece solo como texto y como cuatro recuadros sin imagen (Color, Textura, Material, Referencia).
2. **Rediseñar la entrada a proyectos.** Al abrir uno se ve una foto recortada, texto en columnas angostas y recuadros de relleno, sin dirección web propia por proyecto.
3. **Retirar lo que no debe estar publicado.** El widget de comentarios, los recuadros vacíos, la falta de menú en móvil y una portada de 360 px de ancho.

## Lo que ya funciona

Hay cinco decisiones acertadas que conviene conservar tal cual.

- **Paleta cálida y coherente.** Crema #F3EBDD de fondo, bordó #5C1A26, oliva #6B6E47, arena #E2CFB3 y chocolate #2B1A17 para el texto. Los dos bloques en bordó (Proceso y Contacto) marcan el ritmo de la página.
- **Tipografía con carácter.** Gloock, una serif de alto contraste, en los títulos (el H1 mide 72 px) y Hanken Grotesk en el texto. El par se siente editorial y no genérico.
- **Hero que se abre con el scroll.** Las fotos del hero crecen al bajar; es la mejor idea del sitio y la base para construir el concepto del tablero.
- **Voz propia en el texto.** “Espacios serenos, hechos para quedarse” y “soy yo quien te recibe en la primera visita” generan confianza y diferencian.
- **Cierre de marca.** El monograma SB gigante en el pie y el “Siguiente proyecto” al final de cada ficha invitan a seguir recorriendo. Las fotos pesan entre 17 y 582 KB, sin problema de carga.

## Hallazgos

La tabla ordena los problemas de mayor a menor gravedad; la evidencia sale de lo medido y visto en el sitio publicado.

| # | Hallazgo | Evidencia | Gravedad |
| --- | --- | --- | --- |
| 1 | El moodboard no se ve | Se nombra en “Detrás de SB” y en el paso 02 de Proceso, pero las cuatro piezas (Color, Textura, Material, Referencia) no tienen imagen. En el hero, los recuadros llamados “Detalle material” y “Objeto” muestran una cocina y una fachada. | Alta |
| 2 | Los proyectos no tienen página propia | Al abrir Casa Alameda la dirección sigue siendo la raíz, sin hash, y el historial no cambia: no se puede compartir un proyecto y “Atrás” saca del sitio. | Alta |
| 3 | La vista de proyecto está vacía y es genérica | Galería con tres recuadros de relleno (“Galería — imagen 1”, “detalle”, “vista general”); foto a pantalla completa recortada; ficha técnica relegada al borde derecho; textos en columnas angostas con mucho aire muerto. | Alta |
| 4 | Widget de comentarios visible para todos | “Comentarios (0)” y “Dejar comentario” flotan sobre cada pantalla y el panel incluye “Exportar JSON”. En móvil tapan contenido. | Alta |
| 5 | Sin navegación en móvil | A 375 px la cabecera muestra solo el logo y “Reservar consulta”; no hay botón de menú. | Alta |
| 6 | Fotografía sin tratamiento común | Concreto gris (Casa Alameda), madera cálida (Lumen), ladrillo (Café Ocre) y cocina clara (Nogal) no dialogan con la paleta cálida que promete el texto. | Media |
| 7 | Portada de Café Ocre en baja resolución | El archivo mide 360 × 266 px y se muestra a unos 335 × 447 px en móvil. Las demás portadas miden entre 1.500 y 2.000 px de ancho. | Media |
| 8 | Retrato informal | La foto de “Detrás de SB” es una selfie en espejo con el teléfono a la vista; baja el nivel del resto del sitio. | Media |
| 9 | El hero arranca vacío | En la primera captura tras cargar, las fotos son recuadros beige planos hasta que llegan las imágenes; no hay versión borrosa previa. | Media |
| 10 | Metadatos ausentes | Sin título de página, sin descripción, sin atributo de idioma, sin atributo alt en los componentes de imagen y sin imagen para compartir en redes. | Media |
| 11 | “← Todos los proyectos” se parte en tres líneas | La columna de la vista de proyecto en escritorio es demasiado angosta para el enlace. | Baja |
| 12 | Áreas táctiles pequeñas | Logo de 34 × 30 px, correo e Instagram de 21 px de alto y cierre del panel de comentarios de 24 × 36 px; lo recomendable son 44 px. | Baja |

## Dirección creativa: el sitio como tablero

SB no vende fotos de casas terminadas: vende un método que empieza con un tablero. La propuesta es que todo el sitio se comporte como uno, con piezas apoyadas sobre una mesa, cartas de muestra, etiquetas y un orden que se arma mientras se hace scroll.

1. **Hero: de mesa de trabajo a proyecto.** Reemplazar el collage de tres fotos por un tablero de 7 a 9 piezas de distinto tamaño: una foto grande, muestras de madera y lino, chips de color con nombre (“Bordó vino”, “Crema lino”), un recorte de referencia y una nota a mano. Las piezas van rotadas ±2° con sombra suave. Al bajar se enderezan y se ordenan en la cuadrícula de Casa Alameda; el gesto de scroll ya existe, cambia el contenido.
2. **Cartas de muestra como lenguaje de interfaz.** Etiquetas de muestrario con código y nombre (“MAD-01 · Roble natural”, “TEX-03 · Lino crudo”). Los chips de materiales de cada proyecto (hoy Roble natural, Calcáreo restaurado, Lino, Microcemento) pasan a ser muestras con un recorte real de textura.
3. **La paleta del sitio, a la vista.** Crema, bordó, oliva y arena ya forman un moodboard. Mostrarlos con nombre en una tira de chips en el pie o en el hero declara que el sitio entero fue diseñado como un proyecto.
4. **Proceso que se arma solo.** En la sección bordó, el scroll coloca el tablero pieza por pieza: la nota de la visita, los colores, los materiales, el plano. Los cuatro recuadros vacíos de hoy (Color, Textura, Material, Referencia) son las primeras cuatro piezas, y cada una se da vuelta al tocarla para explicar la decisión.
5. **Monograma SB hecho de materiales.** El SB gigante del pie se rellena con texturas (roble, lino, travertino, microcemento) que cambian al pasar el mouse o al tocar. Se construye con texto recortado por imagen o una máscara SVG y deja una firma memorable.
6. **Cursor cuentagotas.** Sobre las fotos, el cursor se vuelve un chip que toma el color de la zona y muestra su nombre (“Ocre 04”). Se calcula en el navegador porque las imágenes están en el mismo dominio; en móvil, tocar la foto muestra su paleta.
7. **Capa de anotaciones.** Notas breves en tipografía monoespaciada sobre las fotos de proyecto (“luz de tarde, 17 h”, “ref. 04 — travertino”), como notas al margen del tablero. Suma una tercera fuente solo para esta capa, por ejemplo DM Mono, sin tocar Gloock ni Hanken Grotesk.

Para que no se vea recargado: una sola animación protagonista por pantalla, rotaciones de ±2°, fondo crema constante y respeto por la preferencia de movimiento reducido del sistema.

## Rediseño de la entrada a proyectos

Hoy abrir un proyecto es ver una foto recortada y una plantilla; la propuesta es que cada proyecto cuente cómo se llegó al resultado, del tablero a la obra.

Tres razones por las que la vista actual no convence:

- No hay recorrido: el visitante ve el resultado sin entender qué decidió SB.
- Todos los proyectos comparten la misma plantilla y ninguno tiene dirección propia.
- Con la galería vacía y la foto inicial recortada, la página queda sin imagen que la sostenga.

### Tres conceptos

**A. El tablero se despliega (recomendado).** Al tocar una tarjeta, la portada se encoge y pasa a ser una pieza de un tablero que se arma alrededor: paleta del proyecto, 4 a 6 muestras de material, un recorte de referencia y un croquis. Después, el scroll lleva al resultado. Se construye con la API de View Transitions o una animación compartida de la imagen, y una ruta propia por proyecto.

**B. Carpeta de proyecto.** El proyecto se abre como una carpeta con pestañas (Encargo, Tablero, Plano, Resultado) y un recorrido horizontal. Reduce el scroll vertical y da sensación de objeto, pero en móvil las pestañas y el scroll horizontal compiten con el gesto natural.

**C. Recorrido por ambientes.** La página se ordena por ambiente (cocina, estar, patio), cada uno con su foto grande, su juego de materiales y una frase sobre la decisión. Es lo más rápido de construir y muestra criterio, pero es lo menos ligado al moodboard.

| Concepto | Refuerza el moodboard | Esfuerzo | Riesgo principal |
| --- | --- | --- | --- |
| A. El tablero se despliega | Muy alto | Alto | Exige material real de cada proyecto |
| B. Carpeta de proyecto | Medio | Medio-alto | Navegación en móvil |
| C. Recorrido por ambientes | Bajo | Bajo | Se parece a una página de estudio estándar |

**Recomendación:** A como base, tomando de C las “decisiones” por ambiente. Muestra proceso y criterio, que es lo que más necesita probar una estudiante frente a un cliente.

### Estructura del concepto A

1. **Apertura.** La portada se transforma en la pieza principal del tablero. A la izquierda queda una ficha fija con nombre, ubicación, año, superficie, alcance y una tira de 5 chips de color.
2. **El encargo.** Dos líneas de texto junto a un plano o croquis, no una columna sola.
3. **El tablero.** Paleta y materiales, cada muestra con su nombre y el ambiente donde se usó.
4. **Decisiones.** Tres frases del tipo “Por qué roble: calidez sin ruido visual”, cada una junto a una foto.
5. **Resultado.** Mosaico editorial de fotos de distinto tamaño y, en reformas, un antes/después deslizable.
6. **Siguiente proyecto.** Título grande y la tira de color del próximo.

Sea cual sea el concepto, hay cuatro mínimos: ruta propia por proyecto (por ejemplo /proyectos/casa-alameda), título y descripción por proyecto, un enlace de vuelta que no se parta en líneas y ningún recuadro de imagen vacío.

## Sección “¿De qué forma puedo ayudarte?”

Esta sección va justo después de “01 · Enfoque” y antes de Proyectos, y reemplaza a Servicios en lugar de sumarse a ella. Responde a quienes creen que el interiorismo es solo decoración.

Quien parte de esa idea mira la galería de Proyectos como “casas lindas”. Si antes lee qué hay detrás, las mismas fotos pasan a ser la prueba. El Enfoque ya plantea la idea (“no solo en cómo se ve”) y esta sección la desarrolla.

### Cómo armarla

1. **Título y una línea que corrija la idea.** “¿De qué forma puedo ayudarte?”, con una frase como “Decorar es una parte. Antes vienen la distribución, la luz, los materiales y el presupuesto.”
2. **Tarjetas tipo muestra, escritas desde la situación del cliente y no desde el servicio.** Al tocar una, se da vuelta y muestra qué hace SB en concreto. Los tres servicios actuales se mantienen; cambia cómo se presentan.
3. **Una pieza visual que lo demuestre: la foto con notas.** Una foto de Casa Alameda con puntos señalados y una nota en cada uno, tomadas del texto actual del proyecto: cocina, comedor y estar unificados en un ambiente abierto al patio; carpintería de roble a medida con guardado en todo el perímetro; pisos calcáreos originales restaurados. La versión más ambiciosa muestra el mismo ambiente en tres capas (foto, plano y esquema de luces) con un selector.

| Situación del cliente | Servicio | Detrás de la tarjeta |
| --- | --- | --- |
| Tengo un espacio y no sé por dónde empezar | Asesoría y styling | Una o dos sesiones para ordenar ideas y definir paleta, mobiliario y objetos |
| Voy a reformar y no quiero equivocarme | Reformas | Cocinas, baños y renovaciones parciales con documentación técnica y seguimiento de obra |
| Mi casa es linda pero no funciona | Interiorismo integral | Circulaciones y guardado replanteados con plano y medidas antes de elegir mobiliario (redacción propuesta) |
| Quiero resolverlo todo de punta a punta | Interiorismo integral | Proyecto completo: distribución, materiales, iluminación, mobiliario a medida y dirección de obra |

### Refuerzos de bajo costo

- En cada tarjeta de proyecto, una línea con lo que se hizo (por ejemplo “Distribución · Carpintería · Dirección de obra”).
- En el formulario de contacto, una opción “No sé bien qué necesito” junto a Vivienda, Comercial, Reforma y Asesoría.

### Material que falta

Para la foto con notas alcanza con una foto grande de Casa Alameda en buena resolución. La versión con capas necesita además el plano y el esquema de luces del proyecto.

## Material que tiene que producir SB

El tablero solo funciona con piezas reales; con 12 a 15 piezas sueltas (texturas, objetos, chips) alcanza para armar el hero y el pie, y el resto se produce por proyecto.

| Pieza | Qué es | Cantidad por proyecto | Cómo conseguirla |
| --- | --- | --- | --- |
| Fotos de materiales | Primer plano de cada muestra (madera, tela, baldosa, pintura) sobre fondo neutro | 4 a 6 | Celular, de día, desde arriba y con luz de ventana |
| Chips de color | Cuadrados con el color y su nombre | 4 a 5 | Tomarlos de las fotos finales o de la carta de pintura |
| Referencias | Imágenes que inspiraron el proyecto | 2 a 3 | Solo propias o con permiso de su autor; no publicar capturas ajenas |
| Croquis o plano | Plano a mano o exportado, con cotas | 1 | Escaneo o foto cenital |
| Antes y después | Misma toma antes y después, en reformas | 1 a 2 | Marcar la posición del trípode antes de empezar |
| Retrato | SB trabajando en un espacio, con luz natural | 1 en total | Que la tome otra persona |
| Portada de Café Ocre | Foto de al menos 1.600 px de ancho | 1 | Reemplaza la de 360 px |

## Plan de ejecución

Los primeros siete cambios son rápidos y dejan el sitio presentable; los cambios grandes dependen de tener el material de la sección anterior.

| Orden | Acción | Impacto | Esfuerzo |
| --- | --- | --- | --- |
| 1 | Quitar el widget de comentarios y el botón “Exportar JSON” de la versión publicada | Alto | Bajo |
| 2 | Ocultar o completar las galerías y los cuatro recuadros del moodboard; no publicar recuadros vacíos | Alto | Bajo |
| 3 | Agregar menú en móvil (botón en la cabecera y panel con las secciones) | Alto | Bajo |
| 4 | Corregir “← Todos los proyectos” para que no se parta | Bajo | Bajo |
| 5 | Título, descripción, idioma es-AR, texto alternativo e imagen para compartir | Medio | Bajo |
| 6 | Reemplazar la portada de Café Ocre y el retrato | Medio | Bajo |
| 7 | Mostrar el color promedio de cada foto del hero mientras carga, en lugar de beige plano | Medio | Bajo |
| 8 | Ruta propia por proyecto, con el botón Atrás funcionando | Alto | Medio |
| 9 | Tratamiento de color común para todas las fotos (mismo balance de blancos y calidez) | Medio | Medio |
| 10 | Hero como tablero | Alto | Alto |
| 11 | Vista de proyecto “El tablero se despliega” | Alto | Alto |
| 12 | Proceso interactivo, monograma de materiales y cursor cuentagotas | Medio | Medio-alto |

## Prompts listos para pegar

Los tres textos son independientes; el primero va a Claude Code y los otros dos a Claude Design.

**1. Arreglos rápidos (Claude Code)**

```text
Trabaja sobre el sitio de SB Estudio (diseño de interiores) sin alterar el diseño actual. Haz estos cambios:
1) Quita el widget de comentarios flotante (“Comentarios” y “Dejar comentario”) y el botón “Exportar JSON” de la versión publicada.
2) En móvil (menos de 768 px) agrega un botón de menú en la cabecera que abra un panel con Proyectos, Estudio, Proceso y Reservar consulta.
3) En la vista de proyecto, evita que “← Todos los proyectos” se parta en varias líneas (white-space: nowrap y una columna más ancha).
4) Oculta cualquier recuadro de imagen sin src (galerías y moodboard) hasta que tenga imagen.
5) Agrega title, meta description, lang="es-AR", alt en las imágenes y las etiquetas og:title, og:description y og:image.
6) Mientras cargan las fotos del hero, muestra el color promedio de cada una en lugar del beige plano.
7) Dale a cada proyecto una ruta propia (por ejemplo /proyectos/casa-alameda) con la History API, de modo que Atrás vuelva al listado y la URL se pueda compartir.
Al terminar, resume los archivos modificados.
```

**2. Hero como tablero (Claude Design)**

```text
Rediseña el hero de SB Estudio (diseño de interiores). Concepto: “el tablero”. Mantén el título “Espacios serenos, hechos para quedarse.” en Gloock y el texto en Hanken Grotesk. Paleta: crema #F3EBDD (fondo), bordó #5C1A26, oliva #6B6E47, arena #E2CFB3, chocolate #2B1A17.
Reemplaza el collage de tres fotos por un tablero de moodboard de 8 piezas de distinto tamaño sobre fondo crema: una foto grande de ambiente, dos muestras de material (madera y lino) como recortes con textura, tres chips de color con nombre (“Bordó vino”, “Oliva seco”, “Arena tostada”), un recorte de referencia y una etiqueta de muestrario (“MAD-01 · Roble natural”).
Las piezas van levemente rotadas (±2°), con sombra suave y borde de papel. Con el scroll se enderezan y se alinean en una cuadrícula ordenada, y la foto grande se abre a ancho completo como hoy. Respeta prefers-reduced-motion. Entrega escritorio y móvil (375 px) y deja las piezas como image-slot editables.
```

**3. Vista de proyecto (Claude Design)**

```text
Rediseña la vista de proyecto de SB Estudio con el concepto “El tablero se despliega”. Estructura:
1) Apertura: la portada se encoge y se convierte en una pieza de un tablero; a la izquierda, una ficha fija con nombre, ubicación, año, superficie, alcance y una tira de 5 chips de color.
2) El encargo: dos líneas de texto junto a un croquis o plano.
3) El tablero: muestras de material con su nombre y el ambiente donde se usaron (por ejemplo, Roble natural — carpintería de la cocina).
4) Decisiones: tres frases cortas del tipo “Por qué roble: calidez sin ruido visual”, cada una junto a una foto.
5) Resultado: mosaico editorial de fotos de distinto tamaño, con antes/después deslizable en reformas.
6) Siguiente proyecto: título grande y la tira de color del próximo.
Mismas fuentes y paleta que el sitio (Gloock, Hanken Grotesk; crema, bordó, oliva, arena). Cada proyecto tiene su propia ruta. Usa Casa Alameda de ejemplo: vivienda unifamiliar, Buenos Aires, 2025, 220 m², alcance integral; materiales roble natural, calcáreo restaurado, lino y microcemento. Sin recuadros vacíos: si falta una imagen, oculta el bloque.
```

## Lo que no pude verificar

La auditoría cubre el sitio en escritorio y en móvil emulado a 375 px; estos puntos quedan abiertos:

- Solo abrí Casa Alameda. Los otros tres proyectos probablemente usan la misma plantilla, pero no los recorrí.
- No probé estados al pasar el mouse, no envié el formulario de contacto y no comprobé a dónde llevan las flechas de la sección Servicios.
- No medí rendimiento ni probé con lector de pantalla; lo de metadatos y texto alternativo sale de leer el HTML publicado.
- No verifiqué si las animaciones respetan la preferencia de movimiento reducido ni probé en tablet. En móvil emulado, el panel grande del hero se vio vacío en dos capturas seguidas y con imagen más abajo; conviene confirmarlo en un teléfono real.
- Las ideas de la dirección creativa son propuestas de diseño; no se probaron con visitantes.

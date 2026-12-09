# Brief para Claude Code — SB Estudio: hero, proyectos y BIM al estilo AMASR

Dec 9, 2026 · @Onze

## Objetivo y reglas generales

Este brief pide cinco cambios en sbestudio.vercel.app tomando como referencia el comportamiento de amasr.com.ar: un hero con imágenes que cambian solas, proyectos en grilla encuadrada con categorías y texto al pasar el mouse, una sección con comparador de antes y después, imágenes grandes de igual altura y una memoria descriptiva desplegable en cada proyecto.

Reglas para todo el trabajo:

- **Replicar el comportamiento, no el contenido.** No copiar textos, imágenes, logos, premios ni código de AMASR; todo el contenido es de SB.
- **Mantener la identidad de SB.** Gloock en títulos y Hanken Grotesk en texto; paleta crema #F3EBDD, bordó #5C1A26, oliva #6B6E47, arena #E2CFB3 y chocolate #2B1A17.
- **Leer el código antes de modificar.** Ubicar dónde viven el hero, la lista de proyectos, la vista de proyecto y el componente image-slot, y adaptarse a esa estructura.
- **Sin librerías nuevas salvo necesidad.** AMASR usa Slider Revolution, GSAP, Swiper y TwentyTwenty; en SB alcanza con CSS y JavaScript nativo.
- **Móvil de primera clase.** Todo lo que dependa del mouse necesita una alternativa táctil, y las animaciones respetan prefers-reduced-motion.
- **Sin recuadros vacíos.** Si falta una imagen o un texto, el bloque no se muestra.

## Punto de partida: cómo está armado SB hoy

Lo siguiente sale de inspeccionar el sitio publicado; el código fuente no estaba disponible, así que hay que confirmarlo en el repositorio.

- **Página única** con secciones de id proyectos, estudio, servicios, proceso y contacto. La cabecera tiene Proyectos, Estudio, Proceso y el botón “Reservar consulta”.
- **Hero actual:** título “Espacios serenos, hechos para quedarse.” y un collage de tres imágenes (hero-l, hero-main, hero-r) que se abre con el scroll. Es la parte que se reemplaza.
- **Imágenes:** componente web `<image-slot>` con atributos id, shape, src y placeholder. Las páginas cargan support.js, React 18 (UMD desde unpkg), react-dom e image-slot.js, y el HTML contiene variables de plantilla con llaves dobles.
- **Proyectos:** cuatro tarjetas en `#proyectos`, en dos columnas escalonadas con el título debajo de la imagen.
- **Vista de proyecto:** no tiene ruta propia; se abre dentro de la misma página y la URL no cambia. Muestra imagen a ancho completo, enlace “← Todos los proyectos”, tipo, nombre, resumen, ficha (Ubicación, Año, Superficie, Alcance), “El encargo”, “La propuesta” con chips de materiales, galería y “Siguiente proyecto”.

| Proyecto | Categoría | Ciudad · año | Portada (px) |
| --- | --- | --- | --- |
| Casa Alameda | Vivienda | Buenos Aires · 2025 | 1500 × 1000 |
| Departamento Lumen | Reforma | Rosario · 2024 | 2000 × 1500 |
| Café Ocre | Comercial | Córdoba · 2024 | 360 × 266 |
| Estudio Nogal | Oficina | Buenos Aires · 2023 | 2000 × 1500 |

La portada de Café Ocre es demasiado chica para mostrarse grande: no debe usarse en el hero y hay que reemplazarla antes de mostrarla en la grilla.

## Pieza 1 — Hero con imágenes que se mueven

El hero de AMASR es un slider a pantalla completa que rota solo entre tres proyectos; en SB reemplaza al collage actual.

### Qué hace AMASR (observado)

- Ocupa todo el ancho y el alto visible bajo la cabecera, con una foto por proyecto.
- Cambia sin intervención: cada proyecto permanece unos 4 a 5 segundos (estimado a partir de capturas sucesivas) y el ciclo vuelve al inicio.
- Abajo a la derecha muestra el nombre del proyecto en serif blanca y una línea corta con el estudio y la palabra Proyecto.
- Abajo a la izquierda hay indicadores en forma de líneas finas, junto a los sellos de premios.
- El titular del estudio no está sobre las fotos: aparece en un bloque aparte debajo del hero.

### Especificación para SB

1. **Slider a pantalla completa.** Altura 100svh menos la cabecera, ancho completo, imágenes con `object-fit: cover`. Slides: Casa Alameda, Departamento Lumen y Estudio Nogal; Café Ocre queda afuera hasta tener una portada de buena resolución. La lista sale de los datos de proyectos, no se escribe a mano.
2. **Transición.** Fundido cruzado de 1,2 s con un zoom lento (de 1,00 a 1,06) durante la permanencia; cada slide permanece 5 s. Son valores de partida ajustables, no medidos en AMASR.
3. **Título del proyecto abajo a la derecha.** Nombre en Gloock crema (24 a 28 px) y debajo “Categoría · Ciudad · Año” en Hanken Grotesk mayúscula con tracking. Todo el bloque es un enlace al proyecto.
4. **Indicadores abajo a la izquierda.** Una línea fina por slide; la activa se llena en 5 s como barra de progreso y cada línea se puede tocar para saltar a ese slide.
5. **Titular de SB sobre las fotos.** “Espacios serenos, hechos para quedarse.” en Gloock crema (56 a 72 px), alineado a la izquierda sobre los indicadores, con un degradado chocolate (55 % a 0 %) para que se lea. Es una decisión de diseño de este brief: AMASR lo pone debajo del hero.
6. **Pausa y accesibilidad.** Se pausa con el mouse encima, con el foco dentro y cuando la pestaña no está visible. Con prefers-reduced-motion no rota solo y queda el primer slide con los indicadores operativos. Un botón de pausa pequeño junto a los indicadores.
7. **Carga.** La primera imagen con prioridad alta; las demás se cargan al comenzar el primer ciclo. Mientras llega cada foto se ve arena #E2CFB3 en lugar de un beige plano.
8. **Móvil.** Misma lógica, con `object-position` por proyecto y gesto de deslizar para cambiar de slide.

Se elimina el collage actual (hero-l, hero-main, hero-r) y su animación de scroll. Si la clienta quiere conservarlo, puede mudarse a la sección Proceso.

## Pieza 2 — Proyectos en grilla, con categorías y texto al pasar el mouse

AMASR muestra los proyectos en una grilla a sangre, con todas las imágenes a la misma altura, y revela el texto solo al pasar el mouse; SB adopta esa estructura con filtro por categoría.

### Qué hace AMASR (observado)

- **Inicio:** tres tarjetas verticales iguales (unos 303 × 405 px en una ventana de 1024 px), una por categoría (Houses, Towers, Interior Design), con el nombre abajo a la izquierda en mayúscula serif blanca. Al pasar el mouse sobre estas tarjetas no vi cambios.
- **Página de categoría:** migas de pan (Arquitectura › Houses › Villas) y una grilla de borde a borde. Todas las celdas miden lo mismo de alto (328 px a 1024 px de ancho) y el ancho alterna entre 672 px (2/3) y 336 px (1/3). Las filas alternan “ancha + angosta” y “angosta + ancha”, con ≈ 1 px de separación horizontal y ≈ 8 px vertical.
- **Texto al pasar el mouse:** aparecen abajo a la izquierda, en blanco y sin recuadro, la categoría (“Arquitectura, Villas”) en mayúscula pequeña y el nombre del proyecto en serif más grande. La categoría entra deslizándose 30 px desde la derecha y el título 30 px desde la izquierda, con fundido de 0,35 s y movimiento de 0,5 s (cubic-bezier 0.22, 0.61, 0.36, 1).
- **Revelado al hacer scroll:** cada celda se descubre con un recorte (clip-path) de 1 s.
- **Cambio de categoría:** pastillas redondeadas (Mansions, Towers, Interior Design) pegadas al borde inferior de la ventana.
- Toda la celda es un enlace al proyecto.

### Especificación para SB

1. Reemplazar las dos columnas escalonadas de `#proyectos` por una grilla de 3 columnas a sangre con 6 px de separación.
2. Patrón de filas: impar “2/3 + 1/3”, par “1/3 + 2/3”. Con los cuatro proyectos actuales: Casa Alameda (ancha) + Departamento Lumen; Café Ocre + Estudio Nogal (ancha). Si queda una celda sola en la última fila, ocupa todo el ancho.
3. Todas las celdas con la misma altura de fila (ver Pieza 4).
4. En reposo la celda muestra solo la imagen. Al pasar el mouse o enfocar con teclado aparece un degradado chocolate (55 % a 0 %) en el tercio inferior y, abajo a la izquierda con 28 px de margen, la categoría (Hanken Grotesk 11 px, mayúscula, tracking 0,16 em, crema) y el nombre (Gloock 26 a 30 px, crema). La categoría entra desde la derecha y el nombre desde la izquierda, 30 px, con los tiempos de AMASR.
5. En pantallas táctiles (`hover: none`) el texto queda siempre visible con el degradado; ninguna información depende del hover.
6. Categorías: Vivienda, Reforma, Comercial y Oficina, tomadas del tipo de cada proyecto. Barra de pastillas “Todos · Vivienda · Reforma · Comercial · Oficina” sobre la grilla: la activa en bordó #5C1A26 con texto crema, las demás en arena con texto chocolate; Hanken Grotesk 12 px mayúscula, tracking 0,12 em, bordes totalmente redondeados.
7. Filtrado en la misma página, sin recargar: las celdas que no corresponden se retiran con fundido de 250 ms y las restantes se reordenan con una animación de 450 ms, reaplicando el patrón de filas. Si queda una sola, ocupa todo el ancho con la misma altura.
8. Revelado al hacer scroll (opcional): `clip-path` de abajo hacia arriba en 1 s con cubic-bezier(0.57, 0.18, 0, 0.92), escalonado 80 ms entre celdas.
9. Cada celda es un enlace con foco visible y nombre accesible “Nombre del proyecto, categoría”.
10. Responsive: desde 1024 px, 3 columnas; de 640 a 1023 px, 2 columnas iguales; por debajo de 640 px, 1 columna con celdas de altura fija.

## Pieza 3 — Sección con comparador de antes y después

AMASR tiene, bajo el titular “Implementamos BIM en cada etapa del proyecto”, un comparador con el render terminado a la izquierda y el modelo técnico a la derecha; SB incorpora el mismo mecanismo con su propio contenido.

### Qué hace AMASR (observado)

- **Estructura de arriba a abajo:** etiqueta con viñeta (“Metodologías BIM”, mayúscula pequeña), titular en dos líneas en mayúscula, un párrafo corto, un enlace “conoce más” subrayado y debajo el comparador.
- **Comparador:** casi todo el ancho del contenedor (989 × 451 px a 1024 px de ancho, proporción ≈ 2,2:1), con dos imágenes del mismo tamaño y encuadre (1024 × 466 px).
- **Manija:** línea vertical fina y círculo oscuro de 70 px (#303030) con la palabra “DRAG” en blanco. Al arrastrar de forma horizontal se revela más de una imagen o de la otra; arranca cerca del 65 %.
- Está hecho con el plugin TwentyTwenty. Las etiquetas Before y After existen en el código, pero no se ven en pantalla.

### Especificación para SB

1. **Ubicación:** entre Proyectos (02) y “Detrás de SB” (03).
2. **Bloque de texto,** alineado a la izquierda, ancho máximo 900 px: etiqueta “• El proceso” (Hanken Grotesk mayúscula 12 px, tracking 0,16 em), titular de dos líneas en Gloock (40 a 56 px), párrafo de dos líneas y enlace subrayado que lleva a `#proceso`.
3. **Texto inicial propuesto,** a aprobar por la clienta: titular “Del proyecto / al espacio habitado.”, párrafo “Cada proyecto se piensa antes de construirse. Desliza para comparar la propuesta con el resultado.”, enlace “Conoce cómo trabajo”. No copiar el texto de BIM de AMASR: BIM no figura como método declarado de SB.
4. **Comparador sin librerías:** dos imágenes apiladas del mismo tamaño; la de “antes” encima, recortada con `clip-path: inset(0 calc(100% - var(--pos)) 0 0)`, y `--pos` se actualiza con eventos de puntero.
5. **Proporción:** `aspect-ratio: 2.2 / 1` en escritorio y 4 / 3 en móvil con `object-position` fijo, al ancho del contenedor de la página y con esquinas rectas.
6. **Manija:** círculo de 72 px en bordó #5C1A26 con la palabra “ARRASTRA” en crema (Hanken Grotesk 10 px, mayúscula) y línea vertical crema de 2 px en toda la altura. Posición inicial 60 %.
7. **Etiquetas:** chips pequeños “Antes” y “Después” en las esquinas superiores, sobre crema al 85 %.
8. **Interacción:** arrastre con mouse y dedo (eventos de puntero), clic en cualquier punto mueve la manija, y teclado: la manija tiene `role="slider"`, `aria-valuemin` 0, `aria-valuemax` 100 y responde a las flechas con paso de 5 %. Con `touch-action: pan-y` el scroll vertical de la página sigue funcionando.
9. **Contenido:** dos imágenes con idéntico encuadre y tamaño (mínimo 2000 px de ancho). Opciones por orden de preferencia: antes y después real de Departamento Lumen (reforma), plano o render contra foto final de Casa Alameda, o moodboard contra resultado. Si todavía no hay un par, la sección no se muestra.

## Pieza 4 — Imágenes grandes y de la misma altura

Todas las portadas y las imágenes de galería se muestran grandes y con la misma altura de fila, recortadas con `object-fit: cover`.

1. **Altura única por variable.** `--fila-h: clamp(280px, 34vw, 520px)` en escritorio y `clamp(240px, 75vw, 420px)` en móvil. AMASR usa 328 px a 1024 px de ancho, es decir ≈ 32 vw.
2. **Mismo alto dentro de una fila.** El ancho cambia según la proporción 2/3 o 1/3; el alto nunca.
3. **Recorte con foco.** `object-fit: cover` con `object-position` configurable por imagen (por ejemplo un atributo `data-foco="50% 40%"`) para no cortar lo importante.
4. **Alcance.** Grilla de proyectos, galería dentro de cada proyecto y portada del proyecto. Cada fila de la galería sigue el mismo patrón 2/3 + 1/3.
5. **Resolución mínima de origen.** 2000 px de ancho para celdas 2/3 y para el hero; 1200 px para celdas 1/3. Usar `srcset` y `sizes` si el componente lo permite.
6. **Componente image-slot.** Revisar image-slot.js: si fuerza su propia proporción o recorte, ajustarlo o envolver el slot en un contenedor con la altura de fila.
7. **Sin saltos de layout.** Reservar el alto con la variable antes de que llegue la imagen.

## Pieza 5 — Memoria descriptiva desplegable en cada proyecto

En cada proyecto de AMASR la memoria descriptiva es un título desplegable: al tocarlo se abre el texto completo. En SB hace lo mismo, pero ubicada después de las primeras imágenes y no antes.

### Qué hace AMASR (observado)

- Bajo la fila de título y datos del proyecto (Terminado, año, superficie y ubicación, separados por líneas finas) hay una línea con una flecha → y las palabras “Memoria descriptiva”, encima de la primera imagen.
- Es un elemento `<details>` con `<summary>`. Al abrirlo, la flecha pasa a un guion y el texto, de varios párrafos largos, empuja hacia abajo las imágenes. No tiene caja ni fondo: solo texto bajo la línea.
- El resto de la página: una píldora fija abajo al centro (“Back to portfolio”) y, al final, navegación anterior / índice / siguiente.

### Especificación para SB

1. **Componente:** `<details class="memoria"><summary>Memoria descriptiva</summary>…</details>`, sin librerías y operable con teclado.
2. **Ubicación: debajo de la primera fila de imágenes de la galería,** no antes de la primera imagen. Orden de la vista de proyecto: imagen de portada, título y datos, primera fila de galería, barra “→ Memoria descriptiva”, resto de la galería y “Siguiente proyecto”. Si la galería tiene menos de tres imágenes, va después de la última, antes de “Siguiente proyecto”.
3. **Estilo de la barra:** ancho del contenedor, línea fina arriba y abajo (1 px chocolate al 20 %), 22 px de relleno vertical; Hanken Grotesk 12 a 13 px mayúscula con tracking 0,14 em; el icono → pasa a — al abrir; al pasar el mouse el texto cambia a bordó.
4. **Contenido del panel:** lo que hoy son “El encargo” y “La propuesta”, con los chips de materiales y, si existe, el texto largo de la memoria. Esas secciones dejan de mostrarse sueltas en la página. En escritorio, dos columnas (encargo a la izquierda; propuesta y materiales a la derecha); en móvil, una. Máximo 68 caracteres por línea.
5. **Apertura animada** de 400 ms (altura y fundido). Cerrada por defecto en todos los proyectos y sin recordar el estado al cambiar de proyecto.
6. **Tipografía del panel:** Hanken Grotesk 16 a 17 px, interlineado 1,65, color chocolate; títulos internos en Gloock.
7. **Datos:** un campo `memoria` por proyecto, con párrafos. Si un proyecto no lo tiene, no se muestra la barra.

### Extras de AMASR que encajan (opcionales)

- **Fila de datos:** nombre del proyecto a la izquierda y, a la derecha, Ubicación · Año · Superficie · Alcance separados por líneas verticales finas, en lugar de la tabla pálida actual.
- **Píldora fija abajo al centro** con “← Proyectos”, que además resuelve que el enlace actual “← Todos los proyectos” se parta en tres líneas.
- **Navegación anterior / índice / siguiente** al pie, junto a “Siguiente proyecto”.

## Orden de trabajo y criterios de aceptación

Conviene hacerlo en este orden, porque cada paso deja el sitio publicable.

1. Altura única y recorte de imágenes (Pieza 4).
2. Grilla de proyectos con hover y categorías (Pieza 2).
3. Memoria descriptiva desplegable en la vista de proyecto (Pieza 5).
4. Hero en movimiento (Pieza 1).
5. Sección de antes y después (Pieza 3), solo cuando exista el par de imágenes.

Criterios de aceptación:

- [ ] A 1440 px de ancho, todas las celdas de una fila de proyectos miden lo mismo de alto y no hay recuadros vacíos.
- [ ] Al pasar el mouse sobre una celda aparecen categoría y nombre con deslizamiento; con teclado (Tab) aparecen igual.
- [ ] En un dispositivo táctil, el texto de cada celda es visible sin hover.
- [ ] Los filtros muestran solo los proyectos de la categoría y reordenan la grilla sin recargar.
- [ ] En un proyecto, la memoria descriptiva aparece cerrada, debajo de la primera fila de imágenes; al tocar las palabras se abre el texto y al volver a tocar se cierra.
- [ ] El hero cambia de proyecto solo cada 5 s, se pausa con el mouse encima y no rota con movimiento reducido.
- [ ] El comparador se mueve con mouse, dedo y flechas del teclado, y arranca al 60 %.
- [ ] No se agregó ninguna librería externa, o cada una está justificada en el mensaje del cambio.
- [ ] Revisado en 1440, 1024, 768 y 375 px de ancho.

## Material que debe aportar la clienta y lo que no se verificó

Sin este material, las piezas 1, 3 y 4 quedan limitadas o no se pueden mostrar.

| Material | Para qué pieza | Requisito |
| --- | --- | --- |
| Portada nueva de Café Ocre | Hero y grilla | Al menos 2000 px de ancho |
| Fotos de galería de cada proyecto | Grilla y vista de proyecto | Mínimo 2000 px para celdas 2/3 y 1200 px para 1/3, con el mismo criterio de color |
| Par de antes y después | Comparador | Mismo encuadre y tamaño, mínimo 2000 px; lo ideal es Departamento Lumen (reforma) |
| Texto de memoria descriptiva por proyecto | Memoria desplegable | Párrafos completos; hoy solo hay “El encargo” y “La propuesta” |
| Texto de la sección de antes y después | Comparador | Aprobado por la clienta |

Lo que no se pudo verificar:

- AMASR se midió solo en una ventana de 1024 px; los valores en píxeles cambian con el ancho.
- No vi el comportamiento táctil de AMASR ni su versión móvil.
- El tipo de transición del hero (fundido, desplazamiento o zoom) no se pudo determinar; los valores de la especificación son propuestos.
- El hover en las tres tarjetas de categoría del inicio no mostró cambios en la prueba; el texto al pasar el mouse lo vi en la página de categoría Villas.
- No comprobé si la categoría activa aparece en la barra de pastillas inferior.
- Del sitio de SB solo recorrí en detalle el proyecto Casa Alameda; se asume que los otros tres tienen la misma estructura.

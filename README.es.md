![Fury's Guild Toolset](docs/images/banner.png)

# Fury's Guild Toolset

[English](README.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | **Español** | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Sitio web:** guías, vídeos y novedades. [toolset.furyous.me](https://toolset.furyous.me/addons/guild.html) (en inglés)

*Traducción automática del README en inglés. Si hay diferencias, vale el original en inglés. El addon muestra sus textos en el idioma de tu cliente del juego.*

*Esta es la guía completa. La [página de ESOUI](https://www.esoui.com/downloads/info5063.html) tiene la versión corta. Descárgalo allí o en Minion.*

**Sobre la IA:** el código de este addon se escribió con la ayuda de un asistente de programación con IA (Claude de Anthropic), a partir de mis diseños e instrucciones. Pruebo cada versión en el juego en mis propios gremios antes de publicarla, y la mantengo. Por favor, informa de cualquier problema en los comentarios.  

*Banco, lista de miembros, comerciante, reclutamiento, sorteos y eventos. Una ventana, tus reglas.*

**Videotutorial:** ¿nuevo en el conjunto de herramientas? Mira cómo funciona todo en mi vídeo. [Verlo en YouTube](https://www.youtube.com/live/Mu5XLmR2MXA) (en inglés).  

**Hecho para los líderes y oficiales que mantienen un gremio en marcha.** Vigila los bancos de tus gremios, las listas de miembros, el comerciante y la tienda del gremio, te avisa cuando algo necesita tu atención y te deja resolverlo con uno o dos clics. También te ayuda a anunciarte, reclutar, dar la bienvenida a los nuevos miembros, organizar sorteos y llenar los eventos de tu gremio a partir de las inscripciones de Discord (sesh o cualquier hoja de inscripción).  

### Tus primeros cinco minutos

1. Instala el addon y las cinco bibliotecas (mira **Lo que necesitas** más abajo), y luego inicia el juego.
2. Escribe `/fgt` en el chat y pulsa Enter. Se abre la ventana del informe.
3. La primera vez se abre también la guía **Empieza aquí**. Síguela. Cada paso tiene los interruptores reales.
4. En la guía, marca los gremios de los que te ocupas y luego activa lo que quieras.
5. Si el último paso dice que algo espera una recarga, haz clic en **Recargar para aplicar**.

### Configuración guiada: Empieza aquí

Empieza aquí es una guía corta con los interruptores reales del addon. Lo que ajustas en la guía queda ajustado de verdad. Tiene 7 pasos y lleva unos 2 minutos.

- Se abre sola la primera vez que abres la ventana del informe.
- **Atrás**, **Siguiente** y **Saltar** están abajo. **Saltar** cierra la guía para siempre, la X solo por ahora. Haz clic en un punto para ir a cualquier paso.
- Nada se activa solo. Algunos interruptores llevan la etiqueta **(recomendado)** como buena configuración inicial para un oficial, pero cada uno sigue desactivado hasta que haces clic en él.
- El primer y el último paso tienen un botón para el vídeo de introducción.
- El último paso muestra qué está activado y qué no.
- ¿La quieres otra vez? Haz clic en **Empieza aquí** junto al título de la ventana, o escribe `/fgt start`.

Los 7 pasos:

1. **Bienvenido a Fury's Guild Toolset**: Llevar un gremio da mucho trabajo. Guild Toolset vigila tus gremios para que no tengas que hacerlo tú.
2. **Elige tus gremios**: Marca los gremios que ayudas a llevar. Los avisos llegan solo de los gremios marcados.
3. **Protege el banco del gremio**: Mira quién saca demasiado del banco y quién se une solo para vaciarlo.
4. **Conoce a tus miembros**: Encuentra a los miembros que ya no aparecen. Celebra a los que se quedan.
5. **Haz crecer tu gremio**: Tres ayudas para un gremio muy activo. Activa solo las que uses.
6. **Extras prácticos**: Pequeñas ayudas que ahorran tiempo. Tómalas o déjalas.
7. **Todo listo**: Buen trabajo. Esto es lo que has activado.

No pasa nada a menos que lo actives. La degradación automática es lo único que cambia rangos.

### Saca tus datos del juego

ESO guarda los registros de tu gremio encerrados en el juego. Aquí, cada pestaña tiene un botón **Exportar / copiar**: la lista de miembros, los miembros inactivos, los avisos del banco, los saltadores, la lista de vigilancia, el historial del banco y de la lista de miembros, las semanas del comerciante y las ventas de miembros salen como texto que pegas directamente en Excel, Google Sheets o Discord.

- **Todo empieza desactivado.**  Nada funciona, avisa, registra ni envía correos hasta que lo activas, así que activas solo lo que quieres. Al actualizar, tus ajustes quedan como estaban.
- **Tú tienes el control.**  No se hace nada a un miembro sin tu clic, salvo que actives tú mismo la degradación automática o las invitaciones automáticas. Nunca expulsa ni publica en el chat por su cuenta: el texto del chat espera en el cuadro de chat a que pulses Enter, y los correos se abren esperando a que pulses Enviar, salvo que configures ese correo para enviarse automáticamente.
- **Ligero para el servidor.**  El historial del gremio llega a través de **LibHistoire**, como pide la comunidad de addons de ESO. Sin sondeos. Solo lee el historial de los gremios que marcas, así LibHistoire tiene menos que descargar.

### Lo que necesitas

Necesitas cinco bibliotecas pequeñas. Son gratis, y el addon no carga sin ellas. Busca cada una en Minion e instálala.

- **LibHistoire** (versión de AddOn 1112 o posterior), de sirinsidiator. Descarga el historial del gremio.
- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (versión 43 o posterior). Crea las páginas de ajustes.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 o posterior). Contiene el aspecto, las ventanas emergentes y las ventanas de ajustes que comparten todos los addons de Fury.
- [LibCustomMenu](https://www.esoui.com/downloads/info1146-LibCustomMenu.html) (7.3.0 o posterior), de votan. Crea los menús de clic derecho.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 o posterior), de votan, Sharlikran y Dack. Reparte el trabajo del addon para que tu juego siga fluido.

El addon está hecho para teclado y ratón. No está hecho ni probado para el modo mando.

**Opcional:** [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) muestra los recuentos de este addon en su barra y una tarjeta en su ventana (solicitudes, avisos del banco, avisos o degradaciones pendientes, miembros inactivos, jugadores vigilados, el sorteo, aniversarios y ventas del comerciante). Con su bandeja de entrada activada, los avisos de este addon también dejan ahí una línea, así puedes ponerte al día de lo que pasó mientras no estabas.

## De un vistazo

*Cada parte tiene su propia pestaña en la ventana del informe y su propia sección más abajo.*  

- **Avisos del banco:** descubre a los miembros que se llevan más de lo que permiten tus reglas. Adviérteles, degrádalos o expúlsalos desde un solo menú. Un montón devuelto entero no cuenta. La degradación automática, si la activas para un gremio, degrada en tu límite y comprueba que el juego cambió de verdad el rango.
- **Miembros e Inactivos:** toda tu lista de miembros con todo lo que muestra la del juego, más el tiempo en el gremio y el tiempo en el rango, y todos los que llevan demasiado tiempo fuera para su rango. Un botón Añadir miembro. Los miembros expulsados conservan su rango antiguo en una lista, y los que vuelven destacan para que puedas devolvérselo. Un ascenso puede enviar por correo al miembro tus reglas del banco, si lo activas.
- **Aniversarios de miembros:** a los 30, 90 o 365 días en el gremio (tu propia lista, fijada para cada gremio), una felicitación espera tu Intro en el chat del gremio.
- **Los malos:** gente que entra, vacía el banco y se va, tu lista de vigilancia en todos tus gremios, y las listas negras de tus gremios.
- **Informe del banco:** después de un robo al banco, todo lo que un miembro se llevó y devolvió, con cuándo entró y cuándo se fue, listo para copiar.
- **Historial:** el historial de gremio del juego para todos tus gremios marcados a la vez, con búsqueda, fechas, y lo que se llevaron y lo que volvió.
- **Espacio del banco, reapilar y trastos:** un aviso cuando un banco está casi lleno, un botón que junta los montones parciales, y un botón que limpia los trastos que marcaste.
- **Gremio:** las pantallas de gremio del juego en una pestaña: mensaje del día, Sobre nosotros, tu anuncio en el Buscador de gremios, y rangos y permisos.
- **Comerciante:** resultados semanales del comerciante, lo que costó de verdad cada comerciante y lo que vendió cada miembro. Las pujas son tu propia lista de comerciantes y cantidades, con una tecla para pasar al siguiente y una comprobación de que tus pujas entraron.
- **Comunicaciones:** Mensajes guardados (un menú de mensajes ya hechos para gremio, zona y susurros) con cada mensaje editado en la misma página, y Correo de gremio: ve los correos en curso, edítalos o bórralos, escribe uno nuevo, o envía los eventos de la semana con un recordatorio.
- **Reclutamiento:** hasta cinco anuncios de zona guardados, una ronda por las zonas, un marcador de las zonas y anuncios que traen miembros, un registro de cada solicitud al gremio con aceptación en un clic, invitaciones desde susurros, y bienvenidas para los nuevos miembros.
- **Sorteo:** boletos comprados con depósitos en el banco u oro enviado por correo (o regalados), números que nunca se mueven, un sorteo al azar con espectáculo en pantalla, y los ganadores listos para publicar.
- **Eventos:** lee las inscripciones de Discord (sesh o cualquier hoja), ve quién se presentó, llena los huecos vacíos, anuncia el grupo en el Buscador de grupo, y copia la alineación para ESO Logs.
- **Calendario:** tu calendario de sesh como cuadrícula mensual con detalles al pasar el ratón y al hacer clic, Esta noche en el chat del gremio, Copiar para Discord, el Mensaje del día y el correo de gremio semanal a partir de él. El ayudante de calendario de [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programa gratuito para Windows, lee sesh cada 15 minutos; pegar sigue funcionando sin él.
- **Command Center:** opcional: [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) muestra los contadores de este addon en su tira y una tarjeta en su ventana.

## Primeros pasos

1. Instala las cinco bibliotecas (mira **Lo que necesitas** más arriba). El addon no carga sin ellas.
2. Inicia sesión y escribe `/fgt`. La primera vez, la guía **Empieza aquí** se abre con la ventana. Más tarde: haz clic en **Empieza aquí** junto al título de la ventana, o escribe `/fgt start`.
3. En la guía, marca los gremios de los que te ocupas. Los avisos del banco, de saltadores, de inactividad y de espacio del banco solo ocurren en ellos.
4. Activa las funciones que quieras, unas pocas cada vez. Deja el ratón sobre una para ver lo que hace.
5. En los pasos **Detectar robos en el banco** y **Quién dejó de entrar**, elige un gremio y ajusta lo básico: los niveles de aviso y degradación del banco, y los días desconectado para cada rango. Las reglas completas de cada gremio están en la página de ajustes Reglas del gremio. **Copiar reglas de** da a un gremio las mismas reglas que otro con un clic.
6. Configura LibHistoire para que descargue solo el historial que usas (mira **Configurar LibHistoire** más abajo). El último paso de la guía remite aquí.
7. Al final, si algo espera una recarga, haz clic en **Recargar para aplicar** (pregunta primero). Cerrar los ajustes de Guild Toolset con un cambio así también pregunta.
8. Cada función tiene su propia pestaña. Una pestaña que aún no tiene nada que mostrar te dice para qué sirve, y su botón **Configurar** abre los ajustes de esa función.

Cada opción de la guía está también en los ajustes de Guild Toolset (`/fgtsettings`), con todos los detalles.

## Configurar LibHistoire

**LibHistoire** (de sirinsidiator) descarga el historial del gremio para cada addon que lo usa. De entrada descarga cada gremio y categoría que algún addon lee, y cada petición al servidor puede tardar minutos. Dile que descargue solo lo que usas y el historial que te importa se mantendrá al día mucho más rápido. Es recomendable, no obligatorio.  

1. Abre la ventana de Gremio del juego (**G**) y su **Historial**. La ventana de estado de LibHistoire se abre al lado: tus gremios arriba, las categorías del historial del gremio seleccionado debajo.
2. Haz clic en un gremio en la ventana de LibHistoire, luego en el icono del engranaje al final derecho de la fila de una categoría y luego en **Request Mode**. **Automatic**: descarga mientras un addon lee esa categoría. **Force off**: nunca descarga. **Force on**: siempre descarga, aunque ningún addon la lea (no hace falta para este Toolset).
3. En los gremios de los que te ocupas (los que marcaste en la guía Empieza aquí), deja **Lista de miembros**, **Objetos del banco**, **Oro del banco** y **Comerciante** en **Automatic**. El Toolset lee estas cuatro: Lista de miembros para Miembros e Inactivos, fechas de ingreso, bienvenidas, saltadores y aniversarios de miembros; Objetos del banco y Oro del banco para los avisos del banco, la degradación automática y el registro del historial; Oro del banco para el sorteo; Comerciante para las pestañas Comerciante y Ventas de miembros.
4. Pon **Desbloqueos**, **Personalización** y **Guerra de Alianzas** en **Force off**. El Toolset solo las lee cuando eliges esa categoría en la pestaña Historial (la lista **Todos** las deja fuera), y con Force off esas vistas muestran lo que LibHistoire ya ha guardado.
5. En los gremios de los que no te ocupas, pon cada categoría en **Force off**, salvo que otro addon tuyo la necesite (un addon que sigue los precios puede leer **Comerciante** en tus gremios de comercio). El Toolset no lee ningún historial en un gremio que no has marcado, así que nunca se lo pide a LibHistoire.
6. LibHistoire guarda estas opciones **para cada cuenta**. Hazlo una vez en cada cuenta con la que juegues.
7. **Ponerse al día:** las categorías en Automatic se ponen al día solas tras un tiempo fuera (tras un descanso largo puede tardar un rato; la ventana de LibHistoire muestra cuánto lleva). Una categoría en **Force off** no recibe historial nuevo; lo indica un ojo tachado junto a su nombre en la ventana de LibHistoire. Vuelve a ponerla en **Automatic** cuando la quieras otra vez, y se pone al día sola.

## Cómo orientarte

**La ventana del informe**

- Las pestañas están agrupadas por tarea: la fila de arriba es el gremio, tu gente y tu comerciante (Gremio, Miembros, Inactivos, Reclutar, Eventos, Sorteo, Comerciante), la fila de abajo es el banco y las comunicaciones (Banco, Los malos, Historial, Comunicaciones).
- Una pestaña cuya función está desactivada tiene el nombre atenuado. Ábrela para ver lo que hace y un botón **Configurar** que abre los ajustes de esa función.
- **Haz clic derecho en cualquier fila** para ver lo que puedes hacer con ella: susurrar, enviar correo, fijar rango, expulsar, descartar y más. La línea de arriba de cada pestaña te lo recuerda.
- En cada pestaña, el menú de clic derecho de un miembro termina con **Expulsar** y **Expulsar y lista negra** cuando está en tu gremio, puedes expulsar miembros y su rango está por debajo del tuyo. Si no es miembro, tienes **Lista negra en (gremio)** para cada gremio cuya lista negra puedes cambiar. Ambos preguntan primero. Si está en más de uno de tus gremios, cada gremio tiene su propia línea.
- Para copiar el @nombre de alguien, haz clic derecho en su fila > **Copiar @name**. El nombre aparece seleccionado en una ventana pequeña; pulsa Ctrl+C.
- Clic derecho en la fila de un miembro > **Viajar a @name** te lleva hasta él (como Viajar al jugador del juego), y **Visitar @name (residencia principal)** te lleva a su casa principal. Pasa el ratón por una opción del menú para ver lo que hace.
- **Pasa el ratón** por cualquier botón, pestaña, encabezado de columna o fila para ver un consejo corto o todos los detalles.
- Los iconos pequeños de la barra de título son tus otros addons de Fury: clic izquierdo en uno para abrir ese addon, clic derecho para sus ajustes.
- Haz clic en un encabezado de columna para ordenar, y otra vez para invertir. Las pestañas con cuadro de búsqueda tienen una X pequeña para vaciarlo.
- Los desplegables Gremio y Rango admiten varias marcas. En Miembros, Los malos y Solicitudes, Ctrl+clic o Mayús+clic elige varias filas; el botón **N seleccionados** actúa sobre todas ellas (pregunta primero, una a una).
- **Exportar / copiar** copia con tabulaciones entre las columnas, así una hoja de cálculo lo divide en columnas por sí sola.
- El engranaje de arriba a la derecha abre los ajustes de la pestaña en la que estás (por ejemplo, la página Mensajes guardados en la pestaña Comunicaciones, la página Reglas del gremio en Miembros). Las pestañas sin ajustes propios abren la página principal.

**Las páginas de ajustes**

- Esc > Ajustes > Complementos, o `/fgtsettings`. Hay seis páginas, todas empiezan por "Fury's Guild Toolset":
- **Fury's Guild Toolset** (página principal): cuatro grupos de cuadros. Configurar primero (1. Gremios de los que recibir avisos, 2. Primera lectura y nueva revisión), Banco, Miembros y comerciante, y Páginas propias, con un botón que abre cada una de las otras páginas.
- **- Guild rules** (Reglas del gremio)**:** un cuadro **Reglas de (gremio)** para cada gremio marcado, con las mismas diez partes numeradas en cada cuadro, y Revisar avisos arriba.
- **- Recruiting**, **- Raffle**, **- Events** y **- Mensajes guardados:** todo lo de esas funciones (reclutamiento, sorteo, eventos y mensajes guardados).

**Comandos**

Los nombres antiguos (`/gt`, `/gtsettings`, `/crier`) siguen funcionando.

- `/fgt`: abrir o cerrar la ventana del informe.
- `/fgt start`: abrir la guía Empieza aquí.
- `/fgt guild, bank, badguys, history, members, inactive, trader, sales, auto, recruit, raffle, events, crier`: abrir esa pestaña.
- `/fgtsettings` (o `/fgt settings`): abrir los ajustes.
- `/fgt report @name`: abrir el informe del banco de ese miembro.
- `/fgt tour`: iniciar o detener la ruta de reclutamiento por zonas.
- `/fgt raffle add @name 3 (reason)` y `/fgt raffle remove @name 3`: cambiar a mano los boletos de sorteo de alguien.
- `/fgt congrats`: poner en el chat la siguiente felicitación de aniversario de un miembro.
- `/fcrier`: el menú de mensajes guardados. `/fcrier next` publica el siguiente mensaje, `/fcrier reset` reinicia la rotación.
- `/fgt status`: cuánto historial se ha cargado por gremio, y quiénes más retiran. `/fgt guilds`: qué gremios tienen avisos activados.
- `/fgt reset`: reconstruir los avisos a partir del historial registrado con tus ajustes actuales (lo que ya hiciste se conserva). `/fgt reset full`: borrar el registro y los totales del comerciante y volver a descargar el periodo hacia atrás (los ajustes y la lista de vigilancia se conservan; pregunta primero, porque recarga la interfaz).

**Asignación de teclas**

- Pulsa Esc, haz clic en **Controles** y luego en **Fury's Addons**. Bajo **Fury's Guild Toolset** hay 12 teclas: abrir o cerrar la ventana del informe, abrir o cerrar el menú de mensajes, publicar el siguiente mensaje guardado, poner el anuncio de zona en el chat, iniciar o detener la ruta por zonas, viajar a la siguiente zona lista, cambiar al siguiente anuncio guardado, poner la siguiente felicitación de aniversario en el chat, viajar al siguiente comerciante de tu lista, reagrupar el banco del gremio, sacar la basura marcada del banco del gremio, y desmantelar la basura del banco del gremio en una estación de artesanía.

## Pestaña Gremio

*El gremio en conjunto, como las pantallas de inicio del gremio, anuncio del gremio y rangos del juego. Un gremio cada vez (desplegable Gremio).*

- **Vista: Sobre nosotros y mensaje del día:** lee y edita el mensaje del día y Sobre nosotros. **Guardar** pregunta primero. **Publicar mensaje del día en el chat del gremio** lo pone en el cuadro de chat para que lo envíes. Una línea muestra los miembros, el comerciante, la fortaleza reclamada y las solicitudes pendientes. Con una fortaleza reclamada, **Renunciar a la fortaleza** abre la confirmación propia del juego.
- **Vista: Anuncio en el buscador de gremios:** cada campo de la pantalla de anuncio del gremio del juego (anunciado o no, enfoque, actividades, roles, personalidad, idioma, PC mínimo, horas de juego, titular, mensaje de reclutamiento). **Guardar anuncio** pregunta primero y lo guarda todo a la vez. **Copiar anuncio de** rellena el formulario a partir de otro de tus gremios. **Poner enlace del gremio en el chat** añade el enlace del buscador de gremios del juego en el que se puede hacer clic.
- **Vista: Rangos y permisos:** elige un rango en el desplegable **Rango** para ver cada permiso que tiene, cada uno con una casilla. Haz clic en un permiso para activarlo o desactivarlo para ese rango. **Editar rango** renombra el rango, cambia su icono, lo mueve, añade un rango debajo o lo borra si nadie lo tiene. Cada cambio pregunta primero y luego guarda todos los rangos a la vez, como el juego. **Exportar / copiar** da cada rango frente a cada permiso.
- Cada parte necesita el mismo permiso de rango que en el juego (editar el mensaje del día, editar Sobre nosotros, editar el reclutamiento, editar los permisos del gremio, liberar recursos de AvA). Sin él, los cuadros son de solo lectura.
- También nuevo en otras pestañas: las filas de Los malos tienen **Editar nota de lista negra** y **Quitar de la lista negra**; Reclutar > Solicitudes tiene **Cancelar invitación** en las invitaciones aún sin respuesta; Miembros tiene **Hacer jefe del gremio** para el jefe del gremio, sobre alguien un rango por debajo (pregunta dos veces).
- Comunicaciones > Correo de gremio tiene un desplegable **Vista**: **Correos activos** (cada correo de gremio aún en circulación, con Leer, Editar, Copiar y Borrar en cada fila), **Crear un mensaje nuevo** (escribe y envía cualquier correo de gremio a los rangos que elijas) y **Eventos semanales** (el correo del calendario de sesh). **Editar** abre un correo enviado; **Reemplazar correo** envía después el cambiado y borra el antiguo, porque el juego no puede cambiar un correo ya enviado. Todos lo reciben como un correo nuevo.

## Avisos del banco

*Detecta a los miembros que retiran del banco del gremio más de lo que permiten tus reglas.*  

**Actívalo**

- En los ajustes de Guild Toolset, marca tus gremios en **Gremios de los que recibir avisos** y activa **Avisos del banco > Activar avisos del banco**, y recarga. (La guía Empieza aquí tiene los mismos interruptores.)
- En la página **Reglas del gremio**, fija los límites de cada gremio con los deslizadores **Objetos: avisar a partir de**, **degradar a partir de** y **expulsar a partir de**: X pilas al día (0 = nunca). Degradar empieza en 50; avisar y expulsar empiezan desactivados.
- Marca los rangos de tus banqueros y de los oficiales que reponen en **Ignorar estos rangos** (una casilla por cada rango de ese gremio) y añade tus personajes del banco en **Ignorar estos @nombres**. Los 2 rangos superiores vienen marcados desde el principio.
- Opcional: las retiradas de oro, con sus propios deslizadores **Oro: avisar a partir de**, **degradar a partir de** y **expulsar a partir de** (todos empiezan en 0, lo que significa que el oro no se vigila), contar objetos en vez de pilas, o una ventana móvil de horas en vez de medianoche a medianoche.

**Úsalo**

- Recibes un aviso en el chat y en pantalla en el momento en que ocurre mientras estás conectado, y un resumen al iniciar sesión.
- La pestaña **Banco** (`/fgt bank`) enumera a todos los que superan un límite: cuántas pilas y objetos retiraron y cuántos se devolvieron. Los avisos que aún no has mirado llevan la marca **NUEVO**; la etiqueta desaparece cuando sales de la pestaña o cierras la ventana, o con **Marcar visto** (clic derecho) o **Marcar todo visto**. Los avisos vistos siguen en la lista hasta que te ocupas de ellos. Pasa el ratón para ver la lista completa de objetos.
- Haz clic derecho en un aviso para **Susurrar**, **Correo**, **Avisar** (por susurro o correo), **Degradar**, **Fijar rango**, **Añadir a la nota del gremio**, **Expulsar**, **Expulsar y lista negra** y **Descartar**. Todo lo que cambia el gremio pregunta primero.
- Avisar y Degradar abren un mensaje ya rellenado: la fecha, lo que retiró y las reglas de tu banco (de tu mensaje guardado «Guild Bank 101», salvo que escribas el tuyo). Cada texto se puede cambiar en las reglas del gremio.
- Opcional, para cada gremio: **Enviar las reglas del banco al ascender**. Quien asciendas con Guild Toolset recibe un correo de felicitación con las reglas del banco, el límite de aviso actual y lo que les pasa a quienes abusan del banco. Solo para rangos que pueden retirar del banco; el texto se puede cambiar.

**Bueno saber**

- Una pila devuelta entera en 72 horas (ajustable) no cuenta. Una pila usada en parte sigue contando. Un aviso que baja de todos los límites cuando se devuelven pilas (por ejemplo, después de que alguien reagrupe el banco) sale de la lista solo.
- Los depósitos nunca cuentan, así que reponer el banco nunca dispara nada.
- La primera vez, el addon mira 30 días hacia atrás (cámbialo con **Primera ejecución: consultar hacia atrás**, hasta 365 días, antes de que un gremio se lea por primera vez). Las retiradas antiguas aparecen como avisos para revisar; no se hace nada a nadie por ellas.
- Tras cambiar los límites, haz clic en **Revisar avisos** (página principal) o escribe `/fgt reset`.

## Degradación automática y la pestaña Auto

*Opcional: deja que el addon degrade a alguien en el momento en que llega al límite de degradación de un gremio.*  

**Actívalo**

- En la página **Reglas del gremio**, en las reglas de ese gremio, activa **Degradar automáticamente al llegar al umbral de degradación**. Cada gremio va por separado.
- Opcional, en el mismo sitio: **Enviar el correo de degradación automáticamente** y **Anotar el motivo en su nota del gremio**.
- Opcional, en la página principal bajo **Acciones automáticas**: **Ventana de aviso para degradaciones automáticas** (una ventana grande que se queda hasta que la cierras). **Probar la ventana de aviso** te muestra cómo es.

**Úsalo**

- Cada degradación automática se explica en el chat: rango antiguo y nuevo, la regla que alcanzó y cada retirada.
- La pestaña Banco solo dice **degradado automáticamente** cuando el juego ha confirmado el nuevo rango. Si no lo hace, el addon lo intenta una vez más; después el aviso vuelve a quedar abierto y dice **NO degradado, hazlo a mano**. La nota del gremio, el correo y las líneas del chat llegan unos 10 segundos después de la última entrada del banco leída, para que sus números estén completos.
- **Historial > Auto** (`/fgt auto`; Mostrar, Gremio y la búsqueda lo acotan) guarda todo lo que el addon hizo por sí mismo, con el motivo: degradaciones automáticas, correos de degradación y saltadores añadidos a la lista de vigilancia. Muestra si el servidor confirmó el nuevo rango y el correo. Si un correo falló, haz clic derecho para enviarlo.

**Bueno saber**

- Solo cuentan las retiradas posteriores a activarlo. Nunca toca a nadie de tu rango o superior ni a nadie de tus listas de ignorados.
- Como máximo 5 por sesión entre todos los gremios (cámbialo en **Avisos del banco**).
- Expulsar y la lista negra siempre necesitan tu clic. El addon nunca expulsa a nadie por sí mismo.

## Miembros e Inactivos

*Mira toda tu lista de miembros, y quién lleva demasiado tiempo desconectado.*  

**Pestaña Miembros**

- `/fgt members`: el rango de cada miembro, el tiempo en el gremio, el tiempo en el rango, la última conexión y la nota de gremio (pasa el ratón por una fila para ver su último ascenso). Las fechas de ingreso y de rango vienen de todo el historial de la lista de miembros que LibHistoire ha guardado para el gremio y del propio registro del historial del Toolset (la primera vez, leerlo puede tardar un minuto); quien se unió u obtuvo su rango antes del historial más antiguo que tiene muestra **antes** de esa fecha. Los desplegables eligen **Mostrar** (Todo el mundo, Conectado o Desconectado), **Rango**, **Grupo** y **Gremio**; busca y ordena. Los miembros desconectados se dibujan algo atenuados, así destacan los que están conectados ahora. **Añadir miembro** abre el cuadro de invitación al gremio del juego. **Mostrar: Bajas** lista a quienes se fueron o fueron expulsados, con el rango que tenían; cuando uno vuelve, clic derecho > **Devolver rango anterior** (pregunta primero). Los ajustes de Miembros e inactividad también pueden avisar con una línea de chat cuando vuelven. Los miembros que vuelven se muestran en dorado con el icono de jugador que regresa del juego durante 14 días (también los antiguos miembros que solicitan, en la vista Solicitudes de la pestaña Reclutar); **Vista: Bajas** en la pestaña Reclutar muestra la misma lista.
- Haz clic derecho en un miembro para susurrarle o enviarle un correo, **Invitar al grupo**, **Invitar a Tales of Tribute**, **Añadir amigo**, **Editar nota** (el cuadro de nota propio del juego), **Ascender**, **Degradar**, **Fijar rango**, **Expulsar** o **Expulsar y lista negra**. Cada cambio de rango y cada expulsión pregunta primero.

**Activar los avisos de inactividad**

- En la página **Reglas del gremio**, en las reglas de cada gremio, activa **Avisos de inactividad**.
- Fija los límites: oficiales 30, miembros 21, reclutas 14 días desconectado para empezar. Para cada rango, elige qué límite se aplica, o ninguna comprobación.
- Opcional, en la página principal bajo **Miembros e inactividad**: **Avisar al iniciar sesión** te dice cuántos superan el límite.

**Aniversarios de miembros**

- Activa **Aniversarios de miembros** en la página principal de ajustes (o en la guía Empieza aquí) y recarga. Empieza desactivado.
- Cuando un miembro de un gremio del que recibes avisos llega a 30, 90 o 365 días en el gremio (tu propia lista de días, más cada año después si quieres), una felicitación va al cuadro de chat de ese gremio para que pulses Enter. Mientras escribes, recibes en su lugar un enlace [Say congrats].
- ¿Prefieres elegir el momento tú? Desactiva **Ponerla en el cuadro de chat sola**: recibes una línea de chat con hasta 3 enlaces [Say congrats] en los que haces clic uno a uno (una vez por inicio de sesión), y **Sonido cuando haya una esperando** reproduce un sonido corto con ella.
- Por defecto espera a que el miembro esté conectado, para que la vea. Las felicitaciones pendientes están en el botón **Aniversarios** de la pestaña Miembros (la tarjeta del Command Center abre esa lista), y `/fgt congrats` (o una tecla) pone en el chat la siguiente para alguien conectado. Un nombre sigue en la lista hasta que tu propia línea que lo nombra aparece en el chat de gremio, así que pulsar Esc no pierde nada.
- Escribe tu propio mensaje: `{member}`, `{guild}`, `{time}` ("30 days" o "1 year") y `{days}` se rellenan.
- **Cada gremio tiene sus propios días y mensaje:** página Reglas del gremio > ese gremio > **10. Aniversarios de miembros** (días, **También cada año después**, mensaje). Lo que tenías antes pasa a cada gremio. Para omitir un gremio, deja vacíos sus días y desmarca **También cada año después**.
- Las fechas de ingreso vienen del historial de la lista de miembros (Tiempo en el gremio en la pestaña Miembros), así que los miembros que se unieron antes de tu historial de la lista de miembros más antiguo quedan fuera. Un hito cuenta el mismo día o hasta 3 días después, y cada uno se ofrece una vez.

**Pestaña Inactivos**

- `/fgt inactive`: los miembros que superan el límite de su rango, cuánto tiempo llevan en el gremio y cuántos huecos libres tiene cada gremio (de 500).
- Haz clic derecho para un **correo «te echamos de menos»**, un correo en blanco, **Editar nota**, **Ascender**, **Degradar**, **Fijar rango**, **Expulsar**, **Expulsar y lista negra** o **Descartar**. Un miembro descartado vuelve si supera el límite otra vez después de iniciar sesión.
- Consejo: elige Rango: Recluta y ordena por Desconectado para repasar a los reclutas del más al menos inactivo.

**Bueno saber**

- El juego no guarda cuándo obtuvo alguien su rango, así que las fechas de rango vienen del historial de la lista de miembros. Los cambios más antiguos aparecen como "desde antes del (fecha)".

## Correos de expulsión y de lista negra

*Opcional: envía por correo a la gente el motivo por el que se la quitó.*  

**Actívalo**

- En la página **Reglas del gremio**, en las reglas de cada gremio bajo **Correo al expulsar o añadir a la lista negra**, activa **Correo a los miembros expulsados por inactividad** y/o **Correo a los miembros que añades a la lista negra**, y edita los textos si quieres.

**Úsalo**

- **Expulsar** en la pestaña Inactivos les envía por correo el motivo (días desconectado y su límite) y que pueden volver cuando regresen al juego.
- **Expulsar y lista negra** o **Lista negra** en cualquier pestaña abre una ventana de confirmación con un cuadro de motivo, ya rellenado. El motivo se convierte en su nota de lista negra y va en el correo.
- El botón **Enviar correo** de la ventana de confirmación omite el correo para una persona. Pasa el ratón por él para leer el correo. El correo sale después de que haces clic en Confirmar, con el franqueo normal.
- En el texto del **correo de expulsión**: `<<1>>` es su @nombre, `<<2>>` el gremio, `<<3>>` los días desconectado y `<<4>>` su límite.
- En el texto del **correo de lista negra**: `<<1>>` es su @nombre, `<<2>>` el gremio y `<<3>>` el motivo.

## Saltadores del banco y lista de vigilancia

*Detecta a quienes se unen, vacían el banco y se van.*  

**Actívalo**

- Activa **Saltadores del banco y lista de vigilancia > Activar informe de saltadores** (página principal de ajustes).
- En la página **Reglas del gremio**, fija en cuánto tiempo cuenta una salida (48 horas para empezar) y, si quieres, **Añadir saltadores a la lista de vigilancia automáticamente** y **Avisar cuando se una alguien vigilado o en lista negra**.

**Úsalo**

- La pestaña **Los malos** (`/fgt badguys`) es una sola lista, una fila por persona. **Nivel**: **En lista negra** (la lista negra del juego de esos gremios), **Saltador (nuevo)** (se unió y se fue dentro de tu límite) o **Vigilancia** (tu propia lista de vigilancia, compartida por todos tus gremios, no bloquea nada). **En lista negra por** nombra al oficial que lo añadió a la lista negra (un nombre por gremio), leído del historial del gremio y guardado para siempre; dice desconocido para cualquiera añadido a la lista negra antes de que empiece el historial guardado en tu PC. **Nota** contiene las notas de lista negra, los saltos y tu motivo de vigilancia. **Mostrar**, **Gremio** y el cuadro de búsqueda acotan la lista.
- Haz clic derecho para descartar un salto, vigilar, susurrar, enviar correo, expulsar o añadir a la lista negra. Añadir a la lista negra rellena la nota del saltador o el motivo de vigilancia. **Lista negra a todos los saltadores nuevos** los hace todos, preguntando una vez.
- Recibes un aviso cuando alguien vigilado o en lista negra se une a uno de tus gremios.

## Informe del banco

*Tras un robo en el banco del gremio: todo lo que un miembro retiró del banco y puso en él, listo para publicar en Discord, enviar a otro líder de gremio o adjuntar a un ticket a ZOS.*  

**Úsalo**

- Haz clic derecho en un miembro en cualquier pestaña > **Informe del banco de @name**, o escribe `/fgt report @name`. No hay nada que activar.
- Arriba se muestra cuándo se unió y quién lo invitó (o aceptó su solicitud), cuándo se fue o fue expulsado y por quién, cuánto tiempo estuvo en el gremio, y su rango.
- Cuatro cuadros lo suman: objetos retirados, devueltos, oro retirado y lo que depositó, y el periodo.
- Cada evento con si se devolvió o no, o **Vista: por objeto**.
- **Abarca** empieza en "desde que se unió". También: los últimos 7, 30 o 90 días, todo lo que hay, o las fechas que elijas.
- **Copiar informe**: el informe completo para un ticket a ZOS, otro líder de gremio o una hoja de cálculo. Cada hora está en tu hora y en UTC, los números van sin formato, y las columnas se separan con tabulaciones (se muestran como | en pantalla).
- **Copiar para Discord**: una publicación corta con los objetos sumados y las horas como códigos de tiempo de Discord, para que cada lector vea su propia hora. Cada parte es un mensaje de Discord, de menos de 2.000 caracteres.
- **Expulsar o lista negra...** (**Lista negra...** una vez que se fue) abre la ventana habitual que pregunta primero.

## Historial

*El historial de gremio de tus gremios marcados en un solo lugar, con la misma disposición que el historial de gremio del juego, y con búsqueda, fechas y emparejado de devoluciones añadidos.*  

**Actívalo**

- Activa **Registro del historial y exportación > Llevar un registro del historial** (página principal de ajustes). Los eventos de la lista de miembros, de objetos del banco y de oro del banco se guardan 90 días al principio (hasta 40.000).

**Úsalo**

- `/fgt history` lo abre. El desplegable **Categoría** de abajo elige **Todos** y luego **Guerra de Alianzas, Auto, Oro del banco, Objetos del banco, Personalización, Lista de miembros, Comerciante** o **Desbloqueos**.
- Los desplegables de al lado eligen:

- **Tipo**: las subcategorías propias del juego (Depósitos, Retiradas, Comerciante contratado) y otras más finas, como Se unió, Expulsado, Ascensos y degradaciones, Expulsiones y lista negra, o **Retiradas no devueltas**.
- **Cuándo**: hoy, las últimas 24 horas, 7, 30 o 90 días, todo lo guardado, o **Elegir fechas...** para fechas exactas en un calendario.
- **Gremio**: un gremio o todos a la vez.
- **Vista**: **Eventos** (una fila cada uno), **Retirado / devuelto** (objetos del banco sumados por miembro y objeto: retirado, devuelto, conservado), **Por miembro**, **Por día** o **Por vendedor** (Comerciante).
- **Vistas rápidas**: un clic para preguntas comunes, como «Retiradas no devueltas (7 días)», «Unidos (7 días)» o «Pujas y contrataciones de comerciante».

- Cada categoría muestra sus propias columnas, como el juego: **Comerciante** muestra vendedor, comprador, objeto, precio e impuesto (y **Vista: Por vendedor** los suma por vendedor); **Desbloqueos**, **Personalización** y **Guerra de Alianzas** muestran las palabras propias del juego. **Vista** solo ofrece lo que encaja con la categoría.
- El cuadro de búsqueda encuentra a un miembro, al miembro sobre el que se hizo algo, un objeto, un rango o un comerciante.
- Haz clic en el encabezado de una columna para ordenar. Haz clic derecho en una fila para susurrarle o enviarle un correo, ver todo su historial, añadirlo a la lista de vigilancia, abrir Avisos del banco o expulsarlo.
- **Objetos del banco** empareja cada retirada con lo que el mismo miembro devolvió dentro del tiempo de devolución del gremio: «devuelto tras 4m», «devueltos 3 de 5» o «no devuelto».
- La línea de arriba siempre dice lo que estás viendo y hasta cuándo llega el registro. **Exportar / copiar** te da exactamente las filas mostradas.
- Los depósitos y retiradas de la lista de miembros, de objetos del banco y de oro del banco vienen del registro propio del Toolset, así que llegan más atrás de lo que el juego los guarda. **Comerciante**, **Desbloqueos**, **Personalización**, **Guerra de Alianzas** y las pujas por comerciante contratado y la heráldica se leen del historial guardado de LibHistoire cuando eliges esa categoría, y no se copian en tu archivo guardado (solo las ventas del comerciante pueden ser miles por semana). Si LibHistoire aún no ha descargado una categoría para un gremio, la línea de arriba lo dice; **Vistas rápidas > Recargar desde LibHistoire** la vuelve a leer.
- **Comprobación de huecos:** los eventos que LibHistoire se saltó se añaden desde el historial de gremio propio del juego.
- El registro se guarda muy comprimido (un registro lleno de 40.000 eventos ocupa unos 1,0 MB), así que incluso un registro lleno mantiene pequeño tu archivo guardado. Si actualizas desde una versión anterior a la 1.28.0, tu registro se traslada en tu primer inicio de sesión, se comprueba cada evento y la copia antigua se queda como respaldo durante 7 días (**Registro del historial y exportación > Quitar copia antigua del registro** la quita antes).

## Espacio del banco

*Entérate de cuándo un banco del gremio se está llenando.*  

**Actívalo**

- Activa **Espacio del banco > Avisar cuando un banco del gremio esté casi lleno** (página principal de ajustes). El nivel de aviso de cada gremio (90 % al principio) está en la página **Reglas del gremio**.

**Úsalo**

- Abre cada banco del gremio una vez. El juego solo muestra lo lleno que está un banco mientras está abierto, así que el recuento se actualiza cada vez que lo abres.
- La pestaña **Banco** tiene una línea por banco: espacio, retiradas de hoy, último reagrupado (también es una ficha de Command Center).

## Basura del banco del gremio

*Marca la basura de un banco del gremio y luego sácala toda con un botón.*  

**Actívalo**

- Activa **ajustes de Guild Toolset > Basura del banco del gremio** (página principal de ajustes). Empieza desactivado.
- Funciona en los gremios donde tu rango puede sacar cosas del banco del gremio. Deja 2 huecos libres en la bolsa mientras funciona.

**Úsalo**

- En un banco del gremio, haz clic derecho en un objeto y elige **Marcar como basura del banco del gremio**. La marca es para el objeto: cuenta cada pila igual a esa, también las que se depositen más tarde. Vuelve a hacer clic derecho para quitar la marca. **Desmarcar todo** está en el cuadro de ajustes.
- Un botón **Sacar basura del banco del gremio** aparece en la barra de teclas de la parte inferior de ese banco del gremio, con cuántas pilas marcadas contiene. Pregunta primero y dice qué pasará con cada pila; luego las saca una a una.
- Los objetos que se pueden desmantelar esperan en tu bolsa. En tu próxima estación de artesanía o ayudante de desmantelamiento que pueda con ellos, aparece un botón **Desmantelar basura del banco del gremio** en la barra de teclas.
- Los objetos que compra un mercader se marcan como basura en tu bolsa, así que se venden con el resto de tu basura.
- Todo lo demás se destruye.
- Ambos botones pueden tener una tecla en Controles > Fury's Addons > Fury's Guild Toolset.

**Bueno saber**

- Cada pila sacada aparece en el historial de gremio como una retirada tuya.
- Los objetos que llevas (bolsa o arcón de artesanía) nunca se tocan: lo que sale del banco se separa aparte antes de marcarlo o destruirlo. Si no se puede separar, se queda en tu bolsa y el chat lo nombra.
- Si el banco se cierra, se detiene y nombra en el chat lo que quede del banco en tu bolsa.

## Reagrupado del banco del gremio

*Junta de nuevo las pilas incompletas del mismo objeto, para que un banco del gremio tenga 1 pila llena donde tenía 3 pequeñas.*  

**Actívalo**

- Activa **Reagrupado del banco del gremio > Botón Reagrupar en el banco del gremio** (página principal de ajustes). Empieza desactivado.
- Funciona en los gremios donde tu rango puede tanto sacar como depositar en el banco del gremio. Deja 2 huecos libres en la bolsa mientras funciona.

**Úsalo**

- Abre un banco del gremio. Un botón **Reagrupar** aparece en la barra de teclas de abajo, con cuántos objetos y pilas se pueden juntar (cuando no hay nada que reagrupar dice «Nada que reagrupar: volver a revisar», y un clic revisa el banco de nuevo). Haz clic en él, o asígnale una tecla en Controles > Fury's Addons > Fury's Guild Toolset.
- Pregunta primero y luego trabaja objeto a objeto con una pequeña ventana de progreso. Al terminar, la ventana muestra un resumen: objetos reagrupados, pilas juntadas, los huecos libres del banco antes y después, y los huecos liberados. **Detener** termina el objeto en curso, así que nada del banco se queda en tu bolsa.

**Bueno saber**

- El juego no puede mover objetos dentro de un banco del gremio, así que cada objeto se saca a tu bolsa y se vuelve a depositar en pilas llenas. Cada movimiento aparece en el historial de gremio como una retirada y un depósito tuyos. Avisos del banco cuenta como devuelta una pila que se vuelve a depositar entera.
- Los objetos que llevas (bolsa o arcón de artesanía) siguen siendo tuyos: solo vuelve al banco lo que salió de él.
- Si el banco se cierra, se detiene y nombra en el chat lo que quede del banco en tu bolsa.

## Comerciante y ventas de miembros

*Resultados semanales del comerciante y lo que vendió cada miembro.*  

**Actívalo**

- Activa **Comerciante y ventas > Guardar totales semanales del comerciante y del banco** (página principal de ajustes). Se guardan 12 semanas al principio (hasta 52).

**Pestaña Comerciante**

- `/fgt trader`: para cada gremio y semana de comerciante (desde el cambio de comerciantes del martes): tu comerciante, ventas e impuesto, lo que de verdad costó el comerciante (cada puja marcada como ganada o reembolsada), ingresos frente a coste en verde o rojo, y oro que entra y sale.
- **Vista** elige la lista: Semanas, Comerciantes (si los ingresos de cada comerciante lo pagaron), Ventas por día, Esta semana vs. la anterior, Semana proyectada, Venta media y vendedores, Mejores vendedores, Objetos más vendidos, Mejores compradores y Ventas por hora. Haz clic en el encabezado de una columna para ordenar, usa el cuadro de búsqueda para filtrar y **Cuándo** para elegir las semanas. Los objetos y compradores se guardan de las últimas 4 semanas, solo para los gremios marcados en los ajustes de gremio.
- La línea de arriba muestra tu comerciante actual, las ventas y el impuesto de hoy, el oro del banco y cuándo cambian los comerciantes la próxima vez.

**Pujas por comerciantes (Comerciante > Vista: Pujas e Historial de pujas)**

- **Vista: Pujas** es tu propia lista de comerciantes por los que pujar, junto a las pujas que el juego dice que están hechas esta semana (la misma lista que Ver pujas semanales del juego). Tú eliges los comerciantes, su orden y tus cantidades; Guild Toolset nunca sugiere ninguno de ellos. **Añadir comerciante** elige entre todos los comerciantes del gremio por zona; haz clic derecho en una fila para escribir tu cantidad prevista, subirla o bajarla, viajar allí o quitarla.
- La columna **Nota** solo comprueba que las pujas se hicieron según lo previsto: aún no hecha, por debajo o por encima de tu plan, dos pujas con la misma cantidad, o una puja hecha que no está en tu lista. La línea de arriba dice cuándo cierran las pujas, cuántas pujas previstas están hechas, el oro que retienen y si el banco (según el último recuento) cubre el resto.
- **Comprobar pujas** vuelve a preguntar al juego y dice en el chat cómo están las pujas. **Siguiente comerciante** (también con tecla) te lleva al primer comerciante de tu lista sin puja hecha o con una puja por debajo de tu plan: primero viajes gratis (grupo, gremio, amigos), y pregunta antes de un viaje que cueste oro.
- **Vista: Historial de pujas** muestra cada comerciante por el que pujó tu gremio en las semanas guardadas: cuántas veces la puja ganó, perdió (ese comerciante se fue por más) o nunca se abrió (otra puja tuya más alta ganó antes), la última cantidad que ganó allí y la más alta que perdió. **Mostrar** elige todas, perdidas, no abiertas o ganadas.
- Ajustes de **Pujas por comerciantes** (todos desactivados al principio): decir tu cantidad prevista en el chat cuando hablas con un comerciante, rellenarla en el cuadro de puja del juego (tú sigues pulsando Pujar), y un pequeño aviso cuando las pujas cierran en menos de 24 horas y faltan pujas previstas.
- La lista de comerciantes se escribió a mano a partir de información pública del juego; un comerciante de una zona más nueva se aprende la primera vez que hablas con él. El viaje también indica a qué distancia está cada comerciante de la ermita a la que llegaste.

**Ventas de miembros (Comerciante > Vista)**

- `/fgt sales`: lo que cada miembro vendió en la tienda del gremio y el impuesto que generó, para una semana o todas las semanas guardadas.
- Haz clic derecho para susurrar, enviar un correo (los vendedores reciben una nota de felicitación ya rellenada), mencionarlos en el chat de gremio o expulsarlos. **Publicar top 10** pone a los mejores vendedores en el cuadro de chat de gremio.

## Mensajes guardados

*Un menú en el que hacer clic con mensajes listos para gremio, zona y susurro.*  

**Úsalo**

- `/fcrier` (o la pestaña Comunicaciones, Mensajes guardados, o una tecla) abre el menú. Haz clic en un mensaje para ponerlo en el cuadro de chat y luego pulsa Intro.
- `/fcrier next` (o una tecla) publica el siguiente mensaje de la rotación. La rotación recorre tu lista en orden y nada se omite ni se amontona: en una ronda cada mensaje se publica tantas veces como dice su peso, y los turnos de un mensaje con más peso se reparten por igual, nunca seguidos. Recuerda por dónde va entre recargas, inicios de sesión y personajes, y un mensaje de recordatorio que no enviaste vuelve en el siguiente recordatorio.

**Configurarla**

- Todo lo de un mensaje está en la pestaña **Comunicaciones**, **Mensajes guardados**. Sustituye los mensajes de ejemplo y los 19 consejos para jugadores nuevos por los tuyos: **Editar** abre un mensaje junto a la lista (texto, sección, canal, rotación, mover, copiar, borrar), **Mensaje nuevo** o **Añadir mensaje** empieza uno, y el menú **Sección** renombra, mueve, pone un prefijo o borra una sección entera.
- Opcional: un **Recordatorio de rotación** cada X minutos. Mantiene su ritmo tras cerrar sesión y recargar.
- Los cambios están en el menú y en la rotación en cuanto haces clic en **Guardar**, sin recargar la interfaz. La página de ajustes de **Mensajes guardados** tiene las opciones para todos los mensajes: gremio, menú aparte, recordatorio, e importar o restablecer la lista inicial.
- Las actualizaciones nunca sustituyen tus mensajes. **Importar consejos nuevos** añade consejos de una versión más reciente.

## Reclutamiento

*Anúnciate en zonas, invita y da la bienvenida a los miembros nuevos. Cada parte está desactivada hasta que la actives.*  

**Configurarla**

- Abre la página de ajustes **Reclutamiento** (o el botón bajo Reclutamiento en `/fgtsettings`).
- Elige el gremio para el que reclutas, escribe hasta cinco anuncios de zona para cada gremio (`{guild}` se convierte en el nombre del gremio) y activa las partes que quieras.

**Anuncios guardados**

- Guarda hasta cinco anuncios de zona por gremio y elige el **Anuncio en uso**. **Cambiar anuncio** en la pestaña Reclutar, o su tecla, pasa al siguiente.
- **Cambiar de anuncio solo** los rota por ti: el siguiente anuncio después de cada publicación, o el siguiente anuncio cada vez que empiezas la ruta. Los anuncios vacíos se saltan.
- Publicar a mano cualquiera de tus anuncios guardados también cuenta como publicación de anuncio.

**Registro de solicitudes**

- Activa **Llevar un registro de solicitudes del gremio** en la página Reclutamiento. **Vista: Solicitudes** en la pestaña Reclutar (o un clic en Solicitudes en la barra de estado) lista cada solicitud: @cuenta, personaje, nivel, lo que escribió, cuándo la envió y qué pasó (aceptada, rechazada, en lista negra, retirada, caducada, se unió más tarde) y quién lo hizo.
- Haz clic derecho en una fila: Aceptar (un clic), Rechazar (pregunta primero, con tu mensaje y una casilla para añadirlo a la lista negra), Susurrar, Correo, Lista negra. Abajo están los filtros, Aceptar todas las pendientes (pregunta primero) y Exportar / copiar.

**Marcador de reclutamiento**

- Activa **Activar el marcador de reclutamiento** en la página Reclutamiento. Cuenta tus publicaciones de anuncios y los miembros nuevos que traen.
- Una incorporación cuenta para tu anuncio de una de dos formas. Coincidencia de zona: lo publicaste en la zona donde está el miembro nuevo, en los 30 minutos antes de que se uniera (puedes cambiarlo). Por tiempo: lo invitaste o aceptaste su solicitud, y fue tu última publicación en esos minutos antes de que te susurrara por primera vez o lo invitaras, aunque acepte horas después. Las demás incorporaciones se cuentan aparte.
- **Vista: Marcador** en la pestaña Reclutar lista tus anuncios y zonas, los mejores primero: publicaciones, incorporaciones, cómo se atribuyó cada incorporación (coincidencia de zona o por tiempo) y cuántas publicaciones costó cada incorporación. Pasa el ratón por una fila para ver quién se unió. Haz clic derecho en un anuncio para usarlo. Si cambias las palabras de un anuncio, la nueva redacción tiene su propia puntuación, así que puedes ver cuál funciona.
- La lista de zonas también muestra las incorporaciones de cada zona. Abarca los últimos 30 días al principio (hasta 90).

**Reclutamiento automático** (anuncios de zona y la ruta por zonas)

- **Anuncio al chat** (un botón en la pestaña Reclutar, o una tecla) pone tu anuncio en el chat de zona; pulsa Intro. Esa zona queda entonces en espera (15 minutos al principio, hasta 4 horas), y publicar allí demasiado pronto pregunta primero.
- **Iniciar ruta:** cada vez que pulsas Intro en tu anuncio, viajas a la siguiente zona lista, a través de un compañero de gremio, un amigo o una casa tuya allí, y el anuncio te espera al llegar. Nada se mueve hasta que publicas. Si un salto falla, prueba con la siguiente persona y luego con la siguiente zona. Si estás en combate, espera a que termine el combate y luego viaja.
- La pestaña **Reclutar** (`/fgt recruit`) lista cada zona como lista o en espera. Haz clic derecho en una para viajar allí, quitar su tiempo de espera o dejarla fuera de la ruta. **Reiniciar temporizadores** abajo en la pestaña (o clic derecho en cualquier zona) quita el tiempo de espera de todas las zonas a la vez, tras preguntar.

**Invitaciones e interesados**

- Haz clic derecho en un nombre del chat para **Invitar a (gremio)**.
- **Interesados por susurro:** cuando alguien susurra una palabra clave (inv, invite, join, guild al principio), recibes un enlace [Invite] y una fila en la pestaña Reclutar. Nadie es invitado sin tu clic, salvo que marques **Invitar automáticamente** (desactivado al principio): entonces la invitación sale enseguida, con una línea en el chat que dice a quién se invitó. Una invitación por persona; volver a susurrar en menos de 10 minutos no envía otra.
- **Avisos de incorporación:** quién se unió, cuántas plazas quedan y un aviso cuando el gremio está casi lleno o no tiene comerciante.

**Bienvenidas**

- Elige un gremio en **Ajustes de bienvenida para**, marca **Dar la bienvenida a los miembros nuevos en este gremio** y escribe su mensaje y su correo de bienvenida. Cada gremio tiene los suyos.
- Quien se une mientras estás conectado recibe la bienvenida en el cuadro de chat de gremio; pulsa Intro. Quien se unió mientras estabas desconectado recibe un correo de bienvenida que se abre para que lo envíes (o sale solo, si activas **Enviar el correo de bienvenida automáticamente**).
- Los correos que salen solos esperan a que terminen otros addons que usan el buzón (como Writ Crafter recogiendo los correos de los ayudantes contratados), y se intentan hasta 3 veces antes de avisarte de que uno falló.

**Barra de estado**

- Opcional: una pequeña barra que puedes arrastrar a cualquier sitio, con las zonas publicadas (por ejemplo 5/23), el anuncio guardado en uso (haz clic en él para cambiar de anuncio), las solicitudes pendientes y si los interesados por susurro están a la escucha. Muéstrala durante la ruta por zonas o siempre.

## Sorteo

*Vende boletos de sorteo por oro y sortea a los ganadores. También funciona sin gremio, para grupos de viviendas, moda u otros.*  

**Configurarla**

- Abre la página de ajustes **Sorteo** (o el botón del cuadro Sorteo de los ajustes de Guild Toolset, `/fgtsettings`) y activa **Activar el sorteo**; recarga cuando te lo pida.
- Elige el gremio del sorteo (o «(sin gremio)» para solo correo), y si compran boletos los **depósitos en el banco del gremio**, el **oro enviado por correo** o ambos.
- Haz la lista de premios, uno por línea: el primero es para el ganador del sorteo 1, y así sucesivamente. Ajusta el precio del boleto, los ganadores, un premio por persona, un límite opcional por persona, y cuándo empiezan y terminan las ventas: **Elegir fecha y hora de inicio** y **Elegir fecha y hora de fin** abren un calendario donde haces clic en un día y ajustas la hora.

**Ponlo en marcha**

- En la pestaña **Sorteo** (`/fgt raffle`), haz clic en **Iniciar ventas ya** (o deja que llegue tu hora de inicio). La pestaña hace la cuenta atrás hasta el final.
- La línea de arriba lleva un total acumulado: boletos vendidos, el número de compradores y el oro pagado por ellos.
- **Anunciar en gremio** pone el anuncio en el cuadro de chat de gremio; **Texto para Discord** te da un texto para pegar en Discord, con una línea por poseedor con sus números de boleto. Ambos incluyen los totales acumulados, y también las publicaciones de ganadores.
- Cada depósito o correo compra su cantidad dividida entre el precio del boleto; el resto se descarta (con boletos de 1.000g, 5.600g compran 5). Las donaciones simples también cuentan.
- Para el oro enviado por correo, abre tu buzón: cada correo con oro se cuenta una vez y se muestra en el chat. Ábrelo una vez más cuando terminen las ventas.
- El oro que te envían por correo cuenta para quien lo envió. Cuando luego depositas ese oro en el banco del gremio, tu depósito no te compra boletos hasta que todo el oro recibido por correo esté traspasado: con 100.000g recibidos por correo y 101.000g depositados, 1.000g son tuyos. La línea de arriba muestra lo que has traspasado y lo que aún tienes.
- Los números de boleto nunca cambian una vez que alguien los tiene. Los boletos nuevos siempre reciben los números siguientes a los de todos los demás, así que quien vuelve a comprar más tarde tiene números repartidos por la lista. Los boletos que quitas a mano retiran del sorteo los números más altos de esa persona.
- Haz clic derecho en un comprador y elige **Añadir boletos...** o **Quitar boletos...**, escribe cuántos y confirma; o déjalo fuera del sorteo. Para dar boletos a alguien que no ha comprado ninguno (un ayudante, por ejemplo), haz clic derecho en esa persona en la pestaña **Miembros** y elige **Dar boletos del sorteo**. Cada cambio queda registrado.

**Sortea a los ganadores**

- Cuando terminen las ventas, haz clic en **Sortear ganadores** (o **Terminar y sortear ya** mientras las ventas siguen). Cada sorteo elige un boleto al azar.
- **Por terminar** (ajustes del sorteo, empieza desactivado): una ventana emergente una vez por sorteo cuando sus ventas entran en las últimas horas que elijas (12 por defecto), para que puedas recordárselo al gremio.
- **Confirmaciones de boletos** (ajustes del sorteo, empieza desactivado): un correo a cada poseedor de boletos diciendo que su pedido se recibió, tanto si pagó con un depósito en el banco como por correo, con cuántos boletos tiene, sus números y cuándo terminan las ventas. **Enviar confirmaciones**, arriba en la pestaña Sorteo, envía un correo a todos los que aún no lo han recibido para todos sus boletos: pregunta primero y luego los envía uno a uno en segundo plano (más o menos uno cada 15 segundos, franqueo normal); haz clic de nuevo para detenerlo. La columna Resultado muestra quién está confirmado. **Cuando llega un pago** elige qué pasa con cada pago nuevo: nada (usas el botón), una línea en el chat con un enlace **[Enviar confirmación]** que abre el correo para que pulses Enviar, o **Enviarla automáticamente**. Haz clic derecho en un comprador para enviarle una confirmación o marcarlo como confirmado a mano. El asunto y el texto puedes cambiarlos tú.
- **Espectáculo del sorteo** (en los ajustes del sorteo, empieza desactivado): **Sortear ganadores** abre la ventana del espectáculo en espera, sin nada sorteado aún, para que pueda estar en pantalla (o en el directo) hasta que estés listo. **Empezar** sortea a los ganadores; luego la ventana hace la cuenta atrás, pasa por los nombres de los compradores y revela a cada ganador con una fanfarria, uno a uno, con una línea de texto (LISTO, CUENTA ATRÁS, SORTEANDO, GANADOR) y una casilla marcada por cada ganador mostrado. **Siguiente ganador** empieza el siguiente. **Pantalla completa** cubre toda la pantalla para retransmitir, y **Restaurar ventana** devuelve la ventana, en cualquier momento, incluso a mitad del espectáculo (Ajustes del sorteo > Espectáculo: abrir a pantalla completa recuerda tu elección). Cerrar el espectáculo antes de Empezar no sortea nada. La ventana del informe se aparta durante el espectáculo para no desvelar a los ganadores en el directo. **Repetir espectáculo** en la pestaña Sorteo lo vuelve a reproducir. **Ensayar espectáculo** (pestaña Sorteo, ajustes del sorteo o `/fgt raffle rehearse`) se abre igual; su Empezar elige ganadores ficticios, para que puedas probarlo (y la pantalla completa) antes de emitir en directo: no se sortea, guarda, publica ni envía nada.
- **Ganadores al chat del gremio** y **Ganadores para Discord** publican los resultados. Haz clic derecho en un ganador para enviarle su premio por correo, o para sortear un sustituto si no puede aceptarlo.
- **Sorteos nuevos / otros > Sorteo nuevo** guarda el sorteo terminado y abre los ajustes para el siguiente.

**Varios sorteos a la vez**

- **Sorteos nuevos / otros > Añadir otro sorteo para vender a la vez** te da otro sorteo con sus propios premios, precio, horarios, sorteo y publicaciones. El mismo botón cambia entre sorteos.
- Los sorteos de gremios distintos nunca comparten depósitos en el banco. Dos sorteos que reciben depósitos en el mismo banco del gremio necesitan precios distintos: un depósito cuenta para el sorteo cuyo precio divide exactamente su cantidad, así que usa precios impares como 1.001g y 1.003g (un sorteo nuevo recibe uno automáticamente).
- Dos sorteos que reciben correo a la vez necesitan cada uno una **palabra clave en el asunto**; un correo cuenta para el sorteo cuya palabra clave está en su asunto.
- Todo lo que no esté claro va a **Pagos sin asignar** (en el menú Sorteos nuevos / otros). Haz clic derecho para contarlo para un sorteo o ignorarlo. Un sorteo no se sortea mientras haya algo sin asignar que pueda ser suyo.

## Eventos

*Mira quién se inscribió en Discord a un evento de gremio y quién apareció de verdad, y luego llena las plazas vacías. Lee las publicaciones del bot sesh y las hojas de inscripción propias de tu gremio. Funciona para pruebas con límites de Tank, Healer y DPS, y para clases o cualquier evento sin límite. Eventos empieza desactivado.*  

**Actívalo**

- Abre la página de ajustes **Eventos** (o el botón del cuadro Eventos de los ajustes de Guild Toolset, `/fgtsettings`) y marca **Activar Eventos**.
- En **Gremios donde anunciar**, marca los gremios que deben recibir tus anuncios de plazas libres.
- **El grupo se forma (minutos antes del inicio)** es cuándo empieza a formarse tu grupo (15 minutos antes de la hora de inicio por defecto). Antes de eso, los anuncios piden a la gente que se inscriba. A partir de ahí, piden sustitutos.
- **Invitación automática** (invitar por código) tiene su propia pestaña **Invitación automática**, justo después de Eventos (la pestaña dice **Invitación automática (ACTIVADA)** o **(LLENO)** mientras funciona): **Activar** / **Desactivar**, el cuadro **Código**, **Llenar hasta**, **Escuchar en** y la expulsión de miembros desconectados, con Cómo funciona al lado. Vive en LibFury, así que Fury's Quality of Life muestra lo mismo en una ventana propia: un ajuste y un oyente para ambos. **Llenar hasta** elige hasta dónde llega: **Grupo dinámico** llena el grupo (hasta el tamaño de un evento pegado, o 12), luego se pausa (**LLENO**) y vuelve a escuchar solo cuando se libera un hueco, hasta que lo desactives; **El grupo del evento** (solo con un evento pegado) llena el grupo del evento y luego se apaga; **IA (2)**, **Grupo (4)** y **Prueba (12)** llenan el grupo hasta ese tamaño y luego se apagan. Si lo eliges mientras está activado, cambia al momento. **Escuchar en** elige los chats donde cuenta el código: **Todo**, **Chat público** (decir, gritar y todos los canales de zona) y cada uno de tus gremios (también su chat de oficiales); los susurros siempre cuentan. La primera vez que marcas Chat público con un código corto, una nota única dice lo que eso significa. La fila **Anuncio del código** guarda tantos anuncios como quieras: elige uno en su desplegable, con **Añadir**, **Editar**, **Copiar** y **Borrar** al lado. **Copiar** pone el anuncio elegido, una línea corta que le dice a la gente que escriba el código, en tu cuadro de chat, listo para pegar. Se apaga cuando sales del grupo o lo disuelves, y siempre empieza desactivado al iniciar sesión o recargar.
- **Expulsar miembros desconectados** (empieza desactivado; en la pestaña Invitación automática): mientras la invitación automática está activada o en pausa y lideras el grupo, cualquiera del grupo que lleve desconectado los minutos que ajustes (10 al principio) sale del grupo, para que el hueco quede libre para alguien que escriba el código. Una línea en el chat dice quién y cuánto tiempo estuvo desconectado.
- Cambia los textos del susurro, del correo y de los anuncios de gremio si quieres (un anuncio para inscripciones, otro para sustitutos). {name}, {event}, {time} (cuánto falta para que empiece, como «3d 4h 30m from now», correcto en todas las zonas horarias), {date}, {need}, {cp}, {code} y {me} se rellenan por ti. {event} también lleva la prueba que nombra la publicación, como "Saturday Vet Training Trials (vRG)", cuando el título no la nombra.

**Lee las inscripciones**

- En Discord, selecciona la hoja de inscripción (una publicación de sesh o la de tu gremio) desde su título hasta el último nombre bajo el último rol, y pulsa Ctrl+C.
- En la pestaña **Eventos** (`/fgt events`), haz clic en **Pegar inscripciones**, haz clic en el cuadro, pulsa Ctrl+V y luego **Leer inscripciones**. El chat te dice cuántas inscripciones leyó, cuándo empieza el evento en tu hora y cuántas asoció a cuentas.
- **Publicaciones de sesh:** el addon lee el título, la hora, el requisito de PC («160 CP»), los addons necesarios y cada sección de inscripción con su límite: «Tank (1 / 2)», «DPS (1 / 8)», «Standby (0)» o «Attendees (4)». Funciona cualquier número de tanques o DPS, y también una sección sin límite. **Waitlisted (3)** de sesh justo debajo de los nombres de un rol es la lista de espera de ese rol (se muestra como «DPS en espera»), y **Standby** es para gente que puede jugar cualquier rol. Ninguna de las dos cuenta como faltante ni recibe invitación. Una vez formado el grupo, Copiar para Discord menciona la lista de espera de un rol al que le falta gente, y Standby cuando a cualquier rol le falta.
- **Tu propia hoja:** la línea 1 siempre es el título. Las etiquetas llevan dos puntos: **Time:** con la zona horaria escrita («Time: Sat Nov 28 1:00 PM CT», «Time: 2026-11-28 13:00 CT» o «Time: 28.11.2026 13:00 CET»; funcionan CT, ET, PT, CET, UTC+2 y otras, y el horario de verano se tiene en cuenta), **CP:** («CP: 600») y **Duration:**. Los roles son «Nombre (tiene / necesita)» con los nombres debajo, uno por línea, como @nombre o «Nombre (@Cuenta)». Las líneas que el addon no conoce se saltan, y las líneas por encima del primer rol son la descripción.
- Los nombres de rol que contienen Tank, Heal o DPS cuentan como esos roles de grupo. Cualquier otro nombre de rol (Plar, Kite, Portal) es un rol tuyo y cuenta para el tamaño del grupo. **Standby**, **Tentative**, **Absent** y **Fills** de sesh nunca son roles. Para una clase o cualquier evento sin roles, usa una línea **Attending (0 / 20)** (o solo «Attending» sin límite) con los nombres debajo.
- **Copiar plantilla** (en la ventana Pegar inscripciones) se abre con una página sobre cómo se leen las hojas y luego te da hojas en blanco con ese formato para copiar en Discord, con una hora de ejemplo en tu propia zona horaria: una prueba con tus propios roles (MT, OT, GH, KH, DPS y un rol Portal propio), una prueba con Tank, Healer y DPS, una mazmorra y una clase con Attending. Elige una con **Parte siguiente**, haz clic en **Seleccionar todo** y pulsa Ctrl+C. Combina etiquetas y roles de distintos ejemplos como quieras. Cualquier nombre delante de (tiene / necesita) es un rol, así que renómbralos, añádelos o quítalos.
- **Hora de Discord** (en la misma ventana): escribe una fecha y hora («Sat Nov 28 8:00 PM CT») y obtén códigos de hora de Discord para copiar. Discord los muestra en la zona horaria de cada lector, con una cuenta atrás, y el addon los vuelve a leer cuando pegas la hoja.
- **Las hojas de otros gremios** se leen lo mejor posible: un rol por línea («MT: @Briar», «DD @Rumple», «R Plar: @Revan (Cantgetright86)»), un rol sin nombre es una plaza libre, y de un plan jefe por jefe que repite los roles sin nombres solo cuenta el primer bloque. Las notas sobre equipo y mecánicas se saltan.
- Cuando termine el evento, haz clic en **Vaciar** para vaciar la pestaña. Las cuentas que asociaste a nombres de Discord se conservan para el próximo evento.

**Quién está, quién falta**

- Cada inscripción aparece como **En el grupo**, **En el grupo como (otro rol)**, **Conectado, no en el grupo** o **Desconectado** (con cuánto tiempo), más su rango de gremio, rol de grupo y PC. Los PC por debajo del requisito se muestran en rojo. Con gente que está en varios de tus gremios, el rango sale de un gremio marcado en Gremios donde anunciar; pasa el ratón por la fila para ver las demás.
- La gente de tu grupo que no se inscribió aparece como **No inscrito**.
- Los nombres se asocian por nombre a @cuentas de tus gremios y amigos (las letras decorativas, los emoji y los espacios se ignoran). Un @nombre en una hoja suele ser un nombre de Discord, así que también se busca. «Nombre (@Cuenta)» usa la cuenta escrita ahí, «@Revan (Cantgetright86)» también prueba el nombre entre paréntesis, y cuando ningún nombre coincide exactamente pero solo una cuenta tiene un nombre parecido («zephyrus» en @zephyrus_eso), se usa esa; la descripción emergente de la fila lo dice. Si una asociación está mal o falta, haz clic derecho en la fila > **Fijar cuenta**. **Fijar cuenta (escribirla)** sugiere nombres de tus gremios, amigos, grupo y contactos recientes mientras escribes; haz clic en uno o usa las flechas y Tab. Un nombre que escribes se comprueba al guardar y se guarda con la ortografía del juego; si no se encuentra, el addon lo dice y sugiere nombres parecidos, y **Guardar igualmente** lo guarda tal como lo escribiste. El addon lo recuerda para todos los eventos.
- La línea de arriba muestra las inscripciones de cada sección y cuántas personas están aquí, y las plazas libres:
- Antes de que se forme el grupo: **Plazas de inscripción libres** (por ejemplo «1 tanque, 6 DPS»), las plazas en las que nadie se ha inscrito. Todos los que se inscribieron conservan su plaza.
- Una vez formado el grupo (hora de inicio menos los minutos de los ajustes): **Hace falta ya** (por ejemplo «1 tanque, 1 sanador, 7 DPS»), lo que le falta a tu grupo, así que la gente que se inscribió y no apareció también cuenta como plaza libre.

**Avisar a los que faltan**

- Haz clic derecho en una inscripción para **Susurro** (el texto espera en el cuadro de chat), **Invitar** al grupo, o **Correo** (el correo se abre para que lo envíes). Si está en uno de tus gremios por debajo de tu rango y tu rango puede ascender o degradar, el menú tiene también **Fijar rango** (una línea por gremio); pregunta primero. El menú tiene también las demás entradas de la pestaña Miembros: **Añadir amigo**, **Invitar a Tales of Tribute**, **Viajar a**, **Visitar residencia principal**, **Informe del banco**, **Dar boletos del sorteo**, y para cada uno de tus gremios en que está **Editar nota**, **Ascender**, **Degradar**, **Hacer jefe del gremio** y **Dar la bienvenida en el chat del gremio** donde tu rango lo permite. Cada cambio pregunta primero.
- **Invitar conectados** envía una invitación de grupo a cada inscrito que está conectado y no está en tu grupo (no a Standby).
- **Copiar para Discord** te da una publicación de Discord ya hecha con encabezados, emoji y la hora de inicio en la zona horaria de cada lector. Antes de que se forme el grupo muestra los huecos libres y quién se inscribió; una vez formado, quién falta todavía. Los nombres se escriben como menciones de Discord (**@nombre**), así que Discord avisa a esas personas. Los roles también se escriben como menciones de rol de Discord: los huecos libres como **@Tank**, **@Healer** y **@DPS**, y la lista de inscritos con los nombres de rol de la hoja (**@MT**, **@Portal**...), de modo que un servidor con roles de esos nombres recibe el aviso. Standby, Tentative, Absent y Attending no son roles y se quedan como están. Un menú te deja elegir cualquiera de los dos; el que encaja con el momento va primero. Los eventos sin límite (solo asistentes) siempre dicen que hay sitio para más.

**Llenar los huecos vacíos**

- Con **Invitación automática** activada, quien escriba tu código de invitación en un chat que escuchas, o te lo susurre, recibe una invitación de grupo (en los chats marcados en Escuchar en, en la pestaña Invitación automática). Sin evento pegado, eso funciona en cualquier momento, hasta un grupo completo. Con un evento pegado y **El grupo del evento** elegido en Llenar hasta, empieza en cuanto lo activas, también antes de que se forme el grupo (hasta 2 horas después de la hora de inicio), y se detiene en el tamaño de grupo del evento. El anuncio de sustitutos da el código a la gente; mientras Invitar por código está desactivado, el anuncio omite el código. No se invita a nadie cuando el grupo está lleno, cuando no eres el líder del grupo, o, con El grupo del evento elegido, cuando sus CP (como los muestra su gremio) están por debajo del requisito de la publicación; en su lugar recibes una línea de chat que dice por qué.
- **Buscar gente** en la parte inferior de la pestaña Eventos reúne las formas de llenar huecos: **Anunciar en gremios** y **Copiar para Discord** (cada uno con su propio menú corto) y **Anuncio en el Buscador de grupo**.
- **Copiar para ESO Logs** (su propio botón en la parte inferior de la pestaña Eventos) te da una línea para pegar en el cuadro de descripción de la aplicación Archon cuando subes un registro, con la forma `vLC Friday Fun Run with nUber`: la prueba, el título del evento y el gremio. La prueba es aquella en la que estás al copiar (veterano o normal), o si no la que nombra la hoja de inscripción. El gremio es el primer gremio marcado para Anunciar en los ajustes de Eventos (se omite si el título ya lo nombra).
- **Anunciar en gremios** pone un anuncio en el cuadro de chat de cada gremio marcado, uno tras otro. Pulsa Intro para cada uno. Elige el tipo en el menú: **Pedir inscripciones** (antes del evento, para los huecos en los que nadie se inscribió) o **Pedir sustitutos, unirse ya** (una vez formado el grupo, para ausentes y huecos vacíos). El que encaja con el momento va primero.
- **Buscador de grupo** muestra un anuncio para revisar: la primera línea es su título (el nombre del evento, recortado al límite del Buscador de grupo de 5 palabras, solo letras y espacios), el resto la descripción de la hoja. Toma la prueba de la publicación ("Sunspire", "vSS") y la pone como Veterano salvo que la publicación diga normal (o "nSS") y cambia tu dificultad para que coincida, el estilo de juego (Educativo cuando la publicación dice trainer o training, Speed Run para un zerg o un loot run, Estándar en otro caso), Chat de voz obligatorio con VOICE REQUIRED en la descripción (y en el título cuando el juego lo acepta) cuando la publicación dice learn, fija el mínimo de CP, y fija los roles del grupo según los límites de inscripción (2 tanques, 2 sanadores, 8 DPS para una prueba cuando la publicación no lo dice). Edítalo, y luego pulsa **Crear anuncio**. Aceptas a los solicitantes en la ventana del Buscador de grupo del juego.

**Correo de eventos semanales**

- Abre la pestaña **Comunicaciones** y haz clic en **Correo de gremio** bajo las pestañas.
- En la página del calendario de sesh, selecciona desde el primer número de día hasta el último evento, copia (Ctrl+C) y pégalo en el cuadro de la izquierda (Ctrl+V). El correo de la derecha se escribe al momento. Se lee cada número de día, nombre de evento y hora («8pm» pasa a ser «8 PM»). El mes no está en lo copiado, así que el primer número de día se toma como la fecha con ese número más cercana a hoy.
- **Mostrar: Próximos 7 días** (por defecto) conserva solo los eventos desde hoy hasta el mismo día de la semana siguiente, así que pegar un mes entero sigue dando una semana. **Todo lo pegado** los conserva todos.
- El correo de la derecha se escribe a partir de la **plantilla de correo** del gremio y se puede cambiar a mano. El contador muestra cuántos de los 700 caracteres que admite un correo de gremio se usan (los códigos de color y el icono también cuentan). **Vista previa** lo muestra con sus colores e icono, tal como lo muestra el juego, con Enviar... para pasar al envío. Si el correo pasa de 700, se ajusta solo: primero se omiten los días sin eventos, luego los colores de los títulos de los días y luego el icono. Tus eventos y notas nunca se recortan, y la línea bajo el correo dice qué se omitió.
- **Editar plantilla** (para cada gremio): **Asunto** ({dates} se convierte en las fechas de la semana, como Dec 16-19), **Zona horaria**, **Últimas líneas** (atenuadas), **Invitación de Discord** ({invite} en las últimas líneas; una línea con {invite} se omite mientras está vacía), **Línea de encabezado** ({guild} se convierte en el nombre del gremio), **Aspecto** (Por día: un encabezado [Wednesday, Dec 16] por día con sus eventos debajo; Días con banda: encabezados == WEDNESDAY, DEC 16 ==; Agenda: el nombre del día con sus eventos sangrados debajo; Hora primero: 8 PM  -  Wed Dec 16  -  evento; Compacto: una línea por día, con sus eventos unidos con /; Una línea por evento: «Wed Dec 16, 8 PM Central - Wednesday Training Trial». Todos menos el último indican la zona horaria una vez, al final. **Días vacíos**: omitirlos, o mostrarlos con «Sin eventos» para que el correo cubra toda la semana), **Colores** (un color de encabezado para el encabezado, los encabezados de día y el asunto, y un color de nota para las etiquetas de las notas de arriba: Violeta Fury, oro, azul cielo, verde, verde azulado, rojo, naranja, rosa, blanco, plateado o ninguno) e **Icono** (Calendario, Gremios, Heráldica, Logro, Estrella de campeón, Correo, Viviendas, Escudo de tanque, un estandarte de alianza o ninguno, en tamaño Pequeño, Mediano o Grande).
- **Notas arriba** (lado izquierdo, solo esta semana): líneas como «Special: Holiday screenshot hunt (see Discord)» van arriba del correo, con la palabra antes de los dos puntos en color. No se guardan en la plantilla, y Vaciar las borra.
- **Gremio** y **Rangos** eligen quién lo recibe: todos los rangos, o solo los rangos que marques. Solo pueden enviar los rangos con el permiso **enviar y borrar correo de gremio** del juego; los gremios donde el tuyo no puede aparecen atenuados.
- **Enviar correo de gremio** pregunta primero y luego envía un correo de gremio con el correo de gremio del juego. El último correo semanal que el Toolset envió en ese gremio se borra antes, así que nunca hay más de uno. Los correos que escribiste tú nunca se tocan. Un gremio puede tener 5 correos de gremio a la vez, y cada uno dura 14 días.
- **Recordatorio** (para cada gremio, empieza en Desactivado): **Cada semana** en un día, o **Cada mes** en una fecha (del 1 al 28, o Último día), a una hora de tu propio reloj. Cuando toca, una pequeña ventana emergente ofrece **Abrir**, **Más tarde hoy** (vuelve a preguntar en 2 horas) y **Saltar esta vez**. Si no estabas conectado en ese momento, aparece en tu próximo inicio de sesión. Enviar el correo cuenta como hecho. Nunca envía nada por sí solo.

## Calendario

El calendario de sesh de tu gremio dentro de Guild Toolset: una cuadrícula mensual como la de sesh, con cada evento coloreado por tipo (prueba, mazmorra, JcJ, social). Pasa el ratón por un evento para un vistazo rápido, haz clic en él para ver los detalles a la derecha.

**Vídeo:** mira cómo trabajan juntos el calendario, sesh y la pestaña Eventos. [Verlo en YouTube](https://www.youtube.com/watch?v=VsZIev_NruY) (en inglés).

- **Vista:** Mes o Lista. **Mostrar:** Todos, o un tipo. **Gremio:** el calendario de qué gremio.
- **Detalles del evento:** Abrir en Eventos (lee sus inscripciones), Publicar en el chat del gremio, Copiar para Discord (las horas se muestran en la zona horaria de cada lector), Invitar inscritos.
- **Esta noche en chat:** pone «Tonight: ...» en tu línea del chat de gremio. Tú pulsas Intro.
- **Actualizar Mensaje del día...:** escribe los próximos eventos en el Mensaje del día del gremio, después de preguntar. Solo se sustituye el bloque que escribió Guild Toolset; el resto del mensaje se queda.
- **Correo de gremio semanal:** rellena Comunicaciones > Correo de gremio > Eventos semanales a partir del calendario.
- **Pegar calendario:** sigue funcionando sin el ayudante: copia el calendario de la web de sesh y pégalo.

### Ayudante de calendario

Los addons no pueden conectarse a internet, así que un pequeño ayudante de Windows lee sesh para Guild Toolset. Configúralo una vez:

1. En Discord, escribe `/link` en cualquier canal del servidor de tu gremio. Sesh responde con el enlace de tu calendario. Mantenlo en privado.
2. En el juego: pestaña Calendario > **Enlace de Sesh...**, pega el enlace, y di que sí a la recarga.
3. Consigue [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programa gratuito para Windows para todos los addons de Fury. Activa en él **Guild Toolset Calendar Helper** y ábrelo. **Read now** lee sesh una vez. **Run by itself** lo lee cada 15 minutos, sin ventana.

**Inscripciones (opcional):** haz clic en **Sign in to sesh** en el ayudante: se abre una pequeña ventana de sesh, inicias sesión con Discord y haces clic en tu servidor, y desde entonces las inscripciones de cada evento vienen incluidas, de modo que **Abrir en Eventos** rellena la hoja. El inicio de sesión dura 7 días; el ayudante te avisa antes de que caduque.

El juego recoge los eventos nuevos en tu siguiente inicio de sesión o `/reloadui`. Cada PC guarda su propia copia, así que varios oficiales pueden usarlo.

## Preguntas

**¿Expulsará, añadirá a la lista negra o invitará a gente por su cuenta?**  
No pasa nada a menos que lo actives. La degradación automática es lo único que cambia rangos. Expulsar, la lista negra y los anuncios del Buscador de grupo siempre necesitan tu clic, y las expulsiones y la lista negra piden confirmación. Algunas otras cosas pueden funcionar solas, cada una con su propio interruptor, que empieza desactivado: invitar a quien escriba tu código de invitación del evento y expulsar del grupo a los miembros desconectados (pestaña Invitación automática), invitar a quien susurre una palabra clave de reclutamiento (Invitar automáticamente en Reclutamiento), enviar el correo de bienvenida, enviar el correo de degradación tras una degradación automática, añadir saltadores a la lista de vigilancia, y enviar confirmaciones de boletos del sorteo cuando llega un pago.  

**Lo acabo de instalar y ya tengo un montón de avisos. ¿Ha hecho algo?**  
No. La primera vez, mira 30 días atrás para que puedas revisar retiradas anteriores. No se le hace nada a nadie por ellas.  

**¿Por qué Avisar pone el texto en mi cuadro de chat en lugar de enviarlo?**  
Los addons no pueden enviar mensajes de chat. Pulsa Intro para enviarlo. Los correos se abren ya rellenados y tú pulsas Enviar.  

**A mis banqueros los marcan una y otra vez.**  
Marca su rango en **Ignorar estos rangos** o añade su @nombre en **Ignorar estos @nombres** en las reglas de ese gremio (página Reglas del gremio) y luego escribe `/fgt reset`.  

**No veo una sección Reglas de para mi gremio.**  
Márcalo en Gremios de los que recibir avisos en los ajustes de Guild Toolset (o en la guía Empieza aquí) y recarga. Las secciones Reglas de están en la página Reglas del gremio.  

**¿Por qué Espacio del banco dice «aún sin contar»?**  
El juego solo muestra lo lleno que está un banco del gremio mientras está abierto. Abre cada banco del gremio una vez.  

**¿Tengo que estar conectado para que funcione?**  
Los addons solo funcionan mientras has iniciado sesión. Todo lo que pasó mientras no estabas se recoge en tu próximo inicio de sesión.  

**¿Puede mi rango usar los menús?**  
Los menús hacen lo que el juego deja hacer a tu rango. Si tu rango no puede degradar, expulsar o invitar en ese gremio, el juego no lo permitirá.  

## Más de Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html): haz que tus otras cuentas de este PC coincidan con la principal: ajustes, teclas, ajustes de addons y builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (alfa): para autores de addons y curiosos: qué addon lanza errores y cuál cuesta tiempo.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html): más builds que huecos tiene la armería: variaciones ilimitadas de habilidades, barras, atributos, equipo y puntos de campeón, cargadas con una lista de comprobación paso a paso.
- [Fury's Character Toolset](https://www.esoui.com/downloads/info5078.html): todos tus personajes en un solo tablero: líneas de habilidades, artesanía, investigación, encargos diarios, monedero y equipo.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html): una pequeña tira de contadores en vivo de todos tus addons de Fury (solicitudes, alertas de banco, encargos, espacio en la bolsa y más), y una ventana con una tarjeta para cada uno.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (beta): para DPS: una barra de rotación que muestra tu siguiente habilidad, una repetición de tu rotación después de cada combate, y dos hojas que dicen qué corregir primero.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (beta): para sanadores: las ventajas del grupo de un vistazo, alertas de lo que el grupo necesita, y un desglose de cada combate y cada muerte.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html): cada objeto que tienes en una sola lista, entre todos tus personajes, el banco y tus casas, con exportación a Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html): un addon lleno de pequeñas ayudas: tareas hechas por ti, alertas a tiempo, menos ventanas de confirmación, barras y ventanas propias, y un chat con memoria.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html): para tanques: un aviso cuando tu objetivo no está provocado, una lista de provocaciones con temporizadores, un medidor, tu mitigación frente a los límites, y un desglose completo de cada combate que guardes.

Todos gratis aquí en ESOUI y en Minion.  

## Errores, ideas y código fuente

Los informes de errores y las ideas son bienvenidos en los comentarios.  
Código fuente: [GitHub](https://github.com/AlbertHoffpauir/FurysGuildToolset)

<!-- md-only -->
## Créditos

- El historial del gremio se lee a través de **LibHistoire** de sirinsidiator (Artistic License 2.0).
- Las páginas de ajustes usan **LibAddonMenu-2.0** de Seerah y sirinsidiator.
- Los menús de clic derecho usan **LibCustomMenu** de votan.
- Los detalles de la API del juego vienen de la wiki de ESOUI y del código fuente de la interfaz de ESO de ZeniMax.
- Gracias a Dack por sus comentarios de revisión de código sobre cómo debe leerse el historial del gremio.
- La ruta por zonas (pestaña Reclutar) parte de la idea de **AutoRecruit** de peniku8 y SirNightstorm. El código es mío; gracias por la idea.
- Reagrupar el banco del gremio parte de la idea de **Roomba** de Masteroshi430, Wobin, CrazyDutchGuy, Ayantir y silvereyes. El código es mío; gracias por la idea.
- Mensajes guardados empezó como un addon mío aparte, "Fury's Guild Crier", y ahora forma parte de este conjunto de herramientas.
- Licencia: libre de usar y compartir con fines no comerciales bajo la **PolyForm Noncommercial License 1.0.0** (el archivo LICENSE en GitHub). Venderlo, o cualquier otro uso comercial, necesita una licencia aparte mía: envíame un mensaje privado en ESOUI.
<!-- /md-only -->

## Licencia

Libre de usar y compartir con fines no comerciales bajo la **PolyForm Noncommercial License 1.0.0** (el archivo LICENSE en GitHub). Venderlo, o cualquier otro uso comercial, necesita una licencia aparte mía: envíame un mensaje privado en ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.

# Historial de cambios

Todo lo que cambia para el usuario, en lenguaje llano. Las versiones antiguas
del traductor Python no se listan: el producto actual empieza en la 2.1.0.

## 2.2.3

- Mejoras de estabilidad y correcciones menores.
- El paquete incluye una carpeta `examples` con 22 pseudocodigos de prueba:
  `psc2rap -l` los convierte todos en `output/lote/`.

## 2.2.2

- El paquete incluye la carpeta `examples` con los 22 pseudocodigos de prueba.
- `-l` sin carpeta elige automaticamente donde buscar los `.psc`.

## 2.2.1

- Los mensajes vuelven a verse como en la version clasica: la revision de
  archivos lista todo lo que encontro y resume cuantos archivos reviso, el
  volcado de un `.rap` muestra su tamano y cuantos bloques tiene, y el
  coordinador confirma cuando el servidor local arranca y cuando se detiene.
- Los errores salen siempre con el mismo encabezado, para reconocerlos de un
  vistazo en la terminal.
- Si escribes un comando que no existe, el mensaje ya no se confunde con un
  archivo que falta.

## 2.2.0

- Las asignaciones que llaman a un subproceso propio dentro de una operacion
  (por ejemplo `mat[f,5] <- redon(promIndiv(mat,f))`) ahora se traducen
  correctamente, conservando el redondeo y cualquier funcion que envuelva la
  llamada.
- El mismo arreglo cubre los casos recursivos.

## 2.1.1

- El instalador de Windows descarga el paquete correcto (la version anterior
  pedia un archivo con un nombre distinto y fallaba).
- Tanto el instalador de Windows como el de Linux reintentan la descarga si la
  red falla y, como ultimo recurso, indican de donde bajar el paquete a mano.
- El instalador limpia por completo cualquier instalacion anterior y avisa si
  queda una version vieja que la terminal sigue usando.

## 2.1.0

- Primera version del traductor nativo, sin Python: instalar es un solo
  comando y no hay que preparar nada mas.
- Mismos comandos que la version clasica.
- Activacion de licencia desde el propio programa.
- Aviso automatico cuando hay una version nueva.

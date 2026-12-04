<p align="center">
  <img src="logo.png" width="140" height="140" alt="psc2rap">
</p>

<h1 align="center">Pseint2Rap</h1>

<p align="center">
  <a href="https://github.com/ZLostTK/Pseint2Rap/releases"><img src="https://img.shields.io/github/v/release/ZLostTK/Pseint2Rap?style=flat&colorA=0f172a&colorB=38bdf8&label=version" alt="ultima version"></a>
  <a href="https://github.com/ZLostTK/Pseint2Rap/releases"><img src="https://img.shields.io/github/downloads/ZLostTK/Pseint2Rap/total?style=flat&colorA=0f172a&colorB=38bdf8&label=descargas" alt="descargas"></a>
  <a href="https://github.com/ZLostTK/Pseint2Rap/stargazers"><img src="https://img.shields.io/github/stars/ZLostTK/Pseint2Rap?style=flat&colorA=0f172a&colorB=38bdf8&label=stars" alt="stars"></a>
  <img src="https://img.shields.io/badge/Rust-nativo-dea584?style=flat&colorA=0f172a&colorB=dea584&logo=rust" alt="hecho en Rust">
  <img src="https://img.shields.io/badge/plataformas-Linux%20%7C%20Windows-4c1?style=flat&colorA=0f172a&colorB=4c1" alt="Linux y Windows"><br>
  <a href="https://discord.com/invite/wbPPpcPfMS"><img src="https://img.shields.io/badge/Discord-AnxerShop-5865F2?style=flat&colorA=0f172a&colorB=5865F2&logo=discord&logoColor=white" alt="Discord de AnxerShop"></a>
  <img src="https://img.shields.io/badge/SEMESTRAL-%2425_MXN-22c55e?style=flat&colorA=0f172a&colorB=22c55e" alt="SEMESTRAL $25 MXN">
  <img src="https://img.shields.io/badge/LIFETIME-%24120_MXN-a855f7?style=flat&colorA=0f172a&colorB=a855f7" alt="LIFETIME $120 MXN">
</p>

<p align="center">
  Convierte pseudocodigo de <b>PSeInt</b> en diagramas de flujo <b>reales</b> de RAPTOR 2016
  (archivos <code>.rap</code> binarios), verificados abriendose y ejecutandose en RAPTOR 4.0.7.1.
</p>

<p align="center">
  Un binario nativo, sin dependencias: instalas, activas tu licencia y conviertes.
</p>

## Instalar

**Linux / macOS**

```bash
curl -fsSL https://raw.githubusercontent.com/ZLostTK/Pseint2Rap/main/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/ZLostTK/Pseint2Rap/main/install.ps1 | iex
```

El instalador descarga el release mas reciente, crea los comandos `psc2rap` y
`pseint2rap` en tu PATH y deja todo listo. Si tienes una instalacion anterior
(version Python), la elimina por completo y la sustituye. Reabre la terminal
despues de instalar.

## Licencia

psc2rap es software de pago. Sin licencia el programa instala y muestra la
ayuda, pero no convierte.

| Plan | Precio | Duracion | Dispositivos |
| --- | --- | --- | --- |
| SEMESTRAL | **$25 MXN** | 183 dias | 3 |
| LIFETIME | **$120 MXN** | indefinida | 3 |

**Pide tu licencia por correo (anxerdev@gmail.com) o en el Discord de
AnxerShop: https://discord.com/invite/wbPPpcPfMS**

Recibes una clave `AXS-XXXX-XXXX-XXXX` y la activas:

```bash
psc2rap --activate AXS-XXXX-XXXX-XXXX
```

- **3 dispositivos por clave**: `psc2rap --deactivate` libera el cupo al
  instante para mover la licencia a otra maquina.
- **Funciona sin internet**: la conversion es 100% local y la licencia se
  verifica en tu maquina; con conexion periodica se mantiene al dia sola.
- `psc2rap --license` muestra plan, vencimiento y dispositivo.

## Uso

```text
psc2rap <archivo> [-o salida.rap]     convertir un pseudocodigo
```

```text
Conversion
  programa.psc [-o salida.rap]      convertir un pseudocodigo a .rap
  programa.ext [-o salida.rap]      convertir un .ext del coordinador IA
  -l, --lote [carpeta]              convertir todos los .psc (a output/lote/)

Verificacion
  -c, --check <archivo|carpeta>     buscar bugs de origen en .psc
  -d, --dump <archivo.rap>          volcar la estructura interna del .rap

RAPTOR en vivo (requiere RAPTOR instalado; Wine en Linux)
  -r, --run <archivo.rap> [entradas...]   ejecutar con F5 y responder los dialogos
  -b, --barrido [dir]               abrir todos los .rap y detectar errores

Coordinador IA (modelo en el navegador, tu proveedor)
  -i, --ui                          abrir el coordinador en http://127.0.0.1:8612
  -e, --exam [n] [--ram MB] [--cpu N]   examen de n escenarios con calificacion

Licencia
  --activate <clave>                activar tu clave en esta maquina
  --license                         estado: plan, vencimiento, dispositivo
  --deactivate                      liberar el cupo de esta maquina

Actualizacion
  -u, --update                      buscar actualizaciones
                                    (avisa solo si hay una nueva, 1 vez al dia)

Opciones
  -h, --help                        esta ayuda (tambien sin argumentos)
  -v, --version                     version
```

## Que traduce

| PSeInt | Raptor |
| --- | --- |
| `Algoritmo ... FinAlgoritmo` | subchart `main` (Start/End) |
| `Definir x Como Entero/Real/Caracter/Logico` | asignacion inicial `x:=0 / 0.0 / "" / true` |
| `Escribir a, b, c` | `PUT "a" + b + "c"` (expresion concatenada con `+`) |
| `Escribir ... Sin Saltar` | PUT sin salto de linea (`_new_line=False`) |
| `Escribir ...` seguido de `Leer x` | **GET con prompt-expresion** (`_input_expression=True`): literales citados y variables concatenadas con `+`; RAPTOR **evalua** el prompt al mostrar el dialogo (p. ej. `"Ingrese el " + i + "° = "` muestra `Ingrese el 1° =`) |
| `x <- expr` / `x = expr` | `x:=expr`; si la expresion es booleana se genera un Selection `Verdadero/Falso` |
| `Si flag Entonces` (condicion booleana simple) | `flag = true` |
| `Si/SiNo/FinSi` | Selection (Yes/No) |
| `Mientras c Hacer` | Loop con test arriba, salida `not (c)` |
| `Repetir ... Hasta Que c` | Loop con test abajo (cuerpo antes del test) |
| `Para i<-a Hasta b [Con Paso p]` | `i:=a` + Loop (salida `i > b`, o `i < b` con paso negativo) + incremento al final del cuerpo |
| `Segun x Hacer ... De Otro Modo` | cadena de Selection anidados |
| `SubProceso n(p...)` / `SubProceso r <- n(p...)` | tab de procedimiento + `Call`; **direcciones analizadas automaticamente**: lee y escribe -> `in out`, solo escribe -> `out`, solo lee -> `in` (los literales solo pueden ir a parametros `in`) |
| `Dimension v[n]` / `mat[f,c]` | arrays de Raptor `v[i]`, `mat[f,c]` (2D **nativo** segun doc oficial; se omiten: Raptor crea los arrays con la primera asignacion/GET) |
| comentarios `//` iniciales | CommentBox verde junto al Start |
| `Mostrar` / `Imprimir` | alias de `Escribir` |
| `Escribir ... Sin Bajar` | alias de `Sin Saltar` |
| `Escribir a " texto" x` (args separados por espacios) | PUT con argumentos separados por yuxtaposicion |
| `Limpiar Pantalla` / `Borrar Pantalla` | omitido con aviso (RAPTOR no limpia consola) |
| `Esperar Tecla` / `Esperar N Segundos` | omitido con aviso |
| `Para i Desde a Hasta b` | forma flexible de `Para i <- a Hasta b` |
| `Para cada elemento de A Hacer` | loop indexado con `elemento:=A[idx]` antes del cuerpo y `A[idx]:=elemento` al final (escritura de vuelta, semantica PSeInt) |
| `Funcion Nombre` (sin parentesis) | subproceso sin retorno ni parametros |
| `Saludar` (llamada sin parentesis) | `Call Saludar()` |
| `x por referencia` en parametros | se analiza el uso real: `in`/`out`/`in out` |
| `Si cond Entonces acc` (en una linea) | Selection con la accion dentro |
| `Entonces acc` en linea propia | se une al cuerpo del `Si` |
| `Fin Si` / `Fin Para` / `Fin Segun` (con espacio) | igual que `Finsi`/`Finpara`/`Finsegun` |
| `Leer a b c` (sin comas) | varios GET |
| operadores `~` `&` `\|` | `not` / `and` / `or` |
| `a Es Mayor/Menor (o Igual) Que b` | `a > / < / >= / <= b` |
| `n Es Par / Impar` | `(n mod 2) = 0 / <> 0` |
| `b Es Multiplo De i` | `(b mod i) = 0` |
| `c Es Entero / Real / Positivo / Negativo` | `(c = floor(c))` / `<>` / `> 0` / `< 0` |
| `Segun` con etiquetas multiples o negativas (`-1,-5:`) | condicion `x = -1 or x = -5` en la cadena de Selection |
| `Leer` dentro de subprocesos, `Definir` locales | init local del subproceso (no contaminan el main) |

Funciones (verificado contra la ayuda oficial de PSeInt y la doc de RAPTOR 2016):
`RC/RAIZ->sqrt, ABS->abs, LN->log, EXP->e^(x), SEN/COS/TAN->sin/cos/tan,
ASEN/ASIN->arcsin, ACOS->arccos, ATAN(x)->arctan(x,1) (la firma oficial es arctan(y,x)),
TRUNC->floor (aviso: hacia cero, difiere con negativos), REDON->floor(x+0.5),
AZAR(n)->floor(n*random), ALEATORIO(a,b)->floor((b-a+1)*random)+a,
LONGITUD->Length_Of, CONCATENAR->+, MAYUSCULAS/MINUSCULAS->sin equivalente
(aviso; el patron de comparacion lo resuelve), SUBCADENA->aviso (no hay
left/right en RAPTOR: usar bucle con s[i]), CONVERTIRANUMERO/ATEXTO->aviso,
MAXIMO/MINIMO->max/min, ASCII->To_ASCII, CARACTER->To_Character, PI->pi`.
Consultas de tipo RAPTOR disponibles por nombre: `Is_Number, Is_String,
Is_Character, Is_Array, Is_2D_Array`.

Caso especial: `Minusculas(v) = "s"` (comillas simples o dobles) -> `(v = "s" or v = "S")`
(Raptor 2016 no tiene to_lower).

## Proteccion automatica con Is_Number

RAPTOR convierte a numero lo tecleado en un GET si parece numerico (`"3"` guarda `3`),
y comparar numero con string da el error de ejecucion
`Can't compare these values: NUMBER_KIND STRING_KIND`.

El traductor **detecta la intencion** de los rangos de caracteres en un `Si`
(`(mat[f,c] >= "A" Y mat[f,c] <= "Z") O (mat[f,c] >= "a" ... <= "z")`, digitos `>= "0" <= "9"`)
y reestructura automaticamente con una variable temporal:

```text
esNum1 := mat[f,c]
Si Is_Number(esNum1) Entonces -> rama de numeros (digitos primero)
SiNo -> comparaciones de letras con la temporal
```

Cubre el patron clasificador completo (letra/digito/especial anidado), los `Si` de solo
digitos y los de solo letras (un numero va a la rama SiNo). Cada aplicacion avisa en la
conversion. `Is_Number/Is_String/Is_Array` existen en RAPTOR 2016.

## Coordinador IA opcional

`psc2rap -i` abre un asistente en tu navegador (`http://127.0.0.1:8612`) que
genera el `.ext` a partir de tu pseudocodigo con el modelo que tu elijas:
Groq, Google AI Studio, OpenRouter, Cerebras, Mistral o modelos locales
(Ollama, LM Studio, llama-server - autodetectados al arrancar). El traductor
revalida todo lo que propone el modelo antes de convertir: **el modelo
propone, el traductor dispone**. Tu configuracion y claves viven solo en tu
navegador.

## Historial de cambios

En [CHANGES.md](CHANGES.md) esta el detalle de cada version, en lenguaje llano.

## Actualizaciones

```bash
psc2rap -u
```

```text
version actual: 2.2.0
version remota: 2.3.0
hay version nueva: 2.3.0 (tienes 2.2.0).
vuelve a ejecutar el instalador:
  curl -fsSL https://raw.githubusercontent.com/ZLostTK/Pseint2Rap/main/install.sh | bash
```

(En Windows el mismo mensaje indica `irm ... | iex`.) Ademas avisa solo, una
vez al dia, si existe una version nueva.

## Requisitos

- Conversion y coordinador: ninguno aparte (todo viene en el instalador; el
  coordinador usa `npm install` automatico si tienes Node, o avisa como
  activarlo)
- `-r` / `-barrido`: RAPTOR 2016 instalado (Wine en Linux)

## Creditos

<p align="center">
  <a href="https://github.com/ZLostTK">
    <img src="https://github.com/ZLostTK.png?size=100" width="100" alt="ZLostTK"/>
  </a>
  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://github.com/AdvvyX">
    <img src="https://github.com/AdvvyX.png?size=100" width="100" alt="AdvvyX"/>
  </a>
  <br/>
  <a href="https://github.com/ZLostTK"><b>ZLostTK</b></a>
  <sub>autor</sub>
  &nbsp;&middot;&nbsp;
  <a href="https://github.com/AdvvyX"><b>AdvvyX</b></a>
  <sub>expresiones y funciones RAPTOR</sub>
</p>

## Soporte

Correo: **anxerdev@gmail.com** - Discord: **https://discord.com/invite/wbPPpcPfMS**

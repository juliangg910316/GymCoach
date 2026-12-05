# Especificación funcional — GymCoach

*Versión inicial: 2026-12-04 · Estado: aprobada (2026-12-04) · Actualizada: 2026-12-05 con lo decidido en las specs 001–004 (implementadas)*

> Visión global del producto. Los requisitos de cada funcionalidad (RF en EARS, navegación, casos límite y criterios de finalización) viven en las specs numeradas de `specs/` (ver la sección 7). Aquí solo están los **requisitos comunes**, que aplican a todas (sección 6). Los principios innegociables están en `docs/constitution.md`, y la arquitectura en `AGENTS.md`.

## 1. Descripción

**GymCoach** es una aplicación Flutter para Android e iOS, de **uso personal**, que acompaña la rutina del gimnasio: planificar la rutina, registrar cada entrenamiento (ejercicios, series, peso y repeticiones), saber qué días fui y cuáles no, y seguir la evolución del peso corporal y de las medidas. Un **coach de IA** sugiere rutinas según mis objetivos y da recomendaciones a partir de mis datos de un periodo.

### Problema
Llevar la rutina en notas o de memoria hace difícil saber si progreso, si soy constante o si debería cambiar algo. Necesito apuntar rápido en el gimnasio y que los datos se conviertan en información útil y en consejos concretos.

### Objetivos (v1)
- Crear mi rutina y seguirla día a día.
- Registrar un entrenamiento en el gimnasio en pocos toques (peso y repeticiones por serie).
- Ver mi constancia, mi progreso por ejercicio, mi peso y mis medidas.
- Recibir rutinas y recomendaciones de la IA basadas en mis datos reales.
- Código limpio, con arquitectura clara y tests.

## 2. Decisiones

| Tema | Decisión |
| --- | --- |
| Nombre | **GymCoach** (paquete `gym_coach`, `com.juliangg.gym_coach`) |
| Usuario | Personal (el autor). Sin cuentas visibles |
| Plataformas | Android e iOS |
| Idiomas de la interfaz | Español, portugués e inglés, elegibles en Ajustes. Por defecto, **Idioma del sistema**: el del móvil, y si no es ninguno de los tres, **inglés** (cambio del 2026-12-05, spec 001 RF-36–RF-39) |
| Rutina | **Una sola rutina** a la vez. El usuario elige si es **semanal** (1 semana que se repite) o **mensual** (ciclo de **4 semanas** que se repite; cada semana puede ser distinta, p. ej. subir cargas y descargar en la 4.ª). Crear otra (a mano o desde la IA) sustituye a la actual, con confirmación |
| Entrenamiento del día | Parte de lo previsto en la rutina para ese día, pero se puede registrar un **entrenamiento distinto** (otros ejercicios, o entrenar un día sin nada previsto) |
| Días pasados | Se puede registrar o editar el entrenamiento de **cualquier día pasado**. Los días futuros no (confirmado en la spec 003) |
| Registro | Pestaña **Hoy**, la inicial: muestra lo previsto con las series precargadas. Cada cambio se guarda al momento, sin botón. Un día está **entrenado** si tiene al menos una serie hecha (spec 003) |
| Asistencia | Pantalla abierta desde Hoy. Las faltas se calculan con la **rutina actual** y solo desde su fecha de inicio; editar o sustituir la rutina las recalcula. Los días entrenados sin nada previsto son **extra** y no suman a la adherencia. Racha en semanas cumplidas (spec 004) |
| Datos | **Locales** (drift / SQLite). Sin sincronización en la v1 |
| Unidades | Peso en kg o lb y medidas en cm o in, a elección del usuario. Se guardan siempre en kg y cm |
| Backend | **Supabase**: Auth anónima (invisible para el usuario) + Edge Function `ai-coach`. Sin tablas en Postgres en la v1 |
| IA | Claude Opus 5.5 como proveedor principal; Gemini como alternativa intercambiable en la Edge Function. Salida en JSON con esquema |
| Sin conexión | Todo funciona sin internet salvo el coach de IA, que avisa de que necesita conexión |
| Navegación | Barra inferior con **Hoy**, **Rutina**, **Ejercicios** y **Ajustes**; la asistencia se abre desde Hoy. Cada spec define el resto de la suya |

### Riesgos aceptados
- **Sin copia de seguridad en la v1:** al desinstalar o cambiar de móvil se pierden los datos (como en Rueda Viva). Exportar o sincronizar, en la v2.
- **Coste de la IA:** se paga por uso en la API (aprox. < 2 USD/mes con uso personal). Las suscripciones de chat de Claude o Gemini no lo cubren.
- **Dependencia de Supabase para la IA:** si el proyecto gratuito se pausa por inactividad, el coach deja de responder hasta reactivarlo; el resto de la app sigue funcionando.
- **Consejos de IA:** son orientativos, no sustituyen a un profesional. La app lo indica junto a cada recomendación.

## 3. Modelo de datos (cerrado hasta la spec 004; lo que falta se cierra en el plan de cada spec)

| Entidad | Campos principales | Notas |
| --- | --- | --- |
| `Ejercicio` | `id`, `nombre`, `grupoMuscular`, `predefinido` | Catálogo: predefinidos (traducidos con su clave) + propios |
| `Rutina` | `id`, `nombre`, `tipo` (semanal \| mensual), `fechaInicio` | Una sola. Semanal = 1 semana; mensual = 4. Sustituirla conserva el historial de entrenamientos |
| `DiaRutina` | `id`, `rutinaId`, `semana` (1–4), `diaSemana` (L–D), `nombre` | "Semana 2 · Lunes – Pecho y tríceps". En la semanal, siempre `semana = 1` |
| `EjercicioPlanificado` | `id`, `diaRutinaId`, `ejercicioId`, `orden`, `series`, `repsObjetivo`, `pesoObjetivoKg?` | |
| `Entrenamiento` | `id`, `dia` (`yyyy-MM-dd`, único) | Sin relación con la rutina: no guarda `asistio` ni el día de la rutina, que se calculan (spec 003, D-1). Editar o borrar la rutina no lo toca. Un entrenamiento vacío sigue guardado |
| `EjercicioRealizado` | `id`, `entrenamientoId`, `ejercicioId`, `orden` | El mismo ejercicio puede aparecer dos veces en un día. Un ejercicio propio en uso se archiva, no se borra |
| `Serie` | `id`, `ejercicioRealizadoId`, `orden`, `pesoKg`, `reps` (1–100), `hecha` | Peso 0 permitido (peso corporal o sin escribir) |
| `RegistroPeso` | `id`, `dia`, `pesoKg` | |
| `RegistroMedida` | `id`, `dia`, `zona`, `valorCm` | Zonas: pecho, cintura, cadera, brazo, muslo… |
| `Preferencias` | `unidadPeso`, `unidadMedida`, `idioma`, `objetivo?` | `idioma`: sistema, es, pt o en (spec 001). `objetivo`, en la spec 008 |

**Datos derivados** (se calculan en `domain/`, no se guardan): semana del ciclo de un día (`(semanas desde fechaInicio) mod nº de semanas` + 1); lo previsto para un día (la rutina actual; nada antes de su inicio ni en los descansos); día entrenado (≥ 1 serie hecha); estado de cada día en la asistencia (entrenado, extra, falta, pendiente o previsto); adherencia (días previstos entrenados / días previstos, hasta hoy); racha de semanas cumplidas; volumen (peso × reps) por entrenamiento, ejercicio y grupo muscular; récords por ejercicio; tendencia del peso; evolución de las medidas; resumen para la IA.

## 4. Coach de IA (visión)

- La app calcula un **resumen** del periodo elegido (p. ej. últimas 4–8 semanas) y lo envía a la Edge Function con el objetivo del usuario y el idioma activo.
- **Sugerir rutina:** la IA devuelve una rutina en JSON con el mismo esquema que una rutina de la app; el usuario la revisa y puede **importarla**: sustituye a la rutina actual (con confirmación) y queda editable.
- **Recomendaciones:** la IA devuelve una lista estructurada (título, explicación, prioridad, ejercicio o métrica relacionada).
- Cada respuesta se valida contra el esquema. Si no es válida o la IA la rechaza, se muestra un error comprensible.

## 5. Catálogo inicial de ejercicios

Se define en la spec 001 (unos 30 ejercicios básicos por grupo muscular, con sus nombres en es, pt y en).

## 6. Requisitos comunes (aplican a todas las specs)

- RC-1: SI falla una operación de guardado, edición o borrado, ENTONCES EL SISTEMA muestra un mensaje de error comprensible y conserva los datos que el usuario había introducido.
- RC-2: SI una pantalla no tiene datos que mostrar, ENTONCES EL SISTEMA muestra un mensaje que explica qué hacer para empezar, en lugar de una pantalla vacía.
- RC-3: EL SISTEMA muestra todos los textos en el idioma activo (español, portugués o inglés: el elegido en Ajustes o, con Idioma del sistema, el del móvil), incluidos los textos propios de Flutter.
- RC-4: EL SISTEMA muestra los pesos en la unidad elegida (kg o lb) y las medidas en la elegida (cm o in), y acepta la entrada en esas mismas unidades, con el formato numérico y de fechas del idioma activo.
- RC-5: EL SISTEMA no borra ningún dato sin una confirmación explícita del usuario.
- RC-6: SI no hay conexión al usar el coach de IA, ENTONCES EL SISTEMA lo indica con un mensaje propio (no un error técnico); el resto de funciones no requiere conexión.

## 7. Alcance

### MVP (v1): specs propuestas

Orden de implementación propuesto: 001 → 002 → … → 009. Implementadas: 001–004 (2026-12-05).

| Spec | Contenido |
| --- | --- |
| `001-ejercicios-y-ajustes` ✅ | Esqueleto de la app, catálogo de ejercicios (predefinidos + propios) y ajustes de unidades e idioma |
| `002-rutinas` ✅ | Crear y editar la rutina (semanal o mensual, a elección) con sus días y ejercicios planificados; copiar la semana anterior; sustituirla por otra |
| `003-entrenamientos` ✅ | Pestaña Hoy: lo previsto en la rutina o un entrenamiento distinto, series con peso y repeticiones marcadas como hechas, guardado automático y «la última vez» de cada ejercicio |
| `004-asistencia` ✅ | Calendario mensual con días entrenados, extra, faltas y pendientes; adherencia del mes y de las últimas 4 semanas; racha de semanas |
| `005-peso-corporal` | Registro del peso y su evolución |
| `006-medidas` | Registro de medidas por zona y su evolución |
| `007-progreso` | Progreso por ejercicio: récords, volumen y gráficas |
| `008-coach-ia` | Supabase (Auth anónima + Edge Function), objetivo del usuario, sugerir rutina e importarla, y recomendaciones |
| `009-diseno-visual` | Paleta, modo claro y oscuro, tipografía e icono |

### v2
- Copia de seguridad o sincronización con Supabase (Postgres).
- Exportar datos (CSV).
- Temporizador de descanso entre series.
- Recordatorios de entrenamiento.
- Conversación libre con el coach.

## 8. Dudas abiertas (se resuelven en la spec correspondiente)

Resueltas el 2026-12-04: rutina semanal o mensual (ciclo de 4 semanas) a elección del usuario; una sola rutina; idioma de reserva inglés; se puede registrar un entrenamiento distinto al previsto; se puede registrar o editar cualquier día pasado.

Resueltas en las specs 002 y 003: las semanas 2–4 se montan a mano o con **Copiar la semana anterior**; la fecha de inicio (siempre un lunes) se puede cambiar al editar la rutina; no se registran días futuros.

- Ninguna abierta.

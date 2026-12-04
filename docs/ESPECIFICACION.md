# Especificación funcional — GymCoach

*Versión inicial: 2026-12-04 · Estado: borrador*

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
| Idiomas de la interfaz | Español, portugués e inglés, según el idioma del móvil. Si no es ninguno de los tres: inglés *(pendiente de confirmar)* |
| Datos | **Locales** (drift / SQLite). Sin sincronización en la v1 |
| Unidades | Peso en kg o lb y medidas en cm o in, a elección del usuario. Se guardan siempre en kg y cm |
| Backend | **Supabase**: Auth anónima (invisible para el usuario) + Edge Function `ai-coach`. Sin tablas en Postgres en la v1 |
| IA | Claude Opus 5.5 como proveedor principal; Gemini como alternativa intercambiable en la Edge Function. Salida en JSON con esquema |
| Sin conexión | Todo funciona sin internet salvo el coach de IA, que avisa de que necesita conexión |
| Navegación | Cada spec define la suya |

### Riesgos aceptados
- **Sin copia de seguridad en la v1:** al desinstalar o cambiar de móvil se pierden los datos (como en Rueda Viva). Exportar o sincronizar, en la v2.
- **Coste de la IA:** se paga por uso en la API (aprox. < 2 USD/mes con uso personal). Las suscripciones de chat de Claude o Gemini no lo cubren.
- **Dependencia de Supabase para la IA:** si el proyecto gratuito se pausa por inactividad, el coach deja de responder hasta reactivarlo; el resto de la app sigue funcionando.
- **Consejos de IA:** son orientativos, no sustituyen a un profesional. La app lo indica junto a cada recomendación.

## 3. Modelo de datos (borrador; se cierra en el plan de cada spec)

| Entidad | Campos principales | Notas |
| --- | --- | --- |
| `Ejercicio` | `id`, `nombre`, `grupoMuscular`, `predefinido` | Catálogo: predefinidos (traducidos con su clave) + propios |
| `Rutina` | `id`, `nombre`, `tipo` (semanal \| mensual), `activa` | Solo una activa a la vez *(por confirmar)* |
| `DiaRutina` | `id`, `rutinaId`, `orden` / día de la semana, `nombre` | "Lunes – Pecho y tríceps" |
| `EjercicioPlanificado` | `id`, `diaRutinaId`, `ejercicioId`, `orden`, `series`, `repsObjetivo`, `pesoObjetivoKg?` | |
| `Sesion` | `id`, `dia` (`yyyy-MM-dd`), `diaRutinaId?`, `asistio`, `nota?` | Un día sin sesión o con `asistio = false` cuenta como falta si estaba planificado |
| `EjercicioRealizado` | `id`, `sesionId`, `ejercicioId`, `hecho` | |
| `Serie` | `id`, `ejercicioRealizadoId`, `orden`, `pesoKg`, `reps` | Peso 0 permitido (peso corporal) |
| `RegistroPeso` | `id`, `dia`, `pesoKg` | |
| `RegistroMedida` | `id`, `dia`, `zona`, `valorCm` | Zonas: pecho, cintura, cadera, brazo, muslo… |
| `Preferencias` | `unidadPeso`, `unidadMedida`, `objetivo?` | |

**Datos derivados** (se calculan en `domain/`, no se guardan): volumen (peso × reps) por sesión, ejercicio y grupo muscular; récords por ejercicio; adherencia (días asistidos / días planificados); tendencia del peso; evolución de las medidas; resumen para la IA.

## 4. Coach de IA (visión)

- La app calcula un **resumen** del periodo elegido (p. ej. últimas 4–8 semanas) y lo envía a la Edge Function con el objetivo del usuario y el idioma activo.
- **Sugerir rutina:** la IA devuelve una rutina en JSON con el mismo esquema que una rutina de la app; el usuario la revisa y puede **importarla** como rutina editable.
- **Recomendaciones:** la IA devuelve una lista estructurada (título, explicación, prioridad, ejercicio o métrica relacionada).
- Cada respuesta se valida contra el esquema. Si no es válida o la IA la rechaza, se muestra un error comprensible.

## 5. Catálogo inicial de ejercicios

Se define en la spec 001 (unos 30 ejercicios básicos por grupo muscular, con sus nombres en es, pt y en).

## 6. Requisitos comunes (aplican a todas las specs)

- RC-1: SI falla una operación de guardado, edición o borrado, ENTONCES EL SISTEMA muestra un mensaje de error comprensible y conserva los datos que el usuario había introducido.
- RC-2: SI una pantalla no tiene datos que mostrar, ENTONCES EL SISTEMA muestra un mensaje que explica qué hacer para empezar, en lugar de una pantalla vacía.
- RC-3: EL SISTEMA muestra todos los textos en español, portugués o inglés según el idioma del móvil, incluidos los textos propios de Flutter.
- RC-4: EL SISTEMA muestra los pesos en la unidad elegida (kg o lb) y las medidas en la elegida (cm o in), y acepta la entrada en esas mismas unidades, con el formato numérico y de fechas del idioma activo.
- RC-5: EL SISTEMA no borra ningún dato sin una confirmación explícita del usuario.
- RC-6: SI no hay conexión al usar el coach de IA, ENTONCES EL SISTEMA lo indica con un mensaje propio (no un error técnico); el resto de funciones no requiere conexión.

## 7. Alcance

### MVP (v1): specs propuestas

Orden de implementación propuesto: 001 → 002 → … → 009.

| Spec | Contenido |
| --- | --- |
| `001-ejercicios-y-ajustes` | Esqueleto de la app, catálogo de ejercicios (predefinidos + propios) y ajustes de unidades |
| `002-rutinas` | Crear, editar y activar una rutina semanal o mensual con sus días y ejercicios planificados |
| `003-entrenamiento` | Entrenamiento del día: ejercicios de la rutina, marcar hecho o no, series con peso y repeticiones |
| `004-asistencia` | Calendario de días asistidos y faltas, y adherencia del periodo |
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

## 8. Dudas abiertas (se resuelven antes o durante la spec correspondiente)

- [NECESITA ACLARACIÓN] ¿Qué es exactamente una rutina **mensual**: 4 semanas distintas que rotan, o un plan por fechas? (spec 002)
- [NECESITA ACLARACIÓN] ¿Puede haber varias rutinas guardadas con solo una activa? (spec 002)
- [NECESITA ACLARACIÓN] Idioma de reserva si el móvil no está en es, pt ni en (propuesto: inglés).
- [NECESITA ACLARACIÓN] ¿Se puede registrar un entrenamiento fuera de la rutina o de un día pasado? (spec 003)

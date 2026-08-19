# F1 Hub

Aplicación móvil multiplataforma desarrollada con Flutter para consultar
información actual de Fórmula 1. La aplicación presenta pilotos, carreras y
clasificaciones de pilotos y constructores mediante una navegación inferior.

Los datos se obtienen en tiempo real desde [F1 API](https://f1api.dev/). La
aplicación no incluye una base de datos local: necesita conexión a Internet
para cargar o actualizar la información.

## Funcionalidades

- Listado de pilotos de la temporada actual.
- Calendario de carreras dividido entre próximas y pasadas.
- Clasificación actual de pilotos y constructores.
- Actualización manual de cada vista mediante `pull to refresh`.
- Estados visuales para carga, listas vacías y errores de red.
- Tema claro y oscuro basado en Material 3.
- Banderas de países y tipografías de la marca incluidas como recursos.

## Requisitos

- Flutter instalado y disponible en el `PATH`.
- Dart SDK compatible con `^3.12.2`.
- Android Studio y un emulador o dispositivo Android para ejecutar en Android.
- Xcode y macOS para ejecutar en iOS.
- Conexión a Internet para consultar la API.

Comprueba la instalación local con:

```bash
flutter doctor
```

## Instalación y ejecución

Desde la raíz del proyecto:

```bash
flutter pub get
flutter run
```

Para seleccionar un dispositivo concreto:

```bash
flutter devices
flutter run -d <device-id>
```

La configuración Android establece `minSdk` en 26. Para generar un APK de
prueba:

```bash
flutter build apk
```

## Comandos útiles

```bash
# Analizar errores y convenciones de Dart
flutter analyze

# Ejecutar las pruebas disponibles
flutter test

# Formatear el código Dart
dart format lib
```

Actualmente no hay pruebas automatizadas dentro del directorio `test/`.

## Arquitectura

El código fuente está organizado por responsabilidad y funcionalidad:

```text
lib/
├── main.dart                         # Entrada y navegación principal
├── core/
│   ├── theme/                        # Temas claro y oscuro
│   ├── ui/                           # Componentes compartidos de estado
│   └── utils/                        # Utilidades, como banderas de países
├── data/
│   ├── models/                       # Modelos y respuestas JSON
│   ├── repositories/                 # Abstracción de acceso a datos
│   ├── services/                     # Cliente HTTP de F1 API
│   └── providers.dart                # Proveedores globales de Riverpod
└── features/
	├── drivers/                      # Pilotos
	├── races/                        # Carreras
	└── standings/                    # Clasificaciones
```

Cada funcionalidad contiene su pantalla, view model y widgets específicos.
El flujo de datos es:

```text
Pantalla -> ViewModel/Riverpod -> F1Repository -> F1ApiService -> F1 API
```

El repositorio desacopla las pantallas del cliente HTTP y permite sustituir la
fuente de datos en pruebas o en futuras implementaciones.

## API utilizada

El cliente HTTP usa `https://f1api.dev/api` y consulta estos recursos:

| Información | Endpoint |
| --- | --- |
| Pilotos actuales | `/current/drivers` |
| Carreras actuales | `/current` |
| Clasificación de pilotos | `/current/drivers-championship` |
| Clasificación de constructores | `/current/constructors-championship` |

Los errores de conexión, respuestas HTTP distintas de 200 y respuestas JSON
inválidas se convierten en `F1ApiException` y se muestran en la interfaz.

## Dependencias principales

- `flutter_riverpod`: gestión del estado y view models.
- `http`: peticiones a la API.
- `intl`: formato de fechas.
- `flag`: representación de banderas.
- `flutter_launcher_icons`: generación de iconos Android e iOS.

## Recursos y configuración

Los recursos de la aplicación se encuentran en `assets/`:

- `assets/icon/`: icono de la aplicación.
- `assets/fonts/`: tipografías `Formula1Display` y `Formula1DisplayWide`.

La configuración de recursos, fuentes e iconos está declarada en
`pubspec.yaml`. Las reglas de análisis utilizan la configuración recomendada
por `flutter_lints` mediante `analysis_options.yaml`.

## Limitaciones conocidas

- La aplicación depende de la disponibilidad y del formato de F1 API.
- No existe almacenamiento persistente ni modo offline.
- El proyecto todavía no contiene pruebas automatizadas.

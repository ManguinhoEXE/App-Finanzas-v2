<div align="center">

<img src="assets/icons/logo_source.jpg" width="96" alt="Aura logo">

# Aura

**Aplicación móvil para el control de finanzas personales**

[![Flutter](https://img.shields.io/badge/Flutter-3.7+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?logo=dart)](https://dart.dev)
[![Supabase](https://img.shields.io/badge/Supabase-Database-3FCF8E?logo=supabase)](https://supabase.com)
[![Version](https://img.shields.io/badge/Version-1.0.2-blue)]()

### [Descargar APK (última versión)](https://github.com/ManguinhoEXE/App-Finanzas/releases/latest/download/app-release.apk)

[Características](#características) • [Capturas](#capturas) • [Stack](#stack-tecnológico) • [Arquitectura](#arquitectura-del-proyecto) • [Instalación](#instalación-y-configuración) • [Testing](#testing) • [Build de release](#build-de-release-apk) • [Base de datos](#base-de-datos) • [Contacto](#contacto)

</div>

Aura es una aplicación móvil de finanzas personales desarrollada con Flutter que permite registrar gastos e ingresos, establecer metas de ahorro y compartir finanzas en pareja. Construida sobre Supabase (PostgreSQL + RPC + RLS), incluye autenticación por correo y migración de usuarios legacy, todo con una interfaz bilingüe (español e inglés).

## Características

- **Autenticación unificada** — Inicio de sesión con nombre de usuario (legacy) o correo electrónico (Supabase Auth JWT). El campo de login detecta automáticamente si contiene `@` para elegir el método.
- **Registro con correo** — Los nuevos usuarios se registran con email, creados directamente en Supabase Auth + base de datos local, sin necesidad de migración.
- **Recuperación de contraseña** — Enlace de restablecimiento vía deep link (`aura://callback`) con página dedicada de cambio de contraseña.
- **Migración de usuarios legacy** — Los usuarios existentes con autenticación por nombre de usuario ven una pantalla de migración para vincular su cuenta a Supabase Auth.
- **Onboarding interactivo** — Carrusel de bienvenida de 4 pantallas al primer inicio.
- **Control de gastos** — Registra, consulta y exporta tus gastos a Excel.
- **Control de ingresos** — Registra y consulta tus ingresos mensuales por categoría (Cliente, Inversión, Otro).
- **Metas de ahorro** — Crea metas con progreso visual, deposita y retira fondos.
- **Sistema de parejas** — Conecta con tu pareja mediante código de amigo para finanzas compartidas.
- **Configuración de salario** — Tipo fijo o variable con cálculo automático de balance.
- **Tema personalizable** — Alterna entre tema oscuro (black/gold) y tema pastel.
- **Formato colombiano** — Números en pesos colombianos (COP), fechas en locale `es_CO`.
- **Localización** — Soporte para español e inglés.
- **Exportación a Excel** — Genera archivos `.xlsx` con tus gastos y comparte directamente.

## Capturas

| Login | Gastos | Ahorros |
|:-----:|:------:|:-------:|
| <img src="screenshots/login.png" width="240" alt="Pantalla de login"> | <img src="screenshots/gastos.png" width="240" alt="Gestión de gastos"> | <img src="screenshots/ahorros.png" width="240" alt="Metas de ahorro"> |

## Stack tecnológico

| Capa | Tecnología |
|------|------------|
| **Framework** | Flutter 3.7+ |
| **Lenguaje** | Dart 3.7+ |
| **Estado** | BLoC (flutter_bloc + equatable) |
| **Routing** | GoRouter |
| **Inyección de dependencias** | GetIt |
| **Programación funcional** | Dartz (Either) |
| **Backend** | Supabase (PostgreSQL + RPC + RLS) |
| **Almacenamiento local** | SharedPreferences |
| **Variables de entorno** | flutter_dotenv |
| **Fuentes** | Google Fonts (DM Sans + Playfair Display) |
| **Formato de moneda** | intl (NumberFormat, locale es_CO) |
| **Localización** | flutter_localizations + gen_l10n |
| **Exportación** | excel + share_plus |
| **HTTP/URLs** | http + url_launcher |

## Arquitectura del proyecto

```
lib/
├── app/                          # Configuración de la app
│   ├── app.dart                  # MaterialApp.router + tema + localización
│   ├── di/                       # Dependencias (GetIt)
│   └── router/                   # GoRouter + redirect logic
├── core/                         # Módulos compartidos
│   ├── constants/                # Constantes de la app
│   ├── errors/                   # Excepciones y fallos
│   ├── services/                 # Servicios (local storage)
│   ├── supabase/                 # Configuración de Supabase
│   ├── theme/                    # Temas, colores, paletas
│   ├── usecases/                 # Casos de uso base
│   ├── utils/                    # Utilidades (fecha, moneda, excel, extensiones)
│   └── widgets/                  # Widgets reutilizables (logo, theme toggle, feedback)
├── features/                     # Módulos por funcionalidad
│   ├── auth/                     # Autenticación (registro, login, onboarding, recuperación, migración, pareja)
│   ├── gastos/                   # Gastos personales
│   ├── ingresos/                 # Ingresos personales
│   └── ahorros/                  # Metas de ahorro
├── generated/                    # Código generado
│   └── l10n/                     # Traducciones (es, en)
└── main.dart                     # Punto de entrada
```

**Patrón:** Clean Architecture (Feature-First) con BLoC

## Requisitos previos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) 3.7+
- [Dart SDK](https://dart.dev/get-dart) 3.7+
- [Android Studio](https://developer.android.com/studio) o [VS Code](https://code.visualstudio.com/)
- Cuenta de [Supabase](https://supabase.com/) con un proyecto creado
- Dispositivo Android o emulador

## Instalación y configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/ManguinhoEXE/App-Finanzas.git
cd Flutter-Finanzas
```

### 2. Configurar variables de entorno

Copia el archivo `.env.example` y renómbralo a `.env`:

```bash
cp .env.example .env
```

Edita `.env` con tus credenciales de Supabase:

```env
SUPABASE_URL=https://tu-proyecto.supabase.co
SUPABASE_ANON_KEY=tu-anon-key-aqui
```

> [!NOTE]
> **Nunca comitees el archivo `.env`**: contiene credenciales sensibles y está excluido del control de versiones.

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Configurar base de datos en Supabase

1. Ve al [Supabase Dashboard](https://supabase.com/dashboard)
2. Abre el **SQL Editor**
3. Ejecuta el script `scripts/refactor_database.sql`
4. Ejecuta el script `scripts/add_ingresos_feature.sql`
5. Verifica que todas las tablas se crearon correctamente

> [!TIP]
> Para el restablecimiento de contraseña, agrega `aura://callback` como **Redirect URL** adicional en Supabase: *Authentication > URL Configuration > Additional Redirect URLs*.

### 5. Ejecutar la app

```bash
flutter run
```

## Testing

La suite de pruebas se ejecuta con el runner estándar de Flutter:

```bash
flutter test
flutter analyze
```

- **237 tests** distribuidos en 28 archivos, todos en verde
- Cobertura por capa: modelos, repositorios, casos de uso, BLoCs (`blocTest`) y widgets
- **0 issues** de análisis estático con `flutter_lints`

> [!NOTE]
> El directorio `test/` está excluido del control de versiones (`.gitignore`), por lo que no forma parte del repositorio en GitHub.

## Build de release (APK)

### Descargar APK pre-compilado

Ve a la página de [Releases](https://github.com/ManguinhoEXE/App-Finanzas/releases) y descarga el `app-release.apk`.

Para instalar en tu dispositivo Android:

1. Descarga el `app-release.apk` desde la página de releases
2. Abre el archivo en tu dispositivo
3. Si es la primera vez, habilita **"Fuentes desconocidas"** en Ajustes > Seguridad
4. Sigue las instrucciones para completar la instalación

> [!NOTE]
> Al instalar fuera de Google Play, Android solicita habilitar la instalación desde **orígenes desconocidos**. Habilítala solo para fuentes de confianza.

### Compilar desde el código fuente

```bash
flutter build apk --release
```

El APK se generará en:

```
build/app/outputs/flutter-apk/app-release.apk
```

Para instalar en un dispositivo:

```bash
adb install build/app/outputs/flutter-apk/app-release.apk
```

## Base de datos

### Tablas

| Tabla | Descripción |
|-------|-------------|
| `users` | Usuarios registrados (id, name, password_hash, email, friend_code, guide, salary, salary_type, accumulated_balance, partner_id, migrated, auth_user_id, created_at) |
| `access_keys` | Llaves de acceso únicas (id, key, used, used_at, created_at) |
| `expenses` | Gastos personales (id, usuario, categoría, fecha, descripción, valor, compartido, created_at) |
| `incomes` | Ingresos personales (id, usuario, categoría, fecha, descripción, valor, created_at) |
| `saving_goals` | Metas de ahorro (id, owner, name, description, target_amount, current_amount, currency, deadline, is_shared, status, created_at, updated_at) |
| `saving_movements` | Movimientos de ahorro (id, goal, user, type, amount, description, created_at) |

### Stored Procedures

| SP | Descripción |
|----|-------------|
| `sp_register_user` | Registra un nuevo usuario con nombre, contraseña y email. Crea `auth.users` + `auth.identities` y establece `migrated = true` |
| `sp_login` | Autentica un usuario legacy por nombre de usuario y devuelve datos + info de pareja |
| `sp_add_partner` | Conecta dos usuarios como pareja mediante código de amigo |
| `sp_remove_partner` | Desconecta la pareja de un usuario |
| `sp_complete_guide` | Marca el onboarding como completado |
| `sp_update_salary` | Actualiza el tipo de salario (fijo/variable) y monto |
| `sp_update_accumulated_balance` | Actualiza el saldo acumulado del usuario |
| `sp_deposit` | Registra un depósito en una meta de ahorro (con lock pesimista) |
| `sp_withdraw` | Registra un retiro de una meta de ahorro (con validación de saldo) |
| `sp_migrate_user` | Migra un usuario legacy a Supabase Auth (verifica bcrypt, crea `auth.users` + `auth.identities`) |

## Estructura de features

Cada feature sigue el patrón **Clean Architecture**:

```
feature/
├── data/
│   ├── datasources/     # Fuente de datos (Supabase RPC/queries)
│   ├── models/          # Modelos con JSON serialization
│   └── repositories/    # Implementación del repositorio
├── domain/
│   ├── entities/        # Entidades del dominio (Equatable)
│   ├── repositories/    # Interfaz del repositorio
│   └── usecases/        # Casos de uso
└── presentation/
    ├── bloc/            # Estado (BLoC: event, state, bloc)
    ├── pages/           # Pantallas
    └── widgets/         # Widgets de la feature
```

## Convenciones de código

- **Naming:** snake_case para archivos y variables, PascalCase para clases
- **Imports:** Ordenados por paquete (dart, flutter, third-party, local)
- **Linting:** Reglas de `flutter_lints`
- **Commits:** Mensajes descriptivos en inglés

## Contacto

- **Autor:** Manguinho
- **GitHub:** [@ManguinhoEXE](https://github.com/ManguinhoEXE)

---

<div align="center">

Hecho con Flutter y Supabase

</div>

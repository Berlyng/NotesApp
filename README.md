# 📝 flutter_notes_app | Aplicación de Notas con Arquitectura Limpia

Un proyecto de ejemplo desarrollado en **Flutter** que demuestra una persistencia de datos local robusta utilizando **SQLite** (a través del paquete `sqflite`) y una gestión de estado eficiente con **provider**.

El objetivo principal es implementar una **Arquitectura de Tres Capas** clara para garantizar **escalabilidad**, **separación de responsabilidades** y **facilidad de prueba**.

---

## 🚀 Características Principales

Esta aplicación implementa las operaciones fundamentales **CRUD** para gestionar notas de manera eficiente:

- **Crear (Create):** Agregar nuevas notas con título y contenido.  
- **Leer (Read):** Mostrar una lista dinámica y persistente de todas las notas guardadas.  
- **Actualizar (Update):** Editar el título o contenido de una nota existente.  
- **Eliminar (Delete):** Borrar notas de la lista y de la base de datos local.  
- **Persistencia:** Todos los datos se almacenan localmente en el dispositivo mediante SQLite.  

---

## 🏗️ Arquitectura del Proyecto

El proyecto está organizado en **capas**, siguiendo una estructura clara que facilita el mantenimiento y la escalabilidad.


### 1. 💾 Capa de Datos (`data/`)
Responsable de la conexión a la base de datos y conversión de modelos.  
**Tecnología:** SQLite (`sqflite`)  
**Funcionalidad:**  
- Modelo `Note` con métodos `toMap()` y `fromMap()`.  
- Clase `NotesDatabase` implementando el **patrón Singleton** para las operaciones CRUD.

### 2. 🧠 Capa de Lógica (`logic/`)
Intermediario entre la base de datos y la interfaz.  
**Tecnología:** `provider`, `ChangeNotifier`  
**Funcionalidad:**  
- Mantiene la lista de notas en memoria (`List<Note> _notes`).  
- Llama a los métodos de la capa de datos.  
- Usa `notifyListeners()` para actualizar la UI.

### 3. 📱 Capa de Presentación (`screens/` y `components/`)
Responsable de la interfaz de usuario.  
**Tecnología:** Widgets de Flutter + `Consumer` (de provider)  
**Funcionalidad:**  
- `NotesScreen`: muestra la lista de notas.  
- `NoteEditorScreen`: permite crear o editar notas.  

---

## 📸 Vistas de la Aplicación

A continuación se muestran las principales pantallas de la app.  
👉 *Agrega aquí tus imágenes o GIFs demostrativos.*

**Pantalla Principal (Lista de Notas):**  
<img width="273" height="594" alt="image" src="https://github.com/user-attachments/assets/f27b449b-b67e-4dbe-af32-e6b36acdf04b" />


**Pantalla del Editor (Crear/Editar):**  
<img width="265" height="587" alt="image" src="https://github.com/user-attachments/assets/b1086322-4d94-4c95-95c3-f8d43514846b" />


**Ejemplo de CRUD (Editar/Eliminar):**  
<img width="261" height="577" alt="image" src="https://github.com/user-attachments/assets/9eba6828-9cf9-4de5-9cc4-d1287bbc012e" />


---

## ⚙️ Tecnologías y Dependencias

Archivo `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0     # Base de datos SQLite
  path: ^1.8.3         # Manejo de rutas de archivos
  provider: ^6.0.0     # Gestión de estado con ChangeNotifier

# GymTracker - Aplicación iOS para Seguimiento de Entrenamientos

Una aplicación iOS nativa desarrollada en SwiftUI para trackear y gestionar tus entrenamientos de gimnasio de forma eficiente.

## Características

### Gestión de Entrenamientos
- Crear y nombrar entrenamientos personalizados
- Modo de entrenamiento activo con seguimiento en tiempo real
- Historial completo de entrenamientos realizados
- Visualización detallada de cada sesión

### Seguimiento de Ejercicios
- Agregar ejercicios con nombre personalizado
- Clasificar por grupo muscular (Pecho, Espalda, Piernas, Hombros, Brazos, Abdomen, Cardio, Cuerpo Completo)
- Registrar múltiples series por ejercicio
- Configurar repeticiones, peso y tiempo de descanso
- Marcar series como completadas
- Agregar notas a cada ejercicio

### Estadísticas
- Total de entrenamientos realizados
- Ejercicios únicos registrados
- Entrenamientos de la semana actual
- Volumen total (peso × repeticiones)
- Duración de entrenamientos

### Compartir
- Exportar entrenamientos en formato texto
- Copiar al portapapeles
- Compartir progreso con amigos

## Requisitos del Sistema

- iOS 16.0 o superior
- Xcode 15.0 o superior
- Swift 5.9 o superior
- macOS para desarrollo

## Instalación

### 1. Clonar el repositorio
```bash
git clone https://github.com/cristianjaram/Sudoku.git
cd Sudoku
```

### 2. Abrir el proyecto en Xcode
```bash
open GymTracker/GymTracker.xcodeproj
```

### 3. Compilar y ejecutar
1. Selecciona tu simulador o dispositivo físico
2. Presiona `Cmd + R` o haz clic en el botón de Play
3. La aplicación se compilará e iniciará

## Estructura del Proyecto

```
GymTracker/
├── GymTracker.xcodeproj/          # Proyecto Xcode
└── GymTracker/
    ├── GymTrackerApp.swift        # Punto de entrada de la aplicación
    ├── ContentView.swift          # Vista principal con navegación por tabs
    ├── Models/                    # Modelos de datos
    │   ├── Exercise.swift         # Modelo de ejercicio
    │   ├── WorkoutSet.swift       # Modelo de serie
    │   └── Workout.swift          # Modelo de entrenamiento
    ├── Views/                     # Vistas de la interfaz
    │   ├── WorkoutListView.swift  # Lista de entrenamientos
    │   ├── ExerciseFormView.swift # Formulario de ejercicios
    │   └── WorkoutDetailView.swift # Detalle de entrenamiento
    ├── ViewModels/                # Lógica de negocio
    │   └── WorkoutViewModel.swift # ViewModel principal
    ├── Persistence/               # Capa de persistencia
    │   └── PersistenceController.swift
    └── Resources/                 # Recursos y assets
        └── Assets.xcassets/
```

## Uso de la Aplicación

### Crear un Nuevo Entrenamiento

1. Toca el botón `+` en la esquina superior derecha
2. Ingresa un nombre para el entrenamiento (ej: "Día de Pecho")
3. Toca "Iniciar"
4. El entrenamiento activo aparecerá en la parte inferior

### Agregar Ejercicios

1. En el entrenamiento activo, toca "Agregar Ejercicio"
2. Ingresa el nombre del ejercicio
3. Selecciona el grupo muscular
4. Configura las series:
   - Repeticiones (1-100)
   - Peso (incrementos de 2.5 kg)
   - Tiempo de descanso (30s - 180s)
   - Marca como completada
5. Agrega notas opcionales
6. Toca "Guardar"

### Finalizar Entrenamiento

1. Toca el banner de "Entrenamiento Activo"
2. Toca "Finalizar" en la esquina superior derecha
3. Confirma la finalización
4. El entrenamiento se guardará automáticamente

### Ver Historial

- En la pestaña "Entrenamientos" verás todos tus entrenamientos
- Toca cualquier entrenamiento para ver los detalles
- Desliza hacia la izquierda para eliminar

### Compartir Entrenamiento

1. Abre un entrenamiento del historial
2. Toca el ícono de compartir (↑)
3. Copia el texto al portapapeles
4. Comparte en tus redes sociales o apps de mensajería

## Características Técnicas

### Arquitectura
- **Patrón**: MVVM (Model-View-ViewModel)
- **UI Framework**: SwiftUI
- **Persistencia**: UserDefaults con Codable
- **Estado**: @StateObject y @EnvironmentObject

### Modelos de Datos
- `Exercise`: Representa un ejercicio con nombre, grupo muscular y series
- `WorkoutSet`: Representa una serie individual con reps, peso y descanso
- `Workout`: Representa un entrenamiento completo con fecha y ejercicios

### Persistencia
- Los datos se almacenan localmente usando UserDefaults
- Codificación/decodificación JSON automática
- Sin dependencias de base de datos externa

## Personalización

### Agregar Nuevos Grupos Musculares

Edita `Models/Exercise.swift`:

```swift
enum MuscleGroup: String, Codable, CaseIterable {
    case nuevoGrupo = "Nuevo Grupo"
    // ...

    var icon: String {
        case .nuevoGrupo: return "figure.icon.name"
        // ...
    }
}
```

### Cambiar el Esquema de Colores

Edita `Resources/Assets.xcassets/AccentColor.colorset/` para cambiar el color principal de la aplicación.

## Desarrollo en Windows

**Nota importante**: Para desarrollar aplicaciones iOS necesitas:
- macOS (no es posible compilar para iOS en Windows)
- Xcode (solo disponible en Mac)

### Alternativas para Windows:
1. **Mac en la nube**: Servicios como MacStadium o MacinCloud
2. **Mac Mini**: La opción más económica de hardware Apple
3. **Swift en Windows**: Puedes escribir código Swift, pero no compilar para iOS

## Roadmap

Características planeadas para futuras versiones:
- [ ] Gráficos de progreso
- [ ] Integración con Apple Health
- [ ] Temporizador de descanso con notificaciones
- [ ] Plantillas de entrenamientos
- [ ] Exportar datos a CSV
- [ ] Modo oscuro mejorado
- [ ] Apple Watch companion app
- [ ] Cálculo de 1RM (One Rep Max)
- [ ] Rutinas predefinidas
- [ ] Fotografías de progreso

## Contribuir

Las contribuciones son bienvenidas. Para cambios importantes:

1. Haz fork del proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## Licencia

Este proyecto está bajo la licencia MIT. Ver el archivo `LICENSE` para más detalles.

## Autor

Creado con pasión para la comunidad fitness.

## Capturas de Pantalla

_(Las capturas de pantalla se agregarán cuando se ejecute la aplicación)_

## Soporte

Si encuentras algún bug o tienes sugerencias:
1. Abre un Issue en GitHub
2. Describe el problema detalladamente
3. Incluye pasos para reproducir el bug

## Agradecimientos

- SwiftUI por hacer el desarrollo iOS más accesible
- La comunidad de fitness por la inspiración
- Apple por las excelentes herramientas de desarrollo

---

Hecho con 💪 para trackear tus gains
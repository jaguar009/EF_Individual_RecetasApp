# RecetasApp · Evaluación final

Desarrollo de Aplicaciones Móviles II · Cibertec · Aula 1

## Integrantes

| Código | Nombre |
| --- | --- |
| I202404149 | Juan Diego Romero Peralta |

Trabajo individual.

## Ejecución

Abre RecetasApp.xcodeproj con Xcode 16 o posterior. Espera a que se resuelva Firebase 11.15.0 y ejecuta con ⌘R en un simulador con iOS 17 o posterior. La configuración de Firebase corresponde a pe.edu.cibertec.RecetasApp.

## Uso

Recetas busca inicialmente «chicken» en TheMealDB. Escribe otro término en inglés y pulsa Buscar. Abre la ficha para consultar ingredientes y preparación. Al agregar una receta, verifica que el botón cambie a «En favoritas» y que aparezca primero en Mis favoritas.

## Arquitectura

RecipesViewModel gestiona la búsqueda y sus estados. ContentView comparte FavoritesViewModel entre las pestañas. FavoritesService escucha la colección favorites ordenada por addedAt. La lista es compartida y pública. Las reglas permiten crear documentos válidos y bloquean cambios y eliminaciones. El cliente evita repetir una receta ya recibida o en proceso de guardado.

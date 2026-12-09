# Workshop

## Fichas del personal

Antes de publicar el panel de administración, ejecuta la migración
`supabase/migrations/20261209000000_equipo_fichas.sql` en el proyecto de
Supabase del panel. Requiere la tabla existente `public.equipo` con
`email` como clave única.

En **Equipo**, los administradores activos pueden usar **Editar ficha**
para guardar el teléfono, el puesto, el departamento y las observaciones.
Los cuatro campos son opcionales y también están disponibles al dar de alta a
una persona.


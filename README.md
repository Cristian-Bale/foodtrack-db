Proyecto: Sistema de Gestión FoodTrack DB 🚚🍔


Descripción
Este proyecto consiste en el diseño, creación y carga de una base de datos relacional en SQL Server para gestionar una red de Foodtrucks.
 El sistema permite realizar el seguimiento de las ubicaciones de los camiones, gestionar el catálogo de productos por unidad y registrar las ventas (órdenes) con sus respectivos detalles.

🏗️ Estructura del Proyecto
El repositorio está organizado siguiendo las mejores prácticas de gestión de datos:

/data: Contiene los archivos fuente en formato CSV.

/scripts: Contiene el script SQL de creación de tablas, relaciones y restricciones.

README.md: Documentación general del proyecto.

📊 Modelo de Datos
El modelo se basa en una arquitectura relacional con integridad referencial. Las tablas principales son:

foodtrucks: Información base de cada camión (nombre, tipo de cocina, ciudad).

locations: Historial de movimientos y zonas visitadas por fecha.

products: Catálogo de productos vinculados a cada foodtruck.

orders: Registro cabecera de los pedidos realizados.

order_items: Detalle granular de cada pedido (productos y cantidades).

🚀 Pasos Realizados (Consignas)
1. Configuración del Repositorio
Se creó un repositorio local y remoto en GitHub, manteniendo un historial de commits para cada avance significativo del proyecto.

2. Diseño y Creación del Esquema
Se desarrolló el script SQL definiendo:

Primary Keys para asegurar la unicidad de los registros.

Foreign Keys para mantener la consistencia entre tablas (Integridad Referencial).

Tipos de datos óptimos (NVARCHAR, DECIMAL, DATE) para el manejo de la información.

3. Evolución del Esquema (Versionado)
Como parte de la gestión de cambios, se utilizó la sentencia ALTER TABLE para modificar la estructura inicial de la base de datos, demostrando la capacidad de adaptar el modelo a nuevos requerimientos sin perder consistencia.

4. Carga de Datos (Ingesta)
Se realizó la importación masiva de datos desde archivos CSV utilizando el asistente de importación de DBeaver, validando que los datos coincidan con las restricciones de tipos y relaciones definidas.

🛠️ Tecnologías Utilizadas
SQL Server: Motor de base de datos.

DBeaver: Gestor de base de datos.

Git / GitHub: Control de versiones.

Markdown: Documentación.
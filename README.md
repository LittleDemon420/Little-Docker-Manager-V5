Little Docker Manager (LDM) v5.2.4 Pro Edition
Herramienta de automatización y mantenimiento para Docker Desktop en sistemas Windows, diseñada para facilitar la gestión diaria de contenedores, limpieza del sistema y resolución rápida de errores de inicio.


🛠 Características Principales

Gestión de Ciclo de Vida: Inicia, detén o reinicia Docker con un solo clic.  


Mantenimiento del Sistema: Limpieza automatizada de volúmenes, imágenes y sistemas en desuso para liberar espacio.  


Resolución de Errores: Función "Forzar Inicio" para resetear servicios de Docker cuando la aplicación se queda bloqueada.  


Monitoreo en Tiempo Real: Visualización rápida de estadísticas (CPU/RAM) y estado de contenedores.  


Interfaz CLI Amigable: Menú visual intuitivo con colores y estatus del sistema en tiempo real.  


📋 Requisitos Previos
Para que el script funcione correctamente, asegúrate de cumplir con lo siguiente:


Sistema Operativo: Windows 10 o superior (versiones con arquitectura 10.0+win).  


Docker Desktop: Debe estar instalado en la ruta predeterminada: C:\Program Files\Docker\Docker\Docker Desktop.exe.  


Permisos: El script debe ejecutarse como Administrador para poder gestionar los servicios de Windows (com.docker.service) y las tareas del sistema.

⚠️ Advertencias importantes
[!WARNING]

Privilegios: Al requerir permisos de administrador, asegúrate de haber revisado el código antes de ejecutarlo.


Acciones Destructivas: Las opciones de "Limpieza" (opciones 09, 10 y 11) eliminan datos de Docker que no están en uso. Úsalas con precaución si tienes volúmenes importantes que no están vinculados a contenedores activos.  


Forzado: El comando de "Forzar Detención" (opción 07) termina abruptamente todos los procesos de Docker; úsalo solo si el servicio no responde correctamente.  

🚀 Uso: 
Descarga el archivo Little Docker Manager V5.bat.

Haz clic derecho sobre el archivo y selecciona "Ejecutar como administrador".

Sigue las instrucciones del menú para gestionar tus servicios.


<img width="1669" height="1001" alt="Captura de pantalla 2026-07-03 232146" src="https://github.com/user-attachments/assets/af26d989-9ea7-416c-9514-98f6e824bb1a" />

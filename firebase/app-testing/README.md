# Pruebas de Firebase App Testing agent

`nenek-trivia.yml` contiene diez casos basados en la interfaz actual. El caso `iniciar-sesion-google` es el prerequisito de los casos que requieren sesión; si falla, esos casos también fallarán.

## Uso

1. En Firebase Console, selecciona el proyecto y la aplicación Android. En App Distribution, habilita App Testing agent si aún no está habilitado.
2. Abre **Test Cases** e importa `nenek-trivia.yml` desde la opción de importar YAML. Revisa los casos importados y sus prerequisitos.
3. Desde una release en App Distribution, ejecuta primero `pantalla-inicio-sesion` y `iniciar-sesion-google` en un dispositivo con idioma español. Consulta el video y los detalles de las acciones.
4. Cuando el acceso funcione, ejecuta los demás casos. Puedes seleccionar varios dispositivos según la cuota disponible.

También puedes ejecutar el YAML localmente con Firebase CLI, apuntando al directorio que lo contiene:

```bash
firebase apptesting:execute \
  --app=TU_FIREBASE_APP_ID_ANDROID \
  --test-dir=./firebase/app-testing \
  ./app/build/outputs/apk/debug/app-debug.apk
```

Sustituye el ID y la ruta del APK por los de tu proyecto. Consulta `firebase apptesting:execute --help` para las opciones disponibles en tu versión. El formato YAML también puede importarse a la consola; la ejecución local con `--test-dir` es independiente de los casos almacenados en ella.

## Datos y límites

- La app ofrece Google y Facebook, no inicio con usuario y contraseña propio ni modo invitado. El YAML no incluye credenciales. El prerequisito de Google necesita una cuenta de prueba disponible y un flujo de acceso que el agente pueda completar; los desafíos de identidad, verificación en dos pasos o la ausencia de cuenta pueden bloquearlo. Configurar credenciales genéricas de App Distribution no garantiza que el proveedor social las acepte.
- Utiliza un proyecto y una cuenta de pruebas: jugar puede modificar sus datos y la clasificación. El caso de eliminación solo abre el diálogo y cancela; no confirma la eliminación.
- Las preguntas y respuestas se mezclan y cada pregunta tiene 10 segundos. El caso de tiempo agotado no depende de acertar una respuesta. Comprueba por separado con datos controlados las respuestas correctas e incorrectas, el incremento de puntos, el fin de partida, la sincronización del ranking y la victoria.
- Música de fondo está deshabilitada en la interfaz actual, por lo que no se intenta activar.
- Completa la cobertura con pruebas instrumentadas y manuales para Facebook, políticas y enlaces externos, errores de red, persistencia tras reiniciar la aplicación, accesibilidad, eliminación real y reautenticación usando una cuenta desechable. No se han ejecutado estos casos en Firebase.
- App Testing agent está en vista previa. Consulta la documentación oficial para límites, dispositivos, cuota y precio vigentes: https://firebase.google.com/docs/app-distribution/android/app-testing-agent

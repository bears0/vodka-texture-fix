# Vodka Texture Fix for Windows

[English](#english) · [Español](#español)

## English

If clothing or other textures repeatedly switch colors or patterns in Vodka, try this workaround. You need a working Windows installation of Vodka. Choose either the launcher script or the [manual launch](#manual-launch) option. Both apply the same setting.

### Launch with the script

1. Save your game and close the game and all Vodka windows.
2. [Download the ZIP](https://github.com/bears0/vodka-texture-fix/archive/refs/heads/main.zip) or select **Code → Download ZIP** on GitHub. In Windows, right-click the ZIP and choose **Extract All**.
3. Open the extracted **English** folder. Copy [Start Vodka - Texture Fix.cmd](English/Start%20Vodka%20-%20Texture%20Fix.cmd) into the folder containing both `vodka-launcher.exe` and `vodka.exe`. Keep both EXE files in place.
4. Double-click the CMD and select **Play** in Vodka. Use the CMD each time you want the fix.

You can also drag the folder containing both EXEs onto the extracted CMD. This lets you try the fix without copying anything into your Vodka folder.

### Create a desktop shortcut

1. In the folder containing `vodka-launcher.exe` and `vodka.exe`, right-click the copy of `Start Vodka - Texture Fix.cmd` you placed there.
2. Choose **Send to → Desktop (create shortcut)**. If you don’t see **Send to**, select **Show more options** first.
3. Rename the desktop shortcut if you like. Leave the `.cmd` file in the Vodka folder so the shortcut keeps working.

Use the new shortcut whenever you want the fix, then select **Play** in Vodka.

#### Optional — Use the Vodka icon

1. Right-click the new desktop shortcut and select **Properties**.
2. On the **Shortcut** tab, select **Change Icon**.
3. Select **Browse**, open `vodka-launcher.exe` in your Vodka folder, and choose the Vodka icon.
4. Select **OK**, then **Apply → OK**. Leave the **Target** field pointing to the `.cmd` file.

### Manual launch

You can apply the same fix without downloading or running a `.cmd` file. You don't need administrator rights.

1. Save your game and close the game and all Vodka windows.
2. In File Explorer, open the folder containing `vodka-launcher.exe`.
3. Click the address bar, type `cmd`, and press **Enter** to open Command Prompt in that folder.
4. Enter these commands in the same window, pressing **Enter** after each line.

   ```bat
   set LARP_PROMOTE_BINDINGS=0
   vodka-launcher.exe
   ```

5. Select **Play** in Vodka. Once the launcher opens, you can close Command Prompt.

Repeat these steps each time you want the fix. The setting applies only to that Command Prompt window and the programs it starts.

### Check the result and undo the fix

Revisit a spot where the textures flickered. If Vodka updates and restarts, close it and launch it again using your chosen method. You can keep your shader cache.

**Undo.** Close the game and launcher, then open Vodka normally. You can delete the CMD at any time.

### What the script changes

The CMD uses Windows PowerShell to check the folder and start your existing launcher. It sets `LARP_PROMOTE_BINDINGS=0` for that session, disabling a shader optimization. This can affect performance. The script leaves your system settings, game files, saves and mods untouched. It needs no administrator rights and downloads nothing.

Vodka [documents the setting in 0.7.2](https://github.com/skuza-oss/vodka/blob/v0.7.6/CHANGELOG.md#L278). It appears in the Windows source for versions 0.7.2 through 0.7.7. Results may vary by build and by the cause of the flicker. The script has no version lock.

To check the folder without launching Vodka, open Command Prompt in the folder containing the CMD and both EXEs and enter the following command.

```bat
"Start Vodka - Texture Fix.cmd" --check
```

This checks the required files and the session setting. Only a visual test in the game can confirm whether the flicker is gone.

---

## Español

Si la ropa u otras texturas cambian de color o de diseño repetidamente en Vodka, prueba este ajuste. Necesitas una instalación de Vodka que funcione en Windows. Elige el archivo CMD o el [inicio manual](#inicio-manual). Ambos métodos aplican el mismo ajuste.

### Inicio con el archivo CMD

1. Guarda la partida y cierra el juego y todas las ventanas de Vodka.
2. [Descarga el ZIP](https://github.com/bears0/vodka-texture-fix/archive/refs/heads/main.zip) o selecciona **Code → Download ZIP** en GitHub. En Windows, haz clic con el botón derecho en el ZIP y elige **Extraer todo**.
3. Abre la carpeta **Spanish** que acabas de extraer. Copia [Iniciar Vodka - Ajuste de texturas.cmd](Spanish/Iniciar%20Vodka%20-%20Ajuste%20de%20texturas.cmd) en la carpeta que contiene tanto `vodka-launcher.exe` como `vodka.exe`. Deja los dos archivos EXE en su sitio.
4. Haz doble clic en el CMD y pulsa **Jugar** (Play) en Vodka. Usa el CMD cada vez que quieras aplicar el ajuste.

También puedes arrastrar la carpeta que contiene los dos archivos EXE sobre el CMD que extrajiste. Así puedes probar el ajuste sin copiar nada en la carpeta de Vodka.

### Crear un acceso directo en el escritorio

1. En la carpeta que contiene `vodka-launcher.exe` y `vodka.exe`, haz clic con el botón derecho en la copia de `Iniciar Vodka - Ajuste de texturas.cmd` que guardaste allí.
2. Elige **Enviar a → Escritorio (crear acceso directo)**. Si no ves **Enviar a**, selecciona primero **Mostrar más opciones**.
3. Si quieres, cambia el nombre del acceso directo del escritorio. Deja el archivo `.cmd` en la carpeta de Vodka para que el acceso directo siga funcionando.

Usa el nuevo acceso directo cada vez que quieras aplicar el ajuste y pulsa **Jugar** (Play) en Vodka.

#### Opcional — Usar el icono de Vodka

1. Haz clic con el botón derecho en el nuevo acceso directo del escritorio y selecciona **Propiedades**.
2. En la pestaña **Acceso directo**, selecciona **Cambiar icono**.
3. Pulsa **Examinar**, abre `vodka-launcher.exe` en la carpeta de Vodka y elige el icono de Vodka.
4. Pulsa **Aceptar** y luego **Aplicar → Aceptar**. Deja el campo **Destino** apuntando al archivo `.cmd`.

### Inicio manual

Puedes aplicar el mismo ajuste sin descargar ni ejecutar un archivo `.cmd`. No necesitas permisos de administrador.

1. Guarda la partida y cierra el juego y todas las ventanas de Vodka.
2. En el Explorador de archivos, abre la carpeta que contiene `vodka-launcher.exe`.
3. Haz clic en la barra de direcciones, escribe `cmd` y pulsa **Intro** para abrir el símbolo del sistema en esa carpeta.
4. Escribe estos comandos en la misma ventana y pulsa **Intro** después de cada línea.

   ```bat
   set LARP_PROMOTE_BINDINGS=0
   vodka-launcher.exe
   ```

5. Pulsa **Jugar** (Play) en Vodka. Una vez abierto el lanzador, puedes cerrar el símbolo del sistema.

Repite estos pasos cada vez que quieras aplicar el ajuste. El cambio solo afecta a esa ventana del símbolo del sistema y a los programas que inicies desde ella.

### Cómo comprobar el resultado y deshacer el ajuste

Vuelve a un lugar donde las texturas parpadeaban. Si Vodka se actualiza y se reinicia, ciérralo y vuelve a abrirlo con el método que elegiste. Puedes conservar la caché de sombreadores.

**Para deshacer el ajuste**, cierra el juego y el lanzador y abre Vodka como de costumbre. Puedes eliminar el CMD cuando quieras.

### Qué cambia el archivo CMD

El CMD usa Windows PowerShell para comprobar la carpeta y abrir el lanzador que ya tienes instalado. Establece `LARP_PROMOTE_BINDINGS=0` para esa sesión. Esto desactiva una optimización de los sombreadores y puede afectar al rendimiento. El CMD deja intactos los ajustes del sistema, los archivos del juego, las partidas guardadas y los mods. No necesita permisos de administrador ni descarga nada.

Vodka [documenta esta opción en la versión 0.7.2](https://github.com/skuza-oss/vodka/blob/v0.7.6/CHANGELOG.md#L278). Aparece en el código para Windows de las versiones 0.7.2 a 0.7.7. El resultado depende de la versión y de la causa del parpadeo. El CMD no bloquea ninguna versión.

Para comprobar la carpeta sin iniciar Vodka, abre el símbolo del sistema en la carpeta que contiene el CMD y los dos archivos EXE y ejecuta el siguiente comando.

```bat
"Iniciar Vodka - Ajuste de texturas.cmd" --check
```

El comando comprueba los archivos necesarios y el ajuste de la sesión. Para saber si ha desaparecido el parpadeo, comprueba las texturas dentro del juego.

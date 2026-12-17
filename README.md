# Vodka Texture Fix for Windows

[English](#english) · [Español](#español)

## English

If clothing or other textures repeatedly switch colors or patterns in Vodka, try this launcher. You need a working Windows installation of Vodka. The two scripts do the same thing. Choose one language.

### How to use it

1. Save your game and close the game and all Vodka windows.
2. [Download the ZIP](https://github.com/bears0/vodka-texture-fix/archive/refs/heads/main.zip) or select **Code → Download ZIP** on GitHub. In Windows, right-click the ZIP and choose **Extract All**.
3. Open the extracted **English** folder. Copy [Start Vodka - Texture Fix.cmd](English/Start%20Vodka%20-%20Texture%20Fix.cmd) into the folder containing both `vodka-launcher.exe` and `vodka.exe`. Keep both EXE files in place.
4. Double-click the CMD and select **Play** in Vodka. Use the CMD each time you want the fix.

You can also drag the folder containing both EXEs onto the extracted CMD. This lets you try the fix without copying anything into your Vodka folder.

**Check the result.** Revisit a spot where the textures flickered. If Vodka updates and restarts, close it and launch it again with the CMD. You can keep your shader cache.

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

Si la ropa u otras texturas cambian de color o de diseño repetidamente en Vodka, prueba este ajuste. Necesitas una instalación de Vodka que funcione en Windows. Los dos archivos CMD hacen lo mismo. Elige uno según tu idioma.

### Cómo usarlo

1. Guarda la partida y cierra el juego y todas las ventanas de Vodka.
2. [Descarga el ZIP](https://github.com/bears0/vodka-texture-fix/archive/refs/heads/main.zip) o selecciona **Code → Download ZIP** en GitHub. En Windows, haz clic con el botón derecho en el ZIP y elige **Extraer todo**.
3. Abre la carpeta **Spanish** que acabas de extraer. Copia [Iniciar Vodka - Ajuste de texturas.cmd](Spanish/Iniciar%20Vodka%20-%20Ajuste%20de%20texturas.cmd) en la carpeta que contiene tanto `vodka-launcher.exe` como `vodka.exe`. Deja los dos archivos EXE en su sitio.
4. Haz doble clic en el CMD y pulsa **Jugar** (Play) en Vodka. Usa el CMD cada vez que quieras aplicar el ajuste.

También puedes arrastrar la carpeta que contiene los dos archivos EXE sobre el CMD que extrajiste. Así puedes probar el ajuste sin copiar nada en la carpeta de Vodka.

**Comprueba el resultado.** Vuelve a un lugar donde las texturas parpadeaban. Si Vodka se actualiza y se reinicia, ciérralo y vuelve a abrirlo con el CMD. Puedes conservar la caché de sombreadores.

**Para deshacer el ajuste**, cierra el juego y el lanzador y abre Vodka como de costumbre. Puedes eliminar el CMD cuando quieras.

### Qué cambia el archivo CMD

El CMD usa Windows PowerShell para comprobar la carpeta y abrir el lanzador que ya tienes instalado. Establece `LARP_PROMOTE_BINDINGS=0` para esa sesión. Esto desactiva una optimización de los sombreadores y puede afectar al rendimiento. El CMD deja intactos los ajustes del sistema, los archivos del juego, las partidas guardadas y los mods. No necesita permisos de administrador ni descarga nada.

Vodka [documenta esta opción en la versión 0.7.2](https://github.com/skuza-oss/vodka/blob/v0.7.6/CHANGELOG.md#L278). Aparece en el código para Windows de las versiones 0.7.2 a 0.7.7. El resultado depende de la versión y de la causa del parpadeo. El CMD no bloquea ninguna versión.

Para comprobar la carpeta sin iniciar Vodka, abre el símbolo del sistema en la carpeta que contiene el CMD y los dos archivos EXE y ejecuta el siguiente comando.

```bat
"Iniciar Vodka - Ajuste de texturas.cmd" --check
```

El comando comprueba los archivos necesarios y el ajuste de la sesión. Para saber si ha desaparecido el parpadeo, comprueba las texturas dentro del juego.

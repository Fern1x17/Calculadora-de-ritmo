# Ficha del App Store: Calculadora Ritmo Carrera

Todo lo que hay que rellenar en App Store Connect, listo para copiar y pegar.
Los límites de caracteres son los de Apple; entre paréntesis, lo que ocupa el texto propuesto.

---

## 1. Crear la app en App Store Connect

App Store Connect → **Apps** → **+** → **Nueva app**

| Campo | Valor |
| --- | --- |
| Plataforma | iOS |
| Nombre | Calculadora Ritmo Carrera |
| Idioma principal | Español (España) |
| ID del paquete (Bundle ID) | `com.fernandootero.calculadoraRitmoCarrera` |
| SKU | `calculadora-ritmo-carrera` |
| Acceso de usuarios | Acceso completo |

> El nombre tiene que ser único en todo el App Store. Si está cogido, alternativas:
> «Ritmo Carrera: Calculadora», «Calculadora de Ritmo Running».

---

## 2. Información de la app

| Campo | Valor |
| --- | --- |
| Subtítulo (es) | Ritmos, parciales y velocidad *(29/30)* |
| Categoría principal | Salud y forma física |
| Categoría secundaria | Deportes |
| Derechos de contenido | No contiene, muestra ni accede a contenido de terceros |
| Clasificación por edades | Responder **No / Ninguno** a todas las preguntas → **4+** |
| URL de la política de privacidad | https://fern1x17.github.io/Calculadora-de-ritmo/privacidad.html |

## 3. Precio y disponibilidad

| Campo | Valor |
| --- | --- |
| Precio | Gratis |
| Disponibilidad | Todos los países y regiones |

## 4. Privacidad de la app

En **Privacidad de la app → Empezar**: «¿Usted o sus socios externos recopilan datos de esta app?» → **No, no recopilamos datos de esta app**.

En la tienda aparecerá **«Datos no recopilados»**. Coincide con el `ios/Runner/PrivacyInfo.xcprivacy` incluido en la app: sin rastreo, sin datos recopilados y ajustes guardados solo en el dispositivo.

## 5. Cumplimiento de exportación (cifrado)

Ya resuelto: el `Info.plist` incluye `ITSAppUsesNonExemptEncryption = NO`, así que App Store Connect no lo preguntará en cada build.

## 6. Unión Europea (DSA)

App Store Connect preguntará si eres **comerciante** (*trader*) para distribuir en la UE. Si publicas la app como particular y sin actividad comercial, marca que **no eres comerciante**. Si lo eres, tus datos de contacto (dirección, teléfono y email) se mostrarán públicamente en la ficha.

---

## 7. Página de la versión 1.0: Español (España)

### Texto promocional *(120/170)*
```
Calcula tu ritmo, tu tiempo final y los parciales de cada vuelta en segundos. Sin anuncios, sin registro y sin conexión.
```

### Descripción
```
Calculadora Ritmo Carrera es la herramienta rápida y sencilla para corredores que quieren saber a qué ritmo tienen que correr, cuánto tardarán en terminar una carrera o qué tiempo deben marcar en cada vuelta.

CUATRO CALCULADORAS EN UNA
• Tiempo → Ritmo: introduce la distancia y tu tiempo y obtén tu ritmo por kilómetro o por milla.
• Ritmo → Tiempo: elige la distancia y tu ritmo objetivo y descubre tu tiempo final.
• Velocidad → Ritmo: convierte km/h o mph en min/km o min/mi, ideal para la cinta.
• Ritmo → Velocidad: pasa tu ritmo a velocidad al instante.

PARCIALES POR VUELTA
Obtén la tabla de parciales con el tiempo de cada vuelta y el tiempo acumulado. Elige vueltas de 100 m a 5000 m o una distancia personalizada, y decide si la vuelta incompleta va al principio o al final. Perfecto para entrenar en pista o planificar tu próxima carrera.

DISTANCIAS HABITUALES A UN TOQUE
400 m, 800 m, 1000 m, 1500 m, 3000 m, 5 km, 10 km, media maratón y maratón, además de cualquier distancia personalizada.

A TU MANERA
• Sistema métrico (km, min/km) o imperial (mi, min/mi).
• En español o en inglés.
• Modo oscuro.

SIN DISTRACCIONES
Sin anuncios, sin registro y sin conexión a internet. La app no recopila ningún dato: tus ajustes se guardan solo en tu iPhone.
```

### Palabras clave *(98/100)*
No repitas palabras que ya están en el nombre o el subtítulo (calculadora, ritmo, carrera, parciales, velocidad): Apple ya las indexa.
```
running,correr,pace,maratón,media maratón,10k,5k,vueltas,pista,atletismo,min/km,km/h,entrenamiento
```

### URLs
| Campo | Valor |
| --- | --- |
| URL de soporte | https://fern1x17.github.io/Calculadora-de-ritmo/ |
| URL de marketing | *(opcional, se puede dejar vacía)* |

### Capturas de pantalla
Pantalla de iPhone de 6,9" (1320 × 2868), en este orden, desde `app_store/screenshots/es/iphone_6.9/`:

1. `01_tiempo_a_ritmo.png`
2. `02_ritmo_a_tiempo.png`
3. `05_modo_oscuro.png`
4. `03_velocidad_a_ritmo.png`
5. `04_ritmo_a_velocidad.png`
6. `06_ajustes.png`

App Store Connect las adapta automáticamente a los iPhone más pequeños. **No hacen falta capturas de iPad**: la app es solo para iPhone.

Para regenerarlas (por ejemplo, tras cambiar el diseño):
```
tool/app_store_screenshots.sh es
```

### General
| Campo | Valor |
| --- | --- |
| Copyright | 2026 Fernando Otero Lado |
| Versión | 1.0.0 (build 1) |

### Información para la revisión de la app
| Campo | Valor |
| --- | --- |
| Inicio de sesión obligatorio | No |
| Contacto | Tu nombre, apellidos, teléfono y email (solo los ve Apple) |

Notas para el revisor:
```
La app no requiere cuenta ni conexión a internet. Las cuatro calculadoras están en la barra inferior y los ajustes (sistema métrico/imperial, idioma y modo oscuro) en el icono de engranaje de la esquina superior derecha. No recopila ni envía ningún dato.
```

---

## 8. Localización opcional: inglés (EE. UU.)

Se añade en **Información de la app → Información localizable → Inglés (EE. UU.)** y en la página de la versión. Si no la añades, los usuarios de otros países verán la ficha en español.

| Campo | Valor |
| --- | --- |
| Nombre | Running Pace Calculator *(23/30)* |
| Subtítulo | Pace, finish time and splits *(28/30)* |

Texto promocional *(112/170)*:
```
Work out your pace, finish time and lap splits in seconds. No ads, no sign-up and no internet connection needed.
```

Descripción:
```
Running Pace Calculator is the quick and simple tool for runners who want to know what pace to run, how long a race will take, or what time to hit on every lap.

FOUR CALCULATORS IN ONE
• Time → Pace: enter the distance and your time to get your pace per kilometre or per mile.
• Pace → Time: pick a distance and your target pace to see your finish time.
• Speed → Pace: convert km/h or mph into min/km or min/mi, perfect for the treadmill.
• Pace → Speed: turn your pace into speed instantly.

LAP SPLITS
Get a split table with the time for each lap and the cumulative time. Choose laps from 100 m to 5000 m or a custom distance, and decide whether the partial lap goes first or last. Perfect for track sessions or planning your next race.

COMMON DISTANCES IN ONE TAP
400 m, 800 m, 1000 m, 1500 m, 3000 m, 5 km, 10 km, half marathon and marathon, plus any custom distance.

YOUR WAY
• Metric (km, min/km) or imperial (mi, min/mi) units.
• English or Spanish.
• Dark mode.

NO DISTRACTIONS
No ads, no sign-up and no internet connection required. The app collects no data at all: your settings are stored only on your iPhone.
```

Palabras clave *(94/100)*:
```
running,run,marathon,half marathon,10k,5k,laps,track,min/km,min/mile,mph,speed,runner,training
```

Capturas en inglés: `tool/app_store_screenshots.sh en` → `app_store/screenshots/en/iphone_6.9/` (mismo orden que en español).

---

## 9. Subir la build y enviar a revisión

1. Generar el archivo (ya está hecho una vez; repítelo cuando cambies el código o la versión):
   ```
   flutter build ipa --release
   ```
   Antes de cada nueva subida, sube el número de build en `pubspec.yaml` (`version: 1.0.0+2`, `+3`…).
2. Súbelo con **una** de estas opciones:
   - Xcode: `open build/ios/archive/Runner.xcarchive` → **Distribute App** → **App Store Connect** → **Upload**.
   - App **Transporter** (Mac App Store): arrastra `build/ios/ipa/*.ipa`.
3. Espera a que la build termine de «procesarse» en App Store Connect (5–30 min; llega un email).
4. Opcional pero recomendable: pruébala con **TestFlight** en tu iPhone.
5. En la página de la versión 1.0 → **Build** → elige la build subida → **Añadir para revisión** → **Enviar a revisión**.

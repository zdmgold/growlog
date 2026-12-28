# Spanish back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Spanish, then compared with the English.
An AI checking AI translations: not a native-speaker review.

Interface strings: 514. Flagged: 7.

| # | Key | English | Spanish | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | Reintentar | Retry | OK |
| 2 | errorTitle | Something went wrong | Algo salió mal | Something went wrong | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | Lo sentimos por las molestias. Reinicia la aplicación o inténtalo de nuevo. | We're sorry for the trouble. Restart the app or try again. | OK |
| 4 | today | Today | Hoy | Today | OK |
| 5 | yesterday | Yesterday | Ayer | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{Hace 1 día} other{Hace {count} días}} | 1 day ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{Hace 1 semana} other{Hace {count} semanas}} | 1 week ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{Hace 1 mes} other{Hace {count} meses}} | 1 month ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{Hace 1 año} other{Hace {count} años}} | 1 year ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | No programado | Not scheduled | OK |
| 11 | overdue | Overdue | Atrasado | Late | OK |
| 12 | tomorrow | Tomorrow | Mañana | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | En {count, plural, =1{1 día} other{{count} días}} | In 1 day / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} hoy | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} atrasado | {careType} late | GENDER. "Poda atrasado" is wrong (Poda is feminine). Proposed: "Atrasado: {careType}". |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} en {count, plural, =1{1 día} other{{count} días}} | {careType} in 1 day / {count} days | OK |
| 17 | careTypeWater | Water | Regar | To water | OK |
| 18 | careTypeFertilize | Fertilize | Fertilizar | To fertilize | OK |
| 19 | careTypeMist | Mist | Rociar | To spray | OK |
| 20 | careTypeRepot | Repot | Trasplantar | To transplant | OK |
| 21 | careTypePrune | Prune | Podar | To prune | OK |
| 22 | careTypeTreat | Treat | Tratar | To treat | OK |
| 23 | searchPlants | Search plants | Buscar plantas | Search plants | OK |
| 24 | searchHint | Search plants... | Buscar plantas... | Search plants... | OK |
| 25 | needsCare | Needs Care | Necesitan cuidado | They need care | OK |
| 26 | rooms | Rooms | Habitaciones | Rooms | OK |
| 27 | seeAll | See All | Ver todo | See all | OK |
| 28 | myGarden | My Garden | Mi jardín | My garden | OK |
| 29 | noPlantsYet | No plants yet | Aún no hay plantas | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | Toca el botón + para agregar tu primera planta | Tap + to add your first plant | OK |
| 31 | addPlant | Add Plant | Agregar planta | Add plant | OK |
| 32 | edit | Edit | Editar | Edit | OK |
| 33 | markAsDead | Mark as Dead | Marcar como muerta | Mark as dead | OK |
| 34 | revivePlant | Revive Plant | Revivir planta | Revive plant | OK |
| 35 | sharePhotos | Share Photos | Compartir fotos | Share photos | OK |
| 36 | delete | Delete | Eliminar | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | ¿Eliminar planta? | Delete plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | Esto eliminará permanentemente {plantName} y todas sus fotos. | This will permanently delete {plantName} and all its photos. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | Esto no se puede deshacer. | This cannot be undone. | OK |
| 40 | cancel | Cancel | Cancelar | Cancel | OK |
| 41 | navGarden | Garden | Jardín | Garden | OK |
| 42 | navSchedule | Schedule | Calendario | Calendar | OK |
| 43 | navWishlist | Wishlist | Lista de deseos | Wish list | OK |
| 44 | navSettings | Settings | Ajustes | Settings | OK |
| 45 | navAddPlant | Add new plant | Agregar nueva planta | Add new plant | OK |
| 46 | plantNotFound | Plant not found | Planta no encontrada | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | Ver línea de tiempo | View timeline | OK |
| 48 | photos | Photos | Fotos | Photos | OK |
| 49 | addPhoto | Add Photo | Agregar foto | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {careType} registrado para {plantName} | {careType} recorded for {plantName} | GENDER. "Poda registrado". Proposed: "Cuidado registrado: {careType} ({plantName})". |
| 51 | growthTimelineTitle | Growth Timeline | Línea de tiempo | Timeline | OK |
| 52 | beforeLabel | Before | Antes | Before | OK |
| 53 | afterLabel | After | Después | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | Arrastra el control para comparar el crecimiento | Drag the control to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | Crecimiento de {plantName} — registrado con GrowLog | Growth of {plantName}, recorded with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | Agregar planta | Add plant | OK |
| 57 | plantNameLabel | Plant name * | Nombre de la planta * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | Especie (opcional) | Species (optional) | OK |
| 59 | selectRoom | Select room | Seleccionar habitación | Select room | OK |
| 60 | careSchedule | Care Schedule | Calendario de cuidado | Care calendar | OK |
| 61 | waterEvery | Water every | Regar cada | Water every | OK |
| 62 | fertilizeEvery | Fertilize every | Fertilizar cada | Fertilize every | OK |
| 63 | mistEvery | Mist every | Rociar cada | Spray every | OK |
| 64 | repotEvery | Repot every | Trasplantar cada | Transplant every | OK |
| 65 | pruneEvery | Prune every | Podar cada | Prune every | OK |
| 66 | treatEvery | Treat every | Tratar cada | Treat every | OK |
| 67 | daysSuffix | days | días | days | OK |
| 68 | notesLabel | Notes (optional) | Notas (opcional) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | Guardar planta | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | El nombre de la planta es obligatorio | The plant name is required | OK |
| 71 | settingsTitle | Settings | Ajustes | Settings | OK |
| 72 | theme | Theme | Tema | Theme | OK |
| 73 | themeSystem | System | Sistema | System | OK |
| 74 | themeLight | Light | Claro | Light | OK |
| 75 | themeDark | Dark | Oscuro | Dark | OK |
| 76 | notifications | Notifications | Notificaciones | Notifications | OK |
| 77 | backupRestore | Backup & Restore | Copia y restauración | Copy and restore | UNCLEAR. "Copia y restauración" omits "de seguridad". Proposed: "Copia de seguridad". |
| 78 | exportData | Export Data | Exportar datos | Export data | OK |
| 79 | importData | Import Data | Importar datos | Import data | OK |
| 80 | about | About | Acerca de | About | OK |
| 81 | version | Version | Versión | Version | OK |
| 82 | privacyPolicy | Privacy Policy | Política de privacidad | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | Términos del servicio | Terms of service | OK |
| 84 | support | Support | Soporte | Support | OK |
| 85 | proFeatures | Pro Features | Funciones Pro | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | Actualizar a Pro | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | Restaurar compras | Restore purchases | OK |
| 88 | adFree | Ad-free experience | Experiencia sin anuncios | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | Identificación de planta con IA | Plant identification with AI | OK |
| 90 | cloudSync | Cloud Sync | Sincronización en la nube | Cloud sync | OK |
| 91 | monthly | Monthly | Mensual | Monthly | OK |
| 92 | yearly | Yearly | Anual | Annual | OK |
| 93 | roomsTitle | Rooms | Habitaciones | Rooms | OK |
| 94 | addRoom | Add Room | Agregar habitación | Add room | OK |
| 95 | roomNameLabel | Room name | Nombre de la habitación | Room name | OK |
| 96 | save | Save | Guardar | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | ¿Eliminar habitación? | Delete room? | OK |
| 98 | wishlistTitle | Wishlist | Lista de deseos | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | Plantas para comprar | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | No hay artículos en la lista | No items in the list | OK |
| 101 | moveToGarden | Move to Garden | Mover al jardín | Move to the garden | OK |
| 102 | careScheduleTitle | Care Schedule | Calendario de cuidado | Care calendar | OK |
| 103 | upcoming | Upcoming | Próximos | Upcoming | OK |
| 104 | overdueTab | Overdue | Atrasados | Late | OK |
| 105 | all | All | Todos | All | OK |
| 106 | noUpcomingCare | No upcoming care | No hay cuidados próximos | No upcoming care | OK |
| 107 | noOverdueCare | No overdue care | No hay cuidados atrasados | No late care | OK |
| 108 | noPhotosYet | No photos yet | Aún no hay fotos | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | Agrega más mediciones para ver tendencias | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | Crecimiento en {duration} | Growth in {duration} | OK |
| 111 | heightLabel | Height | Altura | Height | OK |
| 112 | leavesLabel | Leaves | Hojas | Leaves | OK |
| 113 | undo | Undo | Deshacer | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | Mi crecimiento de planta con GrowLog | My plant growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | Crecimiento de {plantName} — registrado con GrowLog | Growth of {plantName}, recorded with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | Copia de seguridad de GrowLog | GrowLog backup | OK |
| 117 | noSchedule | No schedule | Sin calendario | No calendar | OK |
| 118 | plantCardAccessibility | {plantName} plant card | Tarjeta de planta {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, {count, plural, =1{1 planta} other{{count} plantas}} | {roomName}, 1 plant / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | Foto del {date} | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | Registrar {careType} | Record {careType} | OK |
| 122 | takePhoto | Take Photo | Tomar foto | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | Elegir de la galería | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | No se pudo agregar la planta | Could not add the plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | No se pudo actualizar la planta | Could not update the plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | No se pudo eliminar la planta | Could not delete the plant | OK |
| 127 | failedToLogCare | Failed to log care | No se pudo registrar el cuidado | Could not record the care | OK |
| 128 | failedToAddPhoto | Failed to add photo | No se pudo agregar la foto | Could not add the photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | No se pudo agregar la medición | Could not add the measurement | OK |
| 130 | failedToClearData | Failed to clear all data | No se pudieron borrar todos los datos | Could not erase all data | OK |
| 131 | failedToExportBackup | Failed to export backup | No se pudo exportar la copia de seguridad | Could not export the backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | Agrega al menos 2 fotos para ver la línea de tiempo | Add at least 2 photos to see the timeline | OK |
| 133 | navHome | Home | Inicio | Home | OK |
| 134 | scansTab | Scans | Escaneos | Scans | OK |
| 135 | scanAPlant | Scan a plant | Escanear una planta | Scan a plant | OK |
| 136 | greetingMorning | Good morning | Buenos días | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | Buenas tardes | Good afternoon | OK |
| 138 | greetingEvening | Good evening | Buenas noches | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | Escanea o agrega una planta para empezar tu jardín | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | Tu jardín está al día | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{1 planta necesita cuidados hoy} other{{count} plantas necesitan cuidados hoy}} | 1 plant needs care today / {count} plants need care today | OK |
| 142 | headerChangeLanguage | Change language | Cambiar idioma | Change language | OK |
| 143 | headerToLight | Switch to light theme | Cambiar al tema claro | Switch to light theme | OK |
| 144 | headerToDark | Switch to dark theme | Cambiar al tema oscuro | Switch to dark theme | OK |
| 145 | heroBadge | PLANT SCAN | ESCANEO DE PLANTAS | PLANT SCANNING | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | Apunta la cámara para identificarla, revisar su salud y recibir pasos de cuidado. | Point the camera to identify it, check its health and get care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | Identifica una planta, revisa su salud y empieza su plan de cuidados. | Identify a plant, check its health and start its care plan. | OK |
| 148 | openCamera | Open camera | Abrir cámara | Open camera | OK |
| 149 | gallery | Gallery | Galería | Gallery | OK |
| 150 | myScans | My scans | Mis escaneos | My scans | OK |
| 151 | askPaul | Ask Paul | Pregunta a Paul | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | Ajustes de conexión de IA | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | IA conectada · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | Agrega tu clave de API | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | Necesaria para escanear plantas y chatear | Needed to scan plants and chat | OK |
| 156 | healthHealthy | Healthy | Saludable | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | Vigílala | Watch it | OK |
| 158 | healthAttention | Needs attention | Necesita atención | Needs attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, escaneada {date} | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | ¿Eliminar este escaneo? | Delete this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name} se quitará de tu historial. | {name} will be removed from your history. | OK |
| 162 | noScansTitle | No scans yet | Aún no hay escaneos | No scans yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | Escanea una planta desde la pantalla de inicio y aparecerá aquí. | Scan a plant from the home screen and it will appear here. | OK |
| 164 | deleteScanTooltip | Delete scan | Eliminar escaneo | Delete scan | OK |
| 165 | plantsTab | Plants | Plantas | Plants | OK |
| 166 | clearSearch | Clear search | Borrar búsqueda | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | Tu jardín está vacío | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | Escanea una planta o agrega una a mano. | Scan a plant or add one by hand. | OK |
| 169 | noPlantsMatch | No plants match | Ninguna planta coincide | No plant matches | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | Prueba otra búsqueda o habitación. | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | No se encontró ninguna cámara en este dispositivo. | No camera was found on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | El acceso a la cámara está desactivado. Actívalo en los ajustes del teléfono o elige una foto. | Camera access is off. Turn it on in phone settings or choose a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | No se pudo iniciar la cámara. Puedes elegir una foto. | Could not start the camera. You can choose a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | No se pudo tomar la foto. Inténtalo de nuevo. | Could not take the photo. Try again. | OK |
| 175 | closeCamera | Close camera | Cerrar cámara | Close camera | OK |
| 176 | flashLabel | Flash | Flash | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | Llena el encuadre con una hoja o con toda la planta | Fill the frame with a leaf or the whole plant | OK |
| 178 | useSystemCamera | Use the phone camera app | Usar la app de cámara del teléfono | Use the phone's camera app | OK |
| 179 | todaysCare | Today’s care | Cuidados de hoy | Today's care | OK |
| 180 | recentScans | Recent scans | Escaneos recientes | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | Ninguna planta coincide con este filtro. | No plant matches this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name} eliminada | {name} deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | Las plantas que agregues aparecerán aquí como fichas. | The plants you add will appear here as cards. | OK |
| 184 | openPlant | Open plant | Abrir planta | Open plant | OK |
| 185 | plusMore | +{count} more | +{count} más | +{count} more | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | Marcar {careType} como hecho para {plantName} | Mark {careType} as done for {plantName} | GENDER. "Poda como hecho". Proposed: "Completar: {careType} ({plantName})". |
| 187 | allCaughtUp | All caught up | Todo al día | All up to date | OK |
| 188 | noCareScheduledYet | No care scheduled yet | Aún no hay cuidados programados | No care scheduled yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | Próximo: {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | Abre una planta y define un riego para ver las tareas aquí. | Open a plant and set a watering to see tasks here. | OK |
| 191 | dueNow | Due now | Pendientes ahora | Pending now | OK |
| 192 | dueNowCount | Due now · {count} | Pendientes · {count} | Pending · {count} | OK |
| 193 | thisWeek | This week | Esta semana | This week | OK |
| 194 | later | Later | Más adelante | Later | OK |
| 195 | nothingComingUp | Nothing coming up | Nada próximo | Nothing coming | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | Los cuidados programados de tus plantas aparecerán aquí. | Your plants' scheduled care will appear here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | Escanea o agrega una planta para iniciar su calendario de cuidados. | Scan or add a plant to start its care calendar. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, abrir planta | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | Atrasado {count, plural, =1{1 día} other{{count} días}} | Late 1 day / {count} days | OK |
| 200 | speciesNotSet | Species not set | Especie sin definir | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | filtro {name} | filter {name} | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | No se pudo guardar. Inténtalo de nuevo. | Could not save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | Agrega tu clave de API para escanear plantas. | Add your API key to scan plants. | OK |
| 204 | languageTitle | Language | Idioma | Language | OK |
| 205 | phoneDefault | Phone default | Predeterminado del teléfono | Phone default | OK |
| 206 | backLabel | Back | Atrás | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | Algo salió mal al escanear. Inténtalo de nuevo. | Something went wrong while scanning. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | {name} agregada a tu jardín | {name} added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | No se pudo guardar la planta. Inténtalo de nuevo. | Could not save the plant. Try again. | OK |
| 210 | lookingClosely | Looking closely… | Observando con atención… | Looking carefully… | OK |
| 211 | scanDidNotFinish | The scan did not finish | El escaneo no terminó | The scan did not finish | OK |
| 212 | tryAgain | Try again | Intentar de nuevo | Try again | OK |
| 213 | checkMyApiKey | Check my API key | Revisar mi clave de API | Check my API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | Eso no parece una planta | That doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | Inténtalo de nuevo con una foto clara y cercana de una hoja o de toda la planta. | Try again with a clear close photo of a leaf or the whole plant. | OK |
| 216 | confidenceHigh | High confidence | Confianza alta | High confidence | OK |
| 217 | confidenceMedium | Medium confidence | Confianza media | Medium confidence | OK |
| 218 | confidenceLow | Low confidence | Confianza baja | Low confidence | OK |
| 219 | whatToDo | What to do | Qué hacer | What to do | OK |
| 220 | keepHealthy | Keep it healthy | Mantenla sana | Keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | La guía de la IA puede equivocarse. Ante un problema grave, consulta con un vivero local. | The AI's guidance can be wrong. For a serious problem, consult a local nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | Faltan algunos detalles. | Some details are missing. | OK |
| 223 | getDetails | Get details | Obtener detalles | Get details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | Este resultado no incluyó datos de cuidado. Después de guardar, define un calendario de cuidados en la página de la planta. | This result included no care data. After saving, set a care calendar on the plant page. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | Mira 2 videos cortos y obtén media hora sin anuncios | Watch 2 short videos and get half an hour without ads | OK |
| 226 | rewardWatch | Watch | Ver | Watch | OK |
| 227 | rewardWatchMore | Watch more | Ver más | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | {n} de 2 videos vistos | {n} of 2 videos watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | Sin anuncios hasta las {time} | Ad-free until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | Sin anuncios hasta mañana a las {time} | Ad-free until tomorrow at {time} | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | Amplía y sigue sin anuncios más tiempo | Extend and stay ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | Eso es todo por esta hora. Habrá más videos a las {time} | That's all for this hour. There will be more videos at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | Aún no hay un video listo. Inténtalo de nuevo en un momento. | No video ready yet. Try again in a moment. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | Mira el video completo para obtener la recompensa. | Watch the whole video to get the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | No se aceptó esa clave. Revísala e inténtalo de nuevo. | That key was not accepted. Check it and try again. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | Esta clave alcanzó su límite. Espera un rato o usa otro proveedor. | This key reached its limit. Wait a while or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | El servicio de IA está ocupado ahora. Inténtalo de nuevo en un momento. | The AI service is busy now. Try again in a moment. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | No se pudo conectar con el servicio de IA. Revisa tu conexión a internet. | Could not connect to the AI service. Check your internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | El servicio de IA tardó demasiado en responder. Inténtalo de nuevo o usa otro modelo o proveedor. | The AI service took too long. Try again or use another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | La IA devolvió una respuesta vacía. Inténtalo de nuevo. | The AI returned an empty answer. Try again. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | El servicio de IA devolvió un error ({code}). | The AI service returned an error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | El modelo de IA conectado no puede leer fotos. Conecta otro proveedor o modelo. | The connected AI model cannot read photos. Connect another provider or model. | OK |
| 243 | aiErrPasteKey | Paste your key first. | Pega primero tu clave. | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | Esta clave no tiene modelos utilizables. | This key has no usable models. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | La respuesta de la IA se cortó antes de nombrar la planta y su salud. Inténtalo de nuevo. | The AI's answer was cut off before naming the plant and its health. Try again. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | No pude responder: {reason} | I could not answer: {reason} | OK |
| 247 | aiActive | Active | Activo | Active | OK |
| 248 | aiSaved | Saved | Guardado | Saved | OK |
| 249 | useThisProvider | Use this | Usar este | Use this one | OK |
| 250 | reminderTitleWater | Water {plant} | Regar: {plant} | To water: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | Abonar: {plant} | To feed: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | Pulverizar: {plant} | To spray: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | Trasplantar: {plant} | To transplant: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | Podar: {plant} | To prune: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | Tratar: {plant} | To treat: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | Hora de regar: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | Hora de abonar: {plant} | Time to feed: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | Hora de pulverizar: {plant} | Time to spray: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | Hora de trasplantar: {plant} | Time to transplant: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | Hora de podar: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | Hora de tratar: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | Recordatorios de cuidado de plantas | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | Recordatorios para regar, abonar y otras tareas de cuidado de tus plantas | Reminders to water, feed and other care tasks | OK |
| 264 | unknownPlant | Unknown plant | Planta desconocida | Unknown plant | OK |
| 265 | careNounWater | Watering | Riego | Watering | OK |
| 266 | careNounFertilize | Fertilizing | Abonado | Fertilising | OK |
| 267 | careNounMist | Misting | Pulverizado | Spraying | OK |
| 268 | careNounRepot | Repotting | Trasplante | Transplant | OK |
| 269 | careNounPrune | Pruning | Poda | Pruning | OK |
| 270 | careNounTreat | Treatment | Tratamiento | Treatment | OK |
| 271 | severityLabel | Severity: {level} | Gravedad: {level} | Severity: {level} | OK |
| 272 | severityNone | None | Ninguna | None | OK |
| 273 | severityLow | Low | Baja | Low | OK |
| 274 | severityMedium | Medium | Media | Medium | OK |
| 275 | severityHigh | High | Alta | High | OK |
| 276 | severityCritical | Critical | Crítica | Critical | OK |
| 277 | suggestedCare | Suggested care | Cuidados sugeridos | Suggested care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | Puntos de partida de la IA. Ajústalos cuando conozcas tu planta. | AI starting points. Adjust them once you know your plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{cada día} other{cada {count} días}} | every day / every {count} days | OK |
| 280 | lightLabel | Light | Luz | Light | OK |
| 281 | lightLow | Low | Poca | Little | OK |
| 282 | lightMedium | Medium | Media | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | Indirecta e intensa | Indirect and intense | OK |
| 284 | lightDirect | Direct sun | Sol directo | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | Guardado en {name} | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | En tu jardín · Abrir | In your garden · Open | OK |
| 287 | saving | Saving… | Guardando… | Saving… | OK |
| 288 | saveToGarden | Save to garden | Guardar en el jardín | Save to the garden | OK |
| 289 | moreOptions | More options | Más opciones | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | Agrega tu clave de API para revisar la salud de la planta. | Add your API key to check the plant's health. | OK |
| 291 | photoAddedTo | Photo added to {name} | Foto agregada a {name} | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | No se pudo guardar la foto. Inténtalo de nuevo. | Could not save the photo. Try again. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | Pregunta a Paul sobre esta planta | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | Editar calendario de cuidados | Edit care calendar | OK |
| 295 | doctorCheckHealth | Doctor: check health | Doctor: revisar salud | Doctor: check health | OK |
| 296 | addedOn | Added: {date} | Agregada: {date} | Added: {date} | OK |
| 297 | careTitle | Care | Cuidados | Care | OK |
| 298 | editScheduleAction | Edit schedule | Editar calendario | Edit calendar | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | Aún no hay calendario de cuidados. Toca Editar calendario para agregar uno. | No care calendar yet. Tap Edit calendar to add one. | OK |
| 300 | logCareNow | Log care now | Registrar cuidado ahora | Record care now | OK |
| 301 | growthTitle | Growth | Crecimiento | Growth | OK |
| 302 | doctorTitle | Doctor | Doctor | Doctor | OK |
| 303 | notesTitle | Notes | Notas | Notes | OK |
| 304 | dueToday | Due today | Para hoy | For today | OK |
| 305 | dueTomorrow | Due tomorrow | Para mañana | For tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | Marcar {careType} como hecho | Mark {careType} as done | GRAMMAR (code). The verb is passed in: "Marcar Regar como hecho". |
| 307 | logCareType | Log {careType} | Registrar {careType} | Record {careType} | GRAMMAR (code). "Registrar Regar". |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | Toma una foto y revisa cómo está {name}. Cada revisión se guarda aquí. | Take a photo and check how {name} is. Each check is kept here. | OK |
| 309 | checkHealth | Check health | Revisar salud | Check health | OK |
| 310 | historyTitle | History | Historial | History | OK |
| 311 | lookingHealthy | Looking healthy | Se ve sana | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | Cuántos días entre cada tipo de cuidado. Los recordatorios siguen este calendario. | How many days between each kind of care. Reminders follow this calendar. | OK |
| 313 | addShort | Add | Agregar | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | Menos días para {careType} | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | Más días para {careType} | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | Agrega una foto ahora y otra más tarde para ver cómo crece {name}. Toca Agregar foto. | Add a photo now and another later to see how {name} grows. Tap Add photo. | OK |
| 317 | photoFirst | First | Primera | First | OK |
| 318 | photoLatest | Latest | Última | Last | OK |
| 319 | photosCount | {count} photos | {count} fotos | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {count} fotos en {days} días | {count} photos in {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | Abre {url} en tu navegador. | Open {url} in your browser. | OK |
| 322 | aiStarting | Starting… | Iniciando… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | Algo salió mal. Inténtalo de nuevo. | Something went wrong. Try again. | OK |
| 324 | connectAiTitle | Connect AI | Conectar IA | Connect AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | El escaneo y el chat usan un proveedor de IA que tú eliges. Pega tu clave y toca Conectar. | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | Tu clave se guarda cifrada en este teléfono. Se envía solo al proveedor que elijas, nunca a nosotros. | Your key is stored encrypted on this phone. Sent only to the provider you choose, never to us. | OK |
| 327 | switchProvider | Switch provider | Cambiar de proveedor | Change provider | OK |
| 328 | chooseProvider | Choose a provider | Elige un proveedor | Choose a provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | Pega tu clave de {provider} | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | Ocultar clave | Hide key | OK |
| 331 | showKey | Show key | Mostrar clave | Show key | OK |
| 332 | pasteAction | Paste | Pegar | Paste | OK |
| 333 | getAKey | Get a key | Obtener una clave | Get a key | OK |
| 334 | connectAction | Connect | Conectar | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | Conectado a {provider} | Connected to {provider} | OK |
| 336 | modelLabel | Model | Modelo | Model | OK |
| 337 | modelNamed | Model: {model} | Modelo: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | Este modelo pudo chatear pero no leer fotos, así que el escaneo está desactivado. Elige otro modelo arriba o cambia de proveedor. | This model could chat but not read photos, so scanning is off. Choose another model above or change provider. | OK |
| 339 | removeKey | Remove key | Quitar clave | Remove key | OK |
| 340 | connectedLabel | Connected | Conectado | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | Pago por uso | Pay per use | OK |
| 342 | hintFreeTier | Free tier available | Nivel gratuito disponible | Free tier available | OK |
| 343 | hintCheckPricing | Check pricing | Consultar precios | Check prices | OK |
| 344 | hintSomeFree | Some free models | Algunos modelos gratuitos | Some free models | OK |
| 345 | couldNotOpen | Could not open {url} | No se pudo abrir {url} | Could not open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | Archivo de copia no válido | Invalid backup file | OK |
| 347 | backupImported | Backup imported | Copia importada | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | La compra falló. Inténtalo de nuevo. | The purchase failed. Try again. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | Compras restauradas | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | No se encontraron compras anteriores | No previous purchases found | OK |
| 351 | settingsAiConnected | AI connected: {provider} | IA conectada: {provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | Borrar todos los datos | Erase all data | OK |
| 353 | websiteLabel | Website | Sitio web | Website | OK |
| 354 | helpSupport | Help & Support | Ayuda y soporte | Help and support | OK |
| 355 | contactUs | Contact us | Contáctanos | Contact us | OK |
| 356 | paulStarter1 | How often should I water it? | ¿Cada cuánto debo regarla? | How often should I water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | ¿Por qué se ponen amarillas las hojas? | Why are the leaves turning yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | ¿Necesita más luz? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | ¿Cuándo debo trasplantarla? | When should I transplant it? | OK |
| 360 | paulStarter5 | How often should I feed it? | ¿Cada cuánto debo abonarla? | How often should I feed it? | OK |
| 361 | paulPickPlant | Choose a plant | Elegir una planta | Choose a plant | OK |
| 362 | paulPickPlantTitle | Which plant? | ¿Qué planta? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | Tu jardín | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | Buscar nombres de plantas | Search plant names | OK |
| 365 | paulWorksOffline | Works offline | Funciona sin conexión | Works offline | OK |
| 366 | paulCheckProblem | Check a plant problem | Revisar un problema de la planta | Check a plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: riega cada {days} días aproximadamente, como punto de partida. Ajusta según la luz, la maceta, la estación y el clima. | {name}: water about every {days} days as a starting point. Adjust for light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: abona cada {days} días aproximadamente, como punto de partida. | {name}: feed about every {days} days as a starting point. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} no necesita abono regular. | {name} needs no regular feed. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} prospera con poca luz. | {name} thrives in little light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} prospera con luz media. | {name} thrives in medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} prospera con luz brillante indirecta. | {name} thrives in bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} prospera a pleno sol. | {name} thrives in full sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | El crecimiento pálido o alargado puede indicar poca luz. Las manchas decoloradas o quemadas pueden indicar demasiada. | Pale or stretched growth may mean little light. Faded or burnt patches may mean too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | Las hojas amarillas pueden tener varias causas. Responde unas preguntas y lo acotaré. | Yellow leaves can have several causes. Answer some questions and I'll narrow it down. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | Una planta suele necesitar una maceta más grande cuando las raíces dan vueltas en la maceta o salen por los agujeros de drenaje. | A plant usually needs a bigger pot when roots circle or come out of drainage holes. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | No puedo responder eso sin conexión. | I can't answer that offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | Varias cosas pueden causarlo. Responde unas preguntas y lo acotaré. | Several things can cause it. Answer some questions and I'll narrow it down. | OK |
| 379 | paulTipTreat | How do I treat this? | ¿Cómo lo trato? | How do I treat it? | OK |
| 380 | paulTipCause | What caused it? | ¿Qué lo causó? | What caused it? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | ¿Cómo la mantengo sana? | How do I keep it healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | Dime el nombre de la planta o envíame una foto. | Tell me the plant's name or send me a photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | Aún no tengo datos de cuidado de {name}. | I don't yet have care data for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | Abrir el verificador de síntomas | Open the symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | Los recordatorios están desactivados. Activa las notificaciones de GrowLog en los ajustes del teléfono. | Reminders are off. Turn on GrowLog notifications in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | Abrir ajustes | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | ¿Cómo quieres descargarlo? | How do you want to download it? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | Estás viendo **{name}**. ¿Qué te gustaría saber? | You're looking at **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | Soy Paul. Pregúntame sobre riego, luz, plagas o cualquier cosa rara en una planta. | I'm Paul. Ask me about watering, light, pests or anything odd on a plant. | OK |
| 390 | notConnected | Not connected | No conectado | Not connected | OK |
| 391 | clearChat | Clear chat | Borrar chat | Delete chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | El chat necesita una conexión de IA. Agrega tu clave de API para hablar con Paul. | Chat needs an AI connection. Add your API key to talk to Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | Conecta la IA para chatear | Connect the AI to chat | OK |
| 394 | sendLabel | Send | Enviar | Send | OK |
| 395 | addToWishlist | Add to wishlist | Agregar a la lista de deseos | Add to wish list | OK |
| 396 | addWish | Add wish | Agregar deseo | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | Guarda una lista de plantas que te gustaría cultivar. | Keep a list of plants you'd like to grow. | OK |
| 398 | wishedOn | Wished: {date} | Deseada: {date} | Wished: {date} | OK |
| 399 | removeNamed | Remove {name} | Quitar {name} | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name} quitada | {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | Por ejemplo: Monstera deliciosa | For example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | Activa los cuidados que necesita esta planta. Los recordatorios empiezan hoy. | Turn on the care this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | Toma una foto o elige una de tu galería | Take a photo or choose one from your gallery | OK |
| 404 | addAPhoto | Add a photo | Agregar una foto | Add a photo | OK |
| 405 | changePhoto | Change photo | Cambiar foto | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | Aún no hay habitaciones | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | Agrupa las plantas por dónde viven, como Cocina o Balcón. | Group plants by where they live, like Kitchen or Balcony. | OK |
| 408 | newRoom | New room | Nueva habitación | New room | OK |
| 409 | editRoom | Edit room | Editar habitación | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{1 planta} other{{count} plantas}} | 1 plant / {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | Identificar plantas | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | Elige cómo debe reconocer GrowLog tus plantas. | Choose how GrowLog should recognise your plants. | OK |
| 413 | offUseModel | Use the offline model | Usar el modelo sin conexión | Use the offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | Descarga única. Funciona sin internet y mantiene tus fotos en este teléfono. | One download. Works without internet and keeps your photos on this phone. | OK |
| 415 | offUseKey | Use my own AI key | Usar mi propia clave de IA | Use my own AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Conecta Anthropic, OpenAI, Google Gemini y más. También hay planes gratuitos. | Connect Anthropic, OpenAI, Google Gemini and more. There are also free plans. | OK |
| 417 | offDownloadTitle | Download the offline model | Descargar el modelo sin conexión | Download the offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | Unos {size} MB. ¿Cómo quieres descargarlo? | About {size} MB. How do you want to download it? | OK |
| 419 | offWifiOnly | Wi-Fi only | Solo con Wi-Fi | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | Recomendado. Empieza en cuanto estés con Wi-Fi. | Recommended. Starts when you're on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | Usar datos móviles | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | Empieza ahora. Puede consumir parte de tu plan de datos. | Starts now. May use part of your data plan. | OK |
| 423 | offBack | Back | Atrás | Back | OK |
| 424 | offStopped | Download stopped | Descarga detenida | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | Esperando Wi-Fi | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | Empezará sola cuando este teléfono se conecte a Wi-Fi. | It will start by itself when the phone connects to Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | Descargando el modelo sin conexión | Downloading the offline model | OK |
| 428 | offStarting | Starting… | Iniciando… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done} MB de {total} MB · {pct}% | {done} MB of {total} MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | Puedes cerrar esto y seguir usando la app. La descarga continúa. | You can close this and keep using the app. The download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | Sin conexión a internet. Revísala e inténtalo de nuevo. | No internet connection. Check it and try again. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | Se agotó el tiempo de conexión. Inténtalo de nuevo. | Connection time ran out. Try again. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | No se pudo contactar bien con el servidor. Inténtalo más tarde. | Could not properly reach the server. Try later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | La descarga se cortó. Inténtalo de nuevo. | The download was cut. Try again. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | El archivo descargado estaba dañado. Inténtalo de nuevo. | The downloaded file was damaged. Try again. | OK |
| 436 | offFailedGeneric | The download did not finish. | La descarga no terminó. | The download did not finish. | OK |
| 437 | offIdentify | Identify | Identificar | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | Identificando en este teléfono… | Identifying on this phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | No necesita internet. Puede tardar unos segundos. | No internet needed. May take a few seconds. | OK |
| 440 | offWentWrong | Something went wrong | Algo salió mal | Something went wrong | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | No se pudo identificar esta foto en el teléfono. Inténtalo con una foto más nítida. | Could not identify this photo on the phone. Try a sharper photo. | OK |
| 442 | offAskAiInstead | Ask the AI instead | Preguntar a la IA | Ask the AI | OK |
| 443 | offNotSure | I'm not sure what this is | No estoy seguro de qué es | I'm not sure what it is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | Todavía no parece una planta que conozca. Prueba con una foto más cercana de una hoja o de toda la planta con buena luz. | It doesn't yet look like a plant I know. Try a closer photo of a leaf or whole plant in good light. | MEANING SHIFT. Same as French: "doesn’t yet look like a plant I know". Proposed: "No se parece a ninguna planta que conozca todavía". |
| 445 | offTakeAnother | Take another photo | Tomar otra foto | Take another photo | OK |
| 446 | offSecondOpinion | Second opinion with AI | Segunda opinión con IA | Second opinion with AI | OK |
| 447 | offLooksLikeThis | Looks like this | Parece esta | Looks like this one | OK |
| 448 | offWhichOne | Which one is it? | ¿Cuál es? | Which is it? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | Identificada en este teléfono. Elige otra si no es correcta. | Identified on this phone. Choose another if wrong. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | Estas son las coincidencias más cercanas. Toca la correcta. | These are the closest matches. Tap the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | La salud no se comprueba sin conexión. Tras guardarla, usa Doctor en la planta con una clave de IA para revisar su salud. | Health isn't checked offline. After saving, use Doctor on the plant with an AI key to check its health. | OK |
| 452 | offLikely | Likely · {pct}% | Probable · {pct}% | Probable · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | Configurar la identificación de plantas | Set up plant identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | Descarga el modelo sin conexión o conecta tu propia clave de IA | Download the offline model or connect your own AI key | OK |
| 455 | offDownloadingCard | Downloading offline model | Descargando modelo sin conexión | Downloading offline model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · toca para ver el progreso | {pct}% · tap to see progress | OK |
| 457 | offReady | Offline model ready | Modelo sin conexión listo | Offline model ready | OK |
| 458 | offModelLabel | Offline model | Modelo sin conexión | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | Instalado. Identifica plantas sin internet. Toca para quitarlo. | Installed. Identifies plants without internet. Tap to remove. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | Descargando… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | Descarga para identificar plantas sin internet | Download to identify plants without internet | OK |
| 462 | offRemoveTitle | Remove the offline model? | ¿Quitar el modelo sin conexión? | Remove the offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | Puedes descargarlo de nuevo más tarde. Tus plantas y fotos no se ven afectadas. | You can download it again later. Plants and photos unaffected. | OK |
| 464 | offRemove | Remove | Quitar | Remove | OK |
| 465 | offCareTitle | Care starting points | Puntos de partida para los cuidados | Starting points for care | OK |
| 466 | offCareWater | Water about every {days} days | Riega cada {days} días aproximadamente | Water about every {days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | Abona cada {days} días aproximadamente | Feed about every {days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | Guía general. Puedes cambiarla en la página de la planta. | General guide. You can change it on the plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | Luz brillante e indirecta | Bright indirect light | OK |
| 470 | offLightMedium | Medium light | Luz media | Medium light | OK |
| 471 | offLightLow | Low light is fine | Tolera poca luz | Tolerates little light | OK |
| 472 | offLightDirect | Bright light with some direct sun | Luz brillante con algo de sol directo | Bright light with some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | Verificador de síntomas | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | Responde unas preguntas para saber qué puede estar fallando. No necesitas foto, clave ni internet. | Answer some questions to learn what may be wrong. No photo, key or internet needed. | OK |
| 475 | symptomForPlant | Checking {name} | Revisando {name} | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | ¿Dónde está el problema? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | ¿Qué ves? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | ¿Cómo se ve? | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | ¿Qué ocurre alrededor de la planta? | What is happening around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | Elige todo lo que corresponda. | Choose all that apply. | OK |
| 481 | symptomNext | Next | Siguiente | Next | OK |
| 482 | symptomSeeResults | See results | Ver resultados | See results | OK |
| 483 | symptomResultsTitle | Likely causes | Causas probables | Likely causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | No pude acotarlo. Vuelve y agrega más detalles, o escanea una foto con una clave de IA. | I couldn't narrow it. Go back and add details, or scan a photo with an AI key. | OK |
| 485 | symptomMostLikely | Most likely | Lo más probable | Most likely | OK |
| 486 | symptomPossible | Possible | Posible | Possible | OK |
| 487 | symptomLessLikely | Less likely | Menos probable | Less likely | OK |
| 488 | symptomCheckFirst | Check first | Comprueba primero | Check first | OK |
| 489 | symptomWhatToDo | What to do | Qué hacer | What to do | OK |
| 490 | symptomPrevention | Prevention | Prevención | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | Cuándo preocuparse | When to worry | OK |
| 492 | symptomStartOver | Start over | Empezar de nuevo | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | Solo orientación general. Observa bien tu planta y busca ayuda experta si empeora. | General guidance only. Watch your plant and get expert help if worse. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | Sin coincidencias en la guía de cuidados. Aún puedes escribir el nombre tú mismo. | No matches in the care guide. You can still type the name yourself. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | Calendario de cuidados rellenado desde la guía. | Care calendar filled from the guide. | OK |
| 496 | scanOnDevice | On this phone | En este teléfono | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | Licencias y créditos | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | Identificación de plantas | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | El identificador sin conexión usa BioCLIP 2, publicado por el Imageomics Institute con licencia MIT, y se ejecuta con ONNX Runtime (MIT). | The offline identifier uses BioCLIP 2, published by the Imageomics Institute under MIT licence, running with ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | Tipografías e iconos | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | Tipografías Fraunces e Inter (SIL Open Font License). Iconos Phosphor (MIT). | Fraunces and Inter fonts (SIL OFL). Phosphor icons (MIT). | OK |
| 502 | creditsGuide | Care guide | Guía de cuidados | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | La guía de cuidados y el verificador de síntomas son orientación general escrita para GrowLog. No sustituyen el consejo de un experto. | The care guide and symptom checker are general guidance written for GrowLog. They don't replace expert advice. | OK |
| 504 | openSourceLicences | Open-source licences | Licencias de código abierto | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | No hay espacio libre suficiente. El modelo sin conexión necesita unos {size} MB libres. | Not enough free space. The offline model needs about {size} MB free. | OK |
| 506 | storageSection | Storage | Almacenamiento | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | Archivos temporales y sin uso | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | Se pueden liberar {size} | {size} can be freed | OK |
| 509 | storageNothing | Nothing to clear | Nada que borrar | Nothing to delete | OK |
| 510 | storageClear | Clear | Borrar | Delete | OK |
| 511 | storageCleared | Cleared {size} | Se liberaron {size} | {size} freed | OK |
| 512 | privacyChoices | Privacy choices | Opciones de privacidad | Privacy options | OK |
| 513 | rateGrowLog | Rate GrowLog | Calificar GrowLog | Rate GrowLog | OK |

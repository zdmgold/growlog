# Spanish back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Spanish, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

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

## Symptom Checker labels (59, all OK)

Each matches its English option.

| English | Spanish |
|---|---|
| Leaves | Hojas |
| Stems | Tallos |
| Roots or soil | Raíces o tierra |
| Whole plant | Toda la planta |
| Flowers | Flores |
| Yellowing leaves | Hojas amarillentas |
| Brown tips or edges | Puntas o bordes marrones |
| Brown spots | Manchas marrones |
| Black spots | Manchas negras |
| Wilting or drooping | Marchitamiento o caída |
| White powdery coating | Polvo blanco en la superficie |
| White cotton-like fluff | Pelusa blanca como algodón |
| Sticky residue | Residuo pegajoso |
| Black film that wipes off | Película negra que se limpia |
| Fine webbing | Telarañas finas |
| Visible insects | Insectos visibles |
| Tiny flies | Mosquitas diminutas |
| Holes or chewed leaves | Agujeros u hojas mordidas |
| Long, stretched growth | Crecimiento largo y estirado |
| Curling or distorted leaves | Hojas enrolladas o deformadas |
| Mushy or soft base | Base blanda o pastosa |
| No new growth | Sin brotes nuevos |
| Pale or bleached patches | Zonas pálidas o decoloradas |
| Small or pale new leaves | Hojas nuevas pequeñas o pálidas |
| Leaves dropping | Caída de hojas |
| Blister-like bumps under leaves | Ampollas bajo las hojas |
| Hard brown bumps on stems or leaves | Bultos marrones duros en tallos u hojas |
| Tiny pale dots on leaves | Puntitos claros en las hojas |
| White or grey crust on soil or pot | Costra blanca o gris en la tierra o la maceta |
| Grey fuzzy mould | Moho gris velloso |
| Orange or rusty powdery spots | Manchas polvorientas naranjas u oxidadas |
| Older leaves first | Primero las hojas más viejas |
| New leaves first | Primero las hojas nuevas |
| Along the edges | A lo largo de los bordes |
| Between green veins | Entre las nervaduras verdes |
| Patchy, in spots | En manchas sueltas |
| Even across the plant | Uniforme en toda la planta |
| Soil stays wet for days | La tierra sigue mojada durante días |
| Soil is bone dry for long periods | La tierra está totalmente seca por mucho tiempo |
| Watering is irregular | El riego es irregular |
| Pot has no drainage hole | La maceta no tiene agujero de drenaje |
| Soil is hard or water runs straight through | La tierra está dura o el agua pasa directo |
| Roots circle the pot or poke out the holes | Las raíces dan vueltas o salen por los agujeros |
| Low light spot | Lugar con poca luz |
| Strong direct sun | Sol directo fuerte |
| Near a heater or very hot spot | Cerca de un calefactor o lugar muy caluroso |
| Cold window or draft | Ventana fría o corriente de aire |
| Very dry air | Aire muy seco |
| Humid with little air movement | Húmedo y con poco aire en movimiento |
| Hard or chlorinated tap water | Agua del grifo dura o con cloro |
| Not fed for six months or more | Sin abono desde hace seis meses o más |
| Fed heavily or often | Abonada mucho o con frecuencia |
| Moved to a new spot recently | Cambió de lugar hace poco |
| Repotted recently | Se trasplantó hace poco |
| Bought recently | Se compró hace poco |
| Winter or cool season | Invierno o estación fría |
| Plant just finished flowering | Acaba de terminar de florecer |
| A nearby plant has pests | Una planta cercana tiene plagas |
| Otherwise growing well | Por lo demás crece bien |

## Symptom Checker problems (41; 1 flagged, quantities match)

- powdery_mildew, step 4: UNCLEAR (missed on first reading). "Pulveriza 1 cucharadita de bicarbonato en un litro de agua (prueba en una hoja) o usa un producto indicado contra el oídio." reads as spraying the soda into water; it should say to mix or dissolve it first, then spray, as the English does.

| Problem | Spanish (all fields) | Back-translation (condensed) |
|---|---|---|
| overwatering | Exceso de riego / La tierra sigue mojada y las raíces no reciben suficiente aire. / Hunde un dedo de 3 a 5 cm en la tierra. Si sigue mojada, espera antes de regar. / Deja de regar hasta que los primeros centímetros estén secos. ; Asegúrate de que el agua salga de la maceta y vacía el plato. ; Si la tierra está empapada por completo, lleva la planta a un lugar luminoso y ventilado para que se seque más rápido. / Riega solo cuando la superficie de la tierra esté seca al tacto y usa una maceta con agujero de drenaje. / Si la base se vuelve blanda o huele mal, trátalo como pudrición de raíces. | Soil stays wet, roots lack air. Finger 3–5 cm; wait if wet. Stop until top dry; let drain, empty saucer; if sodden, bright airy spot. Water only when surface dry; holed pot. Soft or smelly base: treat as root rot. |
| underwatering | Falta de riego / La planta no recibe agua suficiente para sus necesidades. / Levanta la maceta: si pesa poco y la tierra está seca por dentro, tiene sed. / Riega despacio hasta que el agua salga por abajo y luego vacía el plato. ; Si la tierra se separó del borde de la maceta, sumerge la maceta en agua por abajo durante 20 a 30 minutos. ; Vuelve a comprobar en unos días y crea un ritmo regular. / Revisa la tierra con regularidad y riega abundantemente en lugar de dar poca agua cada vez. / Si las hojas siguen crujientes tras unas semanas de riego regular, las raíces pueden estar dañadas. | Not enough water. Light pot, dry inside. Water slowly till it exits, empty saucer; if soil pulled from rim, bottom-soak 20–30 min; recheck in days. Check regularly, water generously not little. Still crisp after weeks: roots may be damaged. |
| inconsistent_watering | Riego irregular / Pasar de muy mojado a muy seco estresa las raíces. / Piensa: ¿la tierra ha pasado de empapada a totalmente seca más de una vez? / Elige una rutina sencilla: revisa la tierra el mismo día cada semana. ; Riega a fondo cada vez y deja que la superficie se seque antes del siguiente riego. ; Recorta las hojas muy dañadas cuando la rutina sea estable. / Usa la prueba de la tierra, no solo el calendario. / Si las hojas nuevas siguen dañadas con una rutina estable, revisa la luz y las raíces. | Wet-to-dry swings stress roots. Has it gone soaked to dry more than once? Check same day weekly; water fully, let top dry; trim badly damaged once steady. Soil test not only calendar. Still damaged: light and roots. |
| root_rot | Pudrición de raíces / Las raíces permanecen mojadas, mueren y se ponen blandas, y la planta no puede beber. / Saca la planta de la maceta. Las raíces sanas son firmes y claras. Las podridas son marrones o negras, blandas y huelen agrio. / Saca la planta y corta todas las raíces blandas y oscuras con tijeras limpias. ; Trasplanta a sustrato nuevo y bien drenado en una maceta limpia con agujeros. ; Riega poco después y mantén la planta con luz brillante e indirecta. / Usa un sustrato bien drenado y nunca dejes la maceta metida en agua. / Si falta más de la mitad de las raíces o la base del tallo está blanda, la planta puede no recuperarse. Toma esquejes de tallos sanos si puedes. | Roots die soft, can't drink. Unpot: firm pale healthy; brown/black sour rotten. Cut soft roots, repot draining mix, light water, bright indirect. Never leave pot in water. Over half gone or soft base: may not recover, take cuttings. |
| edema | Edema (ampollas de agua) / Las raíces absorben más agua de la que las hojas pueden liberar, y las células se hinchan en pequeños bultos. / Mira bajo las hojas: pequeñas ampollas que pueden volverse marrones y acorchadas. / Riega con menos frecuencia y deja que la tierra se seque un poco más entre riegos. ; Dale más luz y ventilación a la planta. ; No quites hojas salvo que estén muy dañadas. Las ampollas existentes no se curan. / Evita regar cuando el aire está fresco y húmedo y mantén la planta bien iluminada. / Si ves ampollas y además tallos u hojas blandas, revisa si hay pudrición de raíces. | Roots absorb more than leaves release; bumps. Under leaves, corky blisters. Water less; more light and air; keep leaves unless very damaged. Avoid watering in cool damp air. Bumps plus softness: check rot. |
| tap_water_burn | Quemadura por minerales o cloro del agua / Las sales o el cloro del agua del grifo se acumulan y queman las puntas de las hojas. / Busca una costra blanca en la tierra o en el borde de la maceta y puntas marrones y secas. / Deja reposar el agua del grifo una noche antes de usarla, o usa agua de lluvia o filtrada. ; Lava la tierra con abundante agua cada pocos meses para arrastrar las sales. ; Recorta las puntas marrones con tijeras limpias si quieres. No volverán a ponerse verdes. / Usa agua más blanda cuando puedas y lava la maceta de vez en cuando. / Si el daño sigue extendiéndose, revisa también la humedad y el abono. | Salts build, burn tips. White crust, dry tips. Stand water overnight or rain/filtered; flush every few months; trim tips, won't green. Softer water, rinse pot. Spreading: check humidity and feed. |
| low_humidity | Poca humedad ambiental / El aire seco le quita humedad a los bordes de las hojas más rápido de lo que la planta puede reponerla. / Puntas marrones y quebradizas en varias hojas, sobre todo en invierno con calefacción, indican aire seco. / Aleja la planta de calefactores, rejillas de aire y corrientes. ; Agrupa plantas o usa un humidificador. ; Mantén un riego constante. Pulverizar ayuda muy poco y puede causar manchas. / Mantén las plantas que aman la humedad lejos de radiadores y aires acondicionados. / Si toda la planta se reseca a pesar de los cuidados regulares, busca plagas como los ácaros. | Dry air draws moisture from edges. Crisp tips in heated winter. Away from heaters, vents; group or humidifier; steady water, misting little help. Keep from radiators and AC. All drying: check mites. |
| too_little_light | Poca luz / La planta se estira y se ralentiza porque no recibe suficiente luz. / Compara el crecimiento nuevo con el antiguo. Grandes espacios entre hojas y hojas nuevas pequeñas y pálidas indican poca luz. / Lleva la planta a un lugar más luminoso, idealmente cerca de una ventana con luz indirecta. ; Gira la maceta cada una o dos semanas para un crecimiento parejo. ; Poda los tallos largos y desnudos en primavera para que la planta quede más frondosa. / Elige la planta según la luz de tu habitación o añade una luz de cultivo. / Si la planta sigue empeorando en un lugar luminoso, revisa el riego y las raíces. | Stretches, slows. Gaps, small pale leaves. Brighter spot indirect; turn every 1–2 weeks; prune bare stems in spring. Match plant to light or grow lamp. Still worse: water and roots. |
| too_much_light | Exceso de luz directa (quemadura solar) / El sol fuerte quema el tejido de la hoja y deja manchas pálidas o marrones. / El daño está en el lado que da a la ventana y es seco o decolorado. / Aleja la planta de la ventana o filtra la luz con una cortina fina. ; No cortes hojas sanas. Quita solo las muy quemadas. ; Aumenta la luz poco a poco si quieres llevarla a más sol. / Introduce más luz gradualmente durante una o dos semanas. / Si las hojas nuevas también se queman, el lugar es demasiado intenso y la planta debe moverse. | Sun burns patches. Damage on window side. Move back or sheer curtain; keep healthy leaves; raise light slowly. Introduce over 1–2 weeks. New leaves burn: move. |
| light_change | Cambio brusco de luz / Mudarse a un lugar muy distinto hace que la planta pierda o amarillee hojas mientras se adapta. / ¿Se cambió la planta hace poco de habitación, ventana o estación de luz? / Déjala en su nuevo lugar y evita moverla de nuevo durante unas semanas. ; Mantén un riego constante. ; Espera cierta pérdida de hojas mientras se adapta. / Mueve las plantas gradualmente cuando puedas. / Si el deterioro continúa pasadas cuatro a seis semanas, revisa las otras causas. | Drops/yellows while adapting. Recently changed room, window, light season? Leave it weeks; steady water; expect loss. Move gradually. Past 4–6 weeks: other causes. |
| cold_draft | Daño por frío o corriente de aire / El aire frío hace que las células de la hoja colapsen y deja manchas oscuras de aspecto mojado. / Comprueba si la planta está pegada a un vidrio frío, cerca de una puerta o en una corriente. / Aléjala de vidrios fríos y corrientes de aire. ; Mantenla por encima de unos 12 a 15 °C, salvo que le guste el fresco. ; Recorta las hojas muy dañadas. / Mantén las plantas tropicales abrigadas y lejos de ventanas abiertas con frío. / Si el tallo se pone blando o negro, trátalo como pudrición del tallo. | Cells collapse, dark wet patches. By cold glass, door, draught? Move away; above 12–15 °C unless cool lover; trim. Tropicals warm. Stem soft/black: stem rot. |
| heat_stress | Estrés por calor / Las temperaturas altas resecan la planta y causan caída y quemaduras. / Comprueba si la planta está cerca de un calefactor, radiador o un alféizar muy caliente. / Llévala a un lugar más fresco y con sombra. ; Revisa la tierra y riega si está seca. ; Mantenla lejos de salidas de aire caliente. / Evita lugares muy calurosos y separa un poco las plantas de las ventanas en verano. / Si las hojas siguen crujientes tras moverla, busca plagas y revisa las raíces. | Dries, droops, burns. Near heater, hot sill? Cooler shade; water if dry; away from vents. Avoid very hot spots. Still crisp: pests, roots. |
| nitrogen_deficiency | Falta de nitrógeno / A la planta le falta nitrógeno, así que las hojas viejas palidecen mientras lleva nutrientes a los brotes nuevos. / Busca hojas viejas que amarillean de forma pareja, crecimiento lento y mucho tiempo sin abonar. / Aplica un abono equilibrado para plantas de interior a la mitad de la dosis indicada. ; Abona solo durante la época de crecimiento, normalmente primavera y verano. ; No abones una planta seca o estresada. Riega primero. / Abona con regularidad durante el crecimiento, en dosis suaves. / Si el amarillamiento sigue tras un par de abonados, revisa raíces, luz y riego. | Old leaves pale. Even yellowing, slow, long unfed. Balanced feed half dose; growing season; water first if dry. Feed gently and regularly. Persists: roots, light, water. |
| magnesium_deficiency | Falta de magnesio / Las hojas viejas amarillean entre las nervaduras mientras estas siguen verdes. / Busca hojas viejas con nervaduras verdes y amarillo entre ellas. / Aplica un abono equilibrado con micronutrientes a media dosis. ; Comprueba que el riego y el drenaje sean normales. Unas raíces en mal estado no absorben nutrientes. ; No añadas sal de Epsom salvo que sepas que el problema es el magnesio. / Usa un abono completo durante la época de crecimiento. / Si se extiende rápido a muchas hojas, revisa raíces y riego. | Old leaves yellow between green veins. Balanced feed with micronutrients half dose; check watering; no Epsom salt unless sure. Complete feed in season. Spreads fast: roots, water. |
| iron_deficiency | Falta de hierro / Las hojas nuevas amarillean entre las nervaduras verdes porque el hierro no está disponible para la planta. / Busca hojas nuevas con tejido amarillo y nervaduras verdes. / Usa un abono con hierro quelado a la dosis indicada. ; Asegúrate de que la tierra no esté encharcada, porque las raíces mojadas bloquean la absorción de hierro. ; Usa agua más blanda si la del grifo es muy dura. / Evita el exceso de riego y el agua muy dura. / Si las hojas nuevas siguen amarillas tras corregir riego y abono, revisa las raíces. | New leaves yellow between veins. Chelated iron at label dose; not waterlogged; softer water. Avoid overwatering, hard water. Still yellow: roots. |
| fertiliser_burn | Quemadura por abono / Demasiado abono deja sales que queman las raíces y los bordes de las hojas. / Busca una costra blanca en la tierra y bordes marrones y crujientes poco después de abonar. / Lava la maceta con abundante agua, dejando que escurra por completo, tres o cuatro veces. ; Deja de abonar durante al menos dos meses. ; Retira la costra de la superficie y reemplaza esa capa con tierra nueva si es gruesa. / Abona a media dosis, solo en la época de crecimiento y sobre tierra húmeda. / Si las raíces se ven oscuras y blandas tras el lavado, revisa si hay daño en las raíces. | Salts burn roots and edges. White crust, brown edges. Flush 3–4 times; stop 2 months; replace thick crust. Half dose, season, moist soil. Dark soft roots: damage. |
| rootbound | Raíces apretadas en la maceta / Las raíces llenaron la maceta y no pueden absorber suficiente agua ni nutrientes. / Saca la planta de la maceta. Una maraña densa de raíces enrolladas por fuera indica que está apretada. / Trasplanta a una maceta un tamaño mayor (2 a 5 cm más ancha) con sustrato nuevo. ; Suelta con cuidado las raíces exteriores antes de trasplantar. ; Riega bien después y mantenla lejos del sol fuerte durante una semana. / Trasplanta cada uno o dos años en primavera, según el crecimiento. / Si la planta empeora tras el trasplante, revisa si hay pudrición de raíces. | Roots fill pot. Dense circling mat. Pot 2–5 cm wider; loosen roots; water, no strong sun a week. Repot 1–2 years in spring. Worse after: rot. |
| compacted_soil | Tierra compactada / La tierra vieja o pesada se apelmaza y el agua se encharca o pasa de largo sin llegar a las raíces. / Riega y observa. Si el agua se acumula arriba o sale de golpe por abajo, la tierra está compactada. / Afloja con cuidado la parte de arriba de la tierra con un palillo. ; Trasplanta a sustrato nuevo y aireado con perlita o corteza. ; Riega despacio y por etapas para que el agua se absorba. / Renueva el sustrato cada uno o dos años. / Si la planta sigue marchitándose tras trasplantar, revisa las raíces. | Water pools or runs through. Loosen top with small stick; repot with perlite/bark; water in stages. Renew 1–2 years. Still wilting: roots. |
| poor_drainage | Mal drenaje / El agua no puede salir de la maceta y las raíces quedan en el agua. / Comprueba que la maceta tenga agujeros de drenaje y que el plato esté vacío. / Pasa la planta a una maceta con agujeros, o déjala en su maceta de cultivo dentro de un cubremacetas. ; Usa un sustrato bien drenado. ; Vacía el agua del plato después de regar. / Usa siempre una maceta con agujeros de drenaje. / Si la tierra huele mal o la base está blanda, revisa si hay pudrición de raíces. | Water trapped. Check holes, saucer. Holed pot or nursery pot inside cover; draining mix; empty saucer. Always holes. Smell or soft base: rot. |
| mineral_crust | Costra mineral en la tierra / Las sales del agua y del abono se acumulan como una costra blanca o gris. / Busca una costra dura blanca o gris en la tierra o alrededor del borde de la maceta. / Raspa la costra y cambia los 2 cm superiores de tierra. ; Lava la maceta con agua hasta que salga clara. ; Usa agua más blanda si puedes. / Lava de vez en cuando y evita abonar en exceso. / Si las puntas de las hojas siguen poniéndose marrones, trasplanta a sustrato nuevo. | Salts crust. Scrape, replace 2 cm; flush till clear; softer water. Don't overfeed. Tips still brown: repot. |
| spider_mites | Ácaros (araña roja) / Ácaros diminutos succionan la savia y dejan puntitos pálidos y finas telarañas. / Sostén una hoja de papel blanco bajo una hoja y da unos golpecitos. Puntos diminutos que se mueven o telarañas indican ácaros. / Aísla la planta de las demás. ; Limpia las hojas, por encima y por debajo, con un paño húmedo, o enjuaga la planta en la ducha. ; Pulveriza una solución de jabón suave (unas gotas de jabón líquido suave en un litro de agua), prueba primero en una hoja y repite cada 5 a 7 días durante unas semanas. ; Aumenta la humedad, porque los ácaros prosperan en aire seco. / Revisa el envés de las hojas con regularidad y evita el aire muy seco. / Si las telarañas se extienden o las hojas amarillean y caen rápido, sigue con el tratamiento y mantén la planta aislada. | Suck sap; dots, webs. White paper tap. Isolate; wipe or shower; mild soap (drops per litre), test, every 5–7 days; humidity. Check undersides. Spreading: keep treating isolated. |
| mealybugs | Cochinillas algodonosas / Insectos pequeños y blandos cubiertos de pelusa blanca se alimentan de savia, normalmente en las axilas de las hojas. / Busca racimos blancos algodonosos en las axilas de las hojas y en los tallos. / Aísla la planta. ; Toca cada insecto con un bastoncillo de algodón con alcohol isopropílico (prueba primero en una hoja). ; Limpia la planta con una solución de jabón suave y repite cada semana durante varias semanas. / Inspecciona las plantas nuevas antes de ponerlas cerca de otras. / Si llegan a las raíces (pelusa blanca en la tierra), trasplanta y trata la tierra. | White fluffy sap feeders. Cottony clusters. Isolate; touch each with isopropyl swab (test); soap weekly. Inspect new plants. In roots: repot, treat soil. |
| scale | Cochinillas de caparazón / Pequeños bultos duros en tallos y hojas se alimentan de savia y dejan residuo pegajoso. / Busca bultos marrones o beige a lo largo de tallos o nervaduras que se desprenden con la uña. / Aísla la planta. ; Raspa o limpia las cochinillas con un bastoncillo con alcohol isopropílico. ; Limpia la planta con una solución de jabón suave y repite cada semana durante unas semanas. / Revisa tallos y envés de las hojas al comprar o trasplantar. / Si la planta sigue empeorando, repite el tratamiento más tiempo y mantenla aislada. | Hard bumps, sticky. Lift with nail. Isolate; isopropyl swab; soap weekly. Check on purchase/repot. Declining: longer, isolated. |
| fungus_gnats | Mosquitas del sustrato / Mosquitas oscuras y diminutas ponen huevos en tierra constantemente húmeda. / Fíjate en mosquitas oscuras alrededor de la tierra, sobre todo después de regar. / Deja secar los 3 a 5 cm superiores de tierra entre riegos. ; Usa trampas adhesivas amarillas para atrapar a los adultos. ; Cubre la tierra con una capa fina de arena o grava. / Evita mantener la tierra siempre húmeda. / Si las plantas también se marchitan, revisa si hay pudrición de raíces. | Eggs in wet soil. Dry top 3–5 cm; yellow traps; sand/grit layer. Don't keep wet. Wilting: rot. |
| thrips | Trips / Insectos finos y diminutos raspan las hojas y dejan vetas plateadas y brotes deformados. / Da golpecitos a una hoja sobre papel blanco. Los trips parecen astillas oscuras diminutas que se mueven. / Aísla la planta. ; Limpia las hojas y pulveriza una solución de jabón suave. ; Repite cada 5 a 7 días durante varias semanas. / Inspecciona plantas y flores nuevas antes de meterlas en casa. / Si los brotes nuevos siguen deformados tras varias semanas, continúa el tratamiento. | Scrape; silver streaks. Tap over paper. Isolate; wipe, soap; 5–7 days several weeks. Inspect before bringing in. Still deformed: continue. |
| aphids | Pulgones / Insectos blandos se agrupan en los brotes nuevos y chupan la savia. / Mira los brotes tiernos y los capullos: pequeños grupos verdes, negros o marrones. / Enjuaga la planta o limpia los pulgones. ; Pulveriza una solución de jabón suave. ; Repite cada pocos días hasta que desaparezcan. / Revisa con regularidad los brotes nuevos y tiernos. / Si vuelven rápido, aísla la planta y sigue tratándola. | Cluster on new growth. Rinse or wipe; soap; every few days. Check new growth. Return: isolate. |
| whiteflies | Mosca blanca / Pequeños insectos blancos salen volando cuando se molesta la planta. / Sacude suavemente la planta. Una nube de moscas blancas diminutas indica mosca blanca. / Aísla la planta. ; Usa trampas adhesivas amarillas para los adultos. ; Limpia el envés de las hojas y pulveriza una solución de jabón suave cada 5 a 7 días. / Revisa el envés de las hojas con regularidad. / Si la plaga persiste, repite los tratamientos durante varias semanas. | Fly up. Shake. Isolate; yellow traps; wipe undersides, soap 5–7 days. Check undersides. Persists: repeat weeks. |
| chewing_pests | Plagas que roen (orugas, babosas, escarabajos) / Plagas más grandes hacen agujeros o bordes deshilachados en las hojas. / Busca bajo las hojas y en la tierra, mejor al anochecer, orugas, babosas, caracoles o escarabajos. Los rastros de baba son una pista. / Retira las plagas a mano y llévalas lejos de la planta. ; Revisa las plantas cercanas, sobre todo las de exterior o recién metidas en casa. ; Quita las hojas muy dañadas. / Revisa las plantas que saques al exterior y examínalas antes de volver a entrarlas. / Si el daño continúa después de quitar las plagas visibles, vuelve a mirar de noche. | Holes, ragged edges. Look at dusk; slime. Hand remove; check neighbours; remove damaged leaves. Inspect before bringing back in. Continues: look at night. |
| powdery_mildew | Oídio / Un hongo forma una capa blanca polvorienta sobre las hojas. / El polvo se limpia con facilidad y aparece en la cara superior de la hoja. / Aísla la planta. ; Quita las hojas muy afectadas. ; Mejora la ventilación y mantén las hojas secas. ; Pulveriza 1 cucharadita de bicarbonato en un litro de agua (prueba en una hoja) o usa un producto indicado contra el oídio. / Deja espacio entre plantas y evita mojar las hojas. / Si sigue volviendo, trata durante más tiempo y reduce la humedad. | White powder, wipes off, upper side. Isolate; remove; air, dry leaves; 1 tsp bicarbonate per litre (test) or labelled product. Space, don't wet. Returns: longer, less humidity. |
| fungal_leaf_spot | Manchas foliares por hongos / Los hongos causan manchas marrones o negras, a menudo con un anillo más oscuro o un halo amarillo. / Fíjate si las manchas tienen bordes definidos o un halo amarillo y aparecen tras mojarse las hojas. / Quita las hojas muy manchadas. ; Evita mojar las hojas y mejora la ventilación. ; No riegues por la noche. / Riega la tierra, no las hojas. / Si las manchas pasan rápido a hojas nuevas, sigue con el tratamiento y aísla la planta. | Spots with ring/halo after wetting. Remove; keep dry, air; no evening watering. Water soil. Spreads: treat, isolate. |
| bacterial_leaf_spot | Manchas foliares bacterianas / Manchas angulares de aspecto empapado con halo amarillo indican una infección bacteriana. / Busca manchas de aspecto mojado o grasiento, limitadas por las nervaduras. / Quita las hojas afectadas y deséchalas, no en el compost. ; Mantén las hojas secas y lávate las manos y las herramientas después. ; Aísla la planta. / Riega la tierra y evita las salpicaduras. / Si se extiende rápido, considera desechar la planta para proteger a las demás. | Angular wet spots, yellow halo, bounded by veins. Remove, bin not compost; dry, wash hands and tools; isolate. Water soil, no splash. Fast spread: consider discarding. |
| grey_mould | Moho gris (botritis) / Un moho gris y velloso crece sobre tejido muerto o dañado en aire húmedo y quieto. / Busca vellosidad gris en flores, hojas muertas o tallos. / Quita las partes afectadas y deséchalas. ; Aumenta la ventilación y reduce la humedad. ; Retira hojas y flores muertas con regularidad. / Retira el material muerto y dale aire a la planta. / Si pasa a tallos sanos, aísla la planta. | Fuzzy on dead tissue. Remove, discard; air, less humidity; clear dead. Reaches healthy stems: isolate. |
| rust | Roya / Un hongo causa manchas polvorientas naranjas u oxidadas, a menudo bajo las hojas. / Frota suavemente una mancha. Un polvo naranja en el dedo sugiere roya. / Quita las hojas afectadas. ; Mantén las hojas secas y mejora la ventilación. ; Aísla la planta. / Riega la tierra y mantén las hojas secas. / Si sigue extendiéndose, continúa el tratamiento y aísla la planta. | Orange powder under leaves. Rub test. Remove; dry, air; isolate. Water soil. Continues: treat. |
| anthracnose | Antracnosis / Una enfermedad fúngica que causa manchas oscuras y hundidas y un pardeamiento seco desde las puntas y los bordes. / Busca manchas oscuras algo hundidas con un margen y un pardeamiento que avanza desde los bordes. / Quita las hojas afectadas. ; Mantén las hojas secas y mejora la ventilación. ; No amontones las plantas. / Evita mojar las hojas y deja espacio entre plantas. / Si se extiende, aísla la planta. | Dark sunken spots, browning from edges. Remove; dry, air; don't crowd. Spreads: isolate. |
| stem_rot | Pudrición del tallo / La base o el tallo se vuelve blando y oscuro, a menudo por condiciones húmedas y frías. / Presiona suavemente la base del tallo. Si está blanda, pastosa o negra, se está pudriendo. / Corta por encima de la pudrición, en tejido verde sano, con tijeras limpias. ; Enraíza esquejes sanos en agua o sustrato nuevo si puedes. ; Desecha las partes podridas y limpia la maceta antes de reutilizarla. / No riegues en exceso y evita el frío húmedo. / Si la pudrición llega al tallo principal, la planta puede no sobrevivir. Salva algunos esquejes. | Soft dark base. Press. Cut above into green; root cuttings; discard rot, clean pot. No overwater, cold wet. Main stem: may die, save cuttings. |
| sooty_mould | Negrilla (fumagina) / Una película negra crece sobre la melaza pegajosa que dejan los insectos chupadores de savia. / Limpia una hoja con un paño húmedo. Si la película negra sale y la hoja está pegajosa, es negrilla. / Limpia la película con un paño húmedo. ; Busca las plagas que produjeron la melaza, como pulgones, cochinillas o cochinillas algodonosas, y trátalas. ; Mantén las hojas limpias. / Trata primero las plagas. El moho las sigue. / Si la película vuelve, todavía hay plagas. | Black film on honeydew. Wipe test. Wipe; find aphids, scale, mealybugs; keep clean. Treat pests first. Returns: pests remain. |
| old_leaf_drop | Caída normal de hojas viejas / Las plantas sueltan sus hojas más viejas con el tiempo. / ¿Son solo una o dos hojas de abajo, mientras el resto de la planta se ve sano? / No hace falta hacer nada. Retira las hojas caídas para mantener todo ordenado. ; Sigue con tu rutina habitual de cuidados. / No hay nada que prevenir. Es parte del crecimiento. / Si caen muchas hojas de golpe, revisa el riego y la luz. | One or two low leaves. Nothing; tidy; usual care. Many at once: water, light. |
| dormancy | Reposo invernal / Muchas plantas frenan o detienen su crecimiento cuando los días son cortos y frescos. / ¿Es invierno y la planta está por lo demás sana? / Riega con menos frecuencia y pausa el abono. ; Mantén la planta en su lugar más luminoso. ; Retoma los cuidados normales en primavera. / Reduce el riego y el abono en la estación fresca. / Si las hojas amarillean o se ablandan, revisa si hay exceso de riego. | Slows. Water less, pause feed; brightest spot; resume spring. Yellow/soft: overwatering. |
| repot_shock | Choque por trasplante / Las raíces alteradas necesitan unas semanas para recuperarse, por lo que las hojas pueden caer o marchitarse. / ¿Se trasplantó la planta en el último mes? / Mantén la tierra ligeramente húmeda, no mojada. ; Mantén la planta lejos del sol directo durante dos semanas. ; No abones durante aproximadamente un mes. / Maneja las raíces con cuidado y trasplanta en la época de crecimiento. / Si sigue empeorando tras seis semanas, revisa si hay pudrición de raíces. | Weeks to recover. Lightly moist; no direct sun two weeks; no feed a month. Gentle, in season. After 6 weeks: rot. |
| settling_in | Adaptación tras la compra / Un hogar nuevo significa luz, humedad y temperatura distintas, así que las plantas suelen perder o amarillear algunas hojas. / ¿Se compró o se cambió de lugar la planta en las últimas semanas? / Colócala en un lugar estable con la luz adecuada y déjala tranquila. ; Riega solo cuando la tierra esté seca. ; Evita trasplantar o abonar durante unas semanas. / Dale a las plantas nuevas un lugar estable y unas semanas para adaptarse. / Si el deterioro continúa pasado un mes, revisa si hay plagas y el riego. | New home, some loss. Stable spot; water when dry; no repot/feed weeks. Past a month: pests, water. |
| flower_fade | Marchitamiento natural de las flores / Las flores se marchitan y se ponen marrones cuando terminan, lo cual es natural. / ¿La planta terminó de florecer hace poco? / Quita las flores marchitas y los tallos florales. ; Sigue con tu rutina habitual de cuidados. ; Algunas plantas descansan un poco tras florecer. / No hay nada que prevenir. / Si las hojas también amarillean o caen, revisa el riego y la luz. | Natural. Remove spent flowers and stalks; usual care; rest. Leaves yellow too: water, light. |

## Plant names (95 of 107, read against the Latin name, none flagged)

Culantrillo = Adiantum, Aglaonema = Aglaonema commutatum, Alocasia amazónica = Alocasia amazonica, Alocasia cebra = Alocasia zebrina, Anturio = Anthurium andraeanum, Espárrago plumoso = Asparagus setaceus, Aspidistra = Aspidistra elatior, Helecho nido de pájaro = Asplenium nidus, Pata de elefante = Beaucarnea recurvata, Begonia lunares = Begonia maculata, Begonia rex = Begonia rex, Caladio = Caladium bicolor, Calatea = Calathea lancifolia, Calatea pavón = Calathea makoyana, Calatea orbifolia = Calathea orbifolia, Palmera de salón = Chamaedorea elegans, Cinta = Chlorophytum comosum, Clivia = Clivia miniata, Croton = Codiaeum variegatum, Coleo = Coleus scutellarioides, Taro = Colocasia esculenta, Cordilina = Cordyline fruticosa, Árbol de jade = Crassula ovata, Ciclamen = Cyclamen persicum, Hierba limón = Cymbopogon citratus, Helecho pie de liebre = Davallia, Dieffenbachia = Dieffenbachia seguine, Palo de Brasil = Dracaena fragrans, Drácena de Madagascar = Dracaena marginata, Lengua de suegra = Dracaena trifasciata, Palmera areca = Dypsis lutescens, Echeveria = Echeveria elegans, Asiento de suegra = Echinocactus grusonii, Poto = Epipremnum aureum, Corona de espinas = Euphorbia milii, Aralia japonesa = Fatsia japonica, Ficus llorón = Ficus benjamina, Árbol del caucho = Ficus elastica, Ficus lira = Ficus lyrata, Laurel de Indias = Ficus microcarpa, Fitonia = Fittonia albivenis, Gardenia = Gardenia jasminoides, Lengua de buey = Gasteria, Haworthia = Haworthia fasciata, Hiedra común = Hedera helix, Hibisco = Hibiscus rosa-sinensis, Palma kentia = Howea forsteriana, Flor de cera = Hoya carnosa, Hortensia = Hydrangea macrophylla, Hipoestes = Hypoestes phyllostachya, Impatiens = Impatiens walleriana, Kalanchoe = Kalanchoe blossfeldiana, Madre de miles = Kalanchoe daigremontiana, Lavanda = Lavandula angustifolia, Piedras vivientes = Lithops, Mamilaria = Mammillaria, Planta de la oración = Maranta leuconeura, Hierbabuena = Mentha spicata, Costilla de Adán = Monstera deliciosa, Helecho de Boston = Nephrolepis exaltata, Albahaca = Ocimum basilicum, Nopal orejas de conejo = Opuntia microdasys, Orégano = Origanum vulgare, Trébol morado = Oxalis triangularis, Árbol del dinero = Pachira aquatica, Geranio = Pelargonium, Peperomia sandía = Peperomia argyreia, Peperomia = Peperomia obtusifolia, Perejil = Petroselinum crispum, Orquídea mariposa = Phalaenopsis, Filodendro trepador = Philodendron hederaceum, Palmera datilera enana = Phoenix roebelenii, Pilea = Pilea peperomioides, Helecho cuerno de alce = Platycerium bifurcatum, Hiedra sueca = Plectranthus, Monstera mini = Rhaphidophora tetrasperma, Palmera rafis = Rhapis excelsa, Romero = Rosmarinus officinalis, Violeta africana = Saintpaulia ionantha, Salvia = Salvia officinalis, Árbol paraguas = Schefflera actinophylla, Cheflera = Schefflera arboricola, Cactus de Navidad = Schlumbergera truncata, Poto satinado = Scindapsus pictus, Cola de burro = Sedum morganianum, Collar de perlas = Senecio rowleyanus, Espatifilo = Spathiphyllum wallisii, Ave del paraíso = Strelitzia reginae, Estreptocarpus = Streptocarpus, Singonio = Syngonium podophyllum, Tomillo = Thymus vulgaris, Moisés en la cuna = Tradescantia spathacea, Amor de hombre = Tradescantia zebrina, Yuca = Yucca elephantipes, Planta ZZ = Zamioculcas zamiifolia

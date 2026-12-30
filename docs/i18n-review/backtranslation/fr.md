# French back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. The back-translation was written from the French, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

Interface strings: 514. Flagged: 6. Symptom Checker text and plant names: see below.

| # | Key | English | French | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | Réessayer | Retry | OK |
| 2 | errorTitle | Something went wrong | Une erreur s’est produite | An error occurred | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | Nous sommes désolés pour le désagrément. Veuillez redémarrer l’application ou réessayer. | We are sorry for the inconvenience. Please restart the app or try again. | OK |
| 4 | today | Today | Aujourd’hui | Today | OK |
| 5 | yesterday | Yesterday | Hier | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{Il y a 1 jour} other{Il y a {count} jours}} | 1 day ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{Il y a 1 semaine} other{Il y a {count} semaines}} | 1 week ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{Il y a 1 mois} other{Il y a {count} mois}} | 1 month ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{Il y a 1 an} other{Il y a {count} ans}} | 1 year ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | Non programmé | Not scheduled | OK |
| 11 | overdue | Overdue | En retard | Late | OK |
| 12 | tomorrow | Tomorrow | Demain | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | Dans {count, plural, =1{1 jour} other{{count} jours}} | In 1 day / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} aujourd’hui | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} en retard | {careType} late | OK |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} dans {count, plural, =1{1 jour} other{{count} jours}} | {careType} in 1 day / {count} days | OK |
| 17 | careTypeWater | Water | Arroser | To water | OK |
| 18 | careTypeFertilize | Fertilize | Fertiliser | To fertilize | OK |
| 19 | careTypeMist | Mist | Brumiser | To mist | OK |
| 20 | careTypeRepot | Repot | Rempoter | To repot | OK |
| 21 | careTypePrune | Prune | Tailler | To prune | OK |
| 22 | careTypeTreat | Treat | Traiter | To treat | OK |
| 23 | searchPlants | Search plants | Rechercher des plantes | Search plants | OK |
| 24 | searchHint | Search plants... | Rechercher des plantes... | Search plants... | OK |
| 25 | needsCare | Needs Care | Besoin de soins | Need for care | OK |
| 26 | rooms | Rooms | Pièces | Rooms | OK |
| 27 | seeAll | See All | Voir tout | See all | OK |
| 28 | myGarden | My Garden | Mon jardin | My garden | OK |
| 29 | noPlantsYet | No plants yet | Aucune plante pour l’instant | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | Appuyez sur le bouton + pour ajouter votre première plante | Tap the + button to add your first plant | OK |
| 31 | addPlant | Add Plant | Ajouter une plante | Add a plant | OK |
| 32 | edit | Edit | Modifier | Edit | OK |
| 33 | markAsDead | Mark as Dead | Marquer comme morte | Mark as dead | OK |
| 34 | revivePlant | Revive Plant | Faire revivre la plante | Bring the plant back to life | OK |
| 35 | sharePhotos | Share Photos | Partager les photos | Share the photos | OK |
| 36 | delete | Delete | Supprimer | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | Supprimer la plante ? | Delete the plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | Cela supprimera définitivement {plantName} et toutes ses photos. | This will permanently delete {plantName} and all its photos. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | Cette action est irréversible. | This action cannot be undone. | OK |
| 40 | cancel | Cancel | Annuler | Cancel | OK |
| 41 | navGarden | Garden | Jardin | Garden | OK |
| 42 | navSchedule | Schedule | Calendrier | Calendar | OK |
| 43 | navWishlist | Wishlist | Liste de souhaits | Wish list | OK |
| 44 | navSettings | Settings | Paramètres | Settings | OK |
| 45 | navAddPlant | Add new plant | Ajouter une nouvelle plante | Add a new plant | OK |
| 46 | plantNotFound | Plant not found | Plante introuvable | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | Voir la chronologie | View the timeline | OK |
| 48 | photos | Photos | Photos | Photos | OK |
| 49 | addPhoto | Add Photo | Ajouter une photo | Add a photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {careType} enregistré pour {plantName} | {careType} recorded for {plantName} | OK |
| 51 | growthTimelineTitle | Growth Timeline | Chronologie de croissance | Growth timeline | OK |
| 52 | beforeLabel | Before | Avant | Before | OK |
| 53 | afterLabel | After | Après | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | Faites glisser le curseur pour comparer la croissance | Slide the cursor to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | Croissance de {plantName} — suivie avec GrowLog | Growth of {plantName}, tracked with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | Ajouter une plante | Add a plant | OK |
| 57 | plantNameLabel | Plant name * | Nom de la plante * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | Espèce (facultatif) | Species (optional) | OK |
| 59 | selectRoom | Select room | Sélectionner une pièce | Select a room | OK |
| 60 | careSchedule | Care Schedule | Calendrier d’entretien | Care calendar | OK |
| 61 | waterEvery | Water every | Arroser tous les | Water every | OK |
| 62 | fertilizeEvery | Fertilize every | Fertiliser tous les | Fertilize every | OK |
| 63 | mistEvery | Mist every | Brumiser tous les | Mist every | OK |
| 64 | repotEvery | Repot every | Rempoter tous les | Repot every | OK |
| 65 | pruneEvery | Prune every | Tailler tous les | Prune every | OK |
| 66 | treatEvery | Treat every | Traiter tous les | Treat every | OK |
| 67 | daysSuffix | days | jours | days | OK |
| 68 | notesLabel | Notes (optional) | Notes (facultatif) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | Enregistrer la plante | Save the plant | OK |
| 70 | plantNameRequired | Plant name is required | Le nom de la plante est obligatoire | The plant name is required | OK |
| 71 | settingsTitle | Settings | Paramètres | Settings | OK |
| 72 | theme | Theme | Thème | Theme | OK |
| 73 | themeSystem | System | Système | System | OK |
| 74 | themeLight | Light | Clair | Light | OK |
| 75 | themeDark | Dark | Sombre | Dark | OK |
| 76 | notifications | Notifications | Notifications | Notifications | OK |
| 77 | backupRestore | Backup & Restore | Sauvegarde et restauration | Backup and restore | OK |
| 78 | exportData | Export Data | Exporter les données | Export data | OK |
| 79 | importData | Import Data | Importer les données | Import data | OK |
| 80 | about | About | À propos | About | OK |
| 81 | version | Version | Version | Version | OK |
| 82 | privacyPolicy | Privacy Policy | Politique de confidentialité | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | Conditions d’utilisation | Terms of use | OK |
| 84 | support | Support | Assistance | Assistance | OK |
| 85 | proFeatures | Pro Features | Fonctionnalités Pro | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | Passer à Pro | Move to Pro | OK |
| 87 | restorePurchases | Restore Purchases | Restaurer les achats | Restore purchases | OK |
| 88 | adFree | Ad-free experience | Expérience sans publicité | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | Identification IA des plantes | AI identification of plants | OK |
| 90 | cloudSync | Cloud Sync | Synchronisation cloud | Cloud synchronisation | OK |
| 91 | monthly | Monthly | Mensuel | Monthly | OK |
| 92 | yearly | Yearly | Annuel | Annual | OK |
| 93 | roomsTitle | Rooms | Pièces | Rooms | OK |
| 94 | addRoom | Add Room | Ajouter une pièce | Add a room | OK |
| 95 | roomNameLabel | Room name | Nom de la pièce | Name of the room | OK |
| 96 | save | Save | Enregistrer | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | Supprimer la pièce ? | Delete the room? | OK |
| 98 | wishlistTitle | Wishlist | Liste de souhaits | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | Plantes à acheter | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | Aucun élément dans la liste | No item in the list | OK |
| 101 | moveToGarden | Move to Garden | Déplacer vers le jardin | Move to the garden | OK |
| 102 | careScheduleTitle | Care Schedule | Calendrier d’entretien | Care calendar | OK |
| 103 | upcoming | Upcoming | À venir | Upcoming | OK |
| 104 | overdueTab | Overdue | En retard | Late | OK |
| 105 | all | All | Tous | All | OK |
| 106 | noUpcomingCare | No upcoming care | Aucun soin à venir | No care coming up | OK |
| 107 | noOverdueCare | No overdue care | Aucun soin en retard | No overdue care | OK |
| 108 | noPhotosYet | No photos yet | Aucune photo pour l’instant | No photo yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | Ajoutez plus de mesures pour voir les tendances | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | Croissance sur {duration} | Growth over {duration} | OK |
| 111 | heightLabel | Height | Hauteur | Height | OK |
| 112 | leavesLabel | Leaves | Feuilles | Leaves | OK |
| 113 | undo | Undo | Annuler | Cancel | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | La croissance de ma plante avec GrowLog | My plant's growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | Croissance de {plantName} — suivie avec GrowLog | Growth of {plantName}, tracked with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | Sauvegarde GrowLog | GrowLog backup | OK |
| 117 | noSchedule | No schedule | Aucun calendrier | No calendar | OK |
| 118 | plantCardAccessibility | {plantName} plant card | Fiche de la plante {plantName} | Card of the plant {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, {count, plural, =1{1 plante} other{{count} plantes}} | {roomName}, 1 plant / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | Photo du {date} | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | Enregistrer {careType} | Record {careType} | OK |
| 122 | takePhoto | Take Photo | Prendre une photo | Take a photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | Choisir dans la galerie | Choose in the gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | Échec de l’ajout de la plante | Failed to add the plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | Échec de la mise à jour de la plante | Failed to update the plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | Échec de la suppression de la plante | Failed to delete the plant | OK |
| 127 | failedToLogCare | Failed to log care | Échec de l’enregistrement du soin | Failed to record the care | OK |
| 128 | failedToAddPhoto | Failed to add photo | Échec de l’ajout de la photo | Failed to add the photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | Échec de l’ajout de la mesure | Failed to add the measurement | OK |
| 130 | failedToClearData | Failed to clear all data | Échec de la suppression de toutes les données | Failed to delete all data | OK |
| 131 | failedToExportBackup | Failed to export backup | Échec de l’exportation de la sauvegarde | Failed to export the backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | Ajoutez au moins 2 photos pour voir la chronologie de croissance | Add at least 2 photos to see the growth timeline | OK |
| 133 | navHome | Home | Accueil | Home | OK |
| 134 | scansTab | Scans | Scans | Scans | OK |
| 135 | scanAPlant | Scan a plant | Scanner une plante | Scan a plant | OK |
| 136 | greetingMorning | Good morning | Bonjour | Hello / good morning | OK |
| 137 | greetingAfternoon | Good afternoon | Bon après-midi | Good afternoon | OK |
| 138 | greetingEvening | Good evening | Bonsoir | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | Scannez ou ajoutez une plante pour commencer votre jardin | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | Votre jardin est à jour | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{1 plante a besoin de soins aujourd’hui} other{{count} plantes ont besoin de soins aujourd’hui}} | 1 plant needs care today / {count} plants need care today | OK |
| 142 | headerChangeLanguage | Change language | Changer de langue | Change language | OK |
| 143 | headerToLight | Switch to light theme | Passer au thème clair | Switch to the light theme | OK |
| 144 | headerToDark | Switch to dark theme | Passer au thème sombre | Switch to the dark theme | OK |
| 145 | heroBadge | PLANT SCAN | SCAN DE PLANTE | PLANT SCAN | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | Pointez l’appareil photo pour l’identifier, vérifier sa santé et obtenir des conseils d’entretien. | Point the camera to identify it, check its health and get care advice. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | Identifiez une plante, vérifiez sa santé et lancez son plan d’entretien. | Identify a plant, check its health and start its care plan. | OK |
| 148 | openCamera | Open camera | Ouvrir l’appareil photo | Open the camera | OK |
| 149 | gallery | Gallery | Galerie | Gallery | OK |
| 150 | myScans | My scans | Mes scans | My scans | OK |
| 151 | askPaul | Ask Paul | Demander à Paul | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | Réglages de la connexion IA | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | IA connectée · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | Ajoutez votre clé API | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | Nécessaire pour scanner les plantes et discuter | Needed to scan plants and chat | OK |
| 156 | healthHealthy | Healthy | En bonne santé | In good health | OK |
| 157 | healthWatch | Keep an eye on it | À surveiller | To keep an eye on | OK |
| 158 | healthAttention | Needs attention | Nécessite de l’attention | Needs attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, scannée {date} | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | Supprimer ce scan ? | Delete this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name} sera retiré de votre historique. | {name} will be removed from your history. | OK |
| 162 | noScansTitle | No scans yet | Aucun scan pour l’instant | No scan yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | Scannez une plante depuis l’écran d’accueil et elle apparaîtra ici. | Scan a plant from the home screen and it will appear here. | OK |
| 164 | deleteScanTooltip | Delete scan | Supprimer le scan | Delete the scan | OK |
| 165 | plantsTab | Plants | Plantes | Plants | OK |
| 166 | clearSearch | Clear search | Effacer la recherche | Clear the search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | Votre jardin est vide | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | Scannez une plante ou ajoutez-en une à la main. | Scan a plant or add one by hand. | OK |
| 169 | noPlantsMatch | No plants match | Aucune plante ne correspond | No plant matches | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | Essayez une autre recherche ou une autre pièce. | Try another search or another room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | Aucun appareil photo n’a été trouvé sur cet appareil. | No camera was found on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | L’accès à l’appareil photo est désactivé. Autorisez-le dans les réglages du téléphone ou choisissez une photo. | Camera access is turned off. Allow it in the phone settings or choose a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | L’appareil photo n’a pas pu démarrer. Vous pouvez choisir une photo. | The camera could not start. You can choose a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | La photo n’a pas pu être prise. Veuillez réessayer. | The photo could not be taken. Please try again. | OK |
| 175 | closeCamera | Close camera | Fermer l’appareil photo | Close the camera | OK |
| 176 | flashLabel | Flash | Flash | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | Remplissez le cadre avec une feuille ou toute la plante | Fill the frame with a leaf or the whole plant | OK |
| 178 | useSystemCamera | Use the phone camera app | Utiliser l’appli photo du téléphone | Use the phone's camera app | OK |
| 179 | todaysCare | Today’s care | Soins du jour | Today's care | OK |
| 180 | recentScans | Recent scans | Scans récents | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | Aucune plante ne correspond à ce filtre. | No plant matches this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name} supprimée | {name} deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | Les plantes que vous ajoutez apparaissent ici sous forme de fiches. | The plants you add appear here as cards. | OK |
| 184 | openPlant | Open plant | Ouvrir la plante | Open the plant | OK |
| 185 | plusMore | +{count} more | +{count} autres | +{count} others | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | Marquer {careType} comme fait pour {plantName} | Mark {careType} as done for {plantName} | OK |
| 187 | allCaughtUp | All caught up | Tout est à jour | Everything is up to date | OK |
| 188 | noCareScheduledYet | No care scheduled yet | Aucun soin planifié pour l’instant | No care scheduled yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | Prochain : {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | Ouvrez une plante et définissez un arrosage pour voir les tâches ici. | Open a plant and set a watering to see the tasks here. | UNCLEAR. "définissez un arrosage" is odd. Proposed: "définissez une fréquence d’arrosage". |
| 191 | dueNow | Due now | À faire maintenant | To do now | OK |
| 192 | dueNowCount | Due now · {count} | À faire · {count} | To do · {count} | OK |
| 193 | thisWeek | This week | Cette semaine | This week | OK |
| 194 | later | Later | Plus tard | Later | OK |
| 195 | nothingComingUp | Nothing coming up | Rien à venir | Nothing coming | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | Les soins planifiés de vos plantes apparaîtront ici. | The scheduled care for your plants will appear here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | Scannez ou ajoutez une plante pour démarrer son calendrier d’entretien. | Scan or add a plant to start its care calendar. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, ouvrir la plante | {name}, open the plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | En retard de {count, plural, =1{1 jour} other{{count} jours}} | 1 day late / {count} days late | OK |
| 200 | speciesNotSet | Species not set | Espèce non renseignée | Species not filled in | OK |
| 201 | roomsFilterLabel | {name} filter | filtre {name} | filter {name} | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | Impossible d’enregistrer. Veuillez réessayer. | Unable to save. Please try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | Ajoutez votre clé API pour scanner des plantes. | Add your API key to scan plants. | OK |
| 204 | languageTitle | Language | Langue | Language | OK |
| 205 | phoneDefault | Phone default | Par défaut du téléphone | Phone default | OK |
| 206 | backLabel | Back | Retour | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | Un problème est survenu pendant le scan. Veuillez réessayer. | A problem happened during the scan. Please try again. | OK |
| 208 | addedToGarden | {name} added to your garden | {name} ajoutée à votre jardin | {name} added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | Impossible d’enregistrer la plante. Veuillez réessayer. | Unable to save the plant. Please try again. | OK |
| 210 | lookingClosely | Looking closely… | Examen en cours… | Examining… | OK |
| 211 | scanDidNotFinish | The scan did not finish | Le scan ne s’est pas terminé | The scan did not finish | OK |
| 212 | tryAgain | Try again | Réessayer | Retry | OK |
| 213 | checkMyApiKey | Check my API key | Vérifier ma clé API | Check my API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | Cela ne ressemble pas à une plante | That does not look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | Réessayez avec une photo nette et rapprochée d’une feuille ou de toute la plante. | Try again with a clear, close photo of a leaf or the whole plant. | OK |
| 216 | confidenceHigh | High confidence | Confiance élevée | High confidence | OK |
| 217 | confidenceMedium | Medium confidence | Confiance moyenne | Medium confidence | OK |
| 218 | confidenceLow | Low confidence | Confiance faible | Low confidence | OK |
| 219 | whatToDo | What to do | Que faire | What to do | OK |
| 220 | keepHealthy | Keep it healthy | La garder en bonne santé | Keeping it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | Les conseils de l’IA peuvent être erronés. Pour un problème grave, consultez une pépinière locale. | The AI's advice may be wrong. For a serious problem, consult a local plant nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | Certains détails ne sont pas arrivés. | Some details did not arrive. | OK |
| 223 | getDetails | Get details | Obtenir les détails | Get the details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | Ce résultat ne contient aucun intervalle de soins. Après l’enregistrement, définissez un calendrier de soins sur la page de la plante. | This result contains no care interval. After saving, set a care calendar on the plant's page. | UNCLEAR. "intervalle de soins" is technical. Proposed: "aucune fréquence d’entretien". |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | Regardez 2 courtes vidéos et profitez d’une demi-heure sans pub | Watch 2 short videos and enjoy half an hour without ads | OK |
| 226 | rewardWatch | Watch | Regarder | Watch | OK |
| 227 | rewardWatchMore | Watch more | En regarder plus | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | {n} vidéo sur 2 regardée | {n} video of 2 watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | Sans pub jusqu’à {time} | Ad-free until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | Sans pub jusqu’à demain {time} | Ad-free until tomorrow {time} | MINOR. Proposed: "jusqu’à demain à {time}". |
| 231 | rewardExtend | Extend and stay ad-free longer | Prolongez et restez sans pub plus longtemps | Extend and stay ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | C’est tout pour cette heure. D’autres vidéos seront disponibles à {time} | That's all for this hour. More videos will be available at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | Aucune vidéo n’est prête. Réessayez dans un instant. | No video is ready. Try again in a moment. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | Regardez toute la vidéo pour obtenir la récompense. | Watch the whole video to get the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | Cette clé n’a pas été acceptée. Vérifiez-la et réessayez. | This key was not accepted. Check it and try again. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | Cette clé a atteint sa limite. Patientez un peu ou utilisez un autre fournisseur. | This key has reached its limit. Wait a little or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | Le service d’IA est occupé en ce moment. Réessayez dans un instant. | The AI service is busy right now. Try again in a moment. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | Impossible de joindre le service d’IA. Vérifiez votre connexion internet. | Unable to reach the AI service. Check your internet connection. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | Le service d’IA a mis trop de temps à répondre. Réessayez, ou utilisez un autre modèle ou fournisseur. | The AI service took too long to answer. Try again, or use another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | L’IA a renvoyé une réponse vide. Réessayez. | The AI sent back an empty answer. Try again. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | Le service d’IA a renvoyé une erreur ({code}). | The AI service sent back an error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | Le modèle d’IA connecté ne peut pas lire les photos. Connectez un autre fournisseur ou modèle. | The connected AI model cannot read photos. Connect another provider or model. | OK |
| 243 | aiErrPasteKey | Paste your key first. | Collez d’abord votre clé. | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | Cette clé n’a aucun modèle utilisable. | This key has no usable model. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | La réponse de l’IA s’est interrompue avant de nommer la plante et son état de santé. Réessayez. | The AI's answer stopped before naming the plant and its state of health. Try again. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | Je n’ai pas pu répondre : {reason} | I could not answer: {reason} | OK |
| 247 | aiActive | Active | Actif | Active | OK |
| 248 | aiSaved | Saved | Enregistré | Saved | OK |
| 249 | useThisProvider | Use this | Utiliser celui-ci | Use this one | OK |
| 250 | reminderTitleWater | Water {plant} | Arroser : {plant} | To water: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | Fertiliser : {plant} | To fertilize: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | Brumiser : {plant} | To mist: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | Rempoter : {plant} | To repot: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | Tailler : {plant} | To prune: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | Traiter : {plant} | To treat: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | C’est le moment d’arroser : {plant} | It's time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | C’est le moment de fertiliser : {plant} | It's time to fertilize: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | C’est le moment de brumiser : {plant} | It's time to mist: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | C’est le moment de rempoter : {plant} | It's time to repot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | C’est le moment de tailler : {plant} | It's time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | C’est le moment de traiter : {plant} | It's time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | Rappels d’entretien des plantes | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | Rappels pour arroser, fertiliser et les autres soins de vos plantes | Reminders to water, fertilize and other care of your plants | OK |
| 264 | unknownPlant | Unknown plant | Plante inconnue | Unknown plant | OK |
| 265 | careNounWater | Watering | Arrosage | Watering | OK |
| 266 | careNounFertilize | Fertilizing | Fertilisation | Fertilization | OK |
| 267 | careNounMist | Misting | Brumisation | Misting | OK |
| 268 | careNounRepot | Repotting | Rempotage | Repotting | OK |
| 269 | careNounPrune | Pruning | Taille | Pruning | OK |
| 270 | careNounTreat | Treatment | Traitement | Treatment | OK |
| 271 | severityLabel | Severity: {level} | Gravité : {level} | Severity: {level} | OK |
| 272 | severityNone | None | Aucune | None | OK |
| 273 | severityLow | Low | Faible | Low | OK |
| 274 | severityMedium | Medium | Moyenne | Medium | OK |
| 275 | severityHigh | High | Élevée | High | OK |
| 276 | severityCritical | Critical | Critique | Critical | OK |
| 277 | suggestedCare | Suggested care | Soins suggérés | Suggested care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | Points de départ proposés par l’IA. Ajustez-les quand vous connaîtrez votre plante. | Starting points offered by the AI. Adjust them once you know your plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{chaque jour} other{tous les {count} jours}} | every day / every {count} days | OK |
| 280 | lightLabel | Light | Lumière | Light | OK |
| 281 | lightLow | Low | Faible | Low | OK |
| 282 | lightMedium | Medium | Moyenne | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | Vive, indirecte | Bright, indirect | OK |
| 284 | lightDirect | Direct sun | Soleil direct | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | Enregistré dans {name} | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | Dans votre jardin · Ouvrir | In your garden · Open | OK |
| 287 | saving | Saving… | Enregistrement… | Saving… | OK |
| 288 | saveToGarden | Save to garden | Ajouter au jardin | Add to the garden | OK |
| 289 | moreOptions | More options | Plus d’options | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | Ajoutez votre clé API pour vérifier la santé de la plante. | Add your API key to check the plant's health. | OK |
| 291 | photoAddedTo | Photo added to {name} | Photo ajoutée à {name} | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | Impossible d’enregistrer cette photo. Veuillez réessayer. | Unable to save this photo. Please try again. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | Demander à Paul au sujet de cette plante | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | Modifier le calendrier d’entretien | Edit the care calendar | OK |
| 295 | doctorCheckHealth | Doctor: check health | Docteur : vérifier la santé | Doctor: check health | OK |
| 296 | addedOn | Added: {date} | Ajoutée : {date} | Added: {date} | OK |
| 297 | careTitle | Care | Soins | Care | OK |
| 298 | editScheduleAction | Edit schedule | Modifier le calendrier | Edit the calendar | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | Aucun calendrier d’entretien. Touchez Modifier le calendrier pour en ajouter un. | No care calendar. Tap Edit the calendar to add one. | OK |
| 300 | logCareNow | Log care now | Enregistrer un soin maintenant | Record a care now | OK |
| 301 | growthTitle | Growth | Croissance | Growth | OK |
| 302 | doctorTitle | Doctor | Docteur | Doctor | OK |
| 303 | notesTitle | Notes | Notes | Notes | OK |
| 304 | dueToday | Due today | À faire aujourd’hui | To do today | OK |
| 305 | dueTomorrow | Due tomorrow | À faire demain | To do tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | Marquer {careType} comme fait | Mark {careType} as done | GRAMMAR (code). The screen-reader label receives the verb: "Marquer Arroser comme fait". Needs the noun form. |
| 307 | logCareType | Log {careType} | Enregistrer {careType} | Record {careType} | GRAMMAR (code). Same: "Enregistrer Arroser". Needs the noun form. |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | Prenez une photo et vérifiez l’état de {name}. Chaque vérification est conservée ici. | Take a photo and check the state of {name}. Each check is kept here. | OK |
| 309 | checkHealth | Check health | Vérifier la santé | Check health | OK |
| 310 | historyTitle | History | Historique | History | OK |
| 311 | lookingHealthy | Looking healthy | Semble en bonne santé | Seems in good health | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | Nombre de jours entre chaque type de soin. Les rappels suivent ce rythme. | Number of days between each type of care. Reminders follow this rhythm. | OK |
| 313 | addShort | Add | Ajouter | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | Moins de jours pour {careType} | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | Plus de jours pour {careType} | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | Ajoutez une photo maintenant et une autre plus tard pour voir comment {name} pousse. Touchez Ajouter une photo. | Add a photo now and another later to see how {name} grows. Tap Add a photo. | OK |
| 317 | photoFirst | First | Première | First | OK |
| 318 | photoLatest | Latest | Dernière | Latest | OK |
| 319 | photosCount | {count} photos | {count} photos | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {count} photos sur {days} jours | {count} photos over {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | Ouvrez {url} dans votre navigateur. | Open {url} in your browser. | OK |
| 322 | aiStarting | Starting… | Démarrage… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | Un problème est survenu. Veuillez réessayer. | A problem happened. Please try again. | OK |
| 324 | connectAiTitle | Connect AI | Connecter l’IA | Connect the AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | Le scan et le chat utilisent un fournisseur d’IA de votre choix. Collez votre clé et touchez Connecter. | Scanning and chat use an AI provider of your choice. Paste your key and tap Connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | Votre clé est stockée chiffrée sur ce téléphone. Elle est envoyée uniquement au fournisseur choisi, jamais à nous. | Your key is stored encrypted on this phone. It is sent only to the chosen provider, never to us. | OK |
| 327 | switchProvider | Switch provider | Changer de fournisseur | Change provider | OK |
| 328 | chooseProvider | Choose a provider | Choisissez un fournisseur | Choose a provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | Collez votre clé {provider} | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | Masquer la clé | Hide the key | OK |
| 331 | showKey | Show key | Afficher la clé | Show the key | OK |
| 332 | pasteAction | Paste | Coller | Paste | OK |
| 333 | getAKey | Get a key | Obtenir une clé | Get a key | OK |
| 334 | connectAction | Connect | Connecter | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | Connecté à {provider} | Connected to {provider} | OK |
| 336 | modelLabel | Model | Modèle | Model | OK |
| 337 | modelNamed | Model: {model} | Modèle : {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | Ce modèle peut discuter mais n’a pas pu lire les photos, le scan est donc désactivé. Choisissez un autre modèle ci-dessus ou changez de fournisseur. | This model can chat but could not read photos, so scanning is off. Choose another model above or change provider. | OK |
| 339 | removeKey | Remove key | Supprimer la clé | Delete the key | OK |
| 340 | connectedLabel | Connected | Connecté | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | Paiement à l’usage | Pay per use | OK |
| 342 | hintFreeTier | Free tier available | Offre gratuite disponible | Free offer available | OK |
| 343 | hintCheckPricing | Check pricing | Voir les tarifs | See the prices | OK |
| 344 | hintSomeFree | Some free models | Quelques modèles gratuits | Some free models | OK |
| 345 | couldNotOpen | Could not open {url} | Impossible d’ouvrir {url} | Unable to open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | Fichier de sauvegarde non valide | Invalid backup file | OK |
| 347 | backupImported | Backup imported | Sauvegarde importée | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | Échec de l’achat. Veuillez réessayer. | The purchase failed. Please try again. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | Achats restaurés | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | Aucun achat précédent trouvé | No previous purchase found | OK |
| 351 | settingsAiConnected | AI connected: {provider} | IA connectée : {provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | Effacer toutes les données | Erase all data | OK |
| 353 | websiteLabel | Website | Site web | Website | OK |
| 354 | helpSupport | Help & Support | Aide et assistance | Help and support | OK |
| 355 | contactUs | Contact us | Nous contacter | Contact us | OK |
| 356 | paulStarter1 | How often should I water it? | À quelle fréquence dois-je l’arroser ? | How often should I water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | Pourquoi les feuilles jaunissent-elles ? | Why are the leaves turning yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | A-t-elle besoin de plus de lumière ? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | Quand dois-je la rempoter ? | When should I repot it? | OK |
| 360 | paulStarter5 | How often should I feed it? | À quelle fréquence dois-je la fertiliser ? | How often should I fertilize it? | OK |
| 361 | paulPickPlant | Choose a plant | Choisir une plante | Choose a plant | OK |
| 362 | paulPickPlantTitle | Which plant? | Quelle plante ? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | Votre jardin | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | Rechercher un nom de plante | Search a plant name | OK |
| 365 | paulWorksOffline | Works offline | Fonctionne hors ligne | Works offline | OK |
| 366 | paulCheckProblem | Check a plant problem | Vérifier un problème de plante | Check a plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name} : arrosez environ tous les {days} jours pour commencer. Ajustez selon la lumière, le pot, la saison et le climat. | {name}: water about every {days} days to start. Adjust for light, pot, season and climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name} : fertilisez environ tous les {days} jours pour commencer. | {name}: fertilize about every {days} days to start. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} n’a pas besoin d’engrais régulier. | {name} does not need regular fertilizer. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} se plaît dans une lumière faible. | {name} likes low light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} se plaît dans une lumière moyenne. | {name} likes medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} se plaît dans une lumière vive indirecte. | {name} likes bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} se plaît en plein soleil. | {name} likes full sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | Une croissance pâle ou étiolée peut indiquer trop peu de lumière. Des taches décolorées ou brûlées peuvent indiquer trop de lumière. | Pale or stretched growth may mean too little light. Faded or burnt patches may mean too much light. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | Les feuilles jaunes ont plusieurs causes possibles. Répondez à quelques questions et je restreindrai. | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | Une plante a généralement besoin d’un pot plus grand quand les racines tournent dans le pot ou sortent par les trous de drainage. | A plant generally needs a bigger pot when the roots circle in the pot or come out of the drainage holes. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | Je ne peux pas répondre à cela hors ligne. | I cannot answer that offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | Plusieurs causes sont possibles. Répondez à quelques questions et je les préciserai. | Several causes are possible. Answer a few questions and I will pin them down. | OK |
| 379 | paulTipTreat | How do I treat this? | Comment traiter cela ? | How to treat this? | OK |
| 380 | paulTipCause | What caused it? | Quelle en est la cause ? | What is the cause of it? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | Comment la garder en bonne santé ? | How to keep it in good health? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | Dites-moi le nom de la plante ou envoyez-moi une photo. | Tell me the plant's name or send me a photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | Je n’ai pas encore de fiche d’entretien pour {name}. | I do not yet have a care sheet for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | Ouvrir le vérificateur de symptômes | Open the symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | Les rappels sont désactivés. Activez les notifications de GrowLog dans les réglages du téléphone. | Reminders are turned off. Turn on GrowLog notifications in the phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | Ouvrir les réglages | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | Comment le télécharger ? | How to download it? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | Vous regardez **{name}**. Que souhaitez-vous savoir ? | You are looking at **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | Je suis Paul. Posez-moi vos questions sur l’arrosage, la lumière, les nuisibles ou tout ce qui semble anormal chez une plante. | I am Paul. Ask me your questions about watering, light, pests or anything that seems abnormal on a plant. | OK |
| 390 | notConnected | Not connected | Non connecté | Not connected | OK |
| 391 | clearChat | Clear chat | Effacer la discussion | Clear the conversation | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | Le chat nécessite une connexion IA. Ajoutez votre clé API pour parler à Paul. | Chat needs an AI connection. Add your API key to talk to Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | Connectez l’IA pour discuter | Connect the AI to chat | OK |
| 394 | sendLabel | Send | Envoyer | Send | OK |
| 395 | addToWishlist | Add to wishlist | Ajouter à la liste de souhaits | Add to the wish list | OK |
| 396 | addWish | Add wish | Ajouter un souhait | Add a wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | Gardez une liste des plantes que vous aimeriez cultiver. | Keep a list of plants you would like to grow. | OK |
| 398 | wishedOn | Wished: {date} | Souhaitée : {date} | Wished for: {date} | OK |
| 399 | removeNamed | Remove {name} | Retirer {name} | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name} retirée | {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | Par exemple : Monstera deliciosa | For example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | Activez les soins dont cette plante a besoin. Les rappels commencent aujourd’hui. | Turn on the care this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | Prenez une photo ou choisissez-en une dans votre galerie | Take a photo or choose one from your gallery | OK |
| 404 | addAPhoto | Add a photo | Ajouter une photo | Add a photo | OK |
| 405 | changePhoto | Change photo | Changer de photo | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | Aucune pièce pour l’instant | No room yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | Regroupez les plantes selon leur emplacement, comme Cuisine ou Balcon. | Group plants by where they are, such as Kitchen or Balcony. | OK |
| 408 | newRoom | New room | Nouvelle pièce | New room | OK |
| 409 | editRoom | Edit room | Modifier la pièce | Edit the room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{1 plante} other{{count} plantes}} | 1 plant / {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | Identifier les plantes | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | Choisissez comment GrowLog doit reconnaître vos plantes. | Choose how GrowLog should recognise your plants. | OK |
| 413 | offUseModel | Use the offline model | Utiliser le modèle hors ligne | Use the offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | Téléchargement unique. Fonctionne sans internet et garde vos photos sur ce téléphone. | One-time download. Works without internet and keeps your photos on this phone. | OK |
| 415 | offUseKey | Use my own AI key | Utiliser ma propre clé IA | Use my own AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Connectez Anthropic, OpenAI, Google Gemini et d’autres. Des offres gratuites existent aussi. | Connect Anthropic, OpenAI, Google Gemini and others. Free offers also exist. | OK |
| 417 | offDownloadTitle | Download the offline model | Télécharger le modèle hors ligne | Download the offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | Environ {size} Mo. Comment le télécharger ? | About {size} MB. How to download it? | OK |
| 419 | offWifiOnly | Wi-Fi only | Wi-Fi uniquement | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | Recommandé. Démarre dès que vous êtes en Wi-Fi. | Recommended. Starts as soon as you are on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | Utiliser les données mobiles | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | Démarre maintenant. Cela peut consommer une partie de votre forfait. | Starts now. This may use part of your data plan. | OK |
| 423 | offBack | Back | Retour | Back | OK |
| 424 | offStopped | Download stopped | Téléchargement arrêté | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | En attente du Wi-Fi | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | Il démarrera tout seul quand ce téléphone se connectera au Wi-Fi. | It will start by itself when this phone connects to Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | Téléchargement du modèle hors ligne | Downloading the offline model | OK |
| 428 | offStarting | Starting… | Démarrage… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done} Mo sur {total} Mo · {pct} % | {done} MB of {total} MB · {pct} % | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | Vous pouvez fermer cet écran et continuer à utiliser l’appli. Le téléchargement continue. | You can close this screen and keep using the app. The download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | Pas de connexion internet. Vérifiez-la et réessayez. | No internet connection. Check it and try again. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | La connexion a expiré. Réessayez. | The connection timed out. Try again. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | Le serveur n’a pas pu être joint correctement. Réessayez plus tard. | The server could not be reached properly. Try again later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | Le téléchargement a été interrompu. Réessayez. | The download was interrupted. Try again. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | Le fichier téléchargé était endommagé. Réessayez. | The downloaded file was damaged. Try again. | OK |
| 436 | offFailedGeneric | The download did not finish. | Le téléchargement ne s’est pas terminé. | The download did not finish. | OK |
| 437 | offIdentify | Identify | Identifier | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | Identification sur ce téléphone… | Identification on this phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | Aucune connexion internet nécessaire. Cela peut prendre quelques secondes. | No internet connection needed. This may take a few seconds. | OK |
| 440 | offWentWrong | Something went wrong | Un problème est survenu | A problem happened | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | Impossible d’identifier cette photo sur le téléphone. Réessayez avec une photo plus nette. | Unable to identify this photo on the phone. Try again with a clearer photo. | OK |
| 442 | offAskAiInstead | Ask the AI instead | Demander à l’IA | Ask the AI | OK |
| 443 | offNotSure | I'm not sure what this is | Je ne suis pas sûr de ce que c’est | I am not sure what it is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | Cela ne ressemble pas encore à une plante que je connais. Essayez une photo plus proche d’une feuille ou de toute la plante avec une bonne lumière. | It does not yet look like a plant I know. Try a closer photo of a leaf or the whole plant in good light. | MEANING SHIFT. "pas encore à une plante" reads as "not yet like a plant". Proposed: "Cela ne ressemble à aucune plante que je connaisse pour l’instant. …". |
| 445 | offTakeAnother | Take another photo | Prendre une autre photo | Take another photo | OK |
| 446 | offSecondOpinion | Second opinion with AI | Second avis de l’IA | Second opinion from the AI | OK |
| 447 | offLooksLikeThis | Looks like this | Cela ressemble à ceci | It looks like this | OK |
| 448 | offWhichOne | Which one is it? | Laquelle est-ce ? | Which one is it? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | Identifiée sur ce téléphone. Choisissez-en une autre si ce n’est pas la bonne. | Identified on this phone. Choose another if it is not the right one. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | Voici les correspondances les plus proches. Touchez la bonne. | Here are the closest matches. Tap the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | La santé n’est pas vérifiée hors ligne. Après l’enregistrement, utilisez Docteur sur la plante avec une clé IA pour un bilan de santé. | Health is not checked offline. After saving, use Doctor on the plant with an AI key for a health check. | OK |
| 452 | offLikely | Likely · {pct}% | Probable · {pct} % | Likely · {pct} % | OK |
| 453 | offSetupTitle | Set up plant identification | Configurer l’identification des plantes | Set up plant identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | Téléchargez le modèle hors ligne ou connectez votre propre clé IA | Download the offline model or connect your own AI key | OK |
| 455 | offDownloadingCard | Downloading offline model | Téléchargement du modèle hors ligne | Downloading the offline model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct} % · touchez pour voir la progression | {pct} % · tap to see progress | OK |
| 457 | offReady | Offline model ready | Modèle hors ligne prêt | Offline model ready | OK |
| 458 | offModelLabel | Offline model | Modèle hors ligne | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | Installé. Identifie les plantes sans internet. Touchez pour le supprimer. | Installed. Identifies plants without internet. Tap to delete it. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | Téléchargement… {pct} % | Downloading… {pct} % | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | Télécharger pour identifier les plantes sans internet | Download to identify plants without internet | OK |
| 462 | offRemoveTitle | Remove the offline model? | Supprimer le modèle hors ligne ? | Delete the offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | Vous pourrez le télécharger de nouveau plus tard. Vos plantes et photos ne sont pas affectées. | You can download it again later. Your plants and photos are not affected. | OK |
| 464 | offRemove | Remove | Supprimer | Delete | OK |
| 465 | offCareTitle | Care starting points | Points de départ pour l’entretien | Starting points for care | OK |
| 466 | offCareWater | Water about every {days} days | Arroser environ tous les {days} jours | Water about every {days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | Fertiliser environ tous les {days} jours | Fertilize about every {days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | Conseils généraux. Vous pouvez les modifier sur la page de la plante. | General advice. You can change it on the plant's page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | Lumière vive et indirecte | Bright, indirect light | OK |
| 470 | offLightMedium | Medium light | Lumière moyenne | Medium light | OK |
| 471 | offLightLow | Low light is fine | Tolère une faible lumière | Tolerates low light | OK |
| 472 | offLightDirect | Bright light with some direct sun | Lumière vive avec un peu de soleil direct | Bright light with a little direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | Vérificateur de symptômes | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | Répondez à quelques questions pour savoir ce qui ne va peut-être pas. Ni photo, ni clé, ni internet nécessaires. | Answer a few questions to learn what may be wrong. No photo, key or internet needed. | OK |
| 475 | symptomForPlant | Checking {name} | Vérification de {name} | Check of {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | Où est le problème ? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | Que voyez-vous ? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | À quoi ça ressemble ? | What does it look like? | OK |
| 479 | symptomStepContext | What is going on around the plant? | Que se passe-t-il autour de la plante ? | What is happening around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | Choisissez tout ce qui s’applique. | Choose all that apply. | OK |
| 481 | symptomNext | Next | Suivant | Next | OK |
| 482 | symptomSeeResults | See results | Voir les résultats | See the results | OK |
| 483 | symptomResultsTitle | Likely causes | Causes probables | Likely causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | Je n’ai pas pu préciser. Revenez en arrière et ajoutez des détails, ou scannez une photo avec une clé IA. | I could not narrow it down. Go back and add details, or scan a photo with an AI key. | OK |
| 485 | symptomMostLikely | Most likely | Le plus probable | Most likely | OK |
| 486 | symptomPossible | Possible | Possible | Possible | OK |
| 487 | symptomLessLikely | Less likely | Moins probable | Less likely | OK |
| 488 | symptomCheckFirst | Check first | À vérifier d’abord | To check first | OK |
| 489 | symptomWhatToDo | What to do | Que faire | What to do | OK |
| 490 | symptomPrevention | Prevention | Prévention | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | Quand s’inquiéter | When to worry | OK |
| 492 | symptomStartOver | Start over | Recommencer | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | Conseils généraux uniquement. Observez bien votre plante et demandez l’avis d’un expert si cela empire. | General advice only. Watch your plant closely and ask an expert's opinion if it gets worse. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | Aucune correspondance dans le guide d’entretien. Vous pouvez saisir le nom vous-même. | No match in the care guide. You can type the name yourself. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | Calendrier d’entretien rempli depuis le guide. | Care calendar filled from the guide. | OK |
| 496 | scanOnDevice | On this phone | Sur ce téléphone | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | Licences et crédits | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | Identification des plantes | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | L’identificateur hors ligne utilise BioCLIP 2, publié par l’Imageomics Institute sous licence MIT, et s’exécute avec ONNX Runtime (MIT). | The offline identifier uses BioCLIP 2, published by the Imageomics Institute under the MIT licence, and runs with ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | Polices et icônes | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | Polices Fraunces et Inter (SIL Open Font License). Icônes Phosphor (MIT). | Fraunces and Inter fonts (SIL Open Font License). Phosphor icons (MIT). | OK |
| 502 | creditsGuide | Care guide | Guide d’entretien | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | Le guide d’entretien et le vérificateur de symptômes sont des conseils généraux rédigés pour GrowLog. Ils ne remplacent pas l’avis d’un expert. | The care guide and symptom checker are general advice written for GrowLog. They do not replace an expert's opinion. | OK |
| 504 | openSourceLicences | Open-source licences | Licences open source | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | Espace libre insuffisant. Le modèle hors ligne a besoin d’environ {size} Mo libres. | Not enough free space. The offline model needs about {size} MB free. | OK |
| 506 | storageSection | Storage | Stockage | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | Fichiers temporaires et inutilisés | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | {size} peuvent être libérés | {size} can be freed | OK |
| 509 | storageNothing | Nothing to clear | Rien à effacer | Nothing to erase | OK |
| 510 | storageClear | Clear | Effacer | Erase | OK |
| 511 | storageCleared | Cleared {size} | {size} libérés | {size} freed | OK |
| 512 | privacyChoices | Privacy choices | Choix de confidentialité | Privacy choices | OK |
| 513 | rateGrowLog | Rate GrowLog | Noter GrowLog | Rate GrowLog | OK |

## Symptom Checker labels (59, all OK)

| English | French | Back-translation |
|---|---|---|
| Leaves | Feuilles | Leaves |
| Stems | Tiges | Stems |
| Roots or soil | Racines ou terreau | Roots or potting soil |
| Whole plant | Toute la plante | Whole plant |
| Flowers | Fleurs | Flowers |
| Yellowing leaves | Feuilles jaunissantes | Yellowing leaves |
| Brown tips or edges | Pointes ou bords bruns | Brown tips or edges |
| Brown spots | Taches brunes | Brown spots |
| Black spots | Taches noires | Black spots |
| Wilting or drooping | Flétrissement ou affaissement | Wilting or drooping |
| White powdery coating | Dépôt blanc poudreux | White powdery coating |
| White cotton-like fluff | Amas blancs cotonneux | White cottony clumps |
| Sticky residue | Résidu collant | Sticky residue |
| Black film that wipes off | Film noir qui s’essuie | Black film that wipes off |
| Fine webbing | Fines toiles | Fine webs |
| Visible insects | Insectes visibles | Visible insects |
| Tiny flies | Minuscules mouches | Tiny flies |
| Holes or chewed leaves | Trous ou feuilles rongées | Holes or eaten leaves |
| Long, stretched growth | Pousses longues et étirées | Long, stretched shoots |
| Curling or distorted leaves | Feuilles enroulées ou déformées | Curled or deformed leaves |
| Mushy or soft base | Base molle ou spongieuse | Soft or spongy base |
| No new growth | Aucune nouvelle pousse | No new growth |
| Pale or bleached patches | Zones pâles ou décolorées | Pale or faded areas |
| Small or pale new leaves | Jeunes feuilles petites ou pâles | Young leaves small or pale |
| Leaves dropping | Chute des feuilles | Leaf drop |
| Blister-like bumps under leaves | Boursouflures sous les feuilles | Blisters under the leaves |
| Hard brown bumps on stems or leaves | Excroissances brunes dures sur tiges ou feuilles | Hard brown growths on stems or leaves |
| Tiny pale dots on leaves | Minuscules points pâles sur les feuilles | Tiny pale dots on the leaves |
| White or grey crust on soil or pot | Croûte blanche ou grise sur le terreau ou le pot | White or grey crust on soil or pot |
| Grey fuzzy mould | Moisissure grise duveteuse | Fluffy grey mould |
| Orange or rusty powdery spots | Taches poudreuses orange ou rouille | Powdery orange or rust spots |
| Older leaves first | D’abord les vieilles feuilles | Old leaves first |
| New leaves first | D’abord les jeunes feuilles | Young leaves first |
| Along the edges | Sur les bords | On the edges |
| Between green veins | Entre les nervures vertes | Between the green veins |
| Patchy, in spots | Par plaques, en taches | In patches |
| Even across the plant | Uniformément sur la plante | Evenly across the plant |
| Soil stays wet for days | Le terreau reste humide plusieurs jours | Soil stays wet for several days |
| Soil is bone dry for long periods | Le terreau est complètement sec pendant longtemps | Soil is completely dry for a long time |
| Watering is irregular | Arrosage irrégulier | Irregular watering |
| Pot has no drainage hole | Le pot n’a pas de trou de drainage | Pot has no drainage hole |
| Soil is hard or water runs straight through | Terreau dur ou l’eau le traverse directement | Hard soil or water runs straight through |
| Roots circle the pot or poke out the holes | Les racines tournent dans le pot ou sortent par les trous | Roots circle in the pot or come out of the holes |
| Low light spot | Endroit peu lumineux | Dim spot |
| Strong direct sun | Plein soleil direct | Full direct sun |
| Near a heater or very hot spot | Près d’un radiateur ou endroit très chaud | Near a radiator or very hot place |
| Cold window or draft | Fenêtre froide ou courant d’air | Cold window or draught |
| Very dry air | Air très sec | Very dry air |
| Humid with little air movement | Humide avec peu d’air qui circule | Humid with little air movement |
| Hard or chlorinated tap water | Eau du robinet calcaire ou chlorée | Hard or chlorinated tap water |
| Not fed for six months or more | Pas d’engrais depuis six mois ou plus | No fertiliser for six months or more |
| Fed heavily or often | Engrais en grande quantité ou souvent | Fertiliser in large amounts or often |
| Moved to a new spot recently | Déplacée récemment | Moved recently |
| Repotted recently | Rempotée récemment | Repotted recently |
| Bought recently | Achetée récemment | Bought recently |
| Winter or cool season | Hiver ou saison fraîche | Winter or cool season |
| Plant just finished flowering | Vient de finir de fleurir | Has just finished flowering |
| A nearby plant has pests | Une plante voisine a des parasites | A nearby plant has pests |
| Otherwise growing well | Pousse bien par ailleurs | Otherwise growing well |

## Symptom Checker problems (41; 1 flagged, quantities match)

- powdery_mildew, step 4: UNCLEAR (missed on first reading). "Pulvérisez 1 cuillère à café de bicarbonate dans un litre d’eau (testez sur une feuille), ou utilisez un produit indiqué contre l’oïdium." reads as spraying the soda into water; it should say to mix or dissolve it first, then spray, as the English does.

| Problem | French (all fields) | Back-translation (condensed, every field) |
|---|---|---|
| overwatering | Excès d’arrosage / Le terreau reste humide et les racines manquent d’air. / Enfoncez un doigt de 3 à 5 cm dans le terreau. S’il est encore humide, attendez avant d’arroser. / Arrêtez d’arroser jusqu’à ce que les premiers centimètres soient secs. ; Vérifiez que l’eau s’écoule du pot et videz la soucoupe. ; Si le terreau est détrempé partout, placez la plante dans un endroit lumineux et aéré pour qu’il sèche plus vite. / Arrosez seulement quand le dessus du terreau est sec au toucher et utilisez un pot percé. / Si la base devient molle ou sent mauvais, traitez-le comme une pourriture des racines. | Overwatering. Soil stays wet and roots lack air. Check: finger 3–5 cm in; if still damp, wait. Steps: stop watering until top few cm dry; check water drains, empty saucer; if sodden throughout, move to bright airy spot to dry. Prevent: water only when top is dry, use a holed pot. Worry: base soft or smelly, treat it as root rot. |
| underwatering | Manque d’arrosage / La plante ne reçoit pas assez d’eau pour ses besoins. / Soulevez le pot : un pot léger et un terreau sec en profondeur signifient que la plante a soif. / Arrosez lentement jusqu’à ce que l’eau sorte par le bas, puis videz la soucoupe. ; Si le terreau s’est décollé du bord du pot, faites tremper le pot par le bas 20 à 30 minutes. ; Revérifiez dans quelques jours et adoptez un rythme régulier. / Contrôlez le terreau régulièrement et arrosez abondamment plutôt que par petites quantités. / Si les feuilles restent cassantes après quelques semaines d’arrosage régulier, les racines sont peut-être abîmées. | Underwatering. Not enough water for its needs. Check: light pot and dry deep soil. Steps: water slowly until it exits bottom, empty saucer; if soil pulled from rim, soak from below 20–30 min; recheck in days, keep a regular rhythm. Prevent: check soil regularly, water generously not in small amounts. Worry: leaves still crisp after weeks, roots may be damaged. |
| inconsistent_watering | Arrosage irrégulier / Les écarts entre trop humide et trop sec stressent les racines. / Réfléchissez : le terreau est-il passé de détrempé à complètement sec plus d’une fois ? / Choisissez une routine simple : vérifiez le terreau le même jour chaque semaine. ; Arrosez abondamment à chaque fois, puis laissez le dessus sécher avant le prochain arrosage. ; Coupez les feuilles très abîmées une fois la routine stable. / Utilisez le test du terreau, pas seulement le calendrier. / Si les nouvelles feuilles continuent à être abîmées malgré une routine stable, regardez la lumière et les racines. | Irregular watering. Swings wet/dry stress roots. Check: has soil gone sodden to bone dry more than once? Steps: check soil same day weekly; water well, let top dry; cut badly damaged leaves once stable. Prevent: soil test not just calendar. Worry: new leaves still damaged, look at light and roots. |
| root_rot | Pourriture des racines / Les racines restent mouillées, meurent et deviennent molles : la plante ne peut plus boire. / Sortez la plante du pot. Des racines saines sont fermes et pâles. Des racines pourries sont brunes ou noires, molles et sentent l’aigre. / Sortez la plante et coupez toutes les racines molles et sombres avec des ciseaux propres. ; Rempotez dans un terreau frais et drainant, dans un pot propre percé. ; Arrosez légèrement ensuite et gardez la plante dans une lumière vive et indirecte. / Utilisez un terreau drainant et ne laissez jamais le pot dans l’eau. / Si plus de la moitié des racines a disparu ou si la base de la tige est molle, la plante risque de ne pas survivre. Faites des boutures de tiges saines si possible. | Root rot. Roots stay wet, die, go soft; plant can't drink. Check: unpot; healthy firm pale, rotten brown/black soft sour. Steps: cut soft dark roots with clean scissors; repot in fresh draining mix, clean holed pot; water lightly, bright indirect light. Prevent: draining mix, never leave pot in water. Worry: over half roots gone or stem base soft, may not survive; take cuttings. |
| edema | Œdème (cloques d’eau) / Les racines absorbent plus d’eau que les feuilles n’en évacuent : les cellules gonflent en petites bosses. / Regardez sous les feuilles : de petites bosses en forme de cloques, parfois brunes et liégeuses. / Arrosez moins souvent et laissez le terreau sécher un peu plus entre deux arrosages. ; Donnez plus de lumière et d’air à la plante. ; Ne retirez pas les feuilles sauf si elles sont très abîmées. Les bosses existantes ne disparaîtront pas. / Évitez d’arroser quand l’air est frais et humide, et gardez la plante bien éclairée. / Si vous voyez des bosses et aussi des tiges ou feuilles molles, vérifiez la pourriture des racines. | Edema (water blisters). Roots take up more than leaves release; cells swell into bumps. Check: under leaves, blister bumps, sometimes brown corky. Steps: water less, let soil dry more; more light and air; don't remove leaves unless badly damaged, existing bumps stay. Prevent: avoid watering in cool damp air, keep well lit. Worry: bumps plus soft stems/leaves, check root rot. |
| tap_water_burn | Brûlure par l’eau du robinet (minéraux ou chlore) / Les sels ou le chlore de l’eau du robinet s’accumulent et brûlent la pointe des feuilles. / Cherchez une croûte blanche sur le terreau ou le bord du pot, et des pointes brunes et sèches. / Laissez reposer l’eau du robinet une nuit avant de l’utiliser, ou utilisez de l’eau de pluie ou filtrée. ; Rincez le terreau avec beaucoup d’eau tous les quelques mois pour évacuer les sels. ; Coupez les pointes brunes avec des ciseaux propres si vous le souhaitez. Elles ne reverdiront pas. / Utilisez une eau douce si possible et rincez le pot de temps en temps. / Si les dégâts continuent de s’étendre, vérifiez aussi l’humidité et l’engrais. | Tap water burn (minerals or chlorine). Salts/chlorine build and burn tips. Check: white crust, brown dry tips. Steps: let water stand overnight or use rain/filtered; flush soil every few months; trim tips if wished, they won't green. Prevent: soft water, rinse pot. Worry: damage spreading, check humidity and fertiliser. |
| low_humidity | Air trop sec / L’air sec retire l’humidité des bords des feuilles plus vite que la plante ne peut la remplacer. / Des pointes brunes et cassantes sur plusieurs feuilles, surtout l’hiver avec le chauffage, indiquent un air sec. / Éloignez la plante des radiateurs, bouches d’aération et courants d’air. ; Regroupez les plantes ou utilisez un humidificateur. ; Gardez un arrosage régulier. Vaporiser aide très peu et peut causer des taches. / Éloignez les plantes qui aiment l’humidité des radiateurs et des climatiseurs. / Si toute la plante se dessèche malgré des soins réguliers, cherchez des parasites comme les acariens. | Air too dry. Dry air pulls moisture from edges faster than replaced. Check: brown crisp tips on several leaves, esp. winter heating. Steps: away from radiators, vents, draughts; group or humidifier; keep watering regular, misting helps very little and may spot. Prevent: humidity lovers away from radiators and AC. Worry: whole plant drying despite care, look for mites. |
| too_little_light | Manque de lumière / La plante s’étire et ralentit parce qu’elle manque de lumière. / Comparez les jeunes pousses aux anciennes. De longs espaces entre les feuilles et de petites feuilles pâles indiquent un manque de lumière. / Placez la plante dans un endroit plus lumineux, idéalement près d’une fenêtre en lumière indirecte. ; Tournez le pot chaque semaine ou toutes les deux semaines pour une croissance régulière. ; Taillez les longues tiges dégarnies au printemps pour favoriser une plante plus fournie. / Adaptez la plante à la lumière de votre pièce, ou ajoutez une lampe de culture. / Si la plante continue de dépérir dans un endroit lumineux, regardez l’arrosage et les racines. | Lack of light. Plant stretches and slows. Check: long gaps and small pale leaves. Steps: brighter place near window, indirect; turn pot every week or two; prune bare long stems in spring. Prevent: match plant to room light or grow lamp. Worry: still declines in bright place, check water and roots. |
| too_much_light | Trop de lumière directe (coup de soleil) / Un soleil fort brûle les tissus des feuilles et laisse des zones pâles ou brunes. / Les dégâts se trouvent du côté de la fenêtre et sont secs ou décolorés. / Éloignez la plante de la fenêtre ou filtrez la lumière avec un voilage. ; Ne coupez pas les feuilles saines. Retirez seulement celles très brûlées. ; Augmentez la lumière progressivement si vous voulez la placer au soleil. / Introduisez plus de lumière peu à peu, sur une à deux semaines. / Si les nouvelles feuilles brûlent aussi, l’endroit est trop intense et la plante doit être déplacée. | Too much direct light (sunburn). Strong sun burns tissue, pale or brown areas. Check: damage on window side, dry or faded. Steps: move from window or filter with sheer; keep healthy leaves, remove very burnt; raise light gradually. Prevent: introduce over 1–2 weeks. Worry: new leaves burn too, move. |
| light_change | Changement brusque de lumière / Un déplacement vers un endroit très différent fait perdre ou jaunir des feuilles le temps de l’adaptation. / La plante a-t-elle récemment changé de pièce, de fenêtre ou de saison de lumière ? / Laissez-la à son nouvel emplacement et évitez de la déplacer pendant quelques semaines. ; Gardez un arrosage régulier. ; Attendez-vous à perdre quelques feuilles pendant l’adaptation. / Déplacez les plantes progressivement quand c’est possible. / Si le déclin continue après quatre à six semaines, vérifiez les autres causes. | Sudden light change. Moving causes leaf drop/yellowing while adapting. Check: recently changed room, window or light season? Steps: leave it, don't move for weeks; regular water; expect some loss. Prevent: move gradually. Worry: decline after 4–6 weeks, check other causes. |
| cold_draft | Dégâts du froid ou des courants d’air / L’air froid fait s’effondrer les cellules des feuilles, laissant des zones sombres d’aspect mouillé. / Vérifiez si la plante est contre une vitre froide, près d’une porte ou dans un courant d’air. / Éloignez-la des vitres froides et des courants d’air. ; Gardez-la au-dessus d’environ 12 à 15 °C, sauf si elle aime la fraîcheur. ; Coupez les feuilles très abîmées. / Gardez les plantes tropicales au chaud, loin des fenêtres ouvertes par temps froid. / Si la tige devient molle ou noire, traitez-le comme une pourriture de la tige. | Cold or draught damage. Cold collapses cells, dark water-soaked areas. Check: against cold pane, door, draught. Steps: move away; keep above about 12–15 °C unless it likes cool; cut badly damaged leaves. Prevent: tropicals warm, away from open windows. Worry: stem soft or black, treat it as stem rot. |
| heat_stress | Stress dû à la chaleur / Les fortes températures dessèchent la plante et causent affaissement et brûlures. / Vérifiez si la plante est près d’un chauffage, d’un radiateur ou sur un rebord de fenêtre brûlant. / Déplacez-la dans un endroit plus frais et ombragé. ; Vérifiez le terreau et arrosez s’il est sec. ; Éloignez-la des bouches de chaleur. / Évitez les endroits très chauds et laissez de l’espace entre les plantes et les fenêtres en été. / Si les feuilles restent cassantes après le déplacement, cherchez des parasites et vérifiez les racines. | Heat stress. High heat dries plant, drooping and burns. Check: near heater, radiator, hot sill. Steps: cooler shaded place; water if dry; away from heat vents. Prevent: avoid very hot spots, space from windows in summer. Worry: still crisp after moving, pests and roots. |
| nitrogen_deficiency | Manque d’azote / La plante manque d’azote : les vieilles feuilles pâlissent car elle déplace les nutriments vers les jeunes pousses. / Cherchez des vieilles feuilles qui jaunissent uniformément, une croissance lente et un long délai depuis le dernier engrais. / Donnez un engrais équilibré pour plantes d’intérieur à la moitié de la dose indiquée. ; Fertilisez seulement pendant la période de croissance, généralement au printemps et en été. ; Ne fertilisez pas une plante sèche ou stressée. Arrosez d’abord. / Fertilisez régulièrement pendant la croissance, à faible dose. / Si le jaunissement continue après deux apports, vérifiez les racines, la lumière et l’arrosage. | Nitrogen lack. Old leaves pale as nutrients go to new growth. Check: old leaves evenly yellow, slow growth, long since feeding. Steps: balanced houseplant fertiliser at half dose; only in growing season; not on dry or stressed plant, water first. Prevent: feed regularly at low dose. Worry: yellowing after two feeds, roots, light, water. |
| magnesium_deficiency | Manque de magnésium / Les vieilles feuilles jaunissent entre les nervures alors que celles-ci restent vertes. / Cherchez des vieilles feuilles avec des nervures vertes et du jaune entre elles. / Donnez un engrais équilibré contenant des oligo-éléments, à demi-dose. ; Vérifiez que l’arrosage et le drainage sont normaux. Des racines en mauvais état n’absorbent pas les nutriments. ; N’ajoutez pas de sel d’Epsom sauf si vous savez que le magnésium est en cause. / Utilisez un engrais complet pendant la période de croissance. / Si cela gagne rapidement beaucoup de feuilles, vérifiez les racines et l’arrosage. | Magnesium lack. Old leaves yellow between green veins. Check: same. Steps: balanced fertiliser with trace elements, half dose; check watering and drainage; no Epsom salt unless magnesium is the cause. Prevent: complete fertiliser in growth. Worry: spreads quickly, roots and watering. |
| iron_deficiency | Manque de fer / Les jeunes feuilles jaunissent entre les nervures vertes car le fer n’est pas disponible pour la plante. / Cherchez des jeunes feuilles jaunes avec des nervures vertes. / Utilisez un engrais contenant du fer chélaté à la dose indiquée. ; Vérifiez que le terreau n’est pas détrempé : des racines mouillées bloquent l’absorption du fer. ; Utilisez une eau plus douce si votre eau du robinet est très calcaire. / Évitez l’excès d’arrosage et l’eau très calcaire. / Si les jeunes feuilles restent jaunes après correction de l’arrosage et de l’engrais, vérifiez les racines. | Iron lack. Young leaves yellow between green veins, iron unavailable. Check: same. Steps: chelated iron feed at label dose; check not waterlogged; softer water if hard. Prevent: avoid overwatering and hard water. Worry: still yellow after correction, roots. |
| fertiliser_burn | Brûlure par l’engrais / Trop d’engrais laisse des sels qui brûlent les racines et le bord des feuilles. / Cherchez une croûte blanche sur le terreau et des bords bruns et secs peu après la fertilisation. / Rincez le pot avec beaucoup d’eau, en laissant bien s’écouler, trois ou quatre fois. ; Arrêtez la fertilisation pendant au moins deux mois. ; Retirez la croûte en surface et remplacez-la par du terreau frais si elle est épaisse. / Fertilisez à demi-dose, seulement pendant la croissance et dans un terreau humide. / Si les racines paraissent sombres et molles après le rinçage, vérifiez les dégâts aux racines. | Fertiliser burn. Salts burn roots and edges. Check: white crust, brown dry edges after feeding. Steps: flush 3–4 times draining well; stop feeding 2 months; replace thick crust. Prevent: half dose, growth season, moist soil. Worry: dark soft roots after flush. |
| rootbound | Plante à l’étroit (racines saturées) / Les racines remplissent le pot et ne peuvent plus absorber assez d’eau ni de nutriments. / Sortez la plante du pot. Un tapis dense de racines enroulées sur le pourtour indique qu’elle est à l’étroit. / Rempotez dans un pot un peu plus grand (2 à 5 cm de plus) avec du terreau frais. ; Démêlez délicatement les racines extérieures avant de rempoter. ; Arrosez bien ensuite et gardez la plante à l’abri du soleil fort pendant une semaine. / Rempotez tous les un ou deux ans au printemps, selon la croissance. / Si la plante va mal après le rempotage, vérifiez la pourriture des racines. | Root-bound. Roots fill pot, can't take enough. Check: dense circling mat. Steps: repot 2–5 cm bigger; tease outer roots; water well, out of strong sun a week. Prevent: repot every 1–2 years in spring. Worry: poorly after, root rot. |
| compacted_soil | Terreau tassé / Un terreau vieux ou lourd se tasse : l’eau stagne ou passe sans atteindre les racines. / Arrosez et observez. Si l’eau stagne en surface ou sort d’un coup par le bas, le terreau est tassé. / Ameublissez délicatement le dessus du terreau avec une baguette chinoise. ; Rempotez dans un terreau frais et aéré avec de la perlite ou de l’écorce. ; Arrosez lentement, en plusieurs fois, pour que l’eau pénètre. / Renouvelez le terreau tous les un ou deux ans. / Si la plante continue de flétrir après le rempotage, vérifiez les racines. | Compacted soil. Water sits or passes. Check: water and watch. Steps: loosen top gently with a chopstick; repot airy mix with perlite or bark; water slowly in stages. Prevent: renew every 1–2 years. Worry: still wilting after, roots. |
| poor_drainage | Mauvais drainage / L’eau ne peut pas sortir du pot : les racines baignent dans l’eau. / Vérifiez que le pot a des trous de drainage et que la soucoupe est vide. / Mettez la plante dans un pot percé, ou gardez-la dans son pot de culture à l’intérieur d’un cache-pot. ; Utilisez un terreau drainant. ; Videz l’eau de la soucoupe après l’arrosage. / Utilisez toujours un pot avec des trous de drainage. / Si le terreau sent mauvais ou si la base est molle, vérifiez la pourriture des racines. | Poor drainage. Water can't leave, roots sit in water. Check: holes, empty saucer. Steps: holed pot or nursery pot inside cover pot; draining mix; empty saucer. Prevent: holed pot. Worry: smell or soft base, root rot. |
| mineral_crust | Croûte minérale sur le terreau / Les sels de l’eau et de l’engrais s’accumulent en croûte blanche ou grise. / Cherchez une croûte dure blanche ou grise sur le terreau ou autour du bord du pot. / Grattez la croûte et remplacez les 2 premiers cm de terreau. ; Rincez le pot avec de l’eau jusqu’à ce qu’elle sorte claire. ; Utilisez une eau plus douce si possible. / Rincez de temps en temps et évitez l’excès d’engrais. / Si les pointes des feuilles continuent à brunir, rempotez dans un terreau frais. | Mineral crust. Salts from water and feed. Check: hard crust. Steps: scrape, replace top 2 cm; flush until clear; softer water. Prevent: flush now and then, avoid over-feeding. Worry: tips keep browning, repot. |
| spider_mites | Acariens (araignées rouges) / De minuscules acariens sucent la sève, laissant des points pâles et de fines toiles. / Tenez une feuille de papier blanc sous une feuille et tapotez. De minuscules points qui bougent ou des toiles indiquent des acariens. / Isolez la plante des autres. ; Essuyez les feuilles, dessus et dessous, avec un chiffon humide, ou rincez la plante sous la douche. ; Pulvérisez une solution de savon doux (quelques gouttes de savon liquide doux dans un litre d’eau), testez d’abord sur une feuille, et répétez tous les 5 à 7 jours pendant quelques semaines. ; Augmentez l’humidité, car les acariens aiment l’air sec. / Vérifiez régulièrement le dessous des feuilles et évitez l’air très sec. / Si les toiles s’étendent ou si les feuilles jaunissent et tombent vite, continuez le traitement et gardez la plante isolée. | Spider mites. Suck sap, pale dots and webs. Check: white paper, tap; moving dots. Steps: isolate; wipe both sides or shower; mild soap spray (few drops in 1 L), test leaf, every 5–7 days for weeks; raise humidity. Prevent: check undersides, avoid very dry air. Worry: webs spread or leaves drop fast, keep treating, isolated. |
| mealybugs | Cochenilles farineuses / De petits insectes mous couverts de duvet blanc se nourrissent de sève, souvent à l’aisselle des feuilles. / Cherchez des amas blancs cotonneux à l’aisselle des feuilles et sur les tiges. / Isolez la plante. ; Touchez chaque insecte avec un coton-tige imbibé d’alcool à 70° (testez d’abord sur une feuille). ; Essuyez la plante avec une solution de savon doux et répétez chaque semaine pendant plusieurs semaines. / Inspectez les nouvelles plantes avant de les approcher des autres. / S’ils gagnent les racines (duvet blanc dans le terreau), rempotez et traitez le terreau. | Mealybugs. White fluffy sap feeders in axils. Check: cottony clumps. Steps: isolate; dab each with swab of 70° alcohol (test first); soapy wipe weekly. Prevent: inspect new plants. Worry: in roots, repot and treat soil. |
| scale | Cochenilles à bouclier / De petites bosses dures sur les tiges et les feuilles se nourrissent de sève et laissent un résidu collant. / Cherchez des bosses brunes ou beiges le long des tiges ou des nervures que vous pouvez gratter avec l’ongle. / Isolez la plante. ; Grattez ou essuyez les cochenilles avec un coton-tige imbibé d’alcool à 70°. ; Essuyez la plante avec une solution de savon doux et répétez chaque semaine pendant quelques semaines. / Vérifiez les tiges et le dessous des feuilles à l’achat et au rempotage. / Si la plante continue de dépérir, répétez le traitement plus longtemps et gardez-la isolée. | Scale. Hard bumps, sticky. Check: brown/beige bumps scrape with nail. Steps: isolate; scrape or wipe with 70° alcohol swab; soapy wipe weekly. Prevent: check at purchase and repot. Worry: declines, treat longer. |
| fungus_gnats | Moucherons du terreau / De minuscules mouches sombres pondent dans un terreau constamment humide. / Repérez de petites mouches sombres autour du terreau, surtout après l’arrosage. / Laissez sécher les 3 à 5 premiers cm de terreau entre les arrosages. ; Utilisez des pièges collants jaunes pour attraper les adultes. ; Couvrez le terreau d’une fine couche de sable ou de gravier. / Évitez de garder le terreau constamment humide. / Si les plantes flétrissent aussi, vérifiez la pourriture des racines. | Fungus gnats. Lay in constantly wet soil. Check: small dark flies. Steps: let top 3–5 cm dry; yellow sticky traps; thin sand or gravel. Prevent: not constantly wet. Worry: wilting too, root rot. |
| thrips | Thrips / De fins et minuscules insectes râpent les feuilles et laissent des traînées argentées et des pousses déformées. / Tapotez une feuille au-dessus d’un papier blanc. Les thrips ressemblent à de minuscules filaments sombres qui bougent. / Isolez la plante. ; Essuyez les feuilles et pulvérisez une solution de savon doux. ; Répétez tous les 5 à 7 jours pendant plusieurs semaines. / Inspectez les nouvelles plantes et les fleurs avant de les rentrer. / Si les nouvelles pousses restent déformées après plusieurs semaines, continuez le traitement. | Thrips. Rasp leaves, silver trails, distorted growth. Check: tap over white paper; tiny dark threads. Steps: isolate; wipe, soap spray; repeat 5–7 days for weeks. Prevent: inspect new plants and flowers before bringing in. Worry: new growth still deformed, continue. |
| aphids | Pucerons / De petits insectes mous s’agglutinent sur les jeunes pousses et sucent la sève. / Regardez les pousses tendres et les boutons : de petits amas verts, noirs ou bruns. / Rincez la plante ou essuyez les pucerons. ; Pulvérisez une solution de savon doux. ; Répétez tous les quelques jours jusqu’à leur disparition. / Vérifiez régulièrement les jeunes pousses tendres. / S’ils reviennent vite, isolez la plante et continuez à la traiter. | Aphids. Cluster on young shoots. Check: clumps on tender shoots and buds. Steps: rinse or wipe; soap spray; repeat every few days till gone. Prevent: check shoots. Worry: return fast, isolate. |
| whiteflies | Aleurodes (mouches blanches) / De minuscules insectes blancs s’envolent quand on dérange la plante. / Secouez doucement la plante. Un nuage de minuscules mouches blanches indique des aleurodes. / Isolez la plante. ; Utilisez des pièges collants jaunes pour les adultes. ; Essuyez le dessous des feuilles et pulvérisez une solution de savon doux tous les 5 à 7 jours. / Vérifiez régulièrement le dessous des feuilles. / Si l’infestation persiste, répétez les traitements pendant plusieurs semaines. | Whiteflies. Fly up when disturbed. Check: shake gently. Steps: isolate; yellow traps; wipe undersides, soap spray 5–7 days. Prevent: check undersides. Worry: persists, repeat for weeks. |
| chewing_pests | Parasites qui rongent (chenilles, limaces, coléoptères) / De plus gros parasites rongent des trous ou des bords déchiquetés dans les feuilles. / Cherchez sous les feuilles et dans le terreau, de préférence le soir, des chenilles, limaces, escargots ou coléoptères. Une traînée de bave est un indice. / Ramassez les parasites à la main et éloignez-les de la plante. ; Vérifiez les plantes voisines, surtout celles de l’extérieur ou rentrées récemment. ; Retirez les feuilles très abîmées. / Vérifiez les plantes sorties dehors et inspectez-les avant de les rentrer. / Si les dégâts continuent après avoir retiré les parasites visibles, regardez à nouveau après la tombée de la nuit. | Chewing pests (caterpillars, slugs, beetles). Holes, ragged edges. Check: under leaves and soil at evening; slime trail. Steps: hand pick; check neighbours; remove badly damaged leaves. Prevent: check plants that were outside before bringing in. Worry: damage continues, look after dark. |
| powdery_mildew | Oïdium / Un champignon forme un dépôt blanc poudreux sur les feuilles. / La poudre s’essuie et apparaît sur la face supérieure des feuilles. / Isolez la plante. ; Retirez les feuilles très atteintes. ; Améliorez la circulation d’air et gardez les feuilles sèches. ; Pulvérisez 1 cuillère à café de bicarbonate dans un litre d’eau (testez sur une feuille), ou utilisez un produit indiqué contre l’oïdium. / Laissez de l’espace entre les plantes et évitez de mouiller les feuilles. / S’il revient sans cesse, traitez plus longtemps et réduisez l’humidité. | Powdery mildew. White powder. Check: wipes off, upper side. Steps: isolate; remove badly hit leaves; air, dry leaves; spray 1 tsp bicarbonate per litre (test) or labelled product. Prevent: space, don't wet leaves. Worry: keeps returning, treat longer, lower humidity. |
| fungal_leaf_spot | Taches foliaires fongiques / Des champignons causent des taches brunes ou noires, souvent avec un anneau plus foncé ou un halo jaune. / Regardez si les taches ont des bords nets ou un halo jaune et apparaissent après un feuillage mouillé. / Retirez les feuilles très tachées. ; Évitez de mouiller les feuilles et améliorez la circulation d’air. ; N’arrosez pas le soir. / Arrosez au pied, pas sur les feuilles. / Si les taches gagnent vite les nouvelles feuilles, continuez le traitement et isolez la plante. | Fungal leaf spot. Brown/black spots, ring or yellow halo. Check: sharp edges, halo, after wet foliage. Steps: remove spotted leaves; keep leaves dry, air; no evening watering. Prevent: water at base. Worry: spreads to new leaves fast, continue, isolate. |
| bacterial_leaf_spot | Taches foliaires bactériennes / Des taches anguleuses d’aspect gorgé d’eau avec un halo jaune indiquent une infection bactérienne. / Cherchez des taches d’aspect mouillé ou gras, limitées par les nervures. / Retirez les feuilles atteintes et jetez-les, pas au compost. ; Gardez les feuilles sèches et lavez-vous les mains et les outils ensuite. ; Isolez la plante. / Arrosez au pied et évitez les éclaboussures. / Si cela se propage vite, envisagez de jeter la plante pour protéger les autres. | Bacterial leaf spot. Angular water-soaked spots with halo. Check: wet/greasy, bounded by veins. Steps: remove, bin not compost; dry leaves, wash hands and tools; isolate. Prevent: water at base, avoid splashes. Worry: fast spread, consider discarding plant. |
| grey_mould | Pourriture grise (botrytis) / Une moisissure grise et duveteuse se développe sur les tissus morts ou abîmés dans un air humide et immobile. / Cherchez un duvet gris sur les fleurs, les feuilles mortes ou les tiges. / Retirez les parties atteintes et jetez-les. ; Augmentez la circulation d’air et réduisez l’humidité. ; Retirez régulièrement les feuilles et fleurs mortes. / Éliminez les matières mortes et donnez de l’air à la plante. / Si elle gagne les tiges saines, isolez la plante. | Grey mould (botrytis). Fluffy grey on dead/damaged tissue in still damp air. Check: grey fuzz. Steps: remove and discard; air, less humidity; remove dead leaves and flowers. Prevent: clear dead matter, air. Worry: reaches healthy stems, isolate. |
| rust | Rouille / Un champignon cause des taches poudreuses orange ou rouille, souvent sous les feuilles. / Frottez légèrement une tache. Une poudre orange sur le doigt suggère de la rouille. / Retirez les feuilles atteintes. ; Gardez les feuilles sèches et améliorez la circulation d’air. ; Isolez la plante. / Arrosez au pied et gardez les feuilles sèches. / Si elle continue de se propager, poursuivez le traitement et isolez la plante. | Rust. Orange powdery spots under leaves. Check: rub, orange powder. Steps: remove leaves; dry, air; isolate. Prevent: water at base. Worry: continues, keep treating. |
| anthracnose | Anthracnose / Une maladie fongique qui cause des taches sombres et creusées et un brunissement sec depuis les pointes et les bords. / Cherchez des taches sombres légèrement creusées avec une bordure, et un brunissement qui part des bords. / Retirez les feuilles atteintes. ; Gardez les feuilles sèches et améliorez la circulation d’air. ; N’entassez pas les plantes. / Évitez de mouiller les feuilles et laissez de l’espace entre les plantes. / Si elle se propage, isolez la plante. | Anthracnose. Dark sunken spots, dry browning from tips/edges. Check: same with border. Steps: remove; dry leaves, air; don't crowd plants. Prevent: don't wet leaves, space. Worry: spreads, isolate. |
| stem_rot | Pourriture de la tige / La base ou la tige devient molle et sombre, souvent à cause de conditions humides et froides. / Pressez doucement la base de la tige. Si elle est molle, spongieuse ou noire, elle pourrit. / Coupez au-dessus de la pourriture dans un tissu vert sain avec des ciseaux propres. ; Faites raciner des boutures saines dans l’eau ou un terreau frais si possible. ; Jetez les parties pourries et nettoyez le pot avant de le réutiliser. / N’arrosez pas trop et évitez le froid humide. / Si la pourriture atteint la tige principale, la plante risque de ne pas survivre. Sauvez des boutures. | Stem rot. Base or stem soft dark, cold wet. Check: squeeze base. Steps: cut above rot into healthy green with clean scissors; root cuttings in water or fresh soil; discard rot, clean pot. Prevent: don't overwater, avoid cold wet. Worry: reaches main stem, may die; save cuttings. |
| sooty_mould | Fumagine / Un film noir se développe sur le miellat collant laissé par des insectes suceurs de sève. / Essuyez une feuille avec un chiffon humide. Si le film noir s’enlève et que la feuille est collante, c’est de la fumagine. / Essuyez le film avec un chiffon humide. ; Cherchez les parasites qui ont produit le miellat, comme les pucerons, les cochenilles ou les cochenilles farineuses, et traitez-les. ; Gardez les feuilles propres. / Traitez d’abord les parasites. La moisissure les suit. / Si le film revient, il y a encore des parasites. | Sooty mould. Black film on honeydew of sap suckers. Check: wipes off, sticky. Steps: wipe; find pests (aphids, scale, mealybugs) and treat; keep clean. Prevent: treat pests first. Worry: returns, pests remain. |
| old_leaf_drop | Chute normale des vieilles feuilles / Les plantes perdent leurs plus vieilles feuilles avec le temps. / S’agit-il d’une feuille ou deux en bas, alors que le reste de la plante a l’air en bonne santé ? / Aucune action nécessaire. Retirez les feuilles tombées pour garder la plante nette. ; Gardez votre routine d’entretien habituelle. / Rien à prévenir. Cela fait partie de la croissance. / Si beaucoup de feuilles tombent d’un coup, vérifiez l’arrosage et la lumière. | Normal old leaf drop. Check: one or two low leaves, rest healthy. Steps: nothing; tidy; usual care. Prevent: nothing, part of growth. Worry: many at once, water and light. |
| dormancy | Dormance hivernale / Beaucoup de plantes ralentissent ou arrêtent leur croissance quand les jours sont courts et frais. / Est-ce l’hiver, et la plante est-elle par ailleurs en bonne santé ? / Arrosez moins souvent et suspendez l’engrais. ; Gardez la plante à son endroit le plus lumineux. ; Reprenez les soins habituels au printemps. / Réduisez l’arrosage et l’engrais pendant la saison fraîche. / Si les feuilles jaunissent ou ramollissent, vérifiez un excès d’arrosage. | Winter dormancy. Slow or stop on short cool days. Check: winter and otherwise healthy. Steps: water less, pause feed; brightest spot; resume in spring. Prevent: reduce water and feed. Worry: yellow or soft, overwatering. |
| repot_shock | Choc du rempotage / Des racines dérangées mettent quelques semaines à se rétablir : les feuilles peuvent s’affaisser ou tomber. / La plante a-t-elle été rempotée le mois dernier ? / Gardez le terreau légèrement humide, pas détrempé. ; Gardez la plante à l’abri du soleil direct pendant deux semaines. ; Ne fertilisez pas pendant environ un mois. / Manipulez les racines avec précaution et rempotez en période de croissance. / Si elle continue de dépérir après six semaines, vérifiez la pourriture des racines. | Repot shock. Disturbed roots take weeks; droop or drop. Check: repotted in last month. Steps: lightly moist; no direct sun 2 weeks; no feed about a month. Prevent: handle gently, repot in growth. Worry: decline after 6 weeks, root rot. |
| settling_in | Adaptation après l’achat / Un nouvel environnement signifie une lumière, une humidité et une température différentes : les plantes perdent ou jaunissent souvent quelques feuilles. / La plante a-t-elle été achetée ou déplacée ces dernières semaines ? / Placez-la dans un endroit stable avec la lumière adaptée et laissez-la tranquille. ; Arrosez seulement quand le terreau est sec. ; Évitez de rempoter ou de fertiliser pendant quelques semaines. / Donnez aux nouvelles plantes un endroit stable et quelques semaines pour s’adapter. / Si le déclin continue au-delà d’un mois, vérifiez les parasites et l’arrosage. | Settling in after purchase. New light, humidity, temperature. Check: bought or moved in recent weeks. Steps: stable spot, leave; water only when dry; no repot/feed for weeks. Prevent: stable spot and time. Worry: beyond a month, pests and water. |
| flower_fade | Fanaison naturelle des fleurs / Les fleurs se fanent et brunissent quand elles finissent, c’est naturel. / La plante a-t-elle récemment fini de fleurir ? / Retirez les fleurs fanées et les hampes florales. ; Gardez votre routine d’entretien habituelle. ; Certaines plantes se reposent brièvement après la floraison. / Rien à prévenir. / Si les feuilles jaunissent ou tombent aussi, vérifiez l’arrosage et la lumière. | Natural flower fade. Check: just finished flowering. Steps: remove spent blooms and stalks; usual care; some rest briefly. Prevent: nothing. Worry: leaves yellow/drop too, water and light. |

## Plant names (93 of 107 have a French name; read against the Latin name, none flagged)

Capillaire = Adiantum, Aglaonéma = Aglaonema commutatum, Anthurium = Anthurium andraeanum, Asperge plumeuse = Asparagus setaceus, Aspidistra = Aspidistra elatior, Fougère nid d'oiseau = Asplenium nidus, Pied d'éléphant = Beaucarnea recurvata, Bégonia maculé = Begonia maculata, Bégonia rex = Begonia rex, Caladium = Caladium bicolor, Calathea = Calathea lancifolia, Calathea paon = Calathea makoyana, Calathea orbifolia = Calathea orbifolia, Palmier de salon = Chamaedorea elegans, Plante araignée = Chlorophytum comosum, Cissus = Cissus rhombifolia, Clivia = Clivia miniata, Croton = Codiaeum variegatum, Coléus = Coleus scutellarioides, Taro = Colocasia esculenta, Cordyline = Cordyline fruticosa, Arbre de jade = Crassula ovata, Cyclamen = Cyclamen persicum, Citronnelle = Cymbopogon citratus, Fougère pied de lièvre = Davallia, Dieffenbachia = Dieffenbachia seguine, Dragonnier de Madagascar = Dracaena marginata, Langue de belle-mère = Dracaena trifasciata, Palmier areca = Dypsis lutescens, Échévéria = Echeveria elegans, Coussin de belle-mère = Echinocactus grusonii, Pothos = Epipremnum aureum, Épine du Christ = Euphorbia milii, Euphorbe trigone = Euphorbia trigona, Aralia du Japon = Fatsia japonica, Figuier pleureur = Ficus benjamina, Caoutchouc = Ficus elastica, Figuier lyre = Ficus lyrata, Figuier rampant = Ficus pumila, Fittonia = Fittonia albivenis, Gardénia = Gardenia jasminoides, Langue de bœuf = Gasteria, Haworthia zébré = Haworthia fasciata, Lierre commun = Hedera helix, Hibiscus = Hibiscus rosa-sinensis, Palmier kentia = Howea forsteriana, Plante de cire = Hoya carnosa, Hortensia = Hydrangea macrophylla, Hypoestes = Hypoestes phyllostachya, Impatiente = Impatiens walleriana, Kalanchoé = Kalanchoe blossfeldiana, Mère de milliers = Kalanchoe daigremontiana, Lavande = Lavandula angustifolia, Pierres vivantes = Lithops, Mammillaire = Mammillaria, Plante prière = Maranta leuconeura, Menthe verte = Mentha spicata, Fougère de Boston = Nephrolepis exaltata, Basilic = Ocimum basilicum, Cactus oreilles de lapin = Opuntia microdasys, Origan = Origanum vulgare, Oxalis pourpre = Oxalis triangularis, Arbre à argent = Pachira aquatica, Géranium = Pelargonium, Pépéromia pastèque = Peperomia argyreia, Pépéromia = Peperomia obtusifolia, Persil = Petroselinum crispum, Orchidée papillon = Phalaenopsis, Philodendron grimpant = Philodendron hederaceum, Palmier-dattier nain = Phoenix roebelenii, Pilea = Pilea peperomioides, Corne de cerf = Platycerium bifurcatum, Lierre suédois = Plectranthus, Mini monstera = Rhaphidophora tetrasperma, Palmier bambou = Rhapis excelsa, Rhipsalis = Rhipsalis, Romarin = Rosmarinus officinalis, Violette africaine = Saintpaulia ionantha, Sauge officinale = Salvia officinalis, Schefflera nain = Schefflera arboricola, Cactus de Noël = Schlumbergera truncata, Pothos satiné = Scindapsus pictus, Queue d'âne = Sedum morganianum, Collier de perles = Senecio rowleyanus, Spathiphyllum = Spathiphyllum wallisii, Oiseau de paradis = Strelitzia reginae, Streptocarpus = Streptocarpus, Stromanthe = Stromanthe thalia, Syngonium = Syngonium podophyllum, Thym = Thymus vulgaris, Misère = Tradescantia zebrina, Yucca = Yucca elephantipes, Plante ZZ = Zamioculcas zamiifolia

# Hindi back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Hindi, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

Interface strings: 514. Flagged: 11.

| # | Key | English | Hindi | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | पुनः प्रयास करें | Try again | OK |
| 2 | errorTitle | Something went wrong | कुछ गलत हो गया | Something went wrong | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | असुविधा के लिए खेद है। कृपया ऐप को पुनरारंभ करें या फिर से प्रयास करें। | Sorry for the trouble. Please restart the app or try again. | OK |
| 4 | today | Today | आज | Today | OK |
| 5 | yesterday | Yesterday | बीता कल | Yesterday (past) | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{1 दिन पहले} other{{count} दिन पहले}} | 1 day ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{1 सप्ताह पहले} other{{count} सप्ताह पहले}} | 1 week ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{1 महीना पहले} other{{count} महीने पहले}} | 1 month ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{1 वर्ष पहले} other{{count} वर्ष पहले}} | 1 year ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | निर्धारित नहीं | Not set | OK |
| 11 | overdue | Overdue | विलंबित | Delayed | OK |
| 12 | tomorrow | Tomorrow | आने वाला कल | Tomorrow (coming) | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | {count, plural, =1{1 दिन} other{{count} दिन}} में | In 1 day / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} आज | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} विलंबित | {careType} delayed | OK |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} {count, plural, =1{1 दिन} other{{count} दिन}} में | {careType} in 1 day / {count} days | OK |
| 17 | careTypeWater | Water | पानी देना | Watering | OK |
| 18 | careTypeFertilize | Fertilize | खाद देना | Giving fertiliser | OK |
| 19 | careTypeMist | Mist | छिड़काव | Spraying | OK |
| 20 | careTypeRepot | Repot | गमला बदलना | Changing pot | OK |
| 21 | careTypePrune | Prune | छंटाई | Pruning | SPELLING. "छंटाई" here, "छँटाई" elsewhere. |
| 22 | careTypeTreat | Treat | उपचार | Treatment | OK |
| 23 | searchPlants | Search plants | पौधे खोजें | Search plants | OK |
| 24 | searchHint | Search plants... | पौधे खोजें... | Search plants... | OK |
| 25 | needsCare | Needs Care | देखभाल चाहिए | Needs care | OK |
| 26 | rooms | Rooms | कमरे | Rooms | OK |
| 27 | seeAll | See All | सभी देखें | See all | OK |
| 28 | myGarden | My Garden | मेरा बगीचा | My garden | OK |
| 29 | noPlantsYet | No plants yet | अभी तक कोई पौधा नहीं | No plant yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | अपना पहला पौधा जोड़ने के लिए + बटन दबाएँ | Press + to add your first plant | OK |
| 31 | addPlant | Add Plant | पौधा जोड़ें | Add plant | OK |
| 32 | edit | Edit | संपादित करें | Edit | OK |
| 33 | markAsDead | Mark as Dead | मृत के रूप में चिह्नित करें | Mark as dead | OK |
| 34 | revivePlant | Revive Plant | पौधे को पुनर्जीवित करें | Revive the plant | OK |
| 35 | sharePhotos | Share Photos | फ़ोटो साझा करें | Share photos | OK |
| 36 | delete | Delete | हटाएँ | Remove | OK |
| 37 | deletePlantTitle | Delete Plant? | पौधा हटाएँ? | Remove plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | इससे {plantName} और उसकी सभी फ़ोटो स्थायी रूप से हट जाएँगी। | This permanently removes {plantName} and all its photos. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | इसे पूर्ववत नहीं किया जा सकता। | This cannot be undone. | OK |
| 40 | cancel | Cancel | रद्द करें | Cancel | OK |
| 41 | navGarden | Garden | बगीचा | Garden | OK |
| 42 | navSchedule | Schedule | शेड्यूल | Schedule | OK |
| 43 | navWishlist | Wishlist | इच्छा सूची | Wish list | OK |
| 44 | navSettings | Settings | सेटिंग्स | Settings | OK |
| 45 | navAddPlant | Add new plant | नया पौधा जोड़ें | Add new plant | OK |
| 46 | plantNotFound | Plant not found | पौधा नहीं मिला | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | वृद्धि समयरेखा देखें | See growth timeline | OK |
| 48 | photos | Photos | फ़ोटो | Photos | OK |
| 49 | addPhoto | Add Photo | फ़ोटो जोड़ें | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {plantName} के लिए {careType} दर्ज किया गया | {careType} recorded for {plantName} | GENDER. "छँटाई" is feminine but the verb is masculine. Proposed: a form without agreement, e.g. "पूरा: {careType}". |
| 51 | growthTimelineTitle | Growth Timeline | वृद्धि समयरेखा | Growth timeline | OK |
| 52 | beforeLabel | Before | पहले | Before | OK |
| 53 | afterLabel | After | बाद में | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | वृद्धि की तुलना करने के लिए स्लाइडर खींचें | Drag slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | {plantName} की वृद्धि — GrowLog के साथ ट्रैक की गई | Growth of {plantName}, tracked with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | पौधा जोड़ें | Add plant | OK |
| 57 | plantNameLabel | Plant name * | पौधे का नाम * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | प्रजाति (वैकल्पिक) | Species (optional) | OK |
| 59 | selectRoom | Select room | कमरा चुनें | Choose room | OK |
| 60 | careSchedule | Care Schedule | देखभाल शेड्यूल | Care schedule | OK |
| 61 | waterEvery | Water every | पानी देने का अंतराल | Watering interval | OK |
| 62 | fertilizeEvery | Fertilize every | खाद देने का अंतराल | Fertilising interval | OK |
| 63 | mistEvery | Mist every | छिड़काव का अंतराल | Spraying interval | OK |
| 64 | repotEvery | Repot every | गमला बदलने का अंतराल | Pot change interval | OK |
| 65 | pruneEvery | Prune every | छंटाई का अंतराल | Pruning interval | SPELLING. "छंटाई" here, "छँटाई" elsewhere. |
| 66 | treatEvery | Treat every | उपचार का अंतराल | Treatment interval | OK |
| 67 | daysSuffix | days | दिन | days | OK |
| 68 | notesLabel | Notes (optional) | नोट्स (वैकल्पिक) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | पौधा सहेजें | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | पौधे का नाम आवश्यक है | Plant name is required | OK |
| 71 | settingsTitle | Settings | सेटिंग्स | Settings | OK |
| 72 | theme | Theme | थीम | Theme | OK |
| 73 | themeSystem | System | सिस्टम | System | OK |
| 74 | themeLight | Light | हल्का | Light | OK |
| 75 | themeDark | Dark | गहरा | Dark | OK |
| 76 | notifications | Notifications | सूचनाएँ | Notifications | OK |
| 77 | backupRestore | Backup & Restore | बैकअप और पुनर्स्थापना | Backup and restore | OK |
| 78 | exportData | Export Data | डेटा निर्यात करें | Export data | OK |
| 79 | importData | Import Data | डेटा आयात करें | Import data | OK |
| 80 | about | About | परिचय | About | OK |
| 81 | version | Version | संस्करण | Version | OK |
| 82 | privacyPolicy | Privacy Policy | गोपनीयता नीति | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | सेवा की शर्तें | Terms of service | OK |
| 84 | support | Support | सहायता | Help | OK |
| 85 | proFeatures | Pro Features | प्रो सुविधाएँ | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | प्रो में अपग्रेड करें | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | खरीदारी पुनर्स्थापित करें | Restore purchases | OK |
| 88 | adFree | Ad-free experience | विज्ञापन-मुक्त अनुभव | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | AI पौधा पहचान | AI plant identification | OK |
| 90 | cloudSync | Cloud Sync | क्लाउड सिंक | Cloud sync | OK |
| 91 | monthly | Monthly | मासिक | Monthly | OK |
| 92 | yearly | Yearly | वार्षिक | Yearly | OK |
| 93 | roomsTitle | Rooms | कमरे | Rooms | OK |
| 94 | addRoom | Add Room | कमरा जोड़ें | Add room | OK |
| 95 | roomNameLabel | Room name | कमरे का नाम | Room name | OK |
| 96 | save | Save | सहेजें | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | कमरा हटाएँ? | Remove room? | OK |
| 98 | wishlistTitle | Wishlist | इच्छा सूची | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | खरीदने के लिए पौधे | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | इच्छा सूची में कोई आइटम नहीं | No item in wish list | OK |
| 101 | moveToGarden | Move to Garden | बगीचे में ले जाएँ | Take to garden | OK |
| 102 | careScheduleTitle | Care Schedule | देखभाल शेड्यूल | Care schedule | OK |
| 103 | upcoming | Upcoming | आगामी | Upcoming | OK |
| 104 | overdueTab | Overdue | विलंबित | Delayed | OK |
| 105 | all | All | सभी | All | OK |
| 106 | noUpcomingCare | No upcoming care | कोई आगामी देखभाल नहीं | No upcoming care | OK |
| 107 | noOverdueCare | No overdue care | कोई विलंबित देखभाल नहीं | No delayed care | OK |
| 108 | noPhotosYet | No photos yet | अभी तक कोई फ़ोटो नहीं | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | रुझान देखने के लिए अधिक माप जोड़ें | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | {duration} में वृद्धि | Growth in {duration} | OK |
| 111 | heightLabel | Height | ऊँचाई | Height | OK |
| 112 | leavesLabel | Leaves | पत्तियाँ | Leaves | OK |
| 113 | undo | Undo | पूर्ववत करें | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | GrowLog के साथ मेरे पौधे की वृद्धि | My plant's growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | {plantName} की वृद्धि — GrowLog के साथ ट्रैक की गई | Growth of {plantName}, tracked with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | GrowLog बैकअप | GrowLog backup | OK |
| 117 | noSchedule | No schedule | कोई शेड्यूल नहीं | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | पौधा कार्ड {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, {count, plural, =1{1 पौधा} other{{count} पौधे}} | {roomName}, 1 plant / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | {date} की फ़ोटो | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | {careType} दर्ज करें | Record {careType} | OK |
| 122 | takePhoto | Take Photo | फ़ोटो लें | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | गैलरी से चुनें | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | पौधा जोड़ने में विफल | Failed to add plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | पौधा अपडेट करने में विफल | Failed to update plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | पौधा हटाने में विफल | Failed to remove plant | OK |
| 127 | failedToLogCare | Failed to log care | देखभाल दर्ज करने में विफल | Failed to record care | OK |
| 128 | failedToAddPhoto | Failed to add photo | फ़ोटो जोड़ने में विफल | Failed to add photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | माप जोड़ने में विफल | Failed to add measurement | OK |
| 130 | failedToClearData | Failed to clear all data | सभी डेटा साफ़ करने में विफल | Failed to clear all data | OK |
| 131 | failedToExportBackup | Failed to export backup | बैकअप निर्यात करने में विफल | Failed to export backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | वृद्धि समयरेखा देखने के लिए कम से कम 2 फ़ोटो जोड़ें | Add at least 2 photos to see growth timeline | OK |
| 133 | navHome | Home | होम | Home | OK |
| 134 | scansTab | Scans | स्कैन | Scan | OK |
| 135 | scanAPlant | Scan a plant | पौधा स्कैन करें | Scan plant | OK |
| 136 | greetingMorning | Good morning | सुप्रभात | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | शुभ दोपहर | Good afternoon | OK |
| 138 | greetingEvening | Good evening | शुभ संध्या | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | अपना बगीचा शुरू करने के लिए पौधा स्कैन करें या जोड़ें | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | आपका बगीचा अप-टू-डेट है | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{1 पौधे को आज देखभाल चाहिए} other{{count} पौधों को आज देखभाल चाहिए}} | 1 plant needs care today / {count} plants | OK |
| 142 | headerChangeLanguage | Change language | भाषा बदलें | Change language | OK |
| 143 | headerToLight | Switch to light theme | लाइट थीम पर जाएँ | Go to light theme | OK |
| 144 | headerToDark | Switch to dark theme | डार्क थीम पर जाएँ | Go to dark theme | OK |
| 145 | heroBadge | PLANT SCAN | पौधा स्कैन | Plant scan | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | कैमरा घुमाकर पौधे को पहचानें, उसकी सेहत जाँचें और देखभाल के कदम पाएँ। | Turn the camera to identify the plant, check health and get care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | पौधे को पहचानें, उसकी सेहत जाँचें और देखभाल योजना शुरू करें। | Identify the plant, check health and start care plan. | OK |
| 148 | openCamera | Open camera | कैमरा खोलें | Open camera | OK |
| 149 | gallery | Gallery | गैलरी | Gallery | OK |
| 150 | myScans | My scans | मेरे स्कैन | My scans | OK |
| 151 | askPaul | Ask Paul | पॉल से पूछें | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | AI कनेक्शन सेटिंग्स | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | AI से जुड़ा · {provider} | Connected to AI · {provider} | OK |
| 154 | addYourApiKey | Add your API key | अपनी API कुंजी जोड़ें | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | पौधे स्कैन और चैट के लिए ज़रूरी | Needed for scans and chat | OK |
| 156 | healthHealthy | Healthy | स्वस्थ | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | नज़र रखें | Keep watch | OK |
| 158 | healthAttention | Needs attention | ध्यान चाहिए | Needs attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, {date} को स्कैन किया | {name}, scanned on {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | यह स्कैन हटाएँ? | Remove this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name} आपके इतिहास से हटा दिया जाएगा। | {name} will be removed from your history. | OK |
| 162 | noScansTitle | No scans yet | अभी कोई स्कैन नहीं | No scan yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | होम स्क्रीन से पौधा स्कैन करें, वह यहाँ दिखाई देगा। | Scan from home screen, it appears here. | OK |
| 164 | deleteScanTooltip | Delete scan | स्कैन हटाएँ | Remove scan | OK |
| 165 | plantsTab | Plants | पौधे | Plants | OK |
| 166 | clearSearch | Clear search | खोज साफ़ करें | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | आपका बगीचा खाली है | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | पौधा स्कैन करें या हाथ से जोड़ें। | Scan a plant or add by hand. | OK |
| 169 | noPlantsMatch | No plants match | कोई पौधा मेल नहीं खाता | No plant matches | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | कोई दूसरी खोज या कमरा आज़माएँ। | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | इस डिवाइस पर कोई कैमरा नहीं मिला। | No camera on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | कैमरा एक्सेस बंद है। फ़ोन की सेटिंग में अनुमति दें, या कोई फ़ोटो चुनें। | Camera access off. Allow in phone settings or pick a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | कैमरा शुरू नहीं हो सका। आप कोई फ़ोटो चुन सकते हैं। | Camera could not start. You can pick a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | फ़ोटो नहीं ली जा सकी। कृपया फिर कोशिश करें। | Photo could not be taken. Try again. | OK |
| 175 | closeCamera | Close camera | कैमरा बंद करें | Close camera | OK |
| 176 | flashLabel | Flash | फ़्लैश | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | फ़्रेम में एक पत्ती या पूरा पौधा रखें | Keep a leaf or whole plant in frame | OK |
| 178 | useSystemCamera | Use the phone camera app | फ़ोन का कैमरा ऐप इस्तेमाल करें | Use phone camera app | OK |
| 179 | todaysCare | Today’s care | आज की देखभाल | Today's care | OK |
| 180 | recentScans | Recent scans | हाल के स्कैन | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | इस फ़िल्टर से कोई पौधा मेल नहीं खाता। | No plant matches this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name} हटा दिया गया | {name} removed | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | आपके जोड़े गए पौधे यहाँ कार्ड के रूप में दिखेंगे। | Plants you add appear here as cards. | OK |
| 184 | openPlant | Open plant | पौधा खोलें | Open plant | OK |
| 185 | plusMore | +{count} more | +{count} और | +{count} more | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | {plantName} के लिए {careType} पूरा हुआ चिह्नित करें | Mark {careType} completed for {plantName} | GENDER. "छँटाई" is feminine but the verb is masculine. Proposed: a form without agreement, e.g. "पूरा: {careType}". |
| 187 | allCaughtUp | All caught up | सब कुछ हो गया | All done | OK |
| 188 | noCareScheduledYet | No care scheduled yet | अभी कोई देखभाल निर्धारित नहीं | No care set yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | अगला: {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | यहाँ कार्य देखने के लिए कोई पौधा खोलें और पानी देने का शेड्यूल सेट करें। | Open a plant and set watering schedule to see tasks. | OK |
| 191 | dueNow | Due now | अभी करना है | To do now | OK |
| 192 | dueNowCount | Due now · {count} | अभी · {count} | Now · {count} | OK |
| 193 | thisWeek | This week | इस सप्ताह | This week | OK |
| 194 | later | Later | बाद में | Later | OK |
| 195 | nothingComingUp | Nothing coming up | कुछ भी निर्धारित नहीं | Nothing scheduled | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | आपके पौधों की निर्धारित देखभाल यहाँ दिखेगी। | Scheduled care of your plants appears here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | देखभाल शेड्यूल शुरू करने के लिए पौधा स्कैन करें या जोड़ें। | Scan or add a plant to start care schedule. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, पौधा खोलें | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | {count, plural, =1{1 दिन} other{{count} दिन}} की देरी | Delay of 1 day / {count} days | OK |
| 200 | speciesNotSet | Species not set | प्रजाति तय नहीं | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | {name} फ़िल्टर | {name} filter | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | सहेजा नहीं जा सका। कृपया फिर कोशिश करें। | Could not save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | पौधे स्कैन करने के लिए अपनी API कुंजी जोड़ें। | Add your API key to scan plants. | OK |
| 204 | languageTitle | Language | भाषा | Language | OK |
| 205 | phoneDefault | Phone default | फ़ोन डिफ़ॉल्ट | Phone default | OK |
| 206 | backLabel | Back | वापस | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | स्कैन के दौरान कुछ गलत हो गया। कृपया फिर कोशिश करें। | Something went wrong during scan. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | {name} आपके बगीचे में जोड़ा गया | {name} added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | पौधा सहेजा नहीं जा सका। कृपया फिर कोशिश करें। | Plant could not be saved. Try again. | OK |
| 210 | lookingClosely | Looking closely… | ध्यान से देख रहे हैं… | Looking carefully… | OK |
| 211 | scanDidNotFinish | The scan did not finish | स्कैन पूरा नहीं हुआ | Scan did not complete | OK |
| 212 | tryAgain | Try again | फिर कोशिश करें | Try again | OK |
| 213 | checkMyApiKey | Check my API key | मेरी API कुंजी जाँचें | Check my API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | यह पौधे जैसा नहीं दिखता | This doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | किसी पत्ती या पूरे पौधे की साफ़, नज़दीकी फ़ोटो के साथ फिर कोशिश करें। | Try again with a clear close photo of a leaf or whole plant. | OK |
| 216 | confidenceHigh | High confidence | उच्च भरोसा | High confidence | OK |
| 217 | confidenceMedium | Medium confidence | मध्यम भरोसा | Medium confidence | OK |
| 218 | confidenceLow | Low confidence | कम भरोसा | Low confidence | OK |
| 219 | whatToDo | What to do | क्या करें | What to do | OK |
| 220 | keepHealthy | Keep it healthy | इसे स्वस्थ रखें | Keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | AI की सलाह गलत हो सकती है। गंभीर समस्या हो तो स्थानीय नर्सरी से पूछें। | AI advice can be wrong. For serious problem ask a local nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | कुछ विवरण नहीं आ पाए। | Some details didn't arrive. | OK |
| 223 | getDetails | Get details | विवरण पाएँ | Get details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | इस परिणाम में देखभाल की कोई संख्या नहीं आई। सेव करने के बाद पौधे के पेज पर देखभाल की अनुसूची तय करें। | No care numbers came in this result. After saving (English word), set the care calendar (formal word) on plant page. | INCONSISTENT. "सेव" and "अनुसूची" where the app uses "सहेजें" and "शेड्यूल". |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | 2 छोटे वीडियो देखें और आधे घंटे तक विज्ञापन-मुक्त रहें | Watch 2 short videos and stay ad-free for half an hour | OK |
| 226 | rewardWatch | Watch | देखें | Watch | OK |
| 227 | rewardWatchMore | Watch more | और देखें | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | 2 में से {n} वीडियो देखे गए | {n} of 2 videos watched (plural verb) | GRAMMAR. With 1: "1 वीडियो देखे गए". Proposed: "वीडियो देखे: {n}/2". |
| 229 | rewardAdFreeUntil | Ad-free until {time} | {time} तक विज्ञापन-मुक्त | Ad-free until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | कल {time} तक विज्ञापन-मुक्त | Ad-free until {time} tomorrow | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | बढ़ाएँ और ज़्यादा देर विज्ञापन-मुक्त रहें | Extend and stay ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | इस घंटे के लिए बस इतना ही। {time} पर और वीडियो उपलब्ध होंगे | That's all this hour. More videos at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | अभी कोई वीडियो तैयार नहीं है। थोड़ी देर में फिर कोशिश करें। | No video ready. Try shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | इनाम पाने के लिए पूरा वीडियो देखें। | Watch full video for the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | यह कुंजी स्वीकार नहीं की गई। इसे जाँचें और फिर कोशिश करें। | Key not accepted. Check and try again. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | इस कुंजी की सीमा पूरी हो गई है। कुछ देर रुकें या कोई दूसरा प्रदाता इस्तेमाल करें। | Key limit reached. Wait or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | AI सेवा अभी व्यस्त है। थोड़ी देर बाद फिर कोशिश करें। | AI service busy. Try shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | AI सेवा तक नहीं पहुँचा जा सका। अपना इंटरनेट कनेक्शन जाँचें। | Could not reach AI service. Check internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | AI सेवा को जवाब देने में बहुत देर लगी। फिर से कोशिश करें, या कोई दूसरा मॉडल या प्रदाता चुनें। | AI service took too long. Try again or pick another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | AI ने खाली जवाब भेजा। फिर कोशिश करें। | AI sent empty answer. Try again. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | AI सेवा ने एक त्रुटि लौटाई ({code})। | AI service returned an error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | जुड़ा हुआ AI मॉडल तस्वीरें नहीं पढ़ सकता। कोई दूसरा प्रदाता या मॉडल जोड़ें। | Connected AI model can't read pictures. Add another provider or model. | OK |
| 243 | aiErrPasteKey | Paste your key first. | पहले अपनी कुंजी चिपकाएँ। | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | इस कुंजी के साथ कोई उपयोगी मॉडल नहीं है। | No usable model with this key. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | AI का जवाब पौधे और उसकी सेहत का नाम बताने से पहले ही कट गया। फिर कोशिश करें। | AI answer cut before naming plant and health. Try again. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | मैं जवाब नहीं दे सका: {reason} | I couldn't answer: {reason} | OK |
| 247 | aiActive | Active | सक्रिय | Active | OK |
| 248 | aiSaved | Saved | सहेजा गया | Saved | OK |
| 249 | useThisProvider | Use this | इसे इस्तेमाल करें | Use this | OK |
| 250 | reminderTitleWater | Water {plant} | पानी देना: {plant} | Watering: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | खाद देना: {plant} | Fertilising: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | छिड़काव: {plant} | Spraying: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | गमला बदलना: {plant} | Pot change: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | छँटाई: {plant} | Pruning: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | उपचार: {plant} | Treatment: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | पानी देने का समय: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | खाद देने का समय: {plant} | Time to fertilise: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | छिड़काव का समय: {plant} | Time to spray: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | गमला बदलने का समय: {plant} | Time to change pot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | छँटाई का समय: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | उपचार का समय: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | पौधों की देखभाल के रिमाइंडर | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | पानी देने, खाद देने और पौधों की देखभाल के अन्य कामों के रिमाइंडर | Reminders for water, fertiliser and other care | OK |
| 264 | unknownPlant | Unknown plant | अज्ञात पौधा | Unknown plant | OK |
| 265 | careNounWater | Watering | पानी देना | Watering | OK |
| 266 | careNounFertilize | Fertilizing | खाद देना | Fertilising | OK |
| 267 | careNounMist | Misting | छिड़काव | Spraying | OK |
| 268 | careNounRepot | Repotting | गमला बदलना | Changing pot | OK |
| 269 | careNounPrune | Pruning | छँटाई | Pruning | OK |
| 270 | careNounTreat | Treatment | उपचार | Treatment | OK |
| 271 | severityLabel | Severity: {level} | गंभीरता: {level} | Severity: {level} | OK |
| 272 | severityNone | None | कोई नहीं | None | OK |
| 273 | severityLow | Low | कम | Low | OK |
| 274 | severityMedium | Medium | मध्यम | Medium | OK |
| 275 | severityHigh | High | उच्च | High | OK |
| 276 | severityCritical | Critical | गंभीर | Serious | OK |
| 277 | suggestedCare | Suggested care | सुझाई गई देखभाल | Suggested care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | AI के सुझाए शुरुआती मान। अपने पौधे को जानने के बाद इन्हें बदलें। | AI starting values. Change after knowing your plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{हर दिन} other{हर {count} दिन}} | every day / every {count} days | OK |
| 280 | lightLabel | Light | रोशनी | Light | OK |
| 281 | lightLow | Low | कम | Low | OK |
| 282 | lightMedium | Medium | मध्यम | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | तेज़ अप्रत्यक्ष | Bright indirect | OK |
| 284 | lightDirect | Direct sun | सीधी धूप | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | {name} में सहेजा गया | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | आपके बगीचे में · खोलें | In your garden · Open | OK |
| 287 | saving | Saving… | सहेज रहे हैं… | Saving… | OK |
| 288 | saveToGarden | Save to garden | बगीचे में सहेजें | Save in garden | OK |
| 289 | moreOptions | More options | और विकल्प | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | पौधे की सेहत जाँचने के लिए अपनी API कुंजी जोड़ें। | Add your API key to check plant health. | OK |
| 291 | photoAddedTo | Photo added to {name} | {name} में फ़ोटो जोड़ी गई | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | वह फ़ोटो सहेजी नहीं जा सकी। कृपया फिर कोशिश करें। | That photo could not be saved. Try again. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | इस पौधे के बारे में पॉल से पूछें | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | देखभाल शेड्यूल बदलें | Change care schedule | OK |
| 295 | doctorCheckHealth | Doctor: check health | डॉक्टर: सेहत जाँचें | Doctor: check health | OK |
| 296 | addedOn | Added: {date} | जोड़ा गया: {date} | Added: {date} | OK |
| 297 | careTitle | Care | देखभाल | Care | OK |
| 298 | editScheduleAction | Edit schedule | शेड्यूल बदलें | Change schedule | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | अभी कोई देखभाल शेड्यूल नहीं। जोड़ने के लिए शेड्यूल बदलें पर टैप करें। | No care schedule yet. Tap change schedule to add. | OK |
| 300 | logCareNow | Log care now | अभी देखभाल दर्ज करें | Record care now | OK |
| 301 | growthTitle | Growth | वृद्धि | Growth | OK |
| 302 | doctorTitle | Doctor | डॉक्टर | Doctor | OK |
| 303 | notesTitle | Notes | नोट्स | Notes | OK |
| 304 | dueToday | Due today | आज करना है | To do today | OK |
| 305 | dueTomorrow | Due tomorrow | कल करना है | To do tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | {careType} पूरा हुआ चिह्नित करें | Mark {careType} completed | GENDER. "छँटाई" is feminine but the verb is masculine. Proposed: a form without agreement, e.g. "पूरा: {careType}". |
| 307 | logCareType | Log {careType} | {careType} दर्ज करें | Record {careType} | OK |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | फ़ोटो लें और देखें कि {name} कैसा है। हर जाँच यहाँ सहेजी जाती है। | Take a photo and see how {name} is. Every check saved here. | OK |
| 309 | checkHealth | Check health | सेहत जाँचें | Check health | OK |
| 310 | historyTitle | History | इतिहास | History | OK |
| 311 | lookingHealthy | Looking healthy | स्वस्थ दिख रहा है | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | हर तरह की देखभाल के बीच कितने दिन। रिमाइंडर इसी के अनुसार आते हैं। | How many days between each care. Reminders follow this. | OK |
| 313 | addShort | Add | जोड़ें | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | {careType} के लिए कम दिन | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | {careType} के लिए अधिक दिन | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | अभी एक फ़ोटो जोड़ें और बाद में दूसरी, ताकि देख सकें कि {name} कैसे बढ़ता है। फ़ोटो जोड़ें पर टैप करें। | Add a photo now and another later to see how {name} grows. Tap add photo. | OK |
| 317 | photoFirst | First | पहली | First | OK |
| 318 | photoLatest | Latest | नवीनतम | Latest | OK |
| 319 | photosCount | {count} photos | {count} फ़ोटो | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {days} दिनों में {count} फ़ोटो | {count} photos in {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | अपने ब्राउज़र में {url} खोलें। | Open {url} in your browser. | OK |
| 322 | aiStarting | Starting… | शुरू हो रहा है… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | कुछ गलत हो गया। कृपया फिर कोशिश करें। | Something went wrong. Try again. | OK |
| 324 | connectAiTitle | Connect AI | AI कनेक्ट करें | Connect AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | स्कैन और चैट आपकी चुनी हुई AI सेवा का उपयोग करते हैं। अपनी कुंजी पेस्ट करें और कनेक्ट पर टैप करें। | Scan and chat use your chosen AI service. Paste key, tap connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | आपकी कुंजी इस फ़ोन पर एन्क्रिप्टेड रूप में रखी जाती है। वह केवल आपके चुने प्रदाता को भेजी जाती है, हमें कभी नहीं। | Key kept encrypted on phone, sent only to chosen provider, never to us. | OK |
| 327 | switchProvider | Switch provider | सेवा बदलें | Change service | INCONSISTENT. "सेवा" for provider here, "प्रदाता" elsewhere. |
| 328 | chooseProvider | Choose a provider | कोई सेवा चुनें | Choose a service | INCONSISTENT. "सेवा" for provider here, "प्रदाता" elsewhere. |
| 329 | pasteYourKey | Paste your {provider} key | अपनी {provider} कुंजी पेस्ट करें | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | कुंजी छिपाएँ | Hide key | OK |
| 331 | showKey | Show key | कुंजी दिखाएँ | Show key | OK |
| 332 | pasteAction | Paste | पेस्ट करें | Paste | OK |
| 333 | getAKey | Get a key | कुंजी पाएँ | Get key | OK |
| 334 | connectAction | Connect | कनेक्ट करें | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | {provider} से कनेक्ट है | Connected to {provider} | OK |
| 336 | modelLabel | Model | मॉडल | Model | OK |
| 337 | modelNamed | Model: {model} | मॉडल: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | यह मॉडल चैट कर सका पर फ़ोटो नहीं पढ़ सका, इसलिए स्कैन बंद है। ऊपर से दूसरा मॉडल चुनें या सेवा बदलें। | This model could chat but not read photos, so scan is off. Choose another model above or change service. | OK |
| 339 | removeKey | Remove key | कुंजी हटाएँ | Remove key | OK |
| 340 | connectedLabel | Connected | कनेक्टेड | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | उपयोग के अनुसार भुगतान | Pay by use | OK |
| 342 | hintFreeTier | Free tier available | मुफ़्त प्लान उपलब्ध | Free plan available | OK |
| 343 | hintCheckPricing | Check pricing | कीमतें देखें | See prices | OK |
| 344 | hintSomeFree | Some free models | कुछ मॉडल मुफ़्त | Some models free | OK |
| 345 | couldNotOpen | Could not open {url} | {url} नहीं खुल सका | {url} could not open | OK |
| 346 | invalidBackupFile | Invalid backup file | अमान्य बैकअप फ़ाइल | Invalid backup file | OK |
| 347 | backupImported | Backup imported | बैकअप आयात हो गया | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | खरीदारी विफल रही। कृपया फिर कोशिश करें। | Purchase failed. Try again. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | खरीदारियाँ पुनर्स्थापित हुईं | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | कोई पिछली खरीदारी नहीं मिली | No previous purchase | OK |
| 351 | settingsAiConnected | AI connected: {provider} | AI से जुड़ा: {provider} | Connected to AI: {provider} | OK |
| 352 | clearAllData | Clear All Data | सारा डेटा साफ़ करें | Clear all data | OK |
| 353 | websiteLabel | Website | वेबसाइट | Website | OK |
| 354 | helpSupport | Help & Support | सहायता | Help | OK |
| 355 | contactUs | Contact us | हमसे संपर्क करें | Contact us | OK |
| 356 | paulStarter1 | How often should I water it? | मुझे इसे कितनी बार पानी देना चाहिए? | How often should I water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | पत्तियाँ पीली क्यों हो रही हैं? | Why are leaves turning yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | क्या इसे और रोशनी चाहिए? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | इसका गमला कब बदलना चाहिए? | When should its pot be changed? | OK |
| 360 | paulStarter5 | How often should I feed it? | मुझे इसे कितनी बार खाद देनी चाहिए? | How often should I fertilise it? | OK |
| 361 | paulPickPlant | Choose a plant | पौधा चुनें | Choose plant | OK |
| 362 | paulPickPlantTitle | Which plant? | कौन-सा पौधा? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | आपका बगीचा | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | पौधों के नाम खोजें | Search plant names | OK |
| 365 | paulWorksOffline | Works offline | ऑफ़लाइन काम करता है | Works offline | OK |
| 366 | paulCheckProblem | Check a plant problem | पौधे की समस्या जाँचें | Check plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: शुरुआत में लगभग हर {days} दिन में पानी दें। रोशनी, गमले, मौसम और जलवायु के अनुसार इसे बदलें। | {name}: water about every {days} days at first. Change per light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: शुरुआत में लगभग हर {days} दिन में खाद दें। | {name}: fertilise about every {days} days at first. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} को नियमित खाद की ज़रूरत नहीं होती। | {name} needs no regular fertiliser. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} कम रोशनी में सबसे अच्छा रहता है। | {name} is best in low light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} मध्यम रोशनी में सबसे अच्छा रहता है। | {name} is best in medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} तेज़, अप्रत्यक्ष रोशनी में सबसे अच्छा रहता है। | {name} is best in bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} सीधी धूप में सबसे अच्छा रहता है। | {name} is best in direct sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | फीकी या लंबी खिंची बढ़त कम रोशनी का संकेत हो सकती है। सफ़ेद पड़े या झुलसे धब्बे ज़्यादा रोशनी का संकेत हो सकते हैं। | Pale or stretched growth may mean little light. Whitened or scorched spots may mean too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | पीली पत्तियों के कई संभावित कारण होते हैं। कुछ सवालों के जवाब दें, मैं कारण को सीमित कर दूँगा। | Yellow leaves have many causes. Answer questions and I'll narrow. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | जब जड़ें गमले में गोल घूमने लगें या निकासी के छेदों से बाहर निकलने लगें, तो पौधे को आमतौर पर बड़े गमले की ज़रूरत होती है। | When roots circle or exit holes, plant usually needs bigger pot. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | इसका जवाब मैं ऑफ़लाइन नहीं दे सकता। | I can't answer this offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | इसके कई कारण हो सकते हैं। कुछ सवालों के जवाब दें, मैं कारण पता करूँगा। | Many possible causes. Answer questions, I'll find out. | OK |
| 379 | paulTipTreat | How do I treat this? | इसका इलाज कैसे करूँ? | How do I treat it? | OK |
| 380 | paulTipCause | What caused it? | यह किस वजह से हुआ? | What caused this? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | इसे स्वस्थ कैसे रखूँ? | How to keep it healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | मुझे पौधे का नाम बताएँ या उसकी फ़ोटो भेजें। | Tell me plant name or send its photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | {name} के लिए मेरे पास अभी देखभाल की जानकारी नहीं है। | I don't have care info for {name} yet. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | लक्षण जाँचकर्ता खोलें | Open symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | रिमाइंडर बंद हैं। फ़ोन की सेटिंग में GrowLog की सूचनाएँ चालू करें। | Reminders are off. Turn on GrowLog notifications in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | सेटिंग खोलें | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | इसे कैसे डाउनलोड करें? | How to download it? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | आप **{name}** देख रहे हैं। आप क्या जानना चाहेंगे? | You're looking at **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | मैं पॉल हूँ। पानी, रोशनी, कीड़ों या पौधे में कुछ भी गड़बड़ दिखे तो मुझसे पूछें। | I am Paul. Ask about water, light, pests or anything wrong in a plant. | OK |
| 390 | notConnected | Not connected | कनेक्ट नहीं | Not connected | OK |
| 391 | clearChat | Clear chat | चैट साफ़ करें | Clear chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | चैट के लिए AI कनेक्शन चाहिए। पॉल से बात करने के लिए अपनी API कुंजी जोड़ें। | Chat needs AI connection. Add API key to talk to Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | चैट के लिए AI कनेक्ट करें | Connect AI for chat | OK |
| 394 | sendLabel | Send | भेजें | Send | OK |
| 395 | addToWishlist | Add to wishlist | इच्छा सूची में जोड़ें | Add to wish list | OK |
| 396 | addWish | Add wish | इच्छा जोड़ें | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | उन पौधों की सूची रखें जिन्हें आप उगाना चाहते हैं। | Keep a list of plants you want to grow. | OK |
| 398 | wishedOn | Wished: {date} | इच्छा जोड़ी: {date} | Wish added: {date} | OK |
| 399 | removeNamed | Remove {name} | {name} हटाएँ | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name} हटा दिया गया | {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | उदाहरण: Monstera deliciosa | Example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | इस पौधे को जिस देखभाल की ज़रूरत है उसे चालू करें। रिमाइंडर आज से शुरू होंगे। | Turn on the care this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | फ़ोटो लें या गैलरी से चुनें | Take photo or pick from gallery | OK |
| 404 | addAPhoto | Add a photo | फ़ोटो जोड़ें | Add photo | OK |
| 405 | changePhoto | Change photo | फ़ोटो बदलें | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | अभी कोई कमरा नहीं | No room yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | पौधों को उनकी जगह के अनुसार समूहित करें, जैसे रसोई या बालकनी। | Group plants by place, like kitchen or balcony. | OK |
| 408 | newRoom | New room | नया कमरा | New room | OK |
| 409 | editRoom | Edit room | कमरा बदलें | Change room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{1 पौधा} other{{count} पौधे}} | 1 plant / {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | पौधे पहचानें | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | चुनें कि GrowLog आपके पौधों को कैसे पहचाने। | Choose how GrowLog identifies your plants. | OK |
| 413 | offUseModel | Use the offline model | ऑफ़लाइन मॉडल इस्तेमाल करें | Use offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | एक बार का डाउनलोड। बिना इंटरनेट के काम करता है और आपकी तस्वीरें इसी फ़ोन में रखता है। | One-time download. Works without internet, keeps photos on this phone. | OK |
| 415 | offUseKey | Use my own AI key | अपनी AI कुंजी इस्तेमाल करें | Use my AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Anthropic, OpenAI, Google Gemini और अन्य जोड़ें। मुफ़्त प्लान भी उपलब्ध हैं। | Add Anthropic, OpenAI, Google Gemini and others. Free plans also. | OK |
| 417 | offDownloadTitle | Download the offline model | ऑफ़लाइन मॉडल डाउनलोड करें | Download offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | लगभग {size} MB। इसे कैसे डाउनलोड करें? | About {size} MB. How to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | सिर्फ़ Wi-Fi | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | अनुशंसित। Wi-Fi मिलते ही शुरू हो जाता है। | Recommended. Starts on getting Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | मोबाइल डेटा इस्तेमाल करें | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | अभी शुरू होता है। इसमें आपके डेटा प्लान का कुछ हिस्सा लग सकता है। | Starts now. May use some data plan. | OK |
| 423 | offBack | Back | वापस | Back | OK |
| 424 | offStopped | Download stopped | डाउनलोड रुक गया | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | Wi-Fi का इंतज़ार | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | यह फ़ोन Wi-Fi से जुड़ते ही अपने आप शुरू हो जाएगा। | Starts itself when phone joins Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | ऑफ़लाइन मॉडल डाउनलोड हो रहा है | Offline model downloading | OK |
| 428 | offStarting | Starting… | शुरू हो रहा है… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {total} MB में से {done} MB · {pct}% | {done} MB of {total} MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | आप इसे बंद करके ऐप इस्तेमाल करते रह सकते हैं। डाउनलोड जारी रहता है। | You can close this and use the app. Download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | इंटरनेट कनेक्शन नहीं है। जाँचें और फिर कोशिश करें। | No internet. Check and retry. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | कनेक्शन का समय समाप्त हो गया। फिर कोशिश करें। | Connection timed out. Retry. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | सर्वर तक ठीक से नहीं पहुँचा जा सका। बाद में कोशिश करें। | Server not reached properly. Try later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | डाउनलोड बीच में रुक गया। फिर कोशिश करें। | Download stopped midway. Retry. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | डाउनलोड की गई फ़ाइल खराब थी। फिर कोशिश करें। | Downloaded file was bad. Retry. | OK |
| 436 | offFailedGeneric | The download did not finish. | डाउनलोड पूरा नहीं हुआ। | Download not complete. | OK |
| 437 | offIdentify | Identify | पहचानें | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | इस फ़ोन पर पहचान हो रही है… | Identifying on this phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | इंटरनेट की ज़रूरत नहीं। इसमें कुछ सेकंड लग सकते हैं। | No internet needed. May take seconds. | OK |
| 440 | offWentWrong | Something went wrong | कुछ गलत हो गया | Something went wrong | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | इस फ़ोटो को फ़ोन पर नहीं पहचाना जा सका। ज़्यादा साफ़ फ़ोटो से फिर कोशिश करें। | Photo could not be identified on phone. Try clearer one. | OK |
| 442 | offAskAiInstead | Ask the AI instead | इसके बजाय AI से पूछें | Ask AI instead | OK |
| 443 | offNotSure | I'm not sure what this is | मुझे पक्का नहीं पता यह क्या है | I'm not sure what this is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | यह अभी किसी जाने-पहचाने पौधे जैसा नहीं लगता। अच्छी रोशनी में पत्ती या पूरे पौधे की नज़दीक से फ़ोटो लें। | This doesn't yet look like a familiar plant. Take a close photo of leaf or plant in good light. | MEANING SHIFT. Drops "I know". Proposed: "यह किसी ऐसे पौधे जैसा नहीं लगता जिसे मैं पहचानता हूँ।" |
| 445 | offTakeAnother | Take another photo | दूसरी फ़ोटो लें | Take another photo | OK |
| 446 | offSecondOpinion | Second opinion with AI | AI से दूसरी राय | Second opinion from AI | OK |
| 447 | offLooksLikeThis | Looks like this | यह ऐसा दिखता है | It looks like this | OK |
| 448 | offWhichOne | Which one is it? | कौन सा है? | Which one is it? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | इस फ़ोन पर पहचाना गया। सही न हो तो दूसरा चुनें। | Identified on this phone. Choose another if wrong. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | ये सबसे करीबी मिलान हैं। सही वाले पर टैप करें। | These are closest matches. Tap the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | सेहत की जाँच ऑफ़लाइन नहीं होती। सहेजने के बाद AI कुंजी के साथ पौधे पर डॉक्टर इस्तेमाल करें। | Health not checked offline. After saving use Doctor with AI key. | OK |
| 452 | offLikely | Likely · {pct}% | संभावित · {pct}% | Probable · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | पौधा पहचान सेट करें | Set up plant identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | ऑफ़लाइन मॉडल डाउनलोड करें या अपनी AI कुंजी जोड़ें | Download offline model or add your AI key | OK |
| 455 | offDownloadingCard | Downloading offline model | ऑफ़लाइन मॉडल डाउनलोड हो रहा है | Offline model downloading | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · प्रगति देखने के लिए टैप करें | {pct}% · tap for progress | OK |
| 457 | offReady | Offline model ready | ऑफ़लाइन मॉडल तैयार | Offline model ready | OK |
| 458 | offModelLabel | Offline model | ऑफ़लाइन मॉडल | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | इंस्टॉल है। बिना इंटरनेट पौधे पहचानता है। हटाने के लिए टैप करें। | Installed. Identifies without internet. Tap to remove. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | डाउनलोड हो रहा है… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | बिना इंटरनेट के पौधे पहचानने के लिए डाउनलोड करें | Download to identify plants without internet | OK |
| 462 | offRemoveTitle | Remove the offline model? | ऑफ़लाइन मॉडल हटाएँ? | Remove offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | आप इसे बाद में फिर डाउनलोड कर सकते हैं। आपके पौधे और फ़ोटो प्रभावित नहीं होंगे। | You can download again later. Plants and photos unaffected. | OK |
| 464 | offRemove | Remove | हटाएँ | Remove | OK |
| 465 | offCareTitle | Care starting points | देखभाल की शुरुआती सलाह | Starting care advice | OK |
| 466 | offCareWater | Water about every {days} days | लगभग हर {days} दिन में पानी दें | Water about every {days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | लगभग हर {days} दिन में खाद दें | Fertilise about every {days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | सामान्य सलाह। आप इसे पौधे के पेज पर बदल सकते हैं। | General advice. You can change on plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | तेज़, अप्रत्यक्ष रोशनी | Bright indirect light | OK |
| 470 | offLightMedium | Medium light | मध्यम रोशनी | Medium light | OK |
| 471 | offLightLow | Low light is fine | कम रोशनी भी चलती है | Low light also works | OK |
| 472 | offLightDirect | Bright light with some direct sun | तेज़ रोशनी और थोड़ी सीधी धूप | Bright light and some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | लक्षण जाँच | Symptom check | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | कुछ सवालों के जवाब दें और जानें कि क्या गड़बड़ हो सकती है। फ़ोटो, कुंजी या इंटरनेट की ज़रूरत नहीं। | Answer questions to know what may be wrong. No photo, key or internet. | OK |
| 475 | symptomForPlant | Checking {name} | {name} की जाँच | Check of {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | समस्या कहाँ है? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | आपको क्या दिख रहा है? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | यह कैसा दिखता है? | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | पौधे के आसपास क्या हो रहा है? | What is happening around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | जो लागू हों सभी चुनें। | Choose all that apply. | OK |
| 481 | symptomNext | Next | आगे | Next | OK |
| 482 | symptomSeeResults | See results | नतीजे देखें | See results | OK |
| 483 | symptomResultsTitle | Likely causes | संभावित कारण | Possible causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | मैं इसे सीमित नहीं कर पाया। वापस जाकर और जानकारी जोड़ें, या AI कुंजी से फ़ोटो स्कैन करें। | I couldn't narrow it. Go back and add info, or scan with AI key. | OK |
| 485 | symptomMostLikely | Most likely | सबसे संभावित | Most likely | OK |
| 486 | symptomPossible | Possible | संभव | Possible | OK |
| 487 | symptomLessLikely | Less likely | कम संभावित | Less likely | OK |
| 488 | symptomCheckFirst | Check first | पहले जाँचें | Check first | OK |
| 489 | symptomWhatToDo | What to do | क्या करें | What to do | OK |
| 490 | symptomPrevention | Prevention | रोकथाम | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | कब चिंता करें | When to worry | OK |
| 492 | symptomStartOver | Start over | फिर से शुरू करें | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | केवल सामान्य मार्गदर्शन। अपने पौधे को ध्यान से देखें और हालत बिगड़े तो विशेषज्ञ से मदद लें। | Only general guidance. Watch plant, get expert help if worse. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | देखभाल गाइड में कोई मेल नहीं मिला। आप अपना नाम खुद लिख सकते हैं। | No match in care guide. You can write YOUR name yourself. | WRONG MEANING. "आप अपना नाम खुद लिख सकते हैं" says "you can write your own name". Proposed: "आप पौधे का नाम खुद लिख सकते हैं।" |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | देखभाल का शेड्यूल गाइड से भर दिया गया। | Care schedule filled from guide. | OK |
| 496 | scanOnDevice | On this phone | इस फ़ोन पर | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | लाइसेंस और श्रेय | Licences and credit | OK |
| 498 | creditsIdentifier | Plant identification | पौधों की पहचान | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | ऑफ़लाइन पहचान Imageomics Institute द्वारा MIT लाइसेंस के तहत जारी BioCLIP 2 का उपयोग करती है और ONNX Runtime (MIT) पर चलती है। | Offline identification uses BioCLIP 2 released by Imageomics Institute under MIT, runs on ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | फ़ॉन्ट और आइकन | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | Fraunces और Inter फ़ॉन्ट (SIL Open Font License)। Phosphor Icons (MIT)। | Fraunces and Inter fonts (SIL OFL). Phosphor Icons (MIT). | OK |
| 502 | creditsGuide | Care guide | देखभाल गाइड | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | देखभाल गाइड और लक्षण जाँच GrowLog के लिए लिखा गया सामान्य मार्गदर्शन है। यह विशेषज्ञ की सलाह का विकल्प नहीं है। | Care guide and symptom check are general guidance written for GrowLog, not a substitute for expert. | OK |
| 504 | openSourceLicences | Open-source licences | ओपन-सोर्स लाइसेंस | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | खाली जगह पर्याप्त नहीं है। ऑफ़लाइन मॉडल को लगभग {size} MB खाली जगह चाहिए। | Not enough space. Offline model needs about {size} MB. | OK |
| 506 | storageSection | Storage | स्टोरेज | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | अस्थायी और अनुपयोगी फ़ाइलें | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | {size} खाली किया जा सकता है | {size} can be freed | OK |
| 509 | storageNothing | Nothing to clear | साफ़ करने के लिए कुछ नहीं | Nothing to clear | OK |
| 510 | storageClear | Clear | साफ़ करें | Clear | OK |
| 511 | storageCleared | Cleared {size} | {size} खाली किया गया | {size} freed | OK |
| 512 | privacyChoices | Privacy choices | गोपनीयता विकल्प | Privacy options | OK |
| 513 | rateGrowLog | Rate GrowLog | GrowLog को रेटिंग दें | Rate GrowLog | OK |

## Symptom Checker labels (59, all OK)

| English | Hindi |
|---|---|
| Leaves | पत्तियाँ |
| Stems | तने |
| Roots or soil | जड़ें या मिट्टी |
| Whole plant | पूरा पौधा |
| Flowers | फूल |
| Yellowing leaves | पत्तियाँ पीली पड़ना |
| Brown tips or edges | भूरे सिरे या किनारे |
| Brown spots | भूरे धब्बे |
| Black spots | काले धब्बे |
| Wilting or drooping | मुरझाना या झुकना |
| White powdery coating | सफ़ेद पाउडर जैसी परत |
| White cotton-like fluff | सफ़ेद रुई जैसे गुच्छे |
| Sticky residue | चिपचिपा पदार्थ |
| Black film that wipes off | काली परत जो पोंछने पर निकल जाती है |
| Fine webbing | बारीक जाले |
| Visible insects | दिखाई देने वाले कीड़े |
| Tiny flies | छोटी-छोटी मक्खियाँ |
| Holes or chewed leaves | छेद या कुतरी हुई पत्तियाँ |
| Long, stretched growth | लंबी और खिंची हुई बढ़त |
| Curling or distorted leaves | मुड़ी या बिगड़ी हुई पत्तियाँ |
| Mushy or soft base | नरम या गलता हुआ आधार |
| No new growth | कोई नई बढ़त नहीं |
| Pale or bleached patches | फीके या सफ़ेद पड़े हिस्से |
| Small or pale new leaves | नई पत्तियाँ छोटी या फीकी |
| Leaves dropping | पत्तियाँ झड़ना |
| Blister-like bumps under leaves | पत्तियों के नीचे फफोले जैसे उभार |
| Hard brown bumps on stems or leaves | तनों या पत्तियों पर कड़े भूरे उभार |
| Tiny pale dots on leaves | पत्तियों पर छोटे फीके बिंदु |
| White or grey crust on soil or pot | मिट्टी या गमले पर सफ़ेद या स्लेटी परत |
| Grey fuzzy mould | स्लेटी रोएँदार फफूँद |
| Orange or rusty powdery spots | नारंगी या जंग जैसे पाउडर वाले धब्बे |
| Older leaves first | पहले पुरानी पत्तियाँ |
| New leaves first | पहले नई पत्तियाँ |
| Along the edges | किनारों पर |
| Between green veins | हरी नसों के बीच |
| Patchy, in spots | जगह-जगह धब्बों में |
| Even across the plant | पूरे पौधे पर एक समान |
| Soil stays wet for days | मिट्टी कई दिन गीली रहती है |
| Soil is bone dry for long periods | मिट्टी लंबे समय तक बिल्कुल सूखी रहती है |
| Watering is irregular | पानी देना अनियमित है |
| Pot has no drainage hole | गमले में पानी निकलने का छेद नहीं है |
| Soil is hard or water runs straight through | मिट्टी सख़्त है या पानी सीधे निकल जाता है |
| Roots circle the pot or poke out the holes | जड़ें गमले में गोल घूमती हैं या छेदों से बाहर निकलती हैं |
| Low light spot | कम रोशनी वाली जगह |
| Strong direct sun | तेज़ सीधी धूप |
| Near a heater or very hot spot | हीटर के पास या बहुत गर्म जगह |
| Cold window or draft | ठंडी खिड़की या हवा का झोंका |
| Very dry air | बहुत सूखी हवा |
| Humid with little air movement | नमी ज़्यादा और हवा कम |
| Hard or chlorinated tap water | कठोर या क्लोरीन वाला नल का पानी |
| Not fed for six months or more | छह महीने या उससे ज़्यादा से खाद नहीं दी |
| Fed heavily or often | बहुत ज़्यादा या बार-बार खाद दी |
| Moved to a new spot recently | हाल ही में नई जगह रखा गया |
| Repotted recently | हाल ही में गमला बदला |
| Bought recently | हाल ही में ख़रीदा |
| Winter or cool season | सर्दी या ठंडा मौसम |
| Plant just finished flowering | अभी फूल खिलना ख़त्म हुआ |
| A nearby plant has pests | पास के पौधे में कीट हैं |
| Otherwise growing well | बाक़ी पौधा अच्छा बढ़ रहा है |

## Symptom Checker problems (41; 2 flagged, quantities match)

- root_rot, "when to worry": WRONG MEANING. "तो पौधा न बचे" has lost "may". Proposed: "तो पौधा शायद न बचे।"
- powdery_mildew, step 4: UNCLEAR. It says to sprinkle baking soda in water. Proposed: "एक लीटर पानी में 1 छोटा चम्मच बेकिंग सोडा घोलकर छिड़कें".

| Problem | Hindi (all fields) | Back-translation (condensed) |
|---|---|---|
| overwatering | ज़्यादा पानी देना / मिट्टी गीली रहती है, इसलिए जड़ों को पर्याप्त हवा नहीं मिलती। / उँगली को मिट्टी में 3 से 5 सेमी डालें। अगर अब भी गीली है तो पानी देने से पहले रुकें। / ऊपर के कुछ सेंटीमीटर सूखने तक पानी देना बंद करें। ; देखें कि पानी गमले से निकल रहा है और प्लेट खाली करें। ; अगर पूरी मिट्टी भीगी है, तो पौधे को हवादार और उजली जगह रखें ताकि जल्दी सूखे। / ऊपर की मिट्टी छूने पर सूखी लगे तभी पानी दें, और छेद वाला गमला इस्तेमाल करें। / अगर आधार नरम हो जाए या बदबू आए, तो इसे जड़ गलन की तरह मानें। | Overwatering: wet soil, no air; finger 3–5 cm; stop till top dry; drain; airy bright spot; holed pot; soft/smelly: treat as root rot. |
| underwatering | कम पानी देना / पौधे को उसकी ज़रूरत के हिसाब से पर्याप्त पानी नहीं मिल रहा। / गमले को उठाकर देखें: हल्का गमला और अंदर तक सूखी मिट्टी का मतलब है कि पौधा प्यासा है। / धीरे-धीरे पानी दें जब तक नीचे से न निकले, फिर प्लेट खाली करें। ; अगर मिट्टी गमले के किनारे से सिकुड़ गई है, तो गमले को 20 से 30 मिनट नीचे से पानी में रखें। ; कुछ दिन बाद फिर जाँचें और एक नियमित क्रम बनाएँ। / मिट्टी को नियमित जाँचें और थोड़ा-थोड़ा देने के बजाय भरपूर पानी दें। / अगर कुछ हफ़्ते नियमित पानी के बाद भी पत्तियाँ सूखी रहें, तो जड़ें ख़राब हो सकती हैं। | Underwatering: light pot; water till out; bottom soak 20–30 min; water plenty; still dry: roots damaged. |
| inconsistent_watering | अनियमित पानी / बहुत गीली और बहुत सूखी मिट्टी के बीच बदलाव जड़ों पर दबाव डालता है। / याद करें: क्या मिट्टी एक से ज़्यादा बार भीगी से बिल्कुल सूखी हुई है? / एक सरल दिनचर्या चुनें: हर हफ़्ते एक ही दिन मिट्टी जाँचें। ; हर बार अच्छी तरह पानी दें, फिर अगली बार से पहले ऊपर की परत सूखने दें। ; दिनचर्या स्थिर होने पर बहुत ख़राब पत्तियाँ काट दें। / सिर्फ़ कैलेंडर नहीं, मिट्टी की जाँच के आधार पर पानी दें। / अगर स्थिर दिनचर्या के बाद भी नई पत्तियाँ ख़राब आएँ, तो रोशनी और जड़ें जाँचें। | Irregular: swings; same weekday; water well; trim; soil test; else light, roots. |
| root_rot | जड़ गलन / जड़ें गीली रहकर मर जाती हैं और नरम हो जाती हैं, इसलिए पौधा पानी नहीं पी पाता। / पौधे को गमले से निकालें। स्वस्थ जड़ें मज़बूत और हल्के रंग की होती हैं। सड़ी जड़ें भूरी या काली, गली हुई और खट्टी गंध वाली होती हैं। / पौधा निकालें और साफ़ कैंची से सारी नरम, काली जड़ें काट दें। ; ताज़ी, अच्छी जल निकासी वाली मिट्टी में छेद वाले साफ़ गमले में दोबारा लगाएँ। ; इसके बाद हल्का पानी दें और पौधे को तेज़, अप्रत्यक्ष रोशनी में रखें। / अच्छी जल निकासी वाली मिट्टी इस्तेमाल करें और गमले को कभी पानी में खड़ा न छोड़ें। / अगर आधी से ज़्यादा जड़ें ख़त्म हैं या तने का आधार गल गया है, तो पौधा न बचे। हो सके तो स्वस्थ तनों से कलम ले लें। | Root rot: unpot; brown/black sour; cut, draining mix; bright indirect; over half gone: "the plant should not survive" (the word "may" is missing); take cuttings. |
| edema | एडिमा (पानी के फफोले) / जड़ें उससे ज़्यादा पानी सोखती हैं जितना पत्तियाँ छोड़ पाती हैं, इसलिए कोशिकाएँ छोटे उभारों में फूल जाती हैं। / पत्तियों के नीचे छोटे फफोले जैसे उभार देखें, जो भूरे और कॉर्क जैसे हो सकते हैं। / कम बार पानी दें और पानी के बीच मिट्टी को थोड़ा ज़्यादा सूखने दें। ; पौधे को ज़्यादा रोशनी और हवा दें। ; जब तक पत्ती पूरी तरह ख़राब न हो, उसे न हटाएँ। मौजूदा उभार ठीक नहीं होंगे। / जब हवा ठंडी और नम हो तब पानी देने से बचें, और पौधे को अच्छी रोशनी में रखें। / अगर उभारों के साथ तने या पत्तियाँ नरम भी हों, तो जड़ों में गलन जाँचें। | Edema: bumps; water less; light, air; keep leaves; soft: roots. |
| tap_water_burn | नल के पानी के खनिज या क्लोरीन से जलन / नल के पानी के लवण या क्लोरीन जमा होकर पत्तियों के सिरे जला देते हैं। / मिट्टी या गमले के किनारे पर सफ़ेद परत और भूरे, सूखे सिरे देखें। / नल का पानी इस्तेमाल से पहले रात भर रखें, या बारिश या फ़िल्टर किया पानी लें। ; हर कुछ महीनों में मिट्टी को खूब पानी से धोएँ ताकि लवण बह जाएँ। ; चाहें तो साफ़ कैंची से भूरे सिरे काट दें। वे दोबारा हरे नहीं होंगे। / हो सके तो नरम पानी इस्तेमाल करें और कभी-कभी गमले को धोएँ। / अगर नुक़सान फैलता रहे, तो नमी और खाद भी जाँचें। | Mineral/chlorine: white crust; stand overnight; flush; trim; else humidity, feed. |
| low_humidity | कम नमी / सूखी हवा पत्तियों के किनारों से नमी पौधे के भर पाने से तेज़ खींच लेती है। / कई पत्तियों पर भूरे, कुरकुरे सिरे, ख़ासकर हीटिंग वाली सर्दियों में, सूखी हवा का संकेत हैं। / पौधे को हीटर, वेंट और हवा के झोंकों से दूर रखें। ; पौधों को साथ रखें या ह्यूमिडिफ़ायर इस्तेमाल करें। ; पानी देना नियमित रखें। छिड़काव से बहुत कम फ़ायदा होता है और धब्बे पड़ सकते हैं। / नमी पसंद पौधों को रेडिएटर और एयर कंडीशनर से दूर रखें। / अगर नियमित देखभाल के बाद भी पूरा पौधा सूखे, तो मकड़ी जैसे कीट जाँचें। | Dry air: crisp tips; away from heaters; humidifier; misting little; else mites. |
| too_little_light | कम रोशनी / पौधा खिंच रहा है और धीमा पड़ रहा है क्योंकि उसे पर्याप्त रोशनी नहीं मिल रही। / नई और पुरानी बढ़त की तुलना करें। पत्तियों के बीच लंबे अंतराल और छोटी, फीकी नई पत्तियाँ कम रोशनी बताती हैं। / पौधे को ज़्यादा उजली जगह पर रखें, बेहतर होगा अप्रत्यक्ष रोशनी वाली खिड़की के पास। ; समान बढ़त के लिए हर एक-दो हफ़्ते में गमला घुमाएँ। ; बसंत में लंबे, नंगे तनों को छाँट दें ताकि पौधा घना हो। / पौधे को अपने कमरे की रोशनी के अनुसार चुनें, या ग्रो लाइट लगाएँ। / अगर उजली जगह पर भी पौधा बिगड़ता रहे, तो पानी और जड़ें जाँचें। | Low light: stretches; brighter; turn; prune spring; grow light. |
| too_much_light | बहुत ज़्यादा सीधी रोशनी (धूप से जलन) / तेज़ धूप पत्ती के ऊतक जला देती है और फीके या भूरे धब्बे छोड़ती है। / नुक़सान खिड़की की ओर वाले हिस्से पर होता है और सूखा या फीका होता है। / पौधे को खिड़की से पीछे हटाएँ या पतले पर्दे से रोशनी छान लें। ; स्वस्थ पत्तियाँ न काटें। सिर्फ़ बहुत जली हुई हटाएँ। ; ज़्यादा धूप में रखना हो तो रोशनी धीरे-धीरे बढ़ाएँ। / एक-दो हफ़्ते में धीरे-धीरे ज़्यादा रोशनी की आदत डालें। / अगर नई पत्तियाँ भी जलें, तो वह जगह बहुत तेज़ है और पौधे को हटाना चाहिए। | Sunburn: window side; curtain; remove badly burnt; 1–2 weeks. |
| light_change | रोशनी में अचानक बदलाव / बहुत अलग जगह पर ले जाने से पौधा ढलते समय पत्तियाँ गिरा सकता है या पीला पड़ सकता है। / क्या पौधा हाल ही में किसी दूसरे कमरे या खिड़की पर गया है, या मौसम के साथ रोशनी बदली है? / उसे नई जगह पर ही रहने दें और कुछ हफ़्ते दोबारा न हिलाएँ। ; पानी देना नियमित रखें। ; ढलने के दौरान कुछ पत्तियाँ गिरने की उम्मीद रखें। / जहाँ संभव हो पौधों को धीरे-धीरे बदलें। / अगर चार से छह हफ़्ते बाद भी गिरावट जारी रहे, तो दूसरे कारण जाँचें। | Light change: moved; leave weeks; 4–6 weeks then other causes. |
| cold_draft | ठंड या हवा के झोंके से नुक़सान / ठंडी हवा से पत्ती की कोशिकाएँ ढह जाती हैं और गहरे, गीले जैसे दिखने वाले धब्बे बनते हैं। / जाँचें कि पौधा ठंडे शीशे से सटा है, दरवाज़े के पास है या हवा के झोंके में है। / उसे ठंडे शीशे और झोंकों से दूर करें। ; उसे लगभग 12 से 15 °C से ऊपर रखें, जब तक कि वह ठंड पसंद न करे। ; बहुत ख़राब पत्तियाँ काट दें। / उष्णकटिबंधीय पौधों को गर्म रखें और ठंड में खुली खिड़कियों से दूर रखें। / अगर तना नरम या काला हो जाए, तो इसे तना गलन की तरह मानें। | Cold: wet-like dark patches; above 12–15 °C; soft/black: stem rot. |
| heat_stress | गर्मी का तनाव / ऊँचा तापमान पौधे को सुखा देता है और मुरझाना और जलन पैदा करता है। / जाँचें कि पौधा हीटर, रेडिएटर या बहुत गर्म खिड़की की सिल के पास तो नहीं है। / उसे ज़्यादा ठंडी, छायादार जगह पर ले जाएँ। ; मिट्टी जाँचें और सूखी हो तो पानी दें। ; उसे गर्म हवा के वेंट से दूर रखें। / बहुत गर्म जगहों से बचें और गर्मियों में पौधों को खिड़की से थोड़ा दूर रखें। / अगर हटाने के बाद भी पत्तियाँ कुरकुरी रहें, तो कीट और जड़ें जाँचें। | Heat: heater; shade; water if dry; else pests. |
| nitrogen_deficiency | नाइट्रोजन की कमी / पौधे में नाइट्रोजन कम है, इसलिए पुरानी पत्तियाँ फीकी पड़ती हैं क्योंकि वह पोषक तत्व नई बढ़त की ओर भेजता है। / पुरानी पत्तियाँ समान रूप से पीली पड़ना, धीमी बढ़त और आख़िरी खाद के बाद लंबा समय देखें। / इनडोर पौधों की संतुलित खाद पैकेट की आधी मात्रा में दें। ; खाद सिर्फ़ बढ़त के मौसम में दें, आमतौर पर बसंत और गर्मी में। ; सूखे या तनावग्रस्त पौधे को खाद न दें। पहले पानी दें। / बढ़त के दौरान नियमित और हल्की मात्रा में खाद दें। / अगर कुछ बार खाद के बाद भी पीलापन रहे, तो जड़ें, रोशनी और पानी जाँचें। | Nitrogen: old leaves even yellow; half dose; growth season; water first. |
| magnesium_deficiency | मैग्नीशियम की कमी / पुरानी पत्तियाँ नसों के बीच पीली पड़ती हैं जबकि नसें हरी रहती हैं। / पुरानी पत्तियों में हरी नसें और उनके बीच पीला रंग देखें। / सूक्ष्म पोषक तत्वों वाली संतुलित खाद आधी मात्रा में दें। ; जाँचें कि पानी और जल निकासी सामान्य हैं। ख़राब जड़ें पोषक तत्व नहीं सोखतीं। ; जब तक पक्का न हो कि मैग्नीशियम की कमी है, एप्सम नमक न डालें। / बढ़त के मौसम में पूरी खाद इस्तेमाल करें। / अगर यह तेज़ी से कई पत्तियों में फैले, तो जड़ें और पानी जाँचें। | Magnesium: green veins; half dose micro; no Epsom unless sure. |
| iron_deficiency | आयरन की कमी / नई पत्तियाँ हरी नसों के बीच पीली पड़ती हैं क्योंकि पौधे को आयरन उपलब्ध नहीं होता। / नई पत्तियों में पीला ऊतक और हरी नसें देखें। / बताई गई मात्रा में चीलेटेड आयरन वाली खाद इस्तेमाल करें। ; देखें कि मिट्टी में जलभराव न हो, क्योंकि गीली जड़ें आयरन का सोखना रोकती हैं। ; अगर नल का पानी बहुत कठोर है, तो नरम पानी इस्तेमाल करें। / ज़्यादा पानी और बहुत कठोर पानी से बचें। / अगर पानी और खाद सुधारने के बाद भी नई पत्तियाँ पीली रहें, तो जड़ें जाँचें। | Iron: new leaves; chelated label dose; softer water. |
| fertiliser_burn | खाद से जलन / ज़्यादा खाद लवण छोड़ती है जो जड़ों और पत्तियों के किनारों को जला देते हैं। / खाद देने के कुछ समय बाद मिट्टी पर सफ़ेद परत और भूरे, कुरकुरे किनारे देखें। / गमले को खूब पानी से तीन-चार बार धोएँ और हर बार पूरा निकलने दें। ; कम से कम दो महीने खाद देना बंद रखें। ; ऊपर की परत हटाएँ और अगर मोटी हो तो उसे ताज़ी मिट्टी से बदल दें। / आधी मात्रा में, सिर्फ़ बढ़त के मौसम में और नम मिट्टी में खाद दें। / अगर धोने के बाद भी जड़ें गहरी और नरम दिखें, तो जड़ों का नुक़सान जाँचें। | Fertiliser burn: flush 3–4; stop 2 months; half dose moist. |
| rootbound | जड़ों से भरा गमला / जड़ों ने गमला भर दिया है और अब वे पर्याप्त पानी और पोषक तत्व नहीं सोख पातीं। / पौधे को गमले से निकालें। बाहर की ओर घूमती जड़ों की घनी परत का मतलब है कि वह जड़ों से भरा है। / एक साइज़ बड़े गमले (2 से 5 सेमी चौड़े) में ताज़ी मिट्टी के साथ दोबारा लगाएँ। ; दोबारा लगाने से पहले बाहरी जड़ों को हल्के से ढीला करें। ; इसके बाद अच्छी तरह पानी दें और एक हफ़्ते तेज़ धूप से दूर रखें। / बढ़त के हिसाब से हर एक-दो साल में बसंत में गमला बदलें। / अगर गमला बदलने के बाद पौधा बिगड़े, तो जड़ गलन जाँचें। | Root-bound: 2–5 cm wider; loosen; no strong sun a week; 1–2 years. |
| compacted_soil | कसी हुई मिट्टी / पुरानी या भारी मिट्टी कस जाती है, इसलिए पानी ठहरता है या जड़ों के पास से निकल जाता है। / पानी दें और देखें। अगर पानी ऊपर जमा हो या एक झटके में नीचे से निकले, तो मिट्टी कसी है। / ऊपर की मिट्टी को एक सींक से हल्के से ढीला करें। ; परलाइट या छाल मिली ताज़ी, हवादार मिट्टी में दोबारा लगाएँ। ; पानी धीरे-धीरे और कई चरणों में दें ताकि वह सोख सके। / हर एक-दो साल में मिट्टी बदलें। / अगर गमला बदलने के बाद भी पौधा मुरझाता रहे, तो जड़ें जाँचें। | Compacted: skewer; perlite/bark; stages; 1–2 years. |
| poor_drainage | ख़राब जल निकासी / पानी गमले से बाहर नहीं निकल पाता, इसलिए जड़ें पानी में रहती हैं। / जाँचें कि गमले में निकासी के छेद हैं और प्लेट खाली है। / पौधे को छेद वाले गमले में रखें, या उगाने वाले गमले को सजावटी गमले के अंदर रखें। ; अच्छी जल निकासी वाली मिट्टी इस्तेमाल करें। ; पानी देने के बाद प्लेट का पानी खाली करें। / हमेशा निकासी के छेद वाला गमला इस्तेमाल करें। / अगर मिट्टी से बदबू आए या आधार नरम हो, तो जड़ गलन जाँचें। | Poor drainage: holes; grow pot in cover; smell: rot. |
| mineral_crust | मिट्टी पर खनिज परत / पानी और खाद के लवण सफ़ेद या स्लेटी परत के रूप में जमा हो जाते हैं। / मिट्टी या गमले के किनारे पर सख़्त सफ़ेद या स्लेटी परत देखें। / परत खुरच दें और ऊपर की 2 सेमी मिट्टी बदल दें। ; गमले को पानी से धोएँ जब तक साफ़ पानी न निकले। ; हो सके तो नरम पानी इस्तेमाल करें। / कभी-कभी धोएँ और ज़्यादा खाद देने से बचें। / अगर पत्तियों के सिरे भूरे होते रहें, तो ताज़ी मिट्टी में दोबारा लगाएँ। | Crust: scrape 2 cm; flush; repot. |
| spider_mites | मकड़ी जैसे कीट (स्पाइडर माइट) / बारीक कीट रस चूसते हैं और फीके बिंदु व बारीक जाले छोड़ते हैं। / पत्ती के नीचे सफ़ेद काग़ज़ रखकर हल्के से थपथपाएँ। चलते हुए बारीक बिंदु या जाले माइट्स का संकेत हैं। / पौधे को दूसरों से अलग करें। ; पत्तियों को आगे-पीछे से गीले कपड़े से पोंछें, या पौधे को शावर में धो दें। ; हल्के साबुन का घोल (एक लीटर पानी में हल्के तरल साबुन की कुछ बूँदें) छिड़कें, पहले एक पत्ती पर आज़माएँ, और कुछ हफ़्ते हर 5 से 7 दिन में दोहराएँ। ; नमी बढ़ाएँ, क्योंकि माइट्स सूखी हवा में पनपते हैं। / पत्तियों के नीचे नियमित जाँचें और बहुत सूखी हवा से बचें। / अगर जाले फैलें या पत्तियाँ पीली पड़कर तेज़ी से गिरें, तो उपचार जारी रखें और पौधे को अलग रखें। | Spider mites: white paper; isolate; wipe/shower; soap drops per litre, 5–7 days; humidity. |
| mealybugs | मीलीबग / सफ़ेद रोएँ से ढके छोटे, नरम कीट रस चूसते हैं, अक्सर पत्तियों के जोड़ों में। / पत्तियों के जोड़ों और तनों पर सफ़ेद रुई जैसे गुच्छे देखें। / पौधे को अलग करें। ; हर कीट को रबिंग अल्कोहल में भिगोए रुई के फाहे से छुएँ (पहले एक पत्ती पर आज़माएँ)। ; पौधे को हल्के साबुन के घोल से पोंछें और कई हफ़्ते हर हफ़्ते दोहराएँ। / नए पौधों को दूसरों के पास रखने से पहले जाँचें। / अगर वे जड़ों तक पहुँच जाएँ (मिट्टी में सफ़ेद रोएँ), तो गमला बदलें और मिट्टी का उपचार करें। | Mealybugs: cotton; rubbing alcohol swab test; soap weekly; roots: repot. |
| scale | स्केल कीट / तनों और पत्तियों पर छोटे, कड़े उभार रस चूसते हैं और चिपचिपा पदार्थ छोड़ते हैं। / तनों या नसों पर भूरे या हल्के भूरे उभार देखें जिन्हें नाखून से खुरचा जा सके। / पौधे को अलग करें। ; स्केल को रबिंग अल्कोहल में भिगोए रुई के फाहे से खुरचें या पोंछें। ; पौधे को हल्के साबुन के घोल से पोंछें और कुछ हफ़्ते हर हफ़्ते दोहराएँ। / ख़रीदते या गमला बदलते समय तने और पत्तियों के नीचे जाँचें। / अगर पौधा बिगड़ता रहे, तो उपचार ज़्यादा समय दोहराएँ और उसे अलग रखें। | Scale: nail; rubbing alcohol; soap weekly. |
| fungus_gnats | फंगस ग्नैट (मिट्टी की मक्खियाँ) / छोटी, गहरी मक्खियाँ लगातार नम मिट्टी में अंडे देती हैं। / मिट्टी के आसपास छोटी गहरी मक्खियाँ देखें, ख़ासकर पानी देने के बाद। / पानी के बीच ऊपर की 3 से 5 सेमी मिट्टी सूखने दें। ; वयस्क मक्खियों को पकड़ने के लिए पीले चिपचिपे जाल इस्तेमाल करें। ; मिट्टी के ऊपर रेत या कंकड़ की पतली परत बिछाएँ। / मिट्टी को लगातार गीली रखने से बचें। / अगर पौधे भी मुरझाएँ, तो जड़ों में गलन जाँचें। | Fungus gnats: dry 3–5 cm; yellow traps; sand/gravel. |
| thrips | थ्रिप्स / पतले, बारीक कीट पत्तियाँ खुरचते हैं और चाँदी जैसी धारियाँ और बिगड़ी हुई बढ़त छोड़ते हैं। / पत्ती को सफ़ेद काग़ज़ के ऊपर थपथपाएँ। थ्रिप्स चलते हुए बारीक गहरे तिनकों जैसे दिखते हैं। / पौधे को अलग करें। ; पत्तियाँ पोंछें और हल्के साबुन का घोल छिड़कें। ; कई हफ़्ते हर 5 से 7 दिन में दोहराएँ। / नए पौधे और फूल अंदर लाने से पहले जाँचें। / अगर कई हफ़्ते बाद भी नई बढ़त बिगड़ी रहे, तो उपचार जारी रखें। | Thrips: silver lines; paper; soap 5–7 days. |
| aphids | एफिड (माहू) / नरम कीट नई बढ़त पर झुंड बनाते हैं और रस चूसते हैं। / नरम नई टहनियों और कलियों को देखें: छोटे हरे, काले या भूरे झुंड। / पौधे को धो दें या एफिड पोंछ दें। ; हल्के साबुन का घोल छिड़कें। ; जब तक वे ख़त्म न हों, हर कुछ दिन में दोहराएँ। / नरम नई बढ़त को नियमित जाँचें। / अगर वे जल्दी लौट आएँ, तो पौधे को अलग करें और उपचार जारी रखें। | Aphids: shoots; rinse, soap, every few days. |
| whiteflies | सफ़ेद मक्खी / छोटे सफ़ेद कीट पौधे को छेड़ने पर उड़ जाते हैं। / पौधे को हल्के से हिलाएँ। छोटी सफ़ेद मक्खियों का बादल सफ़ेद मक्खी का संकेत है। / पौधे को अलग करें। ; वयस्कों के लिए पीले चिपचिपे जाल इस्तेमाल करें। ; पत्तियों के नीचे पोंछें और हर 5 से 7 दिन में हल्के साबुन का घोल छिड़कें। / पत्तियों के नीचे नियमित जाँचें। / अगर संक्रमण बना रहे, तो कई हफ़्ते उपचार दोहराएँ। | Whiteflies: shake; traps; undersides 5–7 days. |
| chewing_pests | कुतरने वाले कीट (इल्लियाँ, स्लग, भृंग) / बड़े कीट पत्तियों में छेद या फटे किनारे कुतर देते हैं। / पत्तियों के नीचे और मिट्टी में, बेहतर होगा शाम को, इल्लियाँ, स्लग, घोंघे या भृंग देखें। चिपचिपी लकीरें संकेत हैं। / कीटों को हाथ से चुनें और पौधे से दूर ले जाएँ। ; पास के पौधे जाँचें, ख़ासकर बाहर वाले या हाल में अंदर लाए गए। ; बहुत ख़राब पत्तियाँ हटा दें। / बाहर रखे पौधों को वापस लाने से पहले जाँचें। / अगर दिखने वाले कीट हटाने के बाद भी नुक़सान जारी रहे, तो रात में फिर देखें। | Chewing pests: evening; hand; neighbours; night. |
| powdery_mildew | पाउडरी मिल्ड्यू / एक फफूँद पत्तियों पर सफ़ेद पाउडर जैसी परत बनाती है। / पाउडर पोंछने पर निकल जाता है और पत्ती की ऊपरी सतह पर दिखता है। / पौधे को अलग करें। ; बहुत प्रभावित पत्तियाँ हटाएँ। ; हवा का संचार सुधारें और पत्तियों को सूखा रखें। ; एक लीटर पानी में 1 छोटा चम्मच बेकिंग सोडा छिड़कें (पहले एक पत्ती पर आज़माएँ), या पाउडरी मिल्ड्यू के लिए बताया उत्पाद इस्तेमाल करें। / पौधों के बीच जगह रखें और पत्तियाँ गीली करने से बचें। / अगर यह बार-बार लौटे, तो ज़्यादा समय उपचार करें और नमी घटाएँ। | Powdery mildew: wipes off; "sprinkle 1 tsp baking soda in a litre of water" (does not say dissolve and spray); or labelled product. |
| fungal_leaf_spot | फफूँद से पत्ती के धब्बे / फफूँद भूरे या काले धब्बे बनाती है, अक्सर गहरे घेरे या पीले घेरे के साथ। / देखें कि धब्बों के किनारे साफ़ हैं या पीला घेरा है और वे गीली पत्तियों के बाद आते हैं। / बहुत धब्बे वाली पत्तियाँ हटाएँ। ; पत्तियाँ गीली करने से बचें और हवा का संचार सुधारें। ; शाम को पानी न दें। / पत्तियों पर नहीं, मिट्टी में पानी दें। / अगर धब्बे नई पत्तियों में तेज़ी से फैलें, तो उपचार जारी रखें और पौधे को अलग करें। | Fungal spots: halo; remove; no evening watering; water soil. |
| bacterial_leaf_spot | बैक्टीरिया से पत्ती के धब्बे / पीले घेरे वाले, पानी भरे जैसे कोणीय धब्बे बैक्टीरियल संक्रमण का संकेत हैं। / ऐसे धब्बे देखें जो गीले या चिकने लगें और नसों से बँधे हों। / प्रभावित पत्तियाँ हटाकर फेंकें, खाद के ढेर में नहीं। ; पत्तियाँ सूखी रखें और बाद में हाथ और औज़ार धोएँ। ; पौधे को अलग करें। / मिट्टी में पानी दें और छींटों से बचें। / अगर यह तेज़ी से फैले, तो दूसरों को बचाने के लिए पौधा फेंकने पर विचार करें। | Bacterial spots: angular; not compost; wash; consider discarding. |
| grey_mould | स्लेटी फफूँद (बोट्राइटिस) / नम और ठहरी हवा में मृत या ख़राब ऊतक पर स्लेटी, रोएँदार फफूँद उगती है। / फूलों, मरी पत्तियों या तनों पर स्लेटी रोएँ देखें। / प्रभावित हिस्से हटाकर फेंक दें। ; हवा का संचार बढ़ाएँ और नमी घटाएँ। ; मरी पत्तियाँ और फूल नियमित हटाएँ। / मृत सामग्री हटाएँ और पौधे को हवा दें। / अगर यह स्वस्थ तनों पर फैले, तो पौधे को अलग करें। | Grey mould: fuzz; remove; air; isolate. |
| rust | रस्ट (गेरुई) / एक फफूँद नारंगी या जंग जैसे पाउडर वाले धब्बे बनाती है, अक्सर पत्तियों के नीचे। / किसी धब्बे को हल्के से रगड़ें। उँगली पर नारंगी पाउडर रस्ट का संकेत है। / प्रभावित पत्तियाँ हटाएँ। ; पत्तियाँ सूखी रखें और हवा का संचार सुधारें। ; पौधे को अलग करें। / मिट्टी में पानी दें और पत्तियाँ सूखी रखें। / अगर यह फैलता रहे, तो उपचार जारी रखें और पौधे को अलग रखें। | Rust: orange powder; remove; dry; isolate. |
| anthracnose | एन्थ्रेक्नोज़ / एक फफूँद रोग जो गहरे, धँसे धब्बे और सिरों व किनारों से शुरू होकर सूखा भूरापन पैदा करता है। / किनारे वाले गहरे, थोड़े धँसे धब्बे और किनारों से फैलता भूरापन देखें। / प्रभावित पत्तियाँ हटाएँ। ; पत्तियाँ सूखी रखें और हवा का संचार सुधारें। ; पौधों को ठूँस-ठूँसकर न रखें। / पत्तियाँ गीली करने से बचें और पौधों के बीच जगह रखें। / अगर यह फैले, तो पौधे को अलग करें। | Anthracnose: sunken; remove; don't crowd. |
| stem_rot | तना गलन / आधार या तना नरम और गहरा हो जाता है, अक्सर गीली और ठंडी परिस्थितियों से। / तने के आधार को हल्के से दबाएँ। अगर वह नरम, गला हुआ या काला है, तो सड़ रहा है। / साफ़ कैंची से सड़न के ऊपर स्वस्थ हरे ऊतक में काटें। ; हो सके तो स्वस्थ कलमों को पानी या ताज़ी मिट्टी में जड़ दिलाएँ। ; सड़े हिस्से फेंकें और दोबारा इस्तेमाल से पहले गमला साफ़ करें। / ज़्यादा पानी न दें और ठंडी, गीली स्थिति से बचें। / अगर सड़न मुख्य तने तक पहुँचे, तो पौधा शायद न बचे। कुछ कलमें बचा लें। | Stem rot: cut above; root cuttings; may not survive. |
| sooty_mould | सूटी मोल्ड (कालिख फफूँद) / रस चूसने वाले कीटों के छोड़े चिपचिपे हनीड्यू पर काली परत उग आती है। / पत्ती को गीले कपड़े से पोंछें। अगर काली परत निकले और पत्ती चिपचिपी हो, तो यह सूटी मोल्ड है। / परत को गीले कपड़े से पोंछ दें। ; हनीड्यू बनाने वाले कीट, जैसे एफिड, स्केल या मीलीबग, ढूँढें और उनका उपचार करें। ; पत्तियाँ साफ़ रखें। / पहले कीटों का उपचार करें। फफूँद उन्हीं के पीछे आती है। / अगर परत लौट आए, तो कीट अब भी मौजूद हैं। | Sooty mould: wipes; treat aphids, scale, mealybugs. |
| old_leaf_drop | पुरानी पत्तियों का सामान्य झड़ना / पौधे समय के साथ अपनी सबसे पुरानी पत्तियाँ गिरा देते हैं। / क्या सिर्फ़ नीचे की एक-दो पत्तियाँ हैं, जबकि बाक़ी पौधा स्वस्थ दिखता है? / कोई कार्रवाई ज़रूरी नहीं। सफ़ाई के लिए गिरी पत्तियाँ हटा दें। ; अपनी सामान्य देखभाल जारी रखें। / रोकथाम की ज़रूरत नहीं। यह बढ़त का हिस्सा है। / अगर एक साथ बहुत पत्तियाँ गिरें, तो पानी और रोशनी जाँचें। | Old leaf drop: one or two; nothing; many: water, light. |
| dormancy | सर्दियों की निष्क्रियता / जब दिन छोटे और ठंडे होते हैं, तो कई पौधे बढ़त धीमी या रोक देते हैं। / क्या सर्दी है, और बाक़ी पौधा स्वस्थ है? / कम बार पानी दें और खाद रोक दें। ; पौधे को सबसे उजली जगह पर रखें। ; बसंत में सामान्य देखभाल फिर शुरू करें। / ठंडे मौसम में पानी और खाद कम करें। / अगर पत्तियाँ पीली या नरम पड़ें, तो ज़्यादा पानी जाँचें। | Winter rest: water less, no feed; spring. |
| repot_shock | गमला बदलने का झटका / छेड़ी गई जड़ों को ठीक होने में कुछ हफ़्ते लगते हैं, इसलिए पत्तियाँ झुक या गिर सकती हैं। / क्या पौधे का गमला पिछले महीने में बदला गया था? / मिट्टी को हल्की नम रखें, गीली नहीं। ; दो हफ़्ते पौधे को सीधी धूप से दूर रखें। ; लगभग एक महीने खाद न दें। / जड़ों को सँभालकर छुएँ और बढ़त के मौसम में गमला बदलें। / अगर छह हफ़्ते बाद भी गिरावट जारी रहे, तो जड़ गलन जाँचें। | Repot shock: slightly moist; no sun 2 weeks; no feed a month; 6 weeks: rot. |
| settling_in | ख़रीदने के बाद ढलना / नया घर यानी अलग रोशनी, नमी और तापमान, इसलिए पौधे अक्सर कुछ पत्तियाँ गिरा देते हैं या पीली पड़ती हैं। / क्या पौधा पिछले कुछ हफ़्तों में ख़रीदा या हिलाया गया है? / उसे सही रोशनी वाली स्थिर जगह पर रखें और छोड़ दें। ; मिट्टी सूखने पर ही पानी दें। ; कुछ हफ़्ते गमला बदलने या खाद देने से बचें। / नए पौधों को एक स्थिर जगह और ढलने के लिए कुछ हफ़्ते दें। / अगर एक महीने बाद भी गिरावट जारी रहे, तो कीट और पानी जाँचें। | Settling in: stable spot; water when dry; past a month: pests. |
| flower_fade | फूलों का प्राकृतिक मुरझाना / फूल ख़त्म होने पर मुरझाते और भूरे पड़ते हैं, जो स्वाभाविक है। / क्या पौधे ने हाल ही में फूल खिलना ख़त्म किया है? / मुरझाए फूल और फूल के डंठल हटाएँ। ; अपनी सामान्य देखभाल जारी रखें। ; कुछ पौधे फूलने के बाद थोड़ा आराम करते हैं। / रोकथाम की ज़रूरत नहीं। / अगर पत्तियाँ भी पीली पड़ें या गिरें, तो पानी और रोशनी जाँचें। | Flower fade: remove spent; usual care; rest. |

## Plant names (13 of 107, read against the Latin name, none flagged)

घृतकुमारी = Aloe vera, अरबी = Colocasia esculenta, लेमन ग्रास = Cymbopogon citratus, मनी प्लांट = Epipremnum aureum, गार्डेनिया = Gardenia jasminoides, गुड़हल = Hibiscus rosa-sinensis, लैवेंडर = Lavandula angustifolia, पुदीना = Mentha spicata, बेसिल = Ocimum basilicum, अजमोद = Petroselinum crispum, ऑर्किड = Phalaenopsis, रोज़मेरी = Rosmarinus officinalis, थाइम = Thymus vulgaris

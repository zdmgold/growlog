# Hebrew back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Hebrew, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

Interface strings: 514. Flagged: 15.

| # | Key | English | Hebrew | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | נסו שוב | Try again | OK |
| 2 | errorTitle | Something went wrong | משהו השתבש | Something went wrong | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | אנו מתנצלים על אי הנוחות. אנא הפעילו מחדש את האפליקציה או נסו שוב. | We apologise for the inconvenience. Please restart the app or try again. | OK |
| 4 | today | Today | היום | Today | OK |
| 5 | yesterday | Yesterday | אתמול | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{לפני יום אחד} =2{לפני יומיים} other{לפני {count} ימים}} | One day ago / two days ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{לפני שבוע אחד} =2{לפני שבועיים} other{לפני {count} שבועות}} | One week ago / two weeks ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{לפני חודש אחד} =2{לפני חודשיים} other{לפני {count} חודשים}} | One month ago / two months ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{לפני שנה אחת} =2{לפני שנתיים} other{לפני {count} שנים}} | One year ago / two years ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | לא מתוזמן | Not scheduled | OK |
| 11 | overdue | Overdue | באיחור | Late | OK |
| 12 | tomorrow | Tomorrow | מחר | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | בעוד {count, plural, =1{יום אחד} =2{יומיים} other{{count} ימים}} | In one day / two days / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} היום | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} באיחור | {careType} late | OK |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} בעוד {count, plural, =1{יום אחד} =2{יומיים} other{{count} ימים}} | {careType} in one day / two days / {count} days | OK |
| 17 | careTypeWater | Water | השקיה | Watering | OK |
| 18 | careTypeFertilize | Fertilize | דישון | Fertilising | OK |
| 19 | careTypeMist | Mist | ריסוס | Spraying | OK |
| 20 | careTypeRepot | Repot | החלפת עציץ | Changing pot | OK |
| 21 | careTypePrune | Prune | גיזום | Pruning | OK |
| 22 | careTypeTreat | Treat | ריפוי | Healing | WRONG WORD. "ריפוי" is healing. Proposed: "טיפול". |
| 23 | searchPlants | Search plants | חיפוש צמחים | Search plants | OK |
| 24 | searchHint | Search plants... | חיפוש צמחים… | Search plants… | OK |
| 25 | needsCare | Needs Care | זקוק לטיפול | Needs care | OK |
| 26 | rooms | Rooms | חדרים | Rooms | OK |
| 27 | seeAll | See All | הציגו הכול | Show all | OK |
| 28 | myGarden | My Garden | הגינה שלי | My garden | OK |
| 29 | noPlantsYet | No plants yet | עדיין אין צמחים | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | הקישו על כפתור ה-+ כדי להוסיף את הצמח הראשון שלכם | Tap + to add your first plant | OK |
| 31 | addPlant | Add Plant | הוספת צמח | Add plant | OK |
| 32 | edit | Edit | עריכה | Edit | OK |
| 33 | markAsDead | Mark as Dead | סמנו כמת | Mark as dead | OK |
| 34 | revivePlant | Revive Plant | החייאת הצמח | Revive the plant | OK |
| 35 | sharePhotos | Share Photos | שיתוף תמונות | Share photos | OK |
| 36 | delete | Delete | מחיקה | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | למחוק את הצמח? | Delete the plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | פעולה זו תמחק לצמיתות את {plantName} ואת כל תמונותיו. | This permanently deletes {plantName} and all its photos. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | לא ניתן לבטל פעולה זו. | Can't undo this. | OK |
| 40 | cancel | Cancel | ביטול | Cancel | OK |
| 41 | navGarden | Garden | גינה | Garden | OK |
| 42 | navSchedule | Schedule | לוח זמנים | Schedule | OK |
| 43 | navWishlist | Wishlist | רשימת משאלות | Wish list | OK |
| 44 | navSettings | Settings | הגדרות | Settings | OK |
| 45 | navAddPlant | Add new plant | הוספת צמח חדש | Add new plant | OK |
| 46 | plantNotFound | Plant not found | הצמח לא נמצא | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | צפייה בציר הזמן של הצמיחה | View growth timeline | OK |
| 48 | photos | Photos | תמונות | Photos | OK |
| 49 | addPhoto | Add Photo | הוספת תמונה | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {careType} נרשם עבור {plantName} | {careType} was recorded (masc.) for {plantName} | GENDER. Masculine verb with feminine care words ("השקיה"). Proposed: a form without agreement. |
| 51 | growthTimelineTitle | Growth Timeline | ציר זמן של הצמיחה | Growth timeline | OK |
| 52 | beforeLabel | Before | לפני | Before | OK |
| 53 | afterLabel | After | אחרי | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | גררו את המחוון כדי להשוות את הצמיחה | Drag the slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | הצמיחה של {plantName} — במעקב עם GrowLog | Growth of {plantName}, tracked with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | הוספת צמח | Add plant | OK |
| 57 | plantNameLabel | Plant name * | שם הצמח * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | מין (אופציונלי) | Species (optional) | OK |
| 59 | selectRoom | Select room | בחרו חדר | Choose room | OK |
| 60 | careSchedule | Care Schedule | לוח זמנים לטיפול | Care schedule | OK |
| 61 | waterEvery | Water every | השקיה כל | Water every | OK |
| 62 | fertilizeEvery | Fertilize every | דישון כל | Fertilise every | OK |
| 63 | mistEvery | Mist every | ריסוס כל | Spray every | OK |
| 64 | repotEvery | Repot every | החלפת עציץ כל | Change pot every | OK |
| 65 | pruneEvery | Prune every | גיזום כל | Prune every | OK |
| 66 | treatEvery | Treat every | ריפוי כל | Heal every | WRONG WORD. "ריפוי" is healing. Proposed: "טיפול". |
| 67 | daysSuffix | days | ימים | days | OK |
| 68 | notesLabel | Notes (optional) | הערות (אופציונלי) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | שמירת הצמח | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | שם הצמח הוא שדה חובה | Plant name required | OK |
| 71 | settingsTitle | Settings | הגדרות | Settings | OK |
| 72 | theme | Theme | ערכת נושא | Theme | OK |
| 73 | themeSystem | System | לפי המערכת | By system | OK |
| 74 | themeLight | Light | בהיר | Light | OK |
| 75 | themeDark | Dark | כהה | Dark | OK |
| 76 | notifications | Notifications | התראות | Notifications | OK |
| 77 | backupRestore | Backup & Restore | גיבוי ושחזור | Backup and restore | OK |
| 78 | exportData | Export Data | ייצוא נתונים | Export data | OK |
| 79 | importData | Import Data | ייבוא נתונים | Import data | OK |
| 80 | about | About | אודות | About | OK |
| 81 | version | Version | גרסה | Version | OK |
| 82 | privacyPolicy | Privacy Policy | מדיניות פרטיות | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | תנאי שימוש | Terms of use | OK |
| 84 | support | Support | תמיכה | Support | OK |
| 85 | proFeatures | Pro Features | תכונות Pro | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | שדרוג ל-Pro | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | שחזור רכישות | Restore purchases | OK |
| 88 | adFree | Ad-free experience | חוויה ללא פרסומות | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | זיהוי צמחים ב-AI | AI plant identification | OK |
| 90 | cloudSync | Cloud Sync | סנכרון ענן | Cloud sync | OK |
| 91 | monthly | Monthly | חודשי | Monthly | OK |
| 92 | yearly | Yearly | שנתי | Yearly | OK |
| 93 | roomsTitle | Rooms | חדרים | Rooms | OK |
| 94 | addRoom | Add Room | הוספת חדר | Add room | OK |
| 95 | roomNameLabel | Room name | שם החדר | Room name | OK |
| 96 | save | Save | שמירה | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | למחוק את החדר? | Delete the room? | OK |
| 98 | wishlistTitle | Wishlist | רשימת משאלות | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | צמחים לקנייה | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | אין פריטים ברשימת המשאלות | No items in the wish list | OK |
| 101 | moveToGarden | Move to Garden | העברה לגינה | Move to garden | OK |
| 102 | careScheduleTitle | Care Schedule | לוח זמנים לטיפול | Care schedule | OK |
| 103 | upcoming | Upcoming | קרובים | Upcoming | OK |
| 104 | overdueTab | Overdue | באיחור | Late | OK |
| 105 | all | All | הכול | All | OK |
| 106 | noUpcomingCare | No upcoming care | אין טיפולים קרובים | No upcoming care | OK |
| 107 | noOverdueCare | No overdue care | אין טיפולים באיחור | No late care | OK |
| 108 | noPhotosYet | No photos yet | עדיין אין תמונות | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | הוסיפו מדידות נוספות כדי לראות מגמות | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | צמיחה במהלך {duration} | Growth during {duration} | OK |
| 111 | heightLabel | Height | גובה | Height | OK |
| 112 | leavesLabel | Leaves | עלים | Leaves | OK |
| 113 | undo | Undo | ביטול פעולה | Undo action | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | הצמיחה של הצמח שלי עם GrowLog | My plant's growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | הצמיחה של {plantName} — במעקב עם GrowLog | Growth of {plantName}, tracked with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | גיבוי GrowLog | GrowLog backup | OK |
| 117 | noSchedule | No schedule | אין לוח זמנים | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | כרטיס הצמח {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, {count, plural, =1{צמח אחד} =2{שני צמחים} other{{count} צמחים}} | {roomName}, one plant / two / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | תמונה מתאריך {date} | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | רישום {careType} | Record {careType} | OK |
| 122 | takePhoto | Take Photo | צילום תמונה | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | בחירה מהגלריה | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | הוספת הצמח נכשלה | Adding plant failed | OK |
| 125 | failedToUpdatePlant | Failed to update plant | עדכון הצמח נכשל | Updating plant failed | OK |
| 126 | failedToDeletePlant | Failed to delete plant | מחיקת הצמח נכשלה | Deleting plant failed | OK |
| 127 | failedToLogCare | Failed to log care | רישום הטיפול נכשל | Recording care failed | OK |
| 128 | failedToAddPhoto | Failed to add photo | הוספת התמונה נכשלה | Adding photo failed | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | הוספת המדידה נכשלה | Adding measurement failed | OK |
| 130 | failedToClearData | Failed to clear all data | מחיקת כל הנתונים נכשלה | Deleting all data failed | OK |
| 131 | failedToExportBackup | Failed to export backup | ייצוא הגיבוי נכשל | Exporting backup failed | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | הוסיפו לפחות 2 תמונות כדי לראות את ציר הזמן של הצמיחה | Add at least 2 photos to see the timeline | OK |
| 133 | navHome | Home | בית | Home | OK |
| 134 | scansTab | Scans | סריקות | Scans | OK |
| 135 | scanAPlant | Scan a plant | סריקת צמח | Scan plant | OK |
| 136 | greetingMorning | Good morning | בוקר טוב | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | צהריים טובים | Good afternoon | OK |
| 138 | greetingEvening | Good evening | ערב טוב | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | סרקו או הוסיפו צמח כדי להתחיל את הגינה | Scan or add a plant to start the garden | OK |
| 140 | statusUpToDate | Your garden is up to date | הגינה שלכם מעודכנת | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{צמח אחד זקוק לטיפול היום} =2{שני צמחים זקוקים לטיפול היום} other{{count} צמחים זקוקים לטיפול היום}} | One plant needs care today / two / {count} | OK |
| 142 | headerChangeLanguage | Change language | שינוי שפה | Change language | OK |
| 143 | headerToLight | Switch to light theme | מעבר לעיצוב בהיר | Switch to light design | OK |
| 144 | headerToDark | Switch to dark theme | מעבר לעיצוב כהה | Switch to dark design | OK |
| 145 | heroBadge | PLANT SCAN | סריקת צמחים | Plant scanning | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | כוונו את המצלמה כדי לזהות אותו, לבדוק את בריאותו ולקבל צעדי טיפול. | Point the camera to identify it, check health and get care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | זהו צמח, בדקו את בריאותו והתחילו את תוכנית הטיפול שלו. | Identify a plant, check health and start its care plan. | OK |
| 148 | openCamera | Open camera | פתיחת מצלמה | Open camera | OK |
| 149 | gallery | Gallery | גלריה | Gallery | OK |
| 150 | myScans | My scans | הסריקות שלי | My scans | OK |
| 151 | askPaul | Ask Paul | שאלו את פול | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | הגדרות חיבור AI | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | AI מחובר · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | הוסיפו את מפתח ה-API שלכם | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | נדרש לסריקת צמחים ולצ׳אט | Needed to scan plants and chat | OK |
| 156 | healthHealthy | Healthy | בריא | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | כדאי לעקוב | Worth monitoring | OK |
| 158 | healthAttention | Needs attention | דורש תשומת לב | Requires attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, נסרק {date} | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | למחוק את הסריקה? | Delete the scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | הצמח {name} יוסר מההיסטוריה שלכם. | The plant {name} will be removed from your history. | OK |
| 162 | noScansTitle | No scans yet | עדיין אין סריקות | No scans yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | סרקו צמח ממסך הבית והוא יופיע כאן. | Scan a plant from home and it appears here. | OK |
| 164 | deleteScanTooltip | Delete scan | מחיקת סריקה | Delete scan | OK |
| 165 | plantsTab | Plants | צמחים | Plants | OK |
| 166 | clearSearch | Clear search | ניקוי חיפוש | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | הגינה שלכם ריקה | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | סרקו צמח או הוסיפו אחד ידנית. | Scan a plant or add manually. | OK |
| 169 | noPlantsMatch | No plants match | לא נמצאו צמחים תואמים | No matching plants | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | נסו חיפוש או חדר אחר. | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | לא נמצאה מצלמה בטלפון זה. | No camera on this phone. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | הגישה למצלמה כבויה. אפשרו אותה בהגדרות הטלפון או בחרו תמונה. | Camera access off. Allow in phone settings or pick a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | לא ניתן היה להפעיל את המצלמה. אפשר לבחור תמונה במקום. | Couldn't start camera. You can pick a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | לא ניתן היה לצלם. נסו שוב. | Couldn't take photo. Try again. | OK |
| 175 | closeCamera | Close camera | סגירת מצלמה | Close camera | OK |
| 176 | flashLabel | Flash | פלאש | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | מלאו את המסגרת בעלה או בכל הצמח | Fill frame with a leaf or whole plant | OK |
| 178 | useSystemCamera | Use the phone camera app | שימוש באפליקציית המצלמה של הטלפון | Use phone camera app | OK |
| 179 | todaysCare | Today’s care | הטיפול של היום | Today's care | OK |
| 180 | recentScans | Recent scans | סריקות אחרונות | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | אין צמחים התואמים למסנן זה. | No plants match this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | הצמח {name} נמחק | The plant {name} was deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | צמחים שתוסיפו יופיעו כאן ככרטיסים. | Plants you add appear here as cards. | OK |
| 184 | openPlant | Open plant | פתיחת הצמח | Open the plant | OK |
| 185 | plusMore | +{count} more | +{count} נוספים | +{count} more | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | סימון {careType} כבוצע עבור {plantName} | Mark {careType} as done (masc.) for {plantName} | GENDER. Masculine verb with feminine care words ("השקיה"). Proposed: a form without agreement. |
| 187 | allCaughtUp | All caught up | הכול מעודכן | All up to date | OK |
| 188 | noCareScheduledYet | No care scheduled yet | עדיין לא תוכנן טיפול | No care planned yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | הבא: {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | פתחו צמח והגדירו לוח השקיה כדי לראות כאן משימות. | Open a plant and set watering to see tasks. | OK |
| 191 | dueNow | Due now | לביצוע עכשיו | To do now | OK |
| 192 | dueNowCount | Due now · {count} | לביצוע · {count} | To do · {count} | OK |
| 193 | thisWeek | This week | השבוע | This week | OK |
| 194 | later | Later | מאוחר יותר | Later | OK |
| 195 | nothingComingUp | Nothing coming up | אין משימות קרובות | No upcoming tasks | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | הטיפול המתוכנן לצמחים שלכם יופיע כאן. | Planned care appears here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | סרקו או הוסיפו צמח כדי להתחיל את לוח הטיפול שלו. | Scan or add a plant to start its schedule. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, פתיחת הצמח | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | באיחור של {count, plural, =1{יום אחד} =2{יומיים} other{{count} ימים}} | Late by one day / two / {count} days | OK |
| 200 | speciesNotSet | Species not set | המין לא הוגדר | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | מסנן {name} | Filter {name} | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | לא ניתן היה לשמור. נסו שוב. | Couldn't save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | הוסיפו את מפתח ה-API שלכם כדי לסרוק צמחים. | Add your API key to scan plants. | OK |
| 204 | languageTitle | Language | שפה | Language | OK |
| 205 | phoneDefault | Phone default | ברירת המחדל של הטלפון | Phone default | OK |
| 206 | backLabel | Back | חזרה | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | משהו השתבש בזמן הסריקה. נסו שוב. | Something went wrong scanning. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | הצמח {name} נוסף לגינה שלכם | The plant {name} was added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | לא ניתן היה לשמור את הצמח. נסו שוב. | Couldn't save plant. Try again. | OK |
| 210 | lookingClosely | Looking closely… | בוחן מקרוב… | Examining closely… | OK |
| 211 | scanDidNotFinish | The scan did not finish | הסריקה לא הושלמה | Scan not completed | OK |
| 212 | tryAgain | Try again | נסו שוב | Try again | OK |
| 213 | checkMyApiKey | Check my API key | בדיקת מפתח ה-API | Check API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | זה לא נראה כמו צמח | That doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | נסו שוב עם תמונה ברורה וקרובה של עלה או של כל הצמח. | Try again with a clear close photo of a leaf or whole plant. | OK |
| 216 | confidenceHigh | High confidence | ודאות גבוהה | High certainty | OK |
| 217 | confidenceMedium | Medium confidence | ודאות בינונית | Medium certainty | OK |
| 218 | confidenceLow | Low confidence | ודאות נמוכה | Low certainty | OK |
| 219 | whatToDo | What to do | מה לעשות | What to do | OK |
| 220 | keepHealthy | Keep it healthy | לשמור עליו בריא | Keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | הנחיות ה-AI עלולות להיות שגויות. לבעיה חמורה, פנו למשתלה מקומית. | AI guidance may be wrong. For a serious problem ask a local nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | חלק מהפרטים לא התקבלו. | Some details weren't received. | OK |
| 223 | getDetails | Get details | קבלו את הפרטים | Get the details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | התוצאה לא כללה מרווחי טיפול. אחרי השמירה, קבעו לוח טיפול בעמוד הצמח. | The result had no care intervals. After saving set a schedule on the plant page. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | צפו ב-2 סרטונים קצרים וקבלו חצי שעה בלי פרסומות | Watch 2 short videos and get half an hour without ads | OK |
| 226 | rewardWatch | Watch | צפו | Watch | OK |
| 227 | rewardWatchMore | Watch more | צפו בעוד | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | נצפו {n} מתוך 2 סרטונים | Watched {n} of 2 videos | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | ללא פרסומות עד {time} | Ad-free until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | ללא פרסומות עד מחר ב-{time} | Ad-free until tomorrow at {time} | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | הארכו ושמרו על חוויה ללא פרסומות לזמן ארוך יותר | Extend and keep ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | זה הכול לשעה הזו. עוד סרטונים יהיו זמינים ב-{time} | That's all for this hour. More videos at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | עדיין אין סרטון מוכן. נסו שוב בעוד רגע. | No video ready. Try shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | צפו בסרטון עד הסוף כדי לקבל את הפרס. | Watch to the end for the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | המפתח הזה לא התקבל. בדקו אותו ונסו שוב. | This key wasn't accepted. Check and retry. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | המפתח הזה הגיע למגבלה. המתינו קצת או השתמשו בספק אחר. | Key reached its limit. Wait or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | שירות ה-AI עסוק כרגע. נסו שוב בעוד רגע. | AI service busy. Try shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | לא ניתן להגיע לשירות ה-AI. בדקו את חיבור האינטרנט. | Can't reach AI service. Check internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | שירות ה-AI לקח יותר מדי זמן להשיב. נסו שוב, או השתמשו במודל או בספק אחר. | AI took too long. Retry or another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | ה-AI החזיר תשובה ריקה. נסו שוב. | AI returned empty answer. Retry. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | שירות ה-AI החזיר שגיאה ({code}). | AI service returned error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | מודל ה-AI המחובר לא יכול לקרוא תמונות. חברו ספק או מודל אחר. | Connected model can't read photos. Connect another. | OK |
| 243 | aiErrPasteKey | Paste your key first. | הדביקו קודם את המפתח שלכם. | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | למפתח הזה אין מודלים שאפשר להשתמש בהם. | No usable models for this key. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | תשובת ה-AI נקטעה לפני שנקבעו שם הצמח ומצבו הבריא. נסו שוב. | The answer was cut before the plant name and its HEALTHY state were set. Retry. | WRONG MEANING. "ומצבו הבריא" means "its healthy state". Proposed: "ומצבו הבריאותי". |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | לא הצלחתי לענות: {reason} | I couldn't answer: {reason} | OK |
| 247 | aiActive | Active | פעיל | Active | OK |
| 248 | aiSaved | Saved | שמור | Saved | OK |
| 249 | useThisProvider | Use this | השתמשו בזה | Use this | OK |
| 250 | reminderTitleWater | Water {plant} | השקיה: {plant} | Watering: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | דישון: {plant} | Fertilising: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | ריסוס: {plant} | Spraying: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | החלפת עציץ: {plant} | Pot change: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | גיזום: {plant} | Pruning: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | טיפול: {plant} | Care: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | הגיע הזמן להשקות: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | הגיע הזמן לדשן: {plant} | Time to fertilise: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | הגיע הזמן לרסס: {plant} | Time to spray: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | הגיע הזמן להחליף עציץ: {plant} | Time to change pot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | הגיע הזמן לגזום: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | הגיע הזמן לטפל: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | תזכורות לטיפול בצמחים | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | תזכורות להשקיה, דישון ומשימות טיפול נוספות בצמחים | Reminders for watering, fertilising and more | OK |
| 264 | unknownPlant | Unknown plant | צמח לא ידוע | Unknown plant | OK |
| 265 | careNounWater | Watering | השקיה | Watering | OK |
| 266 | careNounFertilize | Fertilizing | דישון | Fertilising | OK |
| 267 | careNounMist | Misting | ריסוס | Spraying | OK |
| 268 | careNounRepot | Repotting | החלפת עציץ | Pot change | OK |
| 269 | careNounPrune | Pruning | גיזום | Pruning | OK |
| 270 | careNounTreat | Treatment | טיפול | Treatment | OK |
| 271 | severityLabel | Severity: {level} | חומרה: {level} | Severity: {level} | OK |
| 272 | severityNone | None | אין | None | OK |
| 273 | severityLow | Low | נמוכה | Low | OK |
| 274 | severityMedium | Medium | בינונית | Medium | OK |
| 275 | severityHigh | High | גבוהה | High | OK |
| 276 | severityCritical | Critical | קריטית | Critical | OK |
| 277 | suggestedCare | Suggested care | טיפול מומלץ | Recommended care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | נקודות פתיחה מה-AI. התאימו אותן כשתכירו את הצמח. | Opening points from the AI. Adjust once you know the plant. | UNCLEAR. "נקודות פתיחה" is a literal "starting points". Proposed: "המלצות ראשוניות". |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{כל יום} =2{כל יומיים} other{כל {count} ימים}} | Every day / every two days / every {count} days | OK |
| 280 | lightLabel | Light | אור | Light | OK |
| 281 | lightLow | Low | נמוך | Low | OK |
| 282 | lightMedium | Medium | בינוני | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | בהיר עקיף | Bright indirect | OK |
| 284 | lightDirect | Direct sun | שמש ישירה | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | נשמר ב-{name} | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | בגינה שלכם · פתיחה | In your garden · Open | OK |
| 287 | saving | Saving… | שומר… | Saving… | OK |
| 288 | saveToGarden | Save to garden | שמירה בגינה | Save in garden | OK |
| 289 | moreOptions | More options | אפשרויות נוספות | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | הוסיפו את מפתח ה-API שלכם כדי לבדוק את בריאות הצמח. | Add your API key to check health. | OK |
| 291 | photoAddedTo | Photo added to {name} | התמונה נוספה ל-{name} | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | לא ניתן היה לשמור את התמונה. נסו שוב. | Couldn't save photo. Retry. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | לשאול את פול על הצמח הזה | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | עריכת לוח הטיפול | Edit care schedule | OK |
| 295 | doctorCheckHealth | Doctor: check health | רופא הצמחים: בדיקת בריאות | Plant doctor: health check | OK |
| 296 | addedOn | Added: {date} | נוסף: {date} | Added: {date} | OK |
| 297 | careTitle | Care | טיפול | Care | OK |
| 298 | editScheduleAction | Edit schedule | עריכת לוח | Edit schedule | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | עדיין אין לוח טיפול. הקישו על עריכת לוח כדי להוסיף. | No schedule yet. Tap edit schedule to add. | OK |
| 300 | logCareNow | Log care now | רישום טיפול עכשיו | Record care now | OK |
| 301 | growthTitle | Growth | צמיחה | Growth | OK |
| 302 | doctorTitle | Doctor | רופא הצמחים | Plant doctor | OK |
| 303 | notesTitle | Notes | הערות | Notes | OK |
| 304 | dueToday | Due today | להיום | For today | OK |
| 305 | dueTomorrow | Due tomorrow | למחר | For tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | סימון {careType} כבוצע | Mark {careType} as done (masc.) | GENDER. Masculine verb with feminine care words ("השקיה"). Proposed: a form without agreement. |
| 307 | logCareType | Log {careType} | רישום {careType} | Record {careType} | OK |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | צלמו תמונה ובדקו מה שלום {name}. כל בדיקה נשמרת כאן. | Take a photo and see how {name} is. Each check saved here. | OK |
| 309 | checkHealth | Check health | בדיקת בריאות | Health check | OK |
| 310 | historyTitle | History | היסטוריה | History | OK |
| 311 | lookingHealthy | Looking healthy | נראה בריא | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | כמה ימים בין כל סוג טיפול. התזכורות פועלות לפי זה. | How many days between each care. Reminders follow. | OK |
| 313 | addShort | Add | הוספה | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | פחות ימים עבור {careType} | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | יותר ימים עבור {careType} | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | הוסיפו תמונה עכשיו ועוד אחת מאוחר יותר כדי לראות איך הצמח {name} גדל. הקישו על הוספת תמונה. | Add a photo now and later to see how the plant {name} grows. Tap add photo. | OK |
| 317 | photoFirst | First | ראשונה | First | OK |
| 318 | photoLatest | Latest | אחרונה | Latest | OK |
| 319 | photosCount | {count} photos | {count, plural, =1{תמונה אחת} =2{שתי תמונות} other{{count} תמונות}} | One photo / two / {count} | OK |
| 320 | photosSpan | {count} photos over {days} days | תמונות: {count}, במשך {days, plural, =1{יום אחד} =2{יומיים} other{{days} ימים}} | Photos: {count}, over one day / {days} | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | פתחו את {url} בדפדפן. | Open {url} in browser. | OK |
| 322 | aiStarting | Starting… | מתחיל… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | משהו השתבש. נסו שוב. | Something went wrong. Retry. | OK |
| 324 | connectAiTitle | Connect AI | חיבור AI | Connect AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | הסריקה והצ׳אט משתמשים בספק AI שתבחרו. הדביקו את המפתח והקישו על חיבור. | Scan and chat use a provider you choose. Paste key, tap connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | המפתח שלכם נשמר מוצפן בטלפון הזה. הוא נשלח רק לספק שבחרתם, לעולם לא אלינו. | Key stored encrypted on phone, sent only to your provider, never to us. | OK |
| 327 | switchProvider | Switch provider | החלפת ספק | Switch provider | OK |
| 328 | chooseProvider | Choose a provider | בחרו ספק | Choose provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | הדביקו את מפתח {provider} שלכם | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | הסתרת מפתח | Hide key | OK |
| 331 | showKey | Show key | הצגת מפתח | Show key | OK |
| 332 | pasteAction | Paste | הדבקה | Paste | OK |
| 333 | getAKey | Get a key | קבלת מפתח | Get key | OK |
| 334 | connectAction | Connect | חיבור | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | מחובר ל-{provider} | Connected to {provider} | OK |
| 336 | modelLabel | Model | מודל | Model | OK |
| 337 | modelNamed | Model: {model} | מודל: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | המודל הזה הצליח לשוחח אך לא לקרוא תמונות, ולכן הסריקה כבויה. בחרו מודל אחר למעלה או החליפו ספק. | Model could chat but not read photos, so scanning is off. Pick another or switch. | OK |
| 339 | removeKey | Remove key | הסרת מפתח | Remove key | OK |
| 340 | connectedLabel | Connected | מחובר | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | תשלום לפי שימוש | Pay per use | OK |
| 342 | hintFreeTier | Free tier available | זמינה מסגרת חינמית | Free tier available | OK |
| 343 | hintCheckPricing | Check pricing | בדקו תמחור | Check pricing | OK |
| 344 | hintSomeFree | Some free models | חלק מהמודלים חינמיים | Some models free | OK |
| 345 | couldNotOpen | Could not open {url} | לא ניתן לפתוח את {url} | Can't open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | קובץ גיבוי לא תקין | Invalid backup file | OK |
| 347 | backupImported | Backup imported | הגיבוי יובא | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | הרכישה נכשלה. נסו שוב. | Purchase failed. Retry. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | הרכישות שוחזרו | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | לא נמצאו רכישות קודמות | No earlier purchases | OK |
| 351 | settingsAiConnected | AI connected: {provider} | AI מחובר: {provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | מחיקת כל הנתונים | Delete all data | OK |
| 353 | websiteLabel | Website | אתר | Website | OK |
| 354 | helpSupport | Help & Support | עזרה ותמיכה | Help and support | OK |
| 355 | contactUs | Contact us | צרו קשר | Contact us | OK |
| 356 | paulStarter1 | How often should I water it? | באיזו תדירות להשקות אותו? | How often to water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | למה העלים הופכים צהובים? | Why are leaves turning yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | האם הוא צריך יותר אור? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | מתי להעביר אותו לעציץ חדש? | When to move it to a new pot? | OK |
| 360 | paulStarter5 | How often should I feed it? | כל כמה זמן כדאי לדשן אותו? | How often to fertilise it? | OK |
| 361 | paulPickPlant | Choose a plant | בחרו צמח | Choose plant | OK |
| 362 | paulPickPlantTitle | Which plant? | איזה צמח? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | הגינה שלכם | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | חיפוש שמות צמחים | Search plant names | OK |
| 365 | paulWorksOffline | Works offline | פועל ללא אינטרנט | Works without internet | OK |
| 366 | paulCheckProblem | Check a plant problem | בדיקת בעיה בצמח | Check a plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: מומלץ להתחיל בהשקיה בערך כל {days} ימים. התאימו לפי האור, העציץ, העונה והאקלים. | {name}: start by watering about every {days} days. Adjust for light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: מומלץ להתחיל בדישון בערך כל {days} ימים. | {name}: start by fertilising about every {days} days. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} לא זקוק לדישון קבוע. | {name} doesn't (masc.) need regular fertiliser. | GENDER. Masculine verb after any plant name. Proposed: "הצמח {name} …". |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} מרגיש הכי טוב באור חלש. | {name} feels (masc.) best in low light. | GENDER. Masculine verb after any plant name. Proposed: "הצמח {name} …". |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} מרגיש הכי טוב באור בינוני. | {name} feels (masc.) best in medium light. | GENDER. Masculine verb after any plant name. Proposed: "הצמח {name} …". |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} מרגיש הכי טוב באור בהיר עקיף. | {name} feels (masc.) best in bright indirect light. | GENDER. Masculine verb after any plant name. Proposed: "הצמח {name} …". |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} מרגיש הכי טוב בשמש ישירה. | {name} feels (masc.) best in direct sun. | GENDER. Masculine verb after any plant name. Proposed: "הצמח {name} …". |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | צמיחה חיוורת או מתארכת עלולה להעיד על מעט אור, וכתמים מולבנים או שרופים עלולים להעיד על יותר מדי אור. | Pale or stretched growth may mean little light; bleached or burnt, too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | לעלים צהובים יש כמה סיבות אפשריות. ענו על כמה שאלות ואצמצם את האפשרויות. | Several possible causes. Answer questions to narrow. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | בדרך כלל צמח זקוק לעציץ גדול יותר כששורשיו מסתובבים בתוך העציץ או בולטים מחורי הניקוז. | Usually needs a bigger pot when roots circle or stick out. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | על זה אי אפשר לענות בלי חיבור. | Can't answer that without connection. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | יש לזה כמה סיבות אפשריות. ענו על כמה שאלות ואצמצם את האפשרויות. | Several causes. Answer to narrow. | OK |
| 379 | paulTipTreat | How do I treat this? | איך מטפלים בזה? | How to treat this? | OK |
| 380 | paulTipCause | What caused it? | מה גרם לזה? | What caused it? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | איך שומרים על בריאותו? | How to keep it healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | ספרו לי את שם הצמח או שלחו לי תמונה שלו. | Tell me name or send photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | עדיין אין לי נתוני טיפול עבור {name}. | No care data yet for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | פתיחת בודק התסמינים | Open symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | התזכורות כבויות. הפעילו את ההתראות של GrowLog בהגדרות הטלפון. | Reminders off. Enable in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | פתיחת הגדרות | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | איך להוריד? | How to download? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | אתם צופים ב-**{name}**. מה תרצו לדעת? | You're viewing **{name}**. What to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | אני פול. שאלו אותי על השקיה, אור, מזיקים או כל דבר שנראה לא בסדר בצמח. | I'm Paul. Ask about water, light, pests or anything off. | OK |
| 390 | notConnected | Not connected | לא מחובר | Not connected | OK |
| 391 | clearChat | Clear chat | ניקוי הצ׳אט | Clear chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | הצ׳אט דורש חיבור AI. הוסיפו את מפתח ה-API כדי לשוחח עם פול. | Chat needs AI. Add key to talk with Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | חברו AI כדי לשוחח | Connect AI to chat | OK |
| 394 | sendLabel | Send | שליחה | Send | OK |
| 395 | addToWishlist | Add to wishlist | הוספה לרשימת משאלות | Add to wish list | OK |
| 396 | addWish | Add wish | הוספת משאלה | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | שמרו רשימה של צמחים שתרצו לגדל. | Keep a list of plants to grow. | OK |
| 398 | wishedOn | Wished: {date} | נוספה לרשימה: {date} | Added to list: {date} | OK |
| 399 | removeNamed | Remove {name} | הסרת {name} | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | הצמח {name} הוסר | The plant {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | לדוגמה: Monstera deliciosa | E.g. Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | הפעילו את הטיפול שהצמח הזה צריך. התזכורות מתחילות מהיום. | Turn on care this plant needs. Reminders from today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | צלמו תמונה או בחרו מהגלריה | Take photo or pick from gallery | OK |
| 404 | addAPhoto | Add a photo | הוספת תמונה | Add photo | OK |
| 405 | changePhoto | Change photo | החלפת תמונה | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | עדיין אין חדרים | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | קבצו צמחים לפי המקום שלהם, כמו מטבח או מרפסת. | Group by place, like kitchen or balcony. | OK |
| 408 | newRoom | New room | חדר חדש | New room | OK |
| 409 | editRoom | Edit room | עריכת חדר | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{צמח אחד} =2{שני צמחים} other{{count} צמחים}} | One plant / two / {count} | OK |
| 411 | offIdentifyTitle | Identify plants | זיהוי צמחים | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | בחרו איך GrowLog יזהה את הצמחים שלכם. | Choose how GrowLog identifies. | OK |
| 413 | offUseModel | Use the offline model | שימוש במודל לא מקוון | Use offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | הורדה חד-פעמית. עובד ללא אינטרנט ומשאיר את התמונות שלכם בטלפון הזה. | One download. Works offline, photos stay on phone. | OK |
| 415 | offUseKey | Use my own AI key | שימוש במפתח ה-AI שלי | Use my AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | חברו את Anthropic, OpenAI, Google Gemini ועוד. יש גם מסלולים חינמיים. | Connect Anthropic, OpenAI, Google Gemini etc. Free plans too. | OK |
| 417 | offDownloadTitle | Download the offline model | הורדת המודל הלא מקוון | Download offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | כ-{size} MB. איך להוריד? | About {size} MB. How to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | Wi-Fi בלבד | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | מומלץ. מתחיל ברגע שאתם ב-Wi-Fi. | Recommended. Starts on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | שימוש בנתונים ניידים | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | מתחיל עכשיו. ייתכן שזה יצרוך חלק מחבילת הגלישה. | Starts now. May use data. | OK |
| 423 | offBack | Back | חזרה | Back | OK |
| 424 | offStopped | Download stopped | ההורדה נעצרה | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | ממתין ל-Wi-Fi | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | זה יתחיל מעצמו כשהטלפון יתחבר ל-Wi-Fi. | Starts itself on Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | מוריד את המודל הלא מקוון | Downloading model | OK |
| 428 | offStarting | Starting… | מתחיל… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done} MB מתוך {total} MB · {pct}% | {done} MB of {total} MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | אפשר לסגור את זה ולהמשיך להשתמש באפליקציה. ההורדה ממשיכה. | Close and keep using; continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | אין חיבור לאינטרנט. בדקו אותו ונסו שוב. | No internet. Check, retry. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | החיבור הסתיים בפסק זמן. נסו שוב. | Timed out. Retry. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | לא ניתן היה להגיע לשרת כראוי. נסו שוב מאוחר יותר. | Couldn't reach server. Later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | ההורדה נקטעה. נסו שוב. | Download cut. Retry. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | הקובץ שהורד היה פגום. נסו שוב. | File damaged. Retry. | OK |
| 436 | offFailedGeneric | The download did not finish. | ההורדה לא הסתיימה. | Download not finished. | OK |
| 437 | offIdentify | Identify | זיהוי | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | מזהה בטלפון הזה… | Identifying on phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | לא נדרש אינטרנט. זה עשוי לקחת כמה שניות. | No internet needed. May take seconds. | OK |
| 440 | offWentWrong | Something went wrong | משהו השתבש | Something went wrong | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | לא ניתן היה לזהות את התמונה בטלפון. נסו שוב עם תמונה חדה יותר. | Couldn't identify on phone. Sharper photo. | OK |
| 442 | offAskAiInstead | Ask the AI instead | לשאול את ה-AI במקום | Ask the AI instead | OK |
| 443 | offNotSure | I'm not sure what this is | אני לא בטוח מה זה | Not sure what this is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | זה עדיין לא נראה כמו צמח שאני מכיר. נסו תמונה קרובה יותר של עלה או של הצמח כולו באור טוב. | This doesn't yet look like a plant I know. Closer photo in good light. | MEANING SHIFT. Proposed: "זה לא נראה כמו צמח שאני מכיר. …" |
| 445 | offTakeAnother | Take another photo | צילום תמונה נוספת | Take another | OK |
| 446 | offSecondOpinion | Second opinion with AI | חוות דעת שנייה מ-AI | Second opinion from AI | OK |
| 447 | offLooksLikeThis | Looks like this | נראה כמו זה | Looks like this | OK |
| 448 | offWhichOne | Which one is it? | איזה מהם? | Which? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | זוהה בטלפון הזה. בחרו אחר אם זה לא נכון. | Identified on phone. Choose another if wrong. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | אלה ההתאמות הקרובות ביותר. הקישו על הנכון. | Closest matches. Tap right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | הבריאות לא נבדקת במצב לא מקוון. לאחר השמירה, השתמשו ברופא הצמחים על הצמח עם מפתח AI לבדיקת בריאות. | Health not checked offline. Save then use plant doctor with AI key. | OK |
| 452 | offLikely | Likely · {pct}% | סביר · {pct}% | Likely · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | הגדרת זיהוי צמחים | Set up identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | הורידו את המודל הלא מקוון או חברו מפתח AI משלכם | Download model or connect key | OK |
| 455 | offDownloadingCard | Downloading offline model | מוריד מודל לא מקוון | Downloading model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · הקישו לראות התקדמות | {pct}% · tap for progress | OK |
| 457 | offReady | Offline model ready | המודל הלא מקוון מוכן | Model ready | OK |
| 458 | offModelLabel | Offline model | מודל לא מקוון | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | מותקן. מזהה צמחים בלי אינטרנט. הקישו להסרה. | Installed. Identifies offline. Tap to remove. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | מוריד… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | הורידו כדי לזהות צמחים ללא אינטרנט | Download to identify offline | OK |
| 462 | offRemoveTitle | Remove the offline model? | להסיר את המודל הלא מקוון? | Remove model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | אפשר להוריד אותו שוב מאוחר יותר. הצמחים והתמונות שלכם לא יושפעו. | Can redownload. Plants, photos unaffected. | OK |
| 464 | offRemove | Remove | הסרה | Remove | OK |
| 465 | offCareTitle | Care starting points | נקודות פתיחה לטיפול | Opening points for care | UNCLEAR. "נקודות פתיחה" is a literal "starting points". Proposed: "המלצות ראשוניות". |
| 466 | offCareWater | Water about every {days} days | להשקות בערך כל {days} ימים | Water about every {days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | לדשן בערך כל {days} ימים | Fertilise about every {days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | הנחיה כללית. אפשר לשנות אותה בעמוד הצמח. | General guidance. Change on plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | אור בהיר עקיף | Bright indirect light | OK |
| 470 | offLightMedium | Medium light | אור בינוני | Medium light | OK |
| 471 | offLightLow | Low light is fine | מסתדר עם אור חלש | Copes with low light | OK |
| 472 | offLightDirect | Bright light with some direct sun | אור בהיר עם קצת שמש ישירה | Bright with some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | בודק תסמינים | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | ענו על כמה שאלות כדי לגלות מה עלול להיות לא בסדר. אין צורך בתמונה, במפתח או באינטרנט. | Answer questions to find problem. No photo, key, internet. | OK |
| 475 | symptomForPlant | Checking {name} | בודקים את {name} | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | איפה הבעיה? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | מה אתם רואים? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | איך זה נראה? | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | מה קורה סביב הצמח? | What's around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | בחרו את כל מה שמתאים. | Choose all that fit. | OK |
| 481 | symptomNext | Next | הבא | Next | OK |
| 482 | symptomSeeResults | See results | הציגו תוצאות | Show results | OK |
| 483 | symptomResultsTitle | Likely causes | סיבות אפשריות | Possible causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | לא הצלחתי לצמצם את האפשרויות. חזרו והוסיפו פרטים, או סרקו תמונה עם מפתח AI. | Couldn't narrow. Go back or scan with AI key. | OK |
| 485 | symptomMostLikely | Most likely | הכי סביר | Most likely | OK |
| 486 | symptomPossible | Possible | אפשרי | Possible | OK |
| 487 | symptomLessLikely | Less likely | פחות סביר | Less likely | OK |
| 488 | symptomCheckFirst | Check first | לבדוק קודם | Check first | OK |
| 489 | symptomWhatToDo | What to do | מה לעשות | What to do | OK |
| 490 | symptomPrevention | Prevention | מניעה | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | מתי לדאוג | When to worry | OK |
| 492 | symptomStartOver | Start over | התחילו מחדש | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | הנחיה כללית בלבד. התבוננו היטב בצמח, ופנו למומחה אם המצב מחמיר. | General guidance only. Watch; if worse ask expert. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | אין התאמה במדריך הטיפול. אפשר עדיין להקליד בעצמכם. | No match in guide. You can still type yourselves. | VAGUE. Drops "the name". Proposed: "אפשר עדיין להקליד את השם בעצמכם". |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | לוח הטיפול מולא מתוך המדריך. | Schedule filled from guide. | OK |
| 496 | scanOnDevice | On this phone | בטלפון הזה | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | רישיונות והוקרות | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | זיהוי צמחים | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | המזהה הלא מקוון משתמש ב-BioCLIP 2 של Imageomics Institute ברישיון MIT, ופועל על ONNX Runtime (MIT). | Offline uses BioCLIP 2 (MIT, Imageomics) on ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | גופנים וסמלים | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | גופני Fraunces ו-Inter (SIL Open Font License). סמלי Phosphor (MIT). | Fraunces, Inter (SIL OFL). Phosphor icons (MIT). | OK |
| 502 | creditsGuide | Care guide | מדריך טיפול | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | מדריך הטיפול ובודק התסמינים הם הנחיות כלליות שנכתבו עבור GrowLog. הם אינם תחליף לייעוץ מומחה. | Guide and checker are general, not expert advice. | OK |
| 504 | openSourceLicences | Open-source licences | רישיונות קוד פתוח | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | אין מספיק מקום פנוי. המודל הלא מקוון זקוק לכ-{size} MB פנויים. | Not enough space. Needs about {size} MB. | OK |
| 506 | storageSection | Storage | אחסון | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | קבצים זמניים ולא בשימוש | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | אפשר לפנות {size} | Can free {size} | OK |
| 509 | storageNothing | Nothing to clear | אין מה לנקות | Nothing to clear | OK |
| 510 | storageClear | Clear | ניקוי | Clear | OK |
| 511 | storageCleared | Cleared {size} | פונו {size} | Freed {size} | OK |
| 512 | privacyChoices | Privacy choices | אפשרויות פרטיות | Privacy options | OK |
| 513 | rateGrowLog | Rate GrowLog | דרגו את GrowLog | Rate GrowLog | OK |

## Symptom Checker labels (59, all OK)

| English | Hebrew |
|---|---|
| Leaves | עלים |
| Stems | גבעולים |
| Roots or soil | שורשים או אדמה |
| Whole plant | כל הצמח |
| Flowers | פרחים |
| Yellowing leaves | הצהבת עלים |
| Brown tips or edges | קצוות או שוליים חומים |
| Brown spots | כתמים חומים |
| Black spots | כתמים שחורים |
| Wilting or drooping | קמילה או צניחה |
| White powdery coating | שכבה לבנה דמוית אבקה |
| White cotton-like fluff | מוך לבן דמוי צמר גפן |
| Sticky residue | שאריות דביקות |
| Black film that wipes off | ציפוי שחור שנמחק בקלות |
| Fine webbing | קורי רשת דקים |
| Visible insects | חרקים גלויים |
| Tiny flies | זבובים זעירים |
| Holes or chewed leaves | חורים או עלים נאכלים |
| Long, stretched growth | גידול ארוך ומתוח |
| Curling or distorted leaves | עלים מתפתלים או מעוותים |
| Mushy or soft base | בסיס רך או רטוב |
| No new growth | אין גידול חדש |
| Pale or bleached patches | כתמים חיוורים או דהויים |
| Small or pale new leaves | עלים חדשים קטנים או חיוורים |
| Leaves dropping | נשירת עלים |
| Blister-like bumps under leaves | בליטות דמויות שלפוחיות מתחת לעלים |
| Hard brown bumps on stems or leaves | בליטות חומות קשות על גבעולים או עלים |
| Tiny pale dots on leaves | נקודות זעירות בהירות על העלים |
| White or grey crust on soil or pot | קרום לבן או אפור על האדמה או העציץ |
| Grey fuzzy mould | עובש אפור ופרוותי |
| Orange or rusty powdery spots | כתמים אבקתיים כתומים או חלודים |
| Older leaves first | קודם העלים הוותיקים |
| New leaves first | קודם העלים החדשים |
| Along the edges | לאורך השוליים |
| Between green veins | בין הורידים הירוקים |
| Patchy, in spots | בכתמים מפוזרים |
| Even across the plant | באופן אחיד על כל הצמח |
| Soil stays wet for days | האדמה נשארת רטובה ימים |
| Soil is bone dry for long periods | האדמה יבשה לגמרי לאורך זמן |
| Watering is irregular | ההשקיה לא סדירה |
| Pot has no drainage hole | לעציץ אין חור ניקוז |
| Soil is hard or water runs straight through | האדמה קשה או שהמים עוברים ישר |
| Roots circle the pot or poke out the holes | השורשים מסתובבים בעציץ או בוקעים מהחורים |
| Low light spot | מקום עם מעט אור |
| Strong direct sun | שמש ישירה חזקה |
| Near a heater or very hot spot | ליד תנור חימום או מקום חם מאוד |
| Cold window or draft | חלון קר או רוח |
| Very dry air | אוויר יבש מאוד |
| Humid with little air movement | לח עם מעט תנועת אוויר |
| Hard or chlorinated tap water | מי ברז קשים או עם כלור |
| Not fed for six months or more | לא דישנו שישה חודשים או יותר |
| Fed heavily or often | דישנו הרבה או לעיתים קרובות |
| Moved to a new spot recently | הועבר למקום חדש לאחרונה |
| Repotted recently | הוחלף לו עציץ לאחרונה |
| Bought recently | נקנה לאחרונה |
| Winter or cool season | חורף או עונה קרירה |
| Plant just finished flowering | סיים לפרוח זה עתה |
| A nearby plant has pests | בצמח סמוך יש מזיקים |
| Otherwise growing well | בשאר גדל יפה |

## Symptom Checker problems (41; 1 flagged, quantities match)

- powdery_mildew, step 4: UNCLEAR. It does not say to mix the soda into the water before spraying. Proposed: "ערבבו כפית סודה לשתייה בליטר מים ורססו".
- For a native speaker: "ורידים" for leaf veins, and "קדי עכביש" in the spider mite name.

| Problem | Hebrew (all fields) | Back-translation (condensed) |
|---|---|---|
| overwatering | השקיית יתר / האדמה נשארת רטובה והשורשים לא מקבלים מספיק אוויר. / הכניסו אצבע 3 עד 5 ס״מ לאדמה. אם היא עדיין לחה, חכו עם ההשקיה. / הפסיקו להשקות עד שכמה הסנטימטרים העליונים יתייבשו. ; ודאו שהמים יכולים לנקז מהעציץ ורוקנו את הצלוחית. ; אם האדמה רטובה לגמרי, העבירו את הצמח למקום בהיר ומאוורר כדי שתתייבש מהר יותר. / השקו רק כשפני האדמה יבשים למגע, והשתמשו בעציץ עם חור ניקוז. / אם הבסיס נעשה רך או מריח רע, התייחסו לזה כאל ריקבון שורשים. | Overwatering: wet soil; finger 3–5 cm; wait till top dry; empty saucer; airy; holed pot; soft/smelly: root rot. |
| underwatering | חוסר השקיה / הצמח לא מקבל מספיק מים לצרכיו. / הרימו את העציץ: עציץ קל ואדמה יבשה לעומק אומרים שהצמח צמא. / השקו לאט עד שהמים יוצאים מלמטה, ואז רוקנו את הצלוחית. ; אם האדמה התכווצה והתרחקה מדופן העציץ, השרו את העציץ במים מלמטה 20 עד 30 דקות. ; בדקו שוב בעוד כמה ימים וקבעו קצב קבוע. / בדקו את האדמה באופן קבוע והשקו בשפע במקום בלגימות קטנות. / אם העלים נשארים יבשים אחרי כמה שבועות של השקיה סדירה, ייתכן שהשורשים פגועים. | Underwatering: light pot; water till out; bottom soak 20–30 min; water plenty. |
| inconsistent_watering | השקיה לא סדירה / מעברים בין רטוב מדי ליבש מדי מלחיצים את השורשים. / נסו להיזכר: האם האדמה עברה יותר מפעם אחת מרוויה לחלוטין ליבשה לגמרי? / בחרו שגרה פשוטה: בדקו את האדמה באותו יום בכל שבוע. ; השקו ביסודיות בכל פעם ותנו לפני השטח להתייבש לפני ההשקיה הבאה. ; גזמו עלים פגועים מאוד כשהשגרה יציבה. / הסתמכו על בדיקת האדמה, לא רק על לוח השנה. / אם עלים חדשים ממשיכים להיפגע למרות שגרה יציבה, בדקו אור ושורשים. | Irregular: swings; same weekday; trim; judge by soil. |
| root_rot | ריקבון שורשים / השורשים נשארים רטובים, מתים ורכים, והצמח לא יכול לשתות. / הוציאו את הצמח מהעציץ. שורשים בריאים יציבים ובהירים. שורשים רקובים חומים או שחורים, רכים ומריחים חמוץ. / הוציאו את הצמח וחתכו את כל השורשים הרכים והכהים במספריים נקיות. ; שתלו מחדש באדמה טרייה ומנוקזת היטב בעציץ נקי עם חורי ניקוז. ; השקו מעט לאחר מכן והעמידו באור בהיר ועקיף. / השתמשו באדמה מנוקזת היטב ולעולם אל תשאירו את העציץ עומד במים. / אם יותר ממחצית השורשים אבדה או שבסיס הגבעול רך, ייתכן שהצמח לא יתאושש. קחו, אם אפשר, ייחורים מגבעולים בריאים. | Root rot: unpot; brown/black sour; cut; draining mix; bright indirect; over half gone: may not recover. |
| edema | בצקת (שלפוחיות מים) / השורשים סופגים יותר מים ממה שהעלים יכולים לשחרר, והתאים מתנפחים לבליטות קטנות. / חפשו מתחת לעלים בליטות קטנות דמויות שלפוחיות שעלולות להפוך לחומות ופקקיות. / השקו בתדירות נמוכה יותר ותנו לאדמה להתייבש מעט יותר בין השקיות. ; תנו לצמח יותר אור ואוויר. ; אל תסירו עלים אלא אם הם פגועים לחלוטין. בליטות קיימות לא יחלימו. / הימנעו מהשקיה כשהאוויר קריר ולח, והחזיקו את הצמח באור טוב. / אם יש בליטות וגם גבעולים או עלים רכים, בדקו אם יש ריקבון שורשים. | Edema: bumps; water less; light, air; soft too: roots. |
| tap_water_burn | כוויה ממינרלים או כלור במי ברז / מלחים או כלור במי הברז מצטברים ושורפים את קצוות העלים. / חפשו קרום לבן על האדמה או על שפת העציץ וקצוות חומים ויבשים. / תנו למי הברז לעמוד לילה לפני השימוש, או השתמשו במי גשם או מים מסוננים. ; שטפו את האדמה בהרבה מים כל כמה חודשים כדי להוציא את המלחים. ; אפשר לגזום קצוות חומים במספריים נקיות. הם לא יחזרו להיות ירוקים. / השתמשו במים רכים יותר ככל האפשר ושטפו את העציץ מדי פעם. / אם הנזק ממשיך להתפשט, בדקו גם לחות ודישון. | Mineral/chlorine: white film; stand overnight; flush; trim; else humidity, feed. |
| low_humidity | לחות נמוכה / אוויר יבש שואב לחות משולי העלים מהר יותר ממה שהצמח מספיק להשלים. / קצוות חומים ופריכים בכמה עלים, במיוחד בחורף עם חימום, מצביעים על אוויר יבש. / הרחיקו את הצמח מתנורי חימום, פתחי אוורור ורוחות. ; קבצו צמחים יחד או השתמשו במכשיר אדים. ; שמרו על השקיה סדירה. ריסוס עוזר מעט מאוד ועלול לגרום לכתמים. / הרחיקו צמחים אוהבי לחות מרדיאטורים ומזגנים. / אם כל הצמח מתייבש למרות טיפול סדיר, חפשו מזיקים כמו אקריות. | Dry air: crisp tips; away from heat; humidifier; misting little; else mites. |
| too_little_light | מעט אור / הצמח נמתח ומאט כי הוא לא מקבל מספיק אור. / השוו גידול חדש לישן. רווחים ארוכים בין העלים ועלים חדשים קטנים וחיוורים מעידים על מעט אור. / העבירו את הצמח למקום בהיר יותר, רצוי ליד חלון עם אור עקיף. ; סובבו את העציץ כל שבוע או שבועיים לגידול אחיד. ; גזמו גבעולים ארוכים וחשופים באביב כדי לעודד צמח עבות יותר. / התאימו את הצמח לאור שבחדר או הוסיפו מנורת גידול. / אם הצמח ממשיך להידרדר גם במקום בהיר, בדקו השקיה ושורשים. | Low light: stretch; brighter; turn; prune spring; grow light. |
| too_much_light | יותר מדי אור ישיר (כוויית שמש) / שמש חזקה שורפת את רקמת העלה ומשאירה כתמים חיוורים או חומים. / הנזק נמצא בצד הפונה לחלון והוא יבש או דהוי. / הרחיקו את הצמח מהחלון או סננו את האור בווילון דק. ; אל תגזמו עלים בריאים. הסירו רק עלים שנשרפו קשה. ; העלו את האור בהדרגה אם רוצים להעביר אותו ליותר שמש. / הגבירו את האור בהדרגה במשך שבוע או שבועיים. / אם גם עלים חדשים נשרפים, המקום חזק מדי והצמח צריך לעבור. | Sunburn: window side; curtain; remove badly burnt; 1–2 weeks. |
| light_change | שינוי פתאומי באור / מעבר למקום שונה מאוד גורם לצמחים להפיל עלים או להצהיב בזמן ההסתגלות. / האם הצמח עבר לאחרונה חדר, חלון או עונה עם אור שונה? / השאירו אותו במקומו החדש והימנעו מלהזיז אותו שוב כמה שבועות. ; המשיכו להשקות באופן סדיר. ; צפו לאובדן עלים מסוים בזמן ההסתגלות. / הזיזו צמחים בהדרגה כשאפשר. / אם ההידרדרות נמשכת אחרי ארבעה עד שישה שבועות, בדקו סיבות אחרות. | Light change: moved; leave weeks; 4–6 weeks then other causes. |
| cold_draft | נזק מקור או מרוח / אוויר קר גורם לתאי העלה להתמוטט ומשאיר כתמים כהים שנראים רטובים. / בדקו אם הצמח צמוד לזכוכית קרה, ליד דלת או ברוח. / הרחיקו אותו מזכוכית קרה ומרוחות. ; שמרו אותו מעל כ-12 עד 15 מעלות, אלא אם הוא אוהב קור. ; גזמו עלים פגועים מאוד. / שמרו על צמחים טרופיים חמים והרחיקו אותם מחלונות פתוחים בקור. / אם הגבעול נעשה רך או שחור, התייחסו לזה כאל ריקבון גבעול. | Cold: wet dark patches; above 12–15 °C; soft/black: stem rot. |
| heat_stress | עקת חום / טמפרטורות גבוהות מייבשות את הצמח וגורמות לצניחה ולכוויות. / בדקו אם הצמח ליד תנור חימום, רדיאטור או אדן חלון חם מאוד. / העבירו אותו למקום קריר ומוצל יותר. ; בדקו את האדמה והשקו אם היא יבשה. ; הרחיקו אותו מפתחי אוויר חם. / הימנעו ממקומות חמים מאוד והרחיקו צמחים מעט מהחלונות בקיץ. / אם העלים נשארים פריכים אחרי ההעברה, חפשו מזיקים ובדקו שורשים. | Heat: heater; shade; water if dry. |
| nitrogen_deficiency | מחסור בחנקן / לצמח חסר חנקן, ולכן עלים ותיקים מחווירים כשהוא מעביר חומרים לגידול החדש. / חפשו עלים ותיקים שמצהיבים באופן אחיד, גידול איטי וזמן רב מאז הדישון האחרון. / תנו דשן מאוזן לצמחי בית בחצי מהמינון שעל האריזה. ; דשנו רק בעונת הגידול, בדרך כלל אביב וקיץ. ; אל תדשנו צמח יבש או לחוץ. השקו קודם. / דשנו באופן סדיר בעונת הגידול ובמינון עדין. / אם ההצהבה נמשכת אחרי כמה דישונים, בדקו שורשים, אור והשקיה. | Nitrogen: even yellow old leaves; half dose; growth; water first. |
| magnesium_deficiency | מחסור במגנזיום / עלים ותיקים מצהיבים בין הורידים בעוד הורידים נשארים ירוקים. / חפשו בעלים ותיקים ורידים ירוקים עם צהוב ביניהם. / תנו דשן מאוזן עם יסודות קורט בחצי מינון. ; ודאו שההשקיה והניקוז תקינים. שורשים במצב גרוע לא סופגים חומרי הזנה. ; אל תוסיפו מלח אפסום אלא אם אתם יודעים שהבעיה היא מגנזיום. / השתמשו בדשן מלא בעונת הגידול. / אם זה מתפשט מהר לעלים רבים, בדקו שורשים והשקיה. | Magnesium: green veins; half dose micro; no Epsom unless sure. |
| iron_deficiency | מחסור בברזל / עלים חדשים מצהיבים בין הורידים הירוקים כי הברזל לא זמין לצמח. / חפשו בעלים חדשים רקמה צהובה עם ורידים ירוקים. / השתמשו בדשן עם ברזל קלאטי במינון שעל האריזה. ; ודאו שהאדמה לא מוצפת, כי שורשים רטובים חוסמים ספיגת ברזל. ; השתמשו במים רכים יותר אם מי הברז שלכם קשים מאוד. / הימנעו מהשקיית יתר ומים קשים מאוד. / אם עלים חדשים נשארים צהובים אחרי תיקון ההשקיה והדישון, בדקו שורשים. | Iron: new leaves; chelated label dose; softer water. |
| fertiliser_burn | כוויית דשן / יותר מדי דשן משאיר מלחים ששורפים שורשים ושולי עלים. / חפשו קרום לבן על האדמה ושוליים חומים ופריכים זמן קצר אחרי הדישון. / שטפו את העציץ בהרבה מים, ותנו להם להתנקז לגמרי, שלוש או ארבע פעמים. ; הפסיקו לדשן לפחות חודשיים. ; הסירו את הקרום העליון והחליפו שכבה זו באדמה טרייה אם היא עבה. / דשנו בחצי מינון, רק בעונת הגידול ורק באדמה לחה. / אם השורשים נראים כהים ורכים אחרי השטיפה, בדקו נזק לשורשים. | Fertiliser burn: flush 3–4; stop 2 months; half dose moist. |
| rootbound | שורשים צפופים בעציץ / השורשים מילאו את העציץ ולא יכולים לספוג מספיק מים וחומרי הזנה. / הוציאו את הצמח מהעציץ. מארג צפוף של שורשים מסתובבים בחוץ אומר שהוא צפוף מדי. / שתלו מחדש בעציץ גדול במידה אחת (רחב ב-2 עד 5 ס״מ) עם אדמה טרייה. ; שחררו בעדינות את השורשים החיצוניים לפני השתילה. ; השקו היטב אחר כך והרחיקו משמש חזקה שבוע. / החליפו עציץ כל שנה או שנתיים באביב, לפי הגידול. / אם הצמח במצב גרוע אחרי ההחלפה, בדקו ריקבון שורשים. | Root-bound: 2–5 cm wider; loosen; no strong sun a week; 1–2 years. |
| compacted_soil | אדמה דחוסה / אדמה ישנה או כבדה נדחסת, כך שמים עומדים או עוברים ליד השורשים. / השקו וצפו. אם המים נשארים למעלה או פורצים בבת אחת מלמטה, האדמה דחוסה. / שחררו בעדינות את פני האדמה במקלון. ; שתלו מחדש באדמה טרייה ומאווררת עם פרלייט או קליפות עץ. ; השקו לאט ובשלבים כדי שהמים יחדרו. / החליפו את האדמה כל שנה או שנתיים. / אם הצמח ממשיך לקמול אחרי ההחלפה, בדקו את השורשים. | Compacted: chopstick; perlite/bark; stages; 1–2 years. |
| poor_drainage | ניקוז לקוי / המים לא יכולים לצאת מהעציץ, כך שהשורשים נשארים במים. / בדקו שיש לעציץ חורי ניקוז ושהצלוחית ריקה. / העבירו את הצמח לעציץ עם חורים, או השאירו אותו בעציץ הגידול בתוך עציץ נוי. ; השתמשו באדמה מנוקזת היטב. ; רוקנו את המים מהצלוחית אחרי ההשקיה. / השתמשו תמיד בעציץ עם חורי ניקוז. / אם האדמה מריחה רע או הבסיס רך, בדקו ריקבון שורשים. | Poor drainage: holes; grow pot inside decorative; smell: rot. |
| mineral_crust | קרום מינרלים על האדמה / מלחים מהמים והדשן מצטברים כקרום לבן או אפור. / חפשו קרום קשה לבן או אפור על האדמה או סביב שפת העציץ. / גרדו את הקרום והחליפו את 2 הס״מ העליונים של האדמה. ; שטפו את העציץ במים עד שהם יוצאים צלולים. ; השתמשו במים רכים יותר אם אפשר. / שטפו מדי פעם והימנעו מדישון יתר. / אם קצות העלים ממשיכים להשחים, שתלו מחדש באדמה טרייה. | Crust: scrape 2 cm; flush; repot. |
| spider_mites | אקריות (קדי עכביש) / אקריות זעירות ממצות את הנוזלים ומשאירות נקודות חיוורות וקורים דקים. / החזיקו דף נייר לבן מתחת לעלה ונקשו קלות. נקודות זעירות נעות או קורים מעידים על אקריות. / בודדו את הצמח משאר הצמחים. ; נגבו את העלים משני הצדדים במטלית לחה, או שטפו את הצמח במקלחת. ; רססו תמיסת סבון עדינה (כמה טיפות סבון כלים עדין בליטר מים), נסו קודם על עלה אחד, וחזרו כל 5 עד 7 ימים כמה שבועות. ; הגבירו את הלחות, כי אקריות משגשגות באוויר יבש. / בדקו את התחתית של העלים באופן קבוע והימנעו מאוויר יבש מאוד. / אם הקורים מתפשטים או שהעלים מצהיבים ונושרים מהר, המשיכו בטיפול ושמרו על הצמח מבודד. | Spider mites: white paper; isolate; wipe/shower; mild soap drops per litre, 5–7 days; humidity. |
| mealybugs | כנימות קמח / חרקים קטנים ורכים מכוסים מוך לבן ממצים נוזלים, לרוב בחיבור העלים לגבעול. / חפשו גושים לבנים דמויי צמר גפן בחיבורי העלים ועל הגבעולים. / בודדו את הצמח. ; געו בכל חרק עם מקל צמר גפן טבול באלכוהול רפואי (נסו קודם על עלה אחד). ; נגבו את הצמח בתמיסת סבון עדינה וחזרו על כך מדי שבוע במשך כמה שבועות. / בדקו צמחים חדשים לפני שמציבים אותם ליד אחרים. / אם הן הגיעו לשורשים (מוך לבן באדמה), שתלו מחדש וטפלו באדמה. | Mealybugs: cotton; disinfectant alcohol swab; soap weekly; roots: repot. |
| scale | כנימות מגן / בליטות קטנות וקשות על גבעולים ועלים ממצות נוזלים ומשאירות שאריות דביקות. / חפשו בליטות חומות או בז׳ לאורך גבעולים או ורידים שאפשר לגרד בציפורן. / בודדו את הצמח. ; גרדו או נגבו את הכנימות עם מקל צמר גפן טבול באלכוהול רפואי. ; נגבו את הצמח בתמיסת סבון עדינה וחזרו על כך מדי שבוע במשך כמה שבועות. / בדקו גבעולים ותחתית עלים בקנייה ובהחלפת עציץ. / אם הצמח ממשיך להידרדר, חזרו על הטיפול זמן רב יותר ושמרו אותו מבודד. | Scale: nail; alcohol; soap weekly. |
| fungus_gnats | יתושי פטריות / זבובים כהים וזעירים מטילים ביצים באדמה לחה באופן קבוע. / שימו לב לזבובים קטנים וכהים סביב האדמה, במיוחד אחרי השקיה. / תנו ל-3 עד 5 הס״מ העליונים של האדמה להתייבש בין השקיות. ; השתמשו במלכודות דבק צהובות כדי ללכוד בוגרים. ; כסו את האדמה בשכבה דקה של חול או חצץ. / הימנעו מלהשאיר את האדמה לחה כל הזמן. / אם הצמחים גם קמלים, בדקו ריקבון שורשים. | Fungus gnats: dry 3–5 cm; yellow traps; sand/gravel. |
| thrips | תריפסים / חרקים דקים וזעירים מגרדים את העלים ומשאירים פסים כסופים וגידול מעוות. / נקשו על עלה מעל נייר לבן. תריפסים נראים כרסיסים כהים וזעירים שנעים. / בודדו את הצמח. ; נגבו את העלים ורססו תמיסת סבון עדינה. ; חזרו כל 5 עד 7 ימים במשך כמה שבועות. / בדקו צמחים ופרחים חדשים לפני שמכניסים אותם הביתה. / אם הגידול החדש נשאר מעוות אחרי כמה שבועות, המשיכו בטיפול. | Thrips: silver lines; paper; 5–7 days. |
| aphids | כנימות עלה / חרקים רכים מתקבצים על גידול חדש וממצים נוזלים. / הסתכלו על ענפים רכים ותרמילי ניצן: קבוצות קטנות ירוקות, שחורות או חומות. / שטפו את הצמח או נגבו את הכנימות. ; רססו תמיסת סבון עדינה. ; חזרו כל כמה ימים עד שייעלמו. / בדקו באופן קבוע את הגידול החדש והרך. / אם הן חוזרות מהר, בודדו את הצמח והמשיכו בטיפול. | Aphids: shoots; rinse; soap; few days. |
| whiteflies | כנימות עש (זבובונים לבנים) / חרקים לבנים קטנים מתעופפים כשמפריעים לצמח. / נערו את הצמח בעדינות. ענן של זבובים לבנים זעירים מצביע על זבובונים לבנים. / בודדו את הצמח. ; השתמשו במלכודות דבק צהובות לבוגרים. ; נגבו את תחתית העלים ורססו תמיסת סבון עדינה כל 5 עד 7 ימים. / בדקו את תחתית העלים באופן קבוע. / אם הנגיעות נמשכת, חזרו על הטיפולים כמה שבועות. | Whiteflies: shake; traps; undersides 5–7 days. |
| chewing_pests | מזיקים לועסים (זחלים, שבלולים, חיפושיות) / מזיקים גדולים יותר אוכלים חורים או שוליים מרוטים בעלים. / חפשו מתחת לעלים ובאדמה, רצוי בערב, זחלים, שבלולים, חילזונות או חיפושיות. עקבות ריר הן רמז. / אספו את המזיקים ביד והרחיקו אותם מהצמח. ; בדקו צמחים סמוכים, במיוחד כאלה שבחוץ או שהוכנסו לאחרונה. ; הסירו עלים פגועים מאוד. / בדקו צמחים שהוצאתם החוצה לפני שמחזירים אותם פנימה. / אם הנזק נמשך אחרי שהסרתם את המזיקים הנראים, בדקו שוב אחרי רדת החשכה. | Chewing pests: evening; hand; neighbours; after sunset. |
| powdery_mildew | קמחונית / פטרייה יוצרת שכבה לבנה דמוית אבקה על העלים. / האבקה נמחקת ומופיעה על פני העלה העליונים. / בודדו את הצמח. ; הסירו עלים שנפגעו קשה. ; שפרו את זרימת האוויר ושמרו על עלים יבשים. ; רססו כפית סודה לשתייה בליטר מים (נסו על עלה אחד), או השתמשו במוצר המיועד לקמחונית. / תנו לצמחים מקום והימנעו מהרטבת העלים. / אם זה חוזר שוב ושוב, טפלו זמן רב יותר והורידו את הלחות. | Powdery mildew: wipes off; "sprinkle 1 tsp baking soda onto 1 litre of water" (does not say dissolve); or labelled product. |
| fungal_leaf_spot | כתמי עלים פטרייתיים / פטריות גורמות לכתמים חומים או שחורים, לעיתים עם טבעת כהה יותר או הילה צהובה. / בדקו אם לכתמים יש שוליים ברורים או הילה צהובה והם מופיעים אחרי עלים רטובים. / הסירו עלים עם הרבה כתמים. ; הימנעו מהרטבת העלים ושפרו את זרימת האוויר. ; אל תשקו בערב. / השקו את האדמה, לא את העלים. / אם הכתמים עוברים מהר לעלים חדשים, המשיכו בטיפול ובודדו את הצמח. | Fungal spots: halo; remove; no evening water; water soil. |
| bacterial_leaf_spot | כתמי עלים חיידקיים / כתמים זוויתיים רוויי מים עם הילה צהובה הם סימן להדבקה חיידקית. / חפשו כתמים שנראים רטובים או שמנוניים ומוגבלים על ידי הורידים. / הסירו עלים נגועים וזרקו אותם, לא לקומפוסט. ; שמרו על עלים יבשים ושטפו ידיים וכלים אחר כך. ; בודדו את הצמח. / השקו את האדמה והימנעו מניתזי מים. / אם זה מתפשט מהר, שקלו לזרוק את הצמח כדי להגן על האחרים. | Bacterial spots: angular; not compost; wash; consider disposal. |
| grey_mould | עובש אפור (בוטריטיס) / עובש אפור ופרוותי גדל על רקמה מתה או פגועה באוויר לח ועומד. / חפשו מוך אפור על פרחים, עלים מתים או גבעולים. / הסירו את החלקים הנגועים וזרקו אותם. ; הגבירו את זרימת האוויר והורידו את הלחות. ; הסירו באופן קבוע עלים ופרחים מתים. / הסירו חומר מת ותנו לצמח אוויר. / אם הוא עובר לגבעולים בריאים, בודדו את הצמח. | Grey mould: fuzz; remove; air; isolate. |
| rust | חלודה / פטרייה גורמת לכתמים אבקתיים כתומים או חלודים, לרוב מתחת לעלים. / שפשפו קלות כתם. אבקה כתומה על האצבע מרמזת על חלודה. / הסירו עלים נגועים. ; שמרו על עלים יבשים ושפרו את זרימת האוויר. ; בודדו את הצמח. / השקו את האדמה ושמרו על העלים יבשים. / אם זה ממשיך להתפשט, המשיכו בטיפול ובודדו את הצמח. | Rust: orange powder; remove; dry; isolate. |
| anthracnose | אנתרקנוז / מחלה פטרייתית הגורמת לכתמים כהים שקועים ולהשחמה יבשה שמתחילה בקצוות ובשוליים. / חפשו כתמים כהים ושקועים מעט עם שוליים, והשחמה שמתפשטת מהשוליים. / הסירו עלים נגועים. ; שמרו על עלים יבשים ושפרו את זרימת האוויר. ; אל תצופפו את הצמחים. / הימנעו מהרטבת העלים ותנו לצמחים מקום. / אם זה מתפשט, בודדו את הצמח. | Anthracnose: sunken; remove; don't crowd. |
| stem_rot | ריקבון גבעול / הבסיס או הגבעול נעשה רך וכהה, לרוב בגלל תנאים רטובים וקרים. / לחצו בעדינות על בסיס הגבעול. אם הוא רך, רטוב או שחור, הוא נרקב. / חתכו מעל הריקבון, ברקמה ירוקה בריאה, במספריים נקיות. ; השרישו ייחורים בריאים במים או באדמה טרייה אם אפשר. ; זרקו את החלקים הרקובים ונקו את העציץ לפני שימוש חוזר. / אל תשקו יותר מדי והימנעו מקור ולחות. / אם הריקבון מגיע לגבעול הראשי, ייתכן שהצמח לא ישרוד. הצילו כמה ייחורים. | Stem rot: cut above; root cuttings; may not survive. |
| sooty_mould | עובש פיח / ציפוי שחור גדל על טל דבש דביק שמשאירים חרקים ממצי נוזלים. / נגבו עלה במטלית לחה. אם הציפוי השחור יורד והעלה דביק, זה עובש פיח. / נגבו את הציפוי במטלית לחה. ; חפשו את המזיקים שיצרו את טל הדבש, כמו כנימות עלה, כנימות מגן או כנימות קמח, וטפלו בהם. ; שמרו על העלים נקיים. / טפלו קודם במזיקים. העובש בא בעקבותיהם. / אם הציפוי חוזר, עדיין יש מזיקים. | Sooty mould: wipes; treat pests first. |
| old_leaf_drop | נשירה רגילה של עלים ותיקים / צמחים משירים את העלים הוותיקים ביותר עם הזמן. / האם מדובר רק בעלה או שניים למטה, בעוד שאר הצמח נראה בריא? / אין צורך בפעולה. הסירו עלים שנשרו כדי לשמור על סדר. ; המשיכו בשגרת הטיפול הרגילה. / אין מה למנוע. זה חלק מהגדילה. / אם הרבה עלים נושרים בבת אחת, בדקו השקיה ואור. | Old leaf drop: one or two; nothing; many: water, light. |
| dormancy | תרדמת חורף / צמחים רבים מאטים או עוצרים גדילה כשהימים קצרים וקרירים. / האם זה חורף, והצמח בריא בשאר? / השקו בתדירות נמוכה יותר והפסיקו לדשן. ; העמידו את הצמח במקום הבהיר ביותר. ; חזרו לטיפול הרגיל באביב. / צמצמו השקיה ודישון בעונה הקרירה. / אם העלים מצהיבים או נעשים רכים, בדקו השקיית יתר. | Winter rest: water less, no feed; spring. |
| repot_shock | הלם החלפת עציץ / שורשים שהופרעו זקוקים לכמה שבועות להחלמה, ולכן עלים עלולים לצנוח או לנשור. / האם הצמח הועבר לעציץ אחר בחודש האחרון? / שמרו על אדמה לחה קלות, לא רטובה. ; הרחיקו את הצמח משמש ישירה שבועיים. ; אל תדשנו כחודש. / טפלו בשורשים בעדינות והחליפו עציץ בעונת הגידול. / אם הוא ממשיך להידרדר אחרי שישה שבועות, בדקו ריקבון שורשים. | Repot shock: slightly moist; no sun 2 weeks; no feed a month; 6 weeks: rot. |
| settling_in | הסתגלות אחרי הקנייה / בית חדש פירושו אור, לחות וטמפרטורה שונים, ולכן צמחים משירים לרוב כמה עלים או מצהיבים. / האם הצמח נקנה או הועבר בשבועות האחרונים? / העמידו אותו במקום יציב עם אור מתאים והניחו לו. ; השקו רק כשהאדמה יבשה. ; הימנעו מהחלפת עציץ או דישון למשך כמה שבועות. / תנו לצמחים חדשים מקום יציב וכמה שבועות להסתגל. / אם ההידרדרות נמשכת מעבר לחודש, בדקו מזיקים והשקיה. | Settling in: stable spot; water when dry; past a month: pests. |
| flower_fade | קמילה טבעית של פרחים / פרחים קמלים ומשחימים כשהם מסיימים, וזה טבעי. / האם הצמח סיים לפרוח לאחרונה? / הסירו פרחים קמלים וגבעולי פרחים. ; המשיכו בשגרת הטיפול הרגילה. ; חלק מהצמחים נחים מעט אחרי הפריחה. / אין מה למנוע. / אם גם העלים מצהיבים או נושרים, בדקו השקיה ואור. | Flower fade: remove spent; usual care; rest. |

## Plant names (25 of 107, read against the Latin name, none flagged)

אלוורה = Aloe vera, אנתוריום = Anthurium andraeanum, קליביה = Clivia miniata, טארו = Colocasia esculenta, רקפת = Cyclamen persicum, עשב לימון = Cymbopogon citratus, סנסוויריה = Dracaena trifasciata, פותוס = Epipremnum aureum, גרדניה = Gardenia jasminoides, קיסוס = Hedera helix, היביסקוס = Hibiscus rosa-sinensis, הורטנזיה = Hydrangea macrophylla, לבנדר = Lavandula angustifolia, נענע = Mentha spicata, מונסטרה = Monstera deliciosa, בזיליקום = Ocimum basilicum, אורגנו = Origanum vulgare, גרניום = Pelargonium, פטרוזיליה = Petroselinum crispum, סחלב = Phalaenopsis, רוזמרין = Rosmarinus officinalis, סיגלית אפריקאית = Saintpaulia ionantha, מרווה = Salvia officinalis, קורנית = Thymus vulgaris, יוקה = Yucca elephantipes

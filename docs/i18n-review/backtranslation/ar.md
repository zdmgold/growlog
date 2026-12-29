# Arabic back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Arabic, then compared with the English.
An AI checking AI translations: not a native-speaker review.

Also seen: the text alternates between نبتة (feminine) and نبات (masculine) for "plant"; one word would read better.

Interface strings: 514. Flagged: 9.

| # | Key | English | Arabic | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | إعادة المحاولة | Retry | OK |
| 2 | errorTitle | Something went wrong | حدث خطأ ما | Something went wrong | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | نأسف للإزعاج. يرجى إعادة تشغيل التطبيق أو المحاولة مرة أخرى. | Sorry for the inconvenience. Please restart the app or try again. | OK |
| 4 | today | Today | اليوم | Today | OK |
| 5 | yesterday | Yesterday | أمس | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{قبل يوم واحد} =2{قبل يومين} few{قبل {count} أيام} many{قبل {count} يومًا} other{قبل {count} يوم}} | One day ago / two days ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{قبل أسبوع واحد} =2{قبل أسبوعين} few{قبل {count} أسابيع} many{قبل {count} أسبوعًا} other{قبل {count} أسبوع}} | One week ago / two weeks ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{قبل شهر واحد} =2{قبل شهرين} few{قبل {count} أشهر} many{قبل {count} شهرًا} other{قبل {count} شهر}} | One month ago / two months ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{قبل سنة واحدة} =2{قبل سنتين} few{قبل {count} سنوات} many{قبل {count} سنة} other{قبل {count} سنة}} | One year ago / two years ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | غير مجدول | Not scheduled | OK |
| 11 | overdue | Overdue | متأخر | Late | OK |
| 12 | tomorrow | Tomorrow | غدًا | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | خلال {count, plural, =1{يوم واحد} =2{يومين} few{{count} أيام} many{{count} يومًا} other{{count} يوم}} | In one day / two days / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} اليوم | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} متأخر | {careType} late (masculine) | GENDER, one care type. "إعادة التأصيص متأخر" needs متأخرة. Proposed: "متأخر: {careType}". |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} خلال {count, plural, =1{يوم واحد} =2{يومين} few{{count} أيام} many{{count} يومًا} other{{count} يوم}} | {careType} in one day / two days / {count} days | OK |
| 17 | careTypeWater | Water | سقي | Watering | OK |
| 18 | careTypeFertilize | Fertilize | تسميد | Fertilising | OK |
| 19 | careTypeMist | Mist | رش الماء | Water spraying | OK |
| 20 | careTypeRepot | Repot | إعادة الزراعة | Replanting | INCONSISTENT. "إعادة الزراعة" (replanting) here, "إعادة التأصيص" (repotting) in reminders. Use التأصيص. |
| 21 | careTypePrune | Prune | تقليم | Pruning | OK |
| 22 | careTypeTreat | Treat | معالجة | Treating | OK |
| 23 | searchPlants | Search plants | البحث عن النباتات | Search for plants | OK |
| 24 | searchHint | Search plants... | البحث عن النباتات... | Search for plants... | OK |
| 25 | needsCare | Needs Care | بحاجة إلى رعاية | Needs care | OK |
| 26 | rooms | Rooms | الغرف | Rooms | OK |
| 27 | seeAll | See All | عرض الكل | Show all | OK |
| 28 | myGarden | My Garden | حديقتي | My garden | OK |
| 29 | noPlantsYet | No plants yet | لا توجد نباتات بعد | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | اضغط على زر + لإضافة نبتتك الأولى | Press + to add your first plant | OK |
| 31 | addPlant | Add Plant | إضافة نبتة | Add a plant | OK |
| 32 | edit | Edit | تعديل | Edit | OK |
| 33 | markAsDead | Mark as Dead | وضع علامة كنبتة ميتة | Put a mark as a dead plant | OK |
| 34 | revivePlant | Revive Plant | إحياء النبتة | Revive the plant | OK |
| 35 | sharePhotos | Share Photos | مشاركة الصور | Share photos | OK |
| 36 | delete | Delete | حذف | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | حذف النبتة؟ | Delete the plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | سيؤدي هذا إلى حذف {plantName} وجميع صوره نهائيًا. | This permanently deletes {plantName} and all its (masc.) photos. | GENDER. "صوره" (his) for a plant called نبتة elsewhere. Proposed: "صورها". |
| 39 | deletePlantSimpleMessage | This cannot be undone. | لا يمكن التراجع عن هذا الإجراء. | This cannot be undone. | OK |
| 40 | cancel | Cancel | إلغاء | Cancel | OK |
| 41 | navGarden | Garden | الحديقة | The garden | OK |
| 42 | navSchedule | Schedule | الجدول | The schedule | OK |
| 43 | navWishlist | Wishlist | قائمة الرغبات | Wish list | OK |
| 44 | navSettings | Settings | الإعدادات | Settings | OK |
| 45 | navAddPlant | Add new plant | إضافة نبتة جديدة | Add a new plant | OK |
| 46 | plantNotFound | Plant not found | النبتة غير موجودة | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | عرض الجدول الزمني للنمو | Show growth timeline | OK |
| 48 | photos | Photos | الصور | Photos | OK |
| 49 | addPhoto | Add Photo | إضافة صورة | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | تم تسجيل {careType} لـ {plantName} | {careType} was recorded for {plantName} | OK |
| 51 | growthTimelineTitle | Growth Timeline | الجدول الزمني للنمو | Growth timeline | OK |
| 52 | beforeLabel | Before | قبل | Before | OK |
| 53 | afterLabel | After | بعد | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | اسحب شريط التمرير لمقارنة النمو | Drag the slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | نمو {plantName} — تمت متابعته باستخدام GrowLog | Growth of {plantName}, followed with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | إضافة نبتة | Add a plant | OK |
| 57 | plantNameLabel | Plant name * | اسم النبتة * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | النوع (اختياري) | Species (optional) | OK |
| 59 | selectRoom | Select room | اختر الغرفة | Choose room | OK |
| 60 | careSchedule | Care Schedule | جدول الرعاية | Care schedule | OK |
| 61 | waterEvery | Water every | فترة السقي | Watering interval | OK |
| 62 | fertilizeEvery | Fertilize every | فترة التسميد | Fertilising interval | OK |
| 63 | mistEvery | Mist every | فترة الرش | Spraying interval | OK |
| 64 | repotEvery | Repot every | فترة إعادة الزراعة | Replanting interval | INCONSISTENT. "إعادة الزراعة" (replanting) here, "إعادة التأصيص" (repotting) in reminders. Use التأصيص. |
| 65 | pruneEvery | Prune every | فترة التقليم | Pruning interval | OK |
| 66 | treatEvery | Treat every | فترة المعالجة | Treatment interval | OK |
| 67 | daysSuffix | days | بالأيام | in days | OK |
| 68 | notesLabel | Notes (optional) | ملاحظات (اختياري) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | حفظ النبتة | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | اسم النبتة مطلوب | Plant name required | OK |
| 71 | settingsTitle | Settings | الإعدادات | Settings | OK |
| 72 | theme | Theme | المظهر | Appearance | OK |
| 73 | themeSystem | System | النظام | System | OK |
| 74 | themeLight | Light | فاتح | Light | OK |
| 75 | themeDark | Dark | داكن | Dark | OK |
| 76 | notifications | Notifications | الإشعارات | Notifications | OK |
| 77 | backupRestore | Backup & Restore | النسخ الاحتياطي والاستعادة | Backup and restore | OK |
| 78 | exportData | Export Data | تصدير البيانات | Export data | OK |
| 79 | importData | Import Data | استيراد البيانات | Import data | OK |
| 80 | about | About | حول | About | OK |
| 81 | version | Version | الإصدار | Version | OK |
| 82 | privacyPolicy | Privacy Policy | سياسة الخصوصية | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | شروط الخدمة | Terms of service | OK |
| 84 | support | Support | الدعم | Support | OK |
| 85 | proFeatures | Pro Features | ميزات Pro | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | الترقية إلى Pro | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | استعادة المشتريات | Restore purchases | OK |
| 88 | adFree | Ad-free experience | تجربة خالية من الإعلانات | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | التعرف على النباتات بالذكاء الاصطناعي | Plant recognition with AI | OK |
| 90 | cloudSync | Cloud Sync | مزامنة السحابة | Cloud sync | OK |
| 91 | monthly | Monthly | شهريًا | Monthly | OK |
| 92 | yearly | Yearly | سنويًا | Yearly | OK |
| 93 | roomsTitle | Rooms | الغرف | Rooms | OK |
| 94 | addRoom | Add Room | إضافة غرفة | Add room | OK |
| 95 | roomNameLabel | Room name | اسم الغرفة | Room name | OK |
| 96 | save | Save | حفظ | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | حذف الغرفة؟ | Delete room? | OK |
| 98 | wishlistTitle | Wishlist | قائمة الرغبات | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | نباتات للشراء | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | لا توجد عناصر في قائمة الرغبات | No items in wish list | OK |
| 101 | moveToGarden | Move to Garden | النقل إلى الحديقة | Move to garden | OK |
| 102 | careScheduleTitle | Care Schedule | جدول الرعاية | Care schedule | OK |
| 103 | upcoming | Upcoming | القادمة | Upcoming | OK |
| 104 | overdueTab | Overdue | المتأخرة | Late | OK |
| 105 | all | All | الكل | All | OK |
| 106 | noUpcomingCare | No upcoming care | لا توجد رعاية قادمة | No upcoming care | OK |
| 107 | noOverdueCare | No overdue care | لا توجد رعاية متأخرة | No late care | OK |
| 108 | noPhotosYet | No photos yet | لا توجد صور بعد | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | أضف المزيد من القياسات لرؤية الاتجاهات | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | النمو خلال {duration} | Growth during {duration} | OK |
| 111 | heightLabel | Height | الارتفاع | Height | OK |
| 112 | leavesLabel | Leaves | الأوراق | Leaves | OK |
| 113 | undo | Undo | تراجع | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | نمو نبتتي مع GrowLog | My plant's growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | نمو {plantName} — تمت متابعته باستخدام GrowLog | Growth of {plantName}, followed with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | نسخة GrowLog الاحتياطية | GrowLog backup copy | OK |
| 117 | noSchedule | No schedule | لا يوجد جدول | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | بطاقة النبتة {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}، {count, plural, =1{نبتة واحدة} =2{نبتتان} few{{count} نباتات} many{{count} نباتًا} other{{count} نبات}} | {roomName}, one plant / two / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | صورة بتاريخ {date} | Photo dated {date} | OK |
| 121 | logCareAccessibility | Log {careType} | تسجيل {careType} | Record {careType} | OK |
| 122 | takePhoto | Take Photo | التقاط صورة | Take a photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | اختيار من المعرض | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | فشل في إضافة النبتة | Failed to add plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | فشل في تحديث النبتة | Failed to update plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | فشل في حذف النبتة | Failed to delete plant | OK |
| 127 | failedToLogCare | Failed to log care | فشل في تسجيل الرعاية | Failed to record care | OK |
| 128 | failedToAddPhoto | Failed to add photo | فشل في إضافة الصورة | Failed to add photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | فشل في إضافة القياس | Failed to add measurement | OK |
| 130 | failedToClearData | Failed to clear all data | فشل في مسح جميع البيانات | Failed to erase all data | OK |
| 131 | failedToExportBackup | Failed to export backup | فشل في تصدير النسخة الاحتياطية | Failed to export backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | أضف صورتين على الأقل لرؤية الجدول الزمني للنمو | Add at least two photos to see the growth timeline | OK |
| 133 | navHome | Home | الرئيسية | Home | OK |
| 134 | scansTab | Scans | الفحوصات | Checks | OK |
| 135 | scanAPlant | Scan a plant | فحص نبتة | Check a plant | OK |
| 136 | greetingMorning | Good morning | صباح الخير | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | مساء الخير | Good evening | OK |
| 138 | greetingEvening | Good evening | مساء الخير | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | افحص نبتة أو أضفها لتبدأ حديقتك | Check or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | حديقتك محدّثة | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{نبتة واحدة تحتاج إلى عناية اليوم} =2{نبتتان تحتاجان إلى عناية اليوم} few{{count} نباتات تحتاج إلى عناية اليوم} many{{count} نباتًا تحتاج إلى عناية اليوم} other{{count} نبات تحتاج إلى عناية اليوم}} | One plant needs care today / two / {count} plants | OK |
| 142 | headerChangeLanguage | Change language | تغيير اللغة | Change language | OK |
| 143 | headerToLight | Switch to light theme | التبديل إلى المظهر الفاتح | Switch to light appearance | OK |
| 144 | headerToDark | Switch to dark theme | التبديل إلى المظهر الداكن | Switch to dark appearance | OK |
| 145 | heroBadge | PLANT SCAN | فحص النباتات | Plant checking | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | وجّه الكاميرا للتعرّف عليها وفحص صحتها والحصول على خطوات العناية. | Point the camera to recognise it, check health and get care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | تعرّف على نبتة وافحص صحتها وابدأ خطة العناية بها. | Recognise a plant, check its health and start its care plan. | OK |
| 148 | openCamera | Open camera | فتح الكاميرا | Open camera | OK |
| 149 | gallery | Gallery | المعرض | Gallery | OK |
| 150 | myScans | My scans | فحوصاتي | My checks | OK |
| 151 | askPaul | Ask Paul | اسأل بول | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | إعدادات اتصال الذكاء الاصطناعي | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | تم ربط الذكاء الاصطناعي · {provider} | AI linked · {provider} | OK |
| 154 | addYourApiKey | Add your API key | أضف مفتاح API الخاص بك | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | مطلوب لفحص النباتات والدردشة | Required to check plants and chat | OK |
| 156 | healthHealthy | Healthy | بصحة جيدة | In good health | OK |
| 157 | healthWatch | Keep an eye on it | راقبها | Watch it | OK |
| 158 | healthAttention | Needs attention | تحتاج إلى عناية | Needs care | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}، تم الفحص {date} | {name}, checked {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | حذف هذا الفحص؟ | Delete this check? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | ستتم إزالة {name} من السجل. | {name} will be removed from the record. | OK |
| 162 | noScansTitle | No scans yet | لا توجد فحوصات بعد | No checks yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | افحص نبتة من الشاشة الرئيسية وستظهر هنا. | Check a plant from the main screen and it appears here. | OK |
| 164 | deleteScanTooltip | Delete scan | حذف الفحص | Delete check | OK |
| 165 | plantsTab | Plants | النباتات | Plants | OK |
| 166 | clearSearch | Clear search | مسح البحث | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | حديقتك فارغة | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | افحص نبتة أو أضف واحدة يدويًا. | Check a plant or add one manually. | OK |
| 169 | noPlantsMatch | No plants match | لا توجد نباتات مطابقة | No matching plants | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | جرّب بحثًا أو غرفة أخرى. | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | لم يتم العثور على كاميرا في هذا الجهاز. | No camera found on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | تم إيقاف الوصول إلى الكاميرا. اسمح به من إعدادات هاتفك أو اختر صورة بدلًا من ذلك. | Camera access is off. Allow it in phone settings or choose a photo instead. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | تعذّر تشغيل الكاميرا. يمكنك اختيار صورة بدلًا من ذلك. | Could not start the camera. You can choose a photo instead. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | تعذّر التقاط الصورة. حاول مرة أخرى. | Could not take the photo. Try again. | OK |
| 175 | closeCamera | Close camera | إغلاق الكاميرا | Close camera | OK |
| 176 | flashLabel | Flash | الفلاش | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | املأ الإطار بورقة أو بالنبتة كاملة | Fill the frame with a leaf or the whole plant | OK |
| 178 | useSystemCamera | Use the phone camera app | استخدام تطبيق كاميرا الهاتف | Use the phone camera app | OK |
| 179 | todaysCare | Today’s care | عناية اليوم | Today's care | OK |
| 180 | recentScans | Recent scans | أحدث الفحوصات | Latest checks | OK |
| 181 | noPlantsFilter | No plants match this filter. | لا توجد نباتات تطابق هذه التصفية. | No plants match this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | تم حذف {name} | {name} was deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | ستظهر النباتات التي تضيفها هنا على شكل بطاقات. | Plants you add appear here as cards. | OK |
| 184 | openPlant | Open plant | فتح النبتة | Open the plant | OK |
| 185 | plusMore | +{count} more | +{count} أخرى | +{count} others | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | تحديد {careType} كمكتمل لـ {plantName} | Mark {careType} as completed for {plantName} | OK |
| 187 | allCaughtUp | All caught up | لا شيء متبقٍ | Nothing remaining | OK |
| 188 | noCareScheduledYet | No care scheduled yet | لا توجد عناية مجدولة بعد | No care scheduled yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | التالي: {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | افتح نبتة وحدد جدول سقي لترى المهام هنا. | Open a plant and set a watering schedule to see tasks here. | OK |
| 191 | dueNow | Due now | مستحق الآن | Due now | OK |
| 192 | dueNowCount | Due now · {count} | مستحق · {count} | Due · {count} | OK |
| 193 | thisWeek | This week | هذا الأسبوع | This week | OK |
| 194 | later | Later | لاحقًا | Later | OK |
| 195 | nothingComingUp | Nothing coming up | لا شيء قادم | Nothing coming | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | ستظهر هنا العناية المجدولة لنباتاتك. | Your plants' scheduled care appears here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | افحص نبتة أو أضفها لبدء جدول العناية بها. | Check or add a plant to start its care schedule. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}، فتح النبتة | {name}, open the plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | متأخر {count, plural, =1{يومًا واحدًا} =2{يومين} few{{count} أيام} many{{count} يومًا} other{{count} يوم}} | Late by one day / two / {count} days | OK |
| 200 | speciesNotSet | Species not set | لم يتم تحديد النوع | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | تصفية {name} | Filter {name} | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | تعذّر الحفظ. حاول مرة أخرى. | Could not save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | أضف مفتاح API الخاص بك لفحص النباتات. | Add your API key to check plants. | OK |
| 204 | languageTitle | Language | اللغة | Language | OK |
| 205 | phoneDefault | Phone default | افتراضي الهاتف | Phone default | OK |
| 206 | backLabel | Back | رجوع | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | حدث خطأ أثناء الفحص. حاول مرة أخرى. | An error happened during the check. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | تمت إضافة {name} إلى حديقتك | {name} was added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | تعذّر حفظ النبتة. حاول مرة أخرى. | Could not save the plant. Try again. | OK |
| 210 | lookingClosely | Looking closely… | جارٍ الفحص بدقة… | Checking carefully… | OK |
| 211 | scanDidNotFinish | The scan did not finish | لم يكتمل الفحص | The check did not complete | OK |
| 212 | tryAgain | Try again | حاول مرة أخرى | Try again | OK |
| 213 | checkMyApiKey | Check my API key | التحقق من مفتاح API | Verify the API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | هذه لا تبدو كنبتة | This does not look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | حاول مرة أخرى بصورة واضحة وقريبة لورقة أو للنبتة كاملة. | Try again with a clear close photo of a leaf or the whole plant. | OK |
| 216 | confidenceHigh | High confidence | ثقة عالية | High confidence | OK |
| 217 | confidenceMedium | Medium confidence | ثقة متوسطة | Medium confidence | OK |
| 218 | confidenceLow | Low confidence | ثقة منخفضة | Low confidence | OK |
| 219 | whatToDo | What to do | ما الذي يجب فعله | What must be done | OK |
| 220 | keepHealthy | Keep it healthy | حافظ على صحتها | Keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | قد تكون توجيهات الذكاء الاصطناعي خاطئة. في حال وجود مشكلة خطيرة، استشر مشتلًا محليًا. | AI guidance may be wrong. For a serious problem consult a local nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | لم تصل بعض التفاصيل. | Some details did not arrive. | OK |
| 223 | getDetails | Get details | احصل على التفاصيل | Get the details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | لم تتضمن هذه النتيجة أي مواعيد للعناية. بعد الحفظ، حدّد جدول عناية في صفحة النبات. | This result contained no care timings. After saving set a care schedule on the plant page. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | شاهد فيديوهين قصيرين واحصل على نصف ساعة بلا إعلانات | Watch two short videos and get half an hour without ads | OK |
| 226 | rewardWatch | Watch | شاهد | Watch | OK |
| 227 | rewardWatchMore | Watch more | شاهد المزيد | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | تمت مشاهدة {n} من 2 فيديو | {n} of 2 videos watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | بلا إعلانات حتى {time} | No ads until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | بلا إعلانات حتى غدًا {time} | No ads until tomorrow {time} (grammar slip) | GRAMMAR. "حتى غدًا {time}". Proposed: "حتى الغد، الساعة {time}". |
| 231 | rewardExtend | Extend and stay ad-free longer | مدّد وابقَ بلا إعلانات لفترة أطول | Extend and stay ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | هذا كل شيء لهذه الساعة. ستتوفر مقاطع فيديو أخرى عند {time} | That's all for this hour. More videos available at {time} | WORDING. "عند {time}" should be "الساعة {time}". |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | لا يوجد فيديو جاهز بعد. حاول مجددًا بعد قليل. | No video ready yet. Try shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | شاهد الفيديو كاملًا لتحصل على المكافأة. | Watch the whole video to get the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | لم يتم قبول هذا المفتاح. تحقق منه وحاول مرة أخرى. | This key was not accepted. Check and try again. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | وصل هذا المفتاح إلى حدّه. انتظر قليلًا أو استخدم مزوّدًا آخر. | This key reached its limit. Wait a little or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | خدمة الذكاء الاصطناعي مشغولة الآن. حاول مرة أخرى بعد قليل. | The AI service is busy now. Try shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | تعذّر الوصول إلى خدمة الذكاء الاصطناعي. تحقق من اتصالك بالإنترنت. | Could not reach the AI service. Check internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | استغرقت خدمة الذكاء الاصطناعي وقتًا طويلًا في الرد. حاول مجددًا أو استخدم نموذجًا أو مزوّدًا آخر. | The AI service took too long. Try again or use another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | أعاد الذكاء الاصطناعي إجابة فارغة. حاول مرة أخرى. | The AI returned an empty answer. Try again. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | أعادت خدمة الذكاء الاصطناعي خطأً ({code}). | The AI service returned an error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | نموذج الذكاء الاصطناعي المتصل لا يستطيع قراءة الصور. اربط مزوّدًا أو نموذجًا آخر. | The connected AI model can't read photos. Link another provider or model. | OK |
| 243 | aiErrPasteKey | Paste your key first. | الصق مفتاحك أولًا. | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | ليس لهذا المفتاح نماذج قابلة للاستخدام. | This key has no usable models. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | انقطعت إجابة الذكاء الاصطناعي قبل أن تحدد النبات وحالته الصحية. حاول مرة أخرى. | The AI answer was cut off before stating the plant and its health. Try again. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | لم أستطع الإجابة: {reason} | I could not answer: {reason} | OK |
| 247 | aiActive | Active | نشط | Active | OK |
| 248 | aiSaved | Saved | محفوظ | Saved | OK |
| 249 | useThisProvider | Use this | استخدم هذا | Use this | OK |
| 250 | reminderTitleWater | Water {plant} | سقي: {plant} | Watering: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | تسميد: {plant} | Fertilising: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | رشّ: {plant} | Spray: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | إعادة تأصيص: {plant} | Repotting: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | تقليم: {plant} | Pruning: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | علاج: {plant} | Treatment: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | حان وقت السقي: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | حان وقت التسميد: {plant} | Time to fertilise: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | حان وقت الرش: {plant} | Time to spray: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | حان وقت إعادة التأصيص: {plant} | Time to repot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | حان وقت التقليم: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | حان وقت العلاج: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | تذكيرات العناية بالنباتات | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | تذكيرات بالسقي والتسميد ومهام العناية الأخرى بالنباتات | Reminders for watering, fertilising and other care | OK |
| 264 | unknownPlant | Unknown plant | نبتة غير معروفة | Unknown plant | OK |
| 265 | careNounWater | Watering | السقي | Watering | OK |
| 266 | careNounFertilize | Fertilizing | التسميد | Fertilising | OK |
| 267 | careNounMist | Misting | الرش | Spraying | OK |
| 268 | careNounRepot | Repotting | إعادة التأصيص | Repotting | OK |
| 269 | careNounPrune | Pruning | التقليم | Pruning | OK |
| 270 | careNounTreat | Treatment | العلاج | Treatment | OK |
| 271 | severityLabel | Severity: {level} | الخطورة: {level} | Severity: {level} | OK |
| 272 | severityNone | None | لا يوجد | None | OK |
| 273 | severityLow | Low | منخفضة | Low | OK |
| 274 | severityMedium | Medium | متوسطة | Medium | OK |
| 275 | severityHigh | High | عالية | High | OK |
| 276 | severityCritical | Critical | حرجة | Critical | OK |
| 277 | suggestedCare | Suggested care | العناية المقترحة | Suggested care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | نقاط بداية من الذكاء الاصطناعي. عدّلها بعد أن تتعرّف على نبتتك. | AI starting points. Adjust after you know your plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{كل يوم} =2{كل يومين} few{كل {count} أيام} many{كل {count} يومًا} other{كل {count} يوم}} | every day / every two days / every {count} days | OK |
| 280 | lightLabel | Light | الضوء | Light | OK |
| 281 | lightLow | Low | قليل | Little | OK |
| 282 | lightMedium | Medium | متوسط | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | ساطع غير مباشر | Bright indirect | OK |
| 284 | lightDirect | Direct sun | شمس مباشرة | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | تم الحفظ في {name} | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | في حديقتك · فتح | In your garden · Open | OK |
| 287 | saving | Saving… | جارٍ الحفظ… | Saving… | OK |
| 288 | saveToGarden | Save to garden | حفظ في الحديقة | Save to garden | OK |
| 289 | moreOptions | More options | المزيد من الخيارات | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | أضف مفتاح API الخاص بك لفحص صحة النبتة. | Add your API key to check plant health. | OK |
| 291 | photoAddedTo | Photo added to {name} | تمت إضافة الصورة إلى {name} | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | تعذّر حفظ الصورة. حاول مرة أخرى. | Could not save the photo. Try again. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | اسأل بول عن هذه النبتة | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | تعديل جدول العناية | Edit care schedule | OK |
| 295 | doctorCheckHealth | Doctor: check health | طبيب النبات: فحص الصحة | Plant doctor: check health | OK |
| 296 | addedOn | Added: {date} | أُضيفت: {date} | Added: {date} | OK |
| 297 | careTitle | Care | العناية | Care | OK |
| 298 | editScheduleAction | Edit schedule | تعديل الجدول | Edit schedule | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | لا يوجد جدول عناية بعد. اضغط تعديل الجدول لإضافة واحد. | No care schedule yet. Press edit schedule to add one. | OK |
| 300 | logCareNow | Log care now | تسجيل عناية الآن | Record care now | OK |
| 301 | growthTitle | Growth | النمو | Growth | OK |
| 302 | doctorTitle | Doctor | طبيب النبات | Plant doctor | OK |
| 303 | notesTitle | Notes | ملاحظات | Notes | OK |
| 304 | dueToday | Due today | مستحق اليوم | Due today | OK |
| 305 | dueTomorrow | Due tomorrow | مستحق غدًا | Due tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | تحديد {careType} كمكتمل | Mark {careType} as completed | OK |
| 307 | logCareType | Log {careType} | تسجيل {careType} | Record {careType} | OK |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | التقط صورة وتحقق من حال {name}. تُحفظ كل عملية فحص هنا. | Take a photo and check how {name} is. Every check is saved here. | OK |
| 309 | checkHealth | Check health | فحص الصحة | Check health | OK |
| 310 | historyTitle | History | السجل | Record | OK |
| 311 | lookingHealthy | Looking healthy | تبدو بصحة جيدة | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | عدد الأيام بين كل نوع من العناية. تتبع التذكيرات هذا الجدول. | Number of days between each care type. Reminders follow this schedule. | OK |
| 313 | addShort | Add | إضافة | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | أيام أقل لـ {careType} | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | أيام أكثر لـ {careType} | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | أضف صورة الآن وأخرى لاحقًا لترى كيف تنمو {name}. اضغط إضافة صورة. | Add a photo now and another later to see how {name} grows. Press add photo. | OK |
| 317 | photoFirst | First | الأولى | The first | OK |
| 318 | photoLatest | Latest | الأحدث | The latest | OK |
| 319 | photosCount | {count} photos | {count, plural, =1{صورة واحدة} =2{صورتان} few{{count} صور} many{{count} صورة} other{{count} صورة}} | One photo / two / {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | الصور: {count}، على مدى {days, plural, =1{يوم واحد} =2{يومين} few{{days} أيام} many{{days} يومًا} other{{days} يوم}} | Photos: {count}, over one day / {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | افتح {url} في المتصفح. | Open {url} in browser. | OK |
| 322 | aiStarting | Starting… | جارٍ البدء… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | حدث خطأ ما. حاول مرة أخرى. | Something went wrong. Try again. | OK |
| 324 | connectAiTitle | Connect AI | ربط الذكاء الاصطناعي | Link AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | يستخدم الفحص والدردشة مزوّد ذكاء اصطناعي تختاره. الصق مفتاحك واضغط ربط. | Checking and chat use an AI provider you choose. Paste your key and press link. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | يُخزَّن مفتاحك مشفّرًا على هذا الهاتف. ويُرسل فقط إلى المزوّد الذي تختاره ولا يصلنا أبدًا. | Your key is stored encrypted on this phone. Sent only to the provider you choose, never reaches us. | OK |
| 327 | switchProvider | Switch provider | تغيير المزوّد | Change provider | OK |
| 328 | chooseProvider | Choose a provider | اختر مزوّدًا | Choose a provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | الصق مفتاح {provider} الخاص بك | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | إخفاء المفتاح | Hide key | OK |
| 331 | showKey | Show key | إظهار المفتاح | Show key | OK |
| 332 | pasteAction | Paste | لصق | Paste | OK |
| 333 | getAKey | Get a key | الحصول على مفتاح | Get a key | OK |
| 334 | connectAction | Connect | ربط | Link | OK |
| 335 | connectedToProvider | Connected to {provider} | تم الربط مع {provider} | Linked with {provider} | OK |
| 336 | modelLabel | Model | النموذج | Model | OK |
| 337 | modelNamed | Model: {model} | النموذج: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | تمكّن هذا النموذج من الدردشة لكنه لم يستطع قراءة الصور، لذا تم إيقاف الفحص. اختر نموذجًا آخر أعلاه أو بدّل المزوّد. | This model could chat but not read photos, so checking is off. Choose another model above or switch provider. | OK |
| 339 | removeKey | Remove key | إزالة المفتاح | Remove key | OK |
| 340 | connectedLabel | Connected | متصل | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | الدفع حسب الاستخدام | Pay per use | OK |
| 342 | hintFreeTier | Free tier available | تتوفر باقة مجانية | Free plan available | OK |
| 343 | hintCheckPricing | Check pricing | راجع الأسعار | Review prices | OK |
| 344 | hintSomeFree | Some free models | بعض النماذج مجانية | Some models free | OK |
| 345 | couldNotOpen | Could not open {url} | تعذّر فتح {url} | Could not open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | ملف النسخ الاحتياطي غير صالح | Invalid backup file | OK |
| 347 | backupImported | Backup imported | تم استيراد النسخة الاحتياطية | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | فشلت عملية الشراء. حاول مرة أخرى. | Purchase failed. Try again. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | تمت استعادة المشتريات | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | لم يتم العثور على مشتريات سابقة | No previous purchases found | OK |
| 351 | settingsAiConnected | AI connected: {provider} | تم ربط الذكاء الاصطناعي: {provider} | AI linked: {provider} | OK |
| 352 | clearAllData | Clear All Data | مسح كل البيانات | Erase all data | OK |
| 353 | websiteLabel | Website | الموقع الإلكتروني | Website | OK |
| 354 | helpSupport | Help & Support | المساعدة والدعم | Help and support | OK |
| 355 | contactUs | Contact us | اتصل بنا | Contact us | OK |
| 356 | paulStarter1 | How often should I water it? | كم مرة يجب أن أسقيها؟ | How often should I water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | لماذا تصفرّ الأوراق؟ | Why are the leaves turning yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | هل تحتاج إلى مزيد من الضوء؟ | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | متى يجب أن أعيد زراعتها في أصيص جديد؟ | When should I replant it in a new pot? | INCONSISTENT. "إعادة الزراعة" (replanting) here, "إعادة التأصيص" (repotting) in reminders. Use التأصيص. |
| 360 | paulStarter5 | How often should I feed it? | كم مرة يجب أن أسمّدها؟ | How often should I fertilise it? | OK |
| 361 | paulPickPlant | Choose a plant | اختر نباتًا | Choose a plant | OK |
| 362 | paulPickPlantTitle | Which plant? | أي نبات؟ | Which plant? | OK |
| 363 | paulYourGarden | Your garden | حديقتك | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | ابحث عن أسماء النباتات | Search plant names | OK |
| 365 | paulWorksOffline | Works offline | يعمل بدون إنترنت | Works without internet | OK |
| 366 | paulCheckProblem | Check a plant problem | افحص مشكلة في نبات | Check a problem in a plant | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: اسقِه كل {days, plural, few{{days} أيام} many{{days} يومًا} other{{days} يوم}} تقريبًا كبداية. عدّل ذلك حسب الإضاءة والوعاء والموسم والمناخ. | {name}: water it every {days} days roughly to start. Adjust for light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: سمّده كل {days, plural, few{{days} أيام} many{{days} يومًا} other{{days} يوم}} تقريبًا كبداية. | {name}: fertilise it every {days} days roughly to start. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} لا يحتاج إلى تسميد منتظم. | {name} does not need regular fertilising. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} ينمو بشكل أفضل في إضاءة منخفضة. | {name} grows better in low light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} ينمو بشكل أفضل في إضاءة متوسطة. | {name} grows better in medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} ينمو بشكل أفضل في ضوء ساطع غير مباشر. | {name} grows better in bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} ينمو بشكل أفضل في أشعة الشمس المباشرة. | {name} grows better in direct sunlight. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | النمو الشاحب أو المتطاول قد يعني قلة الضوء، والبقع المبيّضة أو المحروقة قد تعني زيادته. | Pale or stretched growth may mean little light; bleached or burnt spots may mean too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | للأوراق الصفراء عدة أسباب محتملة. أجب عن بضعة أسئلة وسأضيّق الاحتمالات. | Yellow leaves have several possible causes. Answer a few questions and I'll narrow them. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | عادةً يحتاج النبات إلى وعاء أكبر عندما تلتف الجذور داخل الوعاء أو تخرج من فتحات التصريف. | A plant usually needs a bigger pot when roots wrap inside or exit drain holes. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | لا أستطيع الإجابة عن ذلك دون اتصال. | I can't answer that without a connection. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | لذلك أسباب عدة. أجب عن بضعة أسئلة وسأحدد السبب. | There are several causes. Answer a few questions and I'll identify the cause. | OK |
| 379 | paulTipTreat | How do I treat this? | كيف أعالج هذا؟ | How do I treat this? | OK |
| 380 | paulTipCause | What caused it? | ما سبب ذلك؟ | What caused this? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | كيف أحافظ على صحتها؟ | How do I keep it healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | أخبرني باسم النبتة أو أرسل لي صورة لها. | Tell me the plant's name or send me a photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | ليست لديّ بعد بيانات عناية لـ {name}. | I don't yet have care data for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | افتح فاحص الأعراض | Open symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | التذكيرات متوقفة. فعّل إشعارات GrowLog من إعدادات الهاتف. | Reminders are stopped. Turn on GrowLog notifications in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | فتح الإعدادات | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | كيف تريد التنزيل؟ | How do you want to download? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | أنت تشاهد **{name}**. ماذا تود أن تعرف؟ | You are viewing **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | أنا بول. اسألني عن السقي أو الضوء أو الآفات أو أي شيء يبدو غريبًا في نبتة. | I am Paul. Ask me about watering, light, pests or anything odd in a plant. | OK |
| 390 | notConnected | Not connected | غير متصل | Not connected | OK |
| 391 | clearChat | Clear chat | مسح الدردشة | Clear chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | تحتاج الدردشة إلى اتصال بالذكاء الاصطناعي. أضف مفتاح API للتحدث مع بول. | Chat needs an AI connection. Add your API key to talk with Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | اربط الذكاء الاصطناعي للدردشة | Link AI to chat | OK |
| 394 | sendLabel | Send | إرسال | Send | OK |
| 395 | addToWishlist | Add to wishlist | إضافة إلى قائمة الرغبات | Add to wish list | OK |
| 396 | addWish | Add wish | إضافة رغبة | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | احتفظ بقائمة بالنباتات التي تود زراعتها. | Keep a list of plants you'd like to grow. | OK |
| 398 | wishedOn | Wished: {date} | أُضيفت إلى القائمة: {date} | Added to the list: {date} | OK |
| 399 | removeNamed | Remove {name} | إزالة {name} | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | تمت إزالة {name} | {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | مثال: Monstera deliciosa | Example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | فعّل أنواع العناية التي تحتاجها هذه النبتة. تبدأ التذكيرات من اليوم. | Turn on the care types this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | التقط صورة أو اختر واحدة من المعرض | Take a photo or pick one from the gallery | OK |
| 404 | addAPhoto | Add a photo | إضافة صورة | Add photo | OK |
| 405 | changePhoto | Change photo | تغيير الصورة | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | لا توجد غرف بعد | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | جمّع النباتات حسب مكانها، مثل المطبخ أو الشرفة. | Group plants by place, like kitchen or balcony. | OK |
| 408 | newRoom | New room | غرفة جديدة | New room | OK |
| 409 | editRoom | Edit room | تعديل الغرفة | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{نبتة واحدة} =2{نبتتان} few{{count} نباتات} many{{count} نباتًا} other{{count} نبات}} | One plant / two / {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | التعرّف على النباتات | Recognise plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | اختر كيف يتعرّف GrowLog على نباتاتك. | Choose how GrowLog recognises your plants. | OK |
| 413 | offUseModel | Use the offline model | استخدام النموذج دون اتصال | Use the offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | تنزيل لمرة واحدة. يعمل بدون إنترنت ويُبقي صورك على هذا الهاتف. | One-time download. Works without internet and keeps your photos on this phone. | OK |
| 415 | offUseKey | Use my own AI key | استخدام مفتاح الذكاء الاصطناعي الخاص بي | Use my own AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | اربط Anthropic وOpenAI وGoogle Gemini وغيرها. تتوفر أيضًا باقات مجانية. | Link Anthropic, OpenAI, Google Gemini and others. Free plans also available. | OK |
| 417 | offDownloadTitle | Download the offline model | تنزيل النموذج دون اتصال | Download the offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | حوالي {size} ميغابايت. كيف تريد التنزيل؟ | About {size} MB. How do you want to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | عبر Wi-Fi فقط | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | موصى به. يبدأ بمجرد اتصالك بشبكة Wi-Fi. | Recommended. Starts once connected to Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | استخدام بيانات الهاتف | Use phone data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | يبدأ الآن. قد يستهلك جزءًا من باقة بياناتك. | Starts now. May use part of your data. | OK |
| 423 | offBack | Back | رجوع | Back | OK |
| 424 | offStopped | Download stopped | توقف التنزيل | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | بانتظار Wi-Fi | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | سيبدأ تلقائيًا عندما يتصل هذا الهاتف بشبكة Wi-Fi. | Will start automatically when the phone connects to Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | جارٍ تنزيل النموذج دون اتصال | Downloading offline model | OK |
| 428 | offStarting | Starting… | جارٍ البدء… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done} ميغابايت من {total} ميغابايت · {pct}% | {done} MB of {total} MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | يمكنك إغلاق هذه الشاشة ومواصلة استخدام التطبيق. التنزيل مستمر. | You can close this screen and keep using the app. Download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | لا يوجد اتصال بالإنترنت. تحقق منه وحاول مرة أخرى. | No internet. Check and try again. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | انتهت مهلة الاتصال. حاول مرة أخرى. | Connection timed out. Try again. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | تعذّر الوصول إلى الخادم بشكل صحيح. حاول لاحقًا. | Could not reach the server properly. Try later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | انقطع التنزيل. حاول مرة أخرى. | Download cut. Try again. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | الملف الذي تم تنزيله تالف. حاول مرة أخرى. | Downloaded file is damaged. Try again. | OK |
| 436 | offFailedGeneric | The download did not finish. | لم يكتمل التنزيل. | Download not completed. | OK |
| 437 | offIdentify | Identify | تعرّف | Recognise | OK |
| 438 | offIdentifying | Identifying on this phone… | جارٍ التعرّف على النبتة على هذا الهاتف… | Recognising the plant on this phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | لا حاجة إلى إنترنت. قد يستغرق ذلك بضع ثوانٍ. | No internet needed. May take a few seconds. | OK |
| 440 | offWentWrong | Something went wrong | حدث خطأ ما | Something went wrong | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | تعذّر التعرّف على هذه الصورة على الهاتف. حاول بصورة أوضح. | Could not recognise this photo on the phone. Try a clearer one. | OK |
| 442 | offAskAiInstead | Ask the AI instead | اسأل الذكاء الاصطناعي بدلًا من ذلك | Ask AI instead | OK |
| 443 | offNotSure | I'm not sure what this is | لست متأكدًا مما هذا | I'm not sure what this is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | لا يبدو نباتًا أعرفه بعد. جرّب صورة أقرب لورقة أو للنبتة كاملة في إضاءة جيدة. | It doesn't look like a plant I know yet. Try a closer photo of a leaf or whole plant in good light. | OK |
| 445 | offTakeAnother | Take another photo | التقاط صورة أخرى | Take another photo | OK |
| 446 | offSecondOpinion | Second opinion with AI | رأي ثانٍ من الذكاء الاصطناعي | Second opinion from AI | OK |
| 447 | offLooksLikeThis | Looks like this | يبدو مثل هذا | Looks like this | OK |
| 448 | offWhichOne | Which one is it? | أيّها هو؟ | Which one is it? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | تم التعرّف عليه على هذا الهاتف. اختر آخر إن لم يكن صحيحًا. | Recognised on this phone. Choose another if wrong. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | هذه أقرب النتائج. اضغط على الصحيح. | These are the closest results. Press the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | لا تُفحص الصحة دون اتصال. بعد الحفظ، استخدم طبيب النبات على النبتة مع مفتاح ذكاء اصطناعي لفحص الصحة. | Health isn't checked offline. After saving use plant doctor with an AI key. | OK |
| 452 | offLikely | Likely · {pct}% | محتمل · {pct}% | Probable · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | إعداد التعرّف على النباتات | Set up plant recognition | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | نزّل النموذج دون اتصال أو اربط مفتاح الذكاء الاصطناعي الخاص بك | Download the offline model or link your own AI key | OK |
| 455 | offDownloadingCard | Downloading offline model | جارٍ تنزيل النموذج دون اتصال | Downloading offline model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · اضغط لعرض التقدّم | {pct}% · press to show progress | OK |
| 457 | offReady | Offline model ready | النموذج دون اتصال جاهز | Offline model ready | OK |
| 458 | offModelLabel | Offline model | النموذج دون اتصال | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | مثبّت. يتعرّف على النباتات بدون إنترنت. اضغط للإزالة. | Installed. Recognises plants without internet. Press to remove. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | جارٍ التنزيل… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | نزّل لتتعرّف على النباتات بدون إنترنت | Download to recognise plants without internet | OK |
| 462 | offRemoveTitle | Remove the offline model? | إزالة النموذج دون اتصال؟ | Remove offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | يمكنك تنزيله مرة أخرى لاحقًا. لا تتأثر نباتاتك وصورك. | You can download it again later. Plants and photos unaffected. | OK |
| 464 | offRemove | Remove | إزالة | Remove | OK |
| 465 | offCareTitle | Care starting points | نقاط بداية للعناية | Starting points for care | OK |
| 466 | offCareWater | Water about every {days} days | فترة السقي التقريبية: {days} بالأيام | Approximate watering interval: {days} in days (odd word order) | UNCLEAR. "{days} بالأيام" reads oddly. Proposed: "كل {days} أيام تقريبًا" with plural forms. |
| 467 | offCareFeed | Feed about every {days} days | فترة التسميد التقريبية: {days} بالأيام | Approximate fertilising interval: {days} in days (odd word order) | UNCLEAR. "{days} بالأيام" reads oddly. Proposed: "كل {days} أيام تقريبًا" with plural forms. |
| 468 | offCareNote | General guidance. You can change it on the plant page. | إرشادات عامة. يمكنك تغييرها من صفحة النبتة. | General guidance. You can change it on the plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | ضوء ساطع غير مباشر | Bright indirect light | OK |
| 470 | offLightMedium | Medium light | ضوء متوسط | Medium light | OK |
| 471 | offLightLow | Low light is fine | يتحمّل الإضاءة الخافتة | Tolerates dim light | OK |
| 472 | offLightDirect | Bright light with some direct sun | ضوء ساطع مع بعض أشعة الشمس المباشرة | Bright light with some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | فاحص الأعراض | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | أجب عن بعض الأسئلة لمعرفة ما قد يكون الخطأ. لا حاجة إلى صورة أو مفتاح أو إنترنت. | Answer some questions to know what may be wrong. No photo, key or internet needed. | OK |
| 475 | symptomForPlant | Checking {name} | فحص {name} | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | أين المشكلة؟ | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | ماذا تلاحظ؟ | What do you notice? | OK |
| 478 | symptomStepPattern | How does it look? | كيف يبدو الأمر؟ | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | ما الذي يحدث حول النبتة؟ | What is happening around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | اختر كل ما ينطبق. | Choose all that apply. | OK |
| 481 | symptomNext | Next | التالي | Next | OK |
| 482 | symptomSeeResults | See results | عرض النتائج | Show results | OK |
| 483 | symptomResultsTitle | Likely causes | الأسباب المحتملة | Possible causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | لم أتمكن من تحديد السبب. ارجع وأضف تفاصيل أكثر، أو افحص صورة بمفتاح ذكاء اصطناعي. | I couldn't determine the cause. Go back and add detail, or check a photo with an AI key. | OK |
| 485 | symptomMostLikely | Most likely | الأكثر احتمالًا | Most likely | OK |
| 486 | symptomPossible | Possible | ممكن | Possible | OK |
| 487 | symptomLessLikely | Less likely | أقل احتمالًا | Less likely | OK |
| 488 | symptomCheckFirst | Check first | تحقق أولًا | Check first | OK |
| 489 | symptomWhatToDo | What to do | ماذا تفعل | What to do | OK |
| 490 | symptomPrevention | Prevention | الوقاية | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | متى تقلق | When to worry | OK |
| 492 | symptomStartOver | Start over | ابدأ من جديد | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | إرشادات عامة فقط. تفحّص نبتتك جيدًا واطلب مساعدة خبير إذا ساءت حالتها. | General guidance only. Examine your plant and ask an expert if it worsens. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | لا توجد نتيجة مطابقة في دليل العناية. يمكنك كتابة الاسم بنفسك. | No match in the care guide. You can write the name yourself. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | تم ملء جدول العناية من الدليل. | Care schedule filled from the guide. | OK |
| 496 | scanOnDevice | On this phone | على هذا الهاتف | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | التراخيص والإشادات | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | التعرّف على النباتات | Plant recognition | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | يستخدم المُعرّف دون اتصال نموذج BioCLIP 2 الصادر عن معهد Imageomics بترخيص MIT، ويعمل عبر ONNX Runtime (MIT). | The offline identifier uses BioCLIP 2 from the Imageomics institute under MIT, running via ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | الخطوط والأيقونات | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | خطا Fraunces وInter (رخصة SIL Open Font). أيقونات Phosphor (MIT). | Fraunces and Inter fonts (SIL Open Font). Phosphor icons (MIT). | OK |
| 502 | creditsGuide | Care guide | دليل العناية | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | دليل العناية وفاحص الأعراض إرشادات عامة كُتبت لتطبيق GrowLog، ولا تغني عن استشارة خبير. | Care guide and symptom checker are general guidance written for GrowLog, not a replacement for an expert. | OK |
| 504 | openSourceLicences | Open-source licences | تراخيص المصدر المفتوح | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | لا توجد مساحة فارغة كافية. يحتاج النموذج دون اتصال إلى نحو {size} ميغابايت فارغة. | Not enough free space. The offline model needs about {size} MB. | OK |
| 506 | storageSection | Storage | التخزين | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | الملفات المؤقتة وغير المستخدمة | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | يمكن تحرير {size} | {size} can be freed | OK |
| 509 | storageNothing | Nothing to clear | لا شيء لمسحه | Nothing to erase | OK |
| 510 | storageClear | Clear | مسح | Erase | OK |
| 511 | storageCleared | Cleared {size} | تم تحرير {size} | {size} freed | OK |
| 512 | privacyChoices | Privacy choices | خيارات الخصوصية | Privacy options | OK |
| 513 | rateGrowLog | Rate GrowLog | قيّم GrowLog | Rate GrowLog | OK |

# Korean back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Korean, then compared with the English.
An AI checking AI translations: not a native-speaker review.

Interface strings: 514. Flagged: 6.

| # | Key | English | Korean | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | 다시 시도 | Retry | OK |
| 2 | errorTitle | Something went wrong | 문제가 발생했습니다 | A problem occurred | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | 불편을 드려 죄송합니다. 앱을 다시 시작하거나 다시 시도해 주세요. | Sorry for the inconvenience. Restart the app or try again. | OK |
| 4 | today | Today | 오늘 | Today | OK |
| 5 | yesterday | Yesterday | 어제 | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count}일 전 | {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count}주 전 | {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count}개월 전 | {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count}년 전 | {count} years ago | OK |
| 10 | notScheduled | Not scheduled | 예정 없음 | Nothing scheduled | OK |
| 11 | overdue | Overdue | 기한 초과 | Past due | OK |
| 12 | tomorrow | Tomorrow | 내일 | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | {count}일 후 | In {count} days | OK |
| 14 | careDueToday | {careType} today | 오늘 {careType} | Today {careType} | OK |
| 15 | careOverdue | {careType} overdue | {careType} 기한 초과 | {careType} past due | OK |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {count}일 후 {careType} | {careType} in {count} days | OK |
| 17 | careTypeWater | Water | 물주기 | Watering | OK |
| 18 | careTypeFertilize | Fertilize | 비료주기 | Feeding | SPACING. "비료주기" here and "비료 주기" elsewhere. |
| 19 | careTypeMist | Mist | 분무 | Misting | OK |
| 20 | careTypeRepot | Repot | 분갈이 | Repotting | OK |
| 21 | careTypePrune | Prune | 가지치기 | Pruning | OK |
| 22 | careTypeTreat | Treat | 처치 | Treatment | OK |
| 23 | searchPlants | Search plants | 식물 검색 | Search plants | OK |
| 24 | searchHint | Search plants... | 식물 검색… | Search plants… | OK |
| 25 | needsCare | Needs Care | 관리 필요 | Care needed | OK |
| 26 | rooms | Rooms | 방 | Rooms | OK |
| 27 | seeAll | See All | 전체 보기 | See all | OK |
| 28 | myGarden | My Garden | 내 정원 | My garden | OK |
| 29 | noPlantsYet | No plants yet | 아직 식물이 없습니다 | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | + 버튼을 눌러 첫 번째 식물을 추가하세요 | Press + to add your first plant | OK |
| 31 | addPlant | Add Plant | 식물 추가 | Add plant | OK |
| 32 | edit | Edit | 편집 | Edit | OK |
| 33 | markAsDead | Mark as Dead | 고사한 것으로 표시 | Mark as withered | OK |
| 34 | revivePlant | Revive Plant | 식물 되살리기 | Revive plant | OK |
| 35 | sharePhotos | Share Photos | 사진 공유 | Share photos | OK |
| 36 | delete | Delete | 삭제 | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | 식물을 삭제하시겠습니까? | Delete the plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | {plantName}과(와) 모든 사진이 영구적으로 삭제됩니다. | {plantName} and all photos will be permanently deleted. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | 이 작업은 되돌릴 수 없습니다. | This cannot be undone. | OK |
| 40 | cancel | Cancel | 취소 | Cancel | OK |
| 41 | navGarden | Garden | 정원 | Garden | OK |
| 42 | navSchedule | Schedule | 일정 | Schedule | OK |
| 43 | navWishlist | Wishlist | 위시리스트 | Wish list | OK |
| 44 | navSettings | Settings | 설정 | Settings | OK |
| 45 | navAddPlant | Add new plant | 새 식물 추가 | Add new plant | OK |
| 46 | plantNotFound | Plant not found | 식물을 찾을 수 없습니다 | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | 성장 타임라인 보기 | View growth timeline | OK |
| 48 | photos | Photos | 사진 | Photos | OK |
| 49 | addPhoto | Add Photo | 사진 추가 | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {plantName}의 {careType}이(가) 기록되었습니다 | {careType} of {plantName} recorded | OK |
| 51 | growthTimelineTitle | Growth Timeline | 성장 타임라인 | Growth timeline | OK |
| 52 | beforeLabel | Before | 이전 | Before | OK |
| 53 | afterLabel | After | 이후 | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | 슬라이더를 드래그하여 성장을 비교하세요 | Drag slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | {plantName}의 성장 — GrowLog로 기록됨 | Growth of {plantName}, recorded with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | 식물 추가 | Add plant | OK |
| 57 | plantNameLabel | Plant name * | 식물 이름 * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | 종 (선택 사항) | Species (optional) | OK |
| 59 | selectRoom | Select room | 방 선택 | Select room | OK |
| 60 | careSchedule | Care Schedule | 관리 일정 | Care schedule | OK |
| 61 | waterEvery | Water every | 물주기 간격 | Watering interval | OK |
| 62 | fertilizeEvery | Fertilize every | 비료주기 간격 | Feeding interval | OK |
| 63 | mistEvery | Mist every | 분무 간격 | Misting interval | OK |
| 64 | repotEvery | Repot every | 분갈이 간격 | Repotting interval | OK |
| 65 | pruneEvery | Prune every | 가지치기 간격 | Pruning interval | OK |
| 66 | treatEvery | Treat every | 처치 간격 | Treatment interval | OK |
| 67 | daysSuffix | days | 일 | days | OK |
| 68 | notesLabel | Notes (optional) | 메모 (선택 사항) | Memo (optional) | OK |
| 69 | savePlant | Save Plant | 식물 저장 | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | 식물 이름은 필수입니다 | Plant name is required | OK |
| 71 | settingsTitle | Settings | 설정 | Settings | OK |
| 72 | theme | Theme | 테마 | Theme | OK |
| 73 | themeSystem | System | 시스템 | System | OK |
| 74 | themeLight | Light | 라이트 | Light | OK |
| 75 | themeDark | Dark | 다크 | Dark | OK |
| 76 | notifications | Notifications | 알림 | Notifications | OK |
| 77 | backupRestore | Backup & Restore | 백업 및 복원 | Backup and restore | OK |
| 78 | exportData | Export Data | 데이터 내보내기 | Export data | OK |
| 79 | importData | Import Data | 데이터 가져오기 | Import data | OK |
| 80 | about | About | 정보 | Information | OK |
| 81 | version | Version | 버전 | Version | OK |
| 82 | privacyPolicy | Privacy Policy | 개인정보 처리방침 | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | 서비스 약관 | Terms of service | OK |
| 84 | support | Support | 고객 지원 | Customer support | OK |
| 85 | proFeatures | Pro Features | Pro 기능 | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | Pro로 업그레이드 | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | 구매 복원 | Restore purchase | OK |
| 88 | adFree | Ad-free experience | 광고 없는 경험 | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | AI 식물 인식 | AI plant recognition | OK |
| 90 | cloudSync | Cloud Sync | 클라우드 동기화 | Cloud sync | OK |
| 91 | monthly | Monthly | 월간 | Monthly | OK |
| 92 | yearly | Yearly | 연간 | Yearly | OK |
| 93 | roomsTitle | Rooms | 방 | Rooms | OK |
| 94 | addRoom | Add Room | 방 추가 | Add room | OK |
| 95 | roomNameLabel | Room name | 방 이름 | Room name | OK |
| 96 | save | Save | 저장 | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | 방을 삭제하시겠습니까? | Delete the room? | OK |
| 98 | wishlistTitle | Wishlist | 위시리스트 | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | 구매할 식물 | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | 위시리스트에 항목이 없습니다 | No items in wish list | OK |
| 101 | moveToGarden | Move to Garden | 정원으로 이동 | Move to garden | OK |
| 102 | careScheduleTitle | Care Schedule | 관리 일정 | Care schedule | OK |
| 103 | upcoming | Upcoming | 예정됨 | Scheduled | OK |
| 104 | overdueTab | Overdue | 기한 초과 | Past due | OK |
| 105 | all | All | 전체 | All | OK |
| 106 | noUpcomingCare | No upcoming care | 예정된 관리가 없습니다 | No scheduled care | OK |
| 107 | noOverdueCare | No overdue care | 기한 초과된 관리가 없습니다 | No overdue care | OK |
| 108 | noPhotosYet | No photos yet | 아직 사진이 없습니다 | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | 추세를 보려면 측정값을 더 추가하세요 | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | {duration} 동안의 성장 | Growth over {duration} | OK |
| 111 | heightLabel | Height | 높이 | Height | OK |
| 112 | leavesLabel | Leaves | 잎 수 | Leaf count | OK |
| 113 | undo | Undo | 실행 취소 | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | GrowLog로 기록한 내 식물의 성장 | Growth of my plant recorded with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | {plantName}의 성장 — GrowLog로 기록됨 | Growth of {plantName}, recorded with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | GrowLog 백업 | GrowLog backup | OK |
| 117 | noSchedule | No schedule | 일정 없음 | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | 식물 카드 {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, 식물 {count}개 | {roomName}, {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | {date}의 사진 | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | {careType} 기록 | Record {careType} | OK |
| 122 | takePhoto | Take Photo | 사진 촬영 | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | 갤러리에서 선택 | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | 식물 추가에 실패했습니다 | Failed to add plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | 식물 업데이트에 실패했습니다 | Failed to update plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | 식물 삭제에 실패했습니다 | Failed to delete plant | OK |
| 127 | failedToLogCare | Failed to log care | 관리 기록에 실패했습니다 | Failed to record care | OK |
| 128 | failedToAddPhoto | Failed to add photo | 사진 추가에 실패했습니다 | Failed to add photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | 측정값 추가에 실패했습니다 | Failed to add measurement | OK |
| 130 | failedToClearData | Failed to clear all data | 모든 데이터 삭제에 실패했습니다 | Failed to delete all data | OK |
| 131 | failedToExportBackup | Failed to export backup | 백업 내보내기에 실패했습니다 | Failed to export backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | 성장 타임라인을 보려면 사진을 2장 이상 추가하세요 | Add 2 or more photos to see timeline | OK |
| 133 | navHome | Home | 홈 | Home | OK |
| 134 | scansTab | Scans | 스캔 | Scan | OK |
| 135 | scanAPlant | Scan a plant | 식물 스캔 | Scan plant | OK |
| 136 | greetingMorning | Good morning | 좋은 아침입니다 | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | 좋은 오후입니다 | Good afternoon | OK |
| 138 | greetingEvening | Good evening | 좋은 저녁입니다 | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | 식물을 스캔하거나 추가해 정원을 시작하세요 | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | 정원 관리가 모두 끝났습니다 | All garden care finished | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, other{오늘 관리가 필요한 식물이 {count}개 있습니다}} | {count} plants need care today | OK |
| 142 | headerChangeLanguage | Change language | 언어 변경 | Change language | OK |
| 143 | headerToLight | Switch to light theme | 라이트 테마로 전환 | Switch to light theme | OK |
| 144 | headerToDark | Switch to dark theme | 다크 테마로 전환 | Switch to dark theme | OK |
| 145 | heroBadge | PLANT SCAN | 식물 스캔 | Plant scan | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | 카메라를 비추면 식물을 알아보고 건강 상태를 확인하고 관리 방법을 알려 드려요. | Aim the camera and we'll recognise, check health and tell care (casual polite) | TONE. Casual-polite ending while the rest of the app is formal. Use the formal ending. |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | 식물을 알아보고 건강을 확인하고 관리 계획을 시작하세요. | Recognise the plant, check health and start a care plan. | OK |
| 148 | openCamera | Open camera | 카메라 열기 | Open camera | OK |
| 149 | gallery | Gallery | 갤러리 | Gallery | OK |
| 150 | myScans | My scans | 내 스캔 | My scans | OK |
| 151 | askPaul | Ask Paul | 폴에게 묻기 | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | AI 연결 설정 | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | AI 연결됨 · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | API 키 추가 | Add API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | 식물 스캔과 채팅에 필요합니다 | Needed for scan and chat | OK |
| 156 | healthHealthy | Healthy | 건강함 | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | 지켜보세요 | Keep watching | OK |
| 158 | healthAttention | Needs attention | 관심이 필요합니다 | Needs attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, {date} 스캔 | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | 이 스캔을 삭제하시겠습니까? | Delete this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name}이(가) 기록에서 삭제됩니다. | {name} will be deleted from history. | OK |
| 162 | noScansTitle | No scans yet | 아직 스캔이 없습니다 | No scans yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | 홈 화면에서 식물을 스캔하면 여기에 나타나요. | Scan on home and it shows here (casual polite) | TONE. Casual-polite ending while the rest of the app is formal. Use the formal ending. |
| 164 | deleteScanTooltip | Delete scan | 스캔 삭제 | Delete scan | OK |
| 165 | plantsTab | Plants | 식물 | Plants | OK |
| 166 | clearSearch | Clear search | 검색 지우기 | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | 정원이 비어 있습니다 | Garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | 식물을 스캔하거나 직접 추가하세요. | Scan or add by hand. | OK |
| 169 | noPlantsMatch | No plants match | 일치하는 식물이 없습니다 | No matching plants | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | 다른 검색어나 방을 시도해 보세요. | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | 이 휴대폰에서 카메라를 찾을 수 없습니다. | No camera found on this phone. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | 카메라 접근이 꺼져 있습니다. 휴대폰 설정에서 허용하거나 사진을 선택하세요. | Camera access off. Allow in settings or choose photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | 카메라를 시작할 수 없습니다. 사진을 선택할 수 있습니다. | Can't start camera. You can choose a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | 사진을 찍을 수 없습니다. 다시 시도해 주세요. | Can't take photo. Retry. | OK |
| 175 | closeCamera | Close camera | 카메라 닫기 | Close camera | OK |
| 176 | flashLabel | Flash | 플래시 | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | 잎이나 식물 전체가 프레임에 가득 차게 해 주세요 | Fill the frame with leaf or plant | OK |
| 178 | useSystemCamera | Use the phone camera app | 휴대폰 카메라 앱 사용 | Use phone camera app | OK |
| 179 | todaysCare | Today’s care | 오늘의 관리 | Today's care | OK |
| 180 | recentScans | Recent scans | 최근 스캔 | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | 이 필터에 맞는 식물이 없습니다. | No plants match filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name} 삭제됨 | {name} deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | 추가한 식물이 여기에 카드로 표시됩니다. | Added plants show as cards here. | OK |
| 184 | openPlant | Open plant | 식물 열기 | Open plant | OK |
| 185 | plusMore | +{count} more | +{count}개 더 | +{count} more | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | {plantName}의 {careType} 완료로 표시 | Mark {careType} of {plantName} done | OK |
| 187 | allCaughtUp | All caught up | 모두 끝났습니다 | All finished | OK |
| 188 | noCareScheduledYet | No care scheduled yet | 아직 예정된 관리가 없습니다 | No scheduled care yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | 다음: {plant} {care} {when} | Next: {plant} {care} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | 식물을 열어 물주기 일정을 설정하면 여기에 할 일이 표시됩니다. | Open a plant and set watering to see to-dos. | OK |
| 191 | dueNow | Due now | 지금 할 일 | To do now | OK |
| 192 | dueNowCount | Due now · {count} | 지금 · {count} | Now · {count} | OK |
| 193 | thisWeek | This week | 이번 주 | This week | OK |
| 194 | later | Later | 나중에 | Later | OK |
| 195 | nothingComingUp | Nothing coming up | 예정된 항목이 없습니다 | No scheduled items | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | 식물의 예정된 관리가 여기에 표시됩니다. | Scheduled care shows here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | 식물을 스캔하거나 추가해 관리 일정을 시작하세요. | Scan or add a plant to start schedule. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, 식물 열기 | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | {count, plural, other{{count}일 지연}} | {count} days delayed | OK |
| 200 | speciesNotSet | Species not set | 종 미설정 | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | {name} 필터 | {name} filter | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | 저장할 수 없습니다. 다시 시도해 주세요. | Can't save. Retry. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | 식물을 스캔하려면 API 키를 추가하세요. | Add API key to scan. | OK |
| 204 | languageTitle | Language | 언어 | Language | OK |
| 205 | phoneDefault | Phone default | 휴대폰 기본값 | Phone default | OK |
| 206 | backLabel | Back | 뒤로 | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | 스캔 중 문제가 발생했습니다. 다시 시도해 주세요. | Problem during scan. Retry. | OK |
| 208 | addedToGarden | {name} added to your garden | {name}을(를) 정원에 추가했습니다 | Added {name} to garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | 식물을 저장할 수 없습니다. 다시 시도해 주세요. | Can't save plant. Retry. | OK |
| 210 | lookingClosely | Looking closely… | 자세히 살펴보는 중… | Looking closely… | OK |
| 211 | scanDidNotFinish | The scan did not finish | 스캔이 완료되지 않았습니다 | Scan didn't finish | OK |
| 212 | tryAgain | Try again | 다시 시도 | Retry | OK |
| 213 | checkMyApiKey | Check my API key | API 키 확인 | Check API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | 식물로 보이지 않습니다 | Doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | 잎이나 식물 전체를 가까이서 선명하게 찍은 사진으로 다시 시도해 주세요. | Retry with a clear close photo of leaf or plant. | OK |
| 216 | confidenceHigh | High confidence | 신뢰도 높음 | Confidence high | OK |
| 217 | confidenceMedium | Medium confidence | 신뢰도 보통 | Confidence medium | OK |
| 218 | confidenceLow | Low confidence | 신뢰도 낮음 | Confidence low | OK |
| 219 | whatToDo | What to do | 해야 할 일 | What to do | OK |
| 220 | keepHealthy | Keep it healthy | 건강하게 키우기 | Raising it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | AI 조언은 틀릴 수 있습니다. 심각한 문제는 가까운 화원에 문의하세요. | AI advice can be wrong. For serious problems ask a nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | 일부 세부 정보를 받지 못했습니다. | Some details not received. | OK |
| 223 | getDetails | Get details | 세부 정보 받기 | Get details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | 이 결과에는 관리 주기가 포함되어 있지 않습니다. 저장한 뒤 식물 화면에서 관리 일정을 설정하세요. | No care interval in this result. After saving set a schedule on plant screen. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | 짧은 동영상 2개를 보면 30분 동안 광고가 없습니다 | Watching 2 short videos gives 30 minutes without ads | OK |
| 226 | rewardWatch | Watch | 보기 | View | OK |
| 227 | rewardWatchMore | Watch more | 더 보기 | View more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | 동영상 2개 중 {n}개 시청 | {n} of 2 videos watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | {time}까지 광고 없음 | No ads until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | 내일 {time}까지 광고 없음 | No ads until tomorrow {time} | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | 연장하고 더 오래 광고 없이 이용하세요 | Extend and use ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | 이번 한 시간 분량은 여기까지입니다. {time}에 더 볼 수 있습니다 | That's this hour's share. More at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | 아직 준비된 동영상이 없습니다. 잠시 후 다시 시도하세요. | No video ready. Retry shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | 동영상을 끝까지 시청해야 보상을 받을 수 있습니다. | Watch to the end to get the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | 이 키가 받아들여지지 않았습니다. 키를 확인하고 다시 시도해 주세요. | Key not accepted. Check and retry. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | 이 키의 한도에 도달했습니다. 잠시 기다리거나 다른 제공업체를 사용해 주세요. | Key limit reached. Wait or use another. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | AI 서비스가 지금 혼잡합니다. 잠시 후 다시 시도해 주세요. | AI service busy. Retry shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | AI 서비스에 연결할 수 없습니다. 인터넷 연결을 확인해 주세요. | Can't connect to AI. Check internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | AI 서비스의 응답이 너무 오래 걸렸습니다. 다시 시도하거나 다른 모델 또는 제공업체를 사용하세요. | AI too slow. Retry or other model/provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | AI가 빈 답변을 보냈습니다. 다시 시도해 주세요. | AI sent empty answer. Retry. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | AI 서비스에서 오류가 발생했습니다({code}). | AI service error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | 연결된 AI 모델은 사진을 읽을 수 없습니다. 다른 제공업체나 모델을 연결해 주세요. | Connected model can't read photos. Connect another. | OK |
| 243 | aiErrPasteKey | Paste your key first. | 먼저 키를 붙여넣어 주세요. | Paste key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | 이 키로 사용할 수 있는 모델이 없습니다. | No usable model with key. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | 식물 이름과 건강 상태를 알려 주기 전에 AI 답변이 끊겼습니다. 다시 시도해 주세요. | Answer cut before name and health. Retry. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | 답변하지 못했습니다: {reason} | Couldn't answer: {reason} | OK |
| 247 | aiActive | Active | 사용 중 | In use | OK |
| 248 | aiSaved | Saved | 저장됨 | Saved | OK |
| 249 | useThisProvider | Use this | 이 제공업체 사용 | Use this provider | OK |
| 250 | reminderTitleWater | Water {plant} | 물주기: {plant} | Watering: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | 비료 주기: {plant} | Feeding: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | 분무: {plant} | Misting: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | 분갈이: {plant} | Repotting: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | 가지치기: {plant} | Pruning: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | 처치: {plant} | Treatment: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | 물을 줄 시간입니다: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | 비료를 줄 시간입니다: {plant} | Time to feed: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | 분무할 시간입니다: {plant} | Time to mist: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | 분갈이할 시간입니다: {plant} | Time to repot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | 가지치기할 시간입니다: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | 처치할 시간입니다: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | 식물 관리 알림 | Plant care notifications | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | 물주기, 비료 주기 등 식물 관리 작업 알림 | Notifications for watering, feeding and care | OK |
| 264 | unknownPlant | Unknown plant | 알 수 없는 식물 | Unknown plant | OK |
| 265 | careNounWater | Watering | 물주기 | Watering | OK |
| 266 | careNounFertilize | Fertilizing | 비료 주기 | Feeding | OK |
| 267 | careNounMist | Misting | 분무 | Misting | OK |
| 268 | careNounRepot | Repotting | 분갈이 | Repotting | OK |
| 269 | careNounPrune | Pruning | 가지치기 | Pruning | OK |
| 270 | careNounTreat | Treatment | 처치 | Treatment | OK |
| 271 | severityLabel | Severity: {level} | 심각도: {level} | Severity: {level} | OK |
| 272 | severityNone | None | 없음 | None | OK |
| 273 | severityLow | Low | 낮음 | Low | OK |
| 274 | severityMedium | Medium | 보통 | Medium | OK |
| 275 | severityHigh | High | 높음 | High | OK |
| 276 | severityCritical | Critical | 위급 | Critical | OK |
| 277 | suggestedCare | Suggested care | 추천 관리 | Recommended care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | AI가 제안한 시작 값입니다. 식물에 익숙해지면 조정하세요. | AI starting values. Adjust once familiar. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, other{{count}일마다}} | Every {count} days | OK |
| 280 | lightLabel | Light | 빛 | Light | OK |
| 281 | lightLow | Low | 낮음 | Low | OK |
| 282 | lightMedium | Medium | 보통 | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | 밝은 간접광 | Bright indirect | OK |
| 284 | lightDirect | Direct sun | 직사광선 | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | {name}에 저장됨 | Saved to {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | 정원에 있습니다 · 열기 | In garden · Open | OK |
| 287 | saving | Saving… | 저장 중… | Saving… | OK |
| 288 | saveToGarden | Save to garden | 정원에 저장 | Save to garden | OK |
| 289 | moreOptions | More options | 더보기 | More | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | 식물 건강을 확인하려면 API 키를 추가하세요. | Add API key to check health. | OK |
| 291 | photoAddedTo | Photo added to {name} | {name}에 사진을 추가했습니다 | Added photo to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | 사진을 저장할 수 없습니다. 다시 시도해 주세요. | Can't save photo. Retry. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | 이 식물에 대해 폴에게 묻기 | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | 관리 일정 편집 | Edit care schedule | OK |
| 295 | doctorCheckHealth | Doctor: check health | 닥터: 건강 확인 | Doctor: health check | OK |
| 296 | addedOn | Added: {date} | 추가일: {date} | Added: {date} | OK |
| 297 | careTitle | Care | 관리 | Care | OK |
| 298 | editScheduleAction | Edit schedule | 일정 편집 | Edit schedule | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | 아직 관리 일정이 없습니다. 일정 편집을 눌러 추가하세요. | No care schedule yet. Press edit to add. | OK |
| 300 | logCareNow | Log care now | 지금 관리 기록하기 | Record care now | OK |
| 301 | growthTitle | Growth | 성장 | Growth | OK |
| 302 | doctorTitle | Doctor | 닥터 | Doctor | OK |
| 303 | notesTitle | Notes | 메모 | Memo | OK |
| 304 | dueToday | Due today | 오늘 할 일 | To do today | OK |
| 305 | dueTomorrow | Due tomorrow | 내일 할 일 | To do tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | {careType} 완료로 표시 | Mark {careType} done | OK |
| 307 | logCareType | Log {careType} | {careType} 기록 | Record {careType} | OK |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | 사진을 찍어 {name}의 상태를 확인하세요. 모든 확인 기록이 여기에 저장됩니다. | Take a photo to check {name}. Records saved here. | OK |
| 309 | checkHealth | Check health | 건강 확인 | Health check | OK |
| 310 | historyTitle | History | 기록 | History | OK |
| 311 | lookingHealthy | Looking healthy | 건강해 보여요 | Looks healthy (casual polite) | TONE. Casual-polite ending while the rest of the app is formal. Use the formal ending. |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | 관리 종류별 간격(일)입니다. 알림은 이 설정을 따릅니다. | Interval per care (days). Notices follow this. | OK |
| 313 | addShort | Add | 추가 | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | {careType} 일수 줄이기 | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | {careType} 일수 늘리기 | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | 지금 사진을 추가하고 나중에 한 장 더 추가하면 {name}의 성장을 볼 수 있습니다. 사진 추가를 누르세요. | Add photo now and another later to see {name} grow. Press add photo. | OK |
| 317 | photoFirst | First | 처음 | First | OK |
| 318 | photoLatest | Latest | 최신 | Latest | OK |
| 319 | photosCount | {count} photos | 사진 {count}장 | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {days}일 동안 사진 {count}장 | {count} photos over {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | 브라우저에서 {url}을(를) 여세요. | Open {url} in browser. | OK |
| 322 | aiStarting | Starting… | 시작하는 중… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | 문제가 발생했습니다. 다시 시도해 주세요. | Problem occurred. Retry. | OK |
| 324 | connectAiTitle | Connect AI | AI 연결 | AI connection | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | 스캔과 채팅은 직접 고른 AI 제공업체를 사용합니다. 키를 붙여넣고 연결을 누르세요. | Scan and chat use your chosen provider. Paste key, press connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | 키는 이 휴대폰에 암호화되어 저장됩니다. 선택한 제공업체에만 전송되며 저희에게는 전달되지 않습니다. | Key encrypted on phone, sent only to chosen provider, not to us. | OK |
| 327 | switchProvider | Switch provider | 제공업체 변경 | Change provider | OK |
| 328 | chooseProvider | Choose a provider | 제공업체 선택 | Choose provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | {provider} 키를 붙여넣으세요 | Paste {provider} key | OK |
| 330 | hideKey | Hide key | 키 숨기기 | Hide key | OK |
| 331 | showKey | Show key | 키 표시 | Show key | OK |
| 332 | pasteAction | Paste | 붙여넣기 | Paste | OK |
| 333 | getAKey | Get a key | 키 받기 | Get key | OK |
| 334 | connectAction | Connect | 연결 | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | {provider}에 연결됨 | Connected to {provider} | OK |
| 336 | modelLabel | Model | 모델 | Model | OK |
| 337 | modelNamed | Model: {model} | 모델: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | 이 모델은 채팅은 가능하지만 사진을 읽지 못해 스캔이 꺼져 있습니다. 위에서 다른 모델을 고르거나 제공업체를 바꾸세요. | Model can chat but not read photos so scan is off. Choose another or change. | OK |
| 339 | removeKey | Remove key | 키 삭제 | Delete key | OK |
| 340 | connectedLabel | Connected | 연결됨 | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | 사용량 기반 요금 | Usage-based pricing | OK |
| 342 | hintFreeTier | Free tier available | 무료 이용 가능 | Free use available | OK |
| 343 | hintCheckPricing | Check pricing | 요금 확인 | Check price | OK |
| 344 | hintSomeFree | Some free models | 일부 무료 모델 | Some free models | OK |
| 345 | couldNotOpen | Could not open {url} | {url}을(를) 열 수 없습니다 | Can't open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | 잘못된 백업 파일 | Invalid backup file | OK |
| 347 | backupImported | Backup imported | 백업을 가져왔습니다 | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | 구매에 실패했습니다. 다시 시도해 주세요. | Purchase failed. Retry. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | 구매가 복원되었습니다 | Purchase restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | 이전 구매 내역이 없습니다 | No earlier purchase | OK |
| 351 | settingsAiConnected | AI connected: {provider} | AI 연결됨: {provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | 모든 데이터 지우기 | Erase all data | OK |
| 353 | websiteLabel | Website | 웹사이트 | Website | OK |
| 354 | helpSupport | Help & Support | 도움말 및 지원 | Help and support | OK |
| 355 | contactUs | Contact us | 문의하기 | Contact | OK |
| 356 | paulStarter1 | How often should I water it? | 얼마나 자주 물을 줘야 하나요? | How often should I water? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | 잎이 왜 노랗게 변하나요? | Why do leaves turn yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | 빛이 더 필요한가요? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | 언제 분갈이를 해야 하나요? | When should I repot? | OK |
| 360 | paulStarter5 | How often should I feed it? | 얼마나 자주 비료를 줘야 하나요? | How often should I feed? | OK |
| 361 | paulPickPlant | Choose a plant | 식물 선택 | Choose plant | OK |
| 362 | paulPickPlantTitle | Which plant? | 어떤 식물인가요? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | 내 정원 | My garden | OK |
| 364 | paulSearchPlants | Search plant names | 식물 이름 검색 | Search plant name | OK |
| 365 | paulWorksOffline | Works offline | 오프라인에서 사용 가능 | Usable offline | OK |
| 366 | paulCheckProblem | Check a plant problem | 식물 문제 확인 | Check plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: 처음에는 약 {days}일마다 물을 주세요. 빛, 화분, 계절, 기후에 맞게 조절하세요. | {name}: first water every ~{days} days. Adjust for light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: 처음에는 약 {days}일마다 비료를 주세요. | {name}: first feed every ~{days} days. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name}은(는) 정기적인 비료가 필요하지 않습니다. | {name} needs no regular fertiliser. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name}은(는) 약한 빛에서 가장 잘 자랍니다. | {name} grows best in weak light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name}은(는) 중간 정도의 빛에서 가장 잘 자랍니다. | {name} grows best in medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name}은(는) 밝은 간접광에서 가장 잘 자랍니다. | {name} grows best in bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name}은(는) 직사광선에서 가장 잘 자랍니다. | {name} grows best in direct sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | 색이 옅고 웃자란 성장은 빛이 부족하다는 뜻일 수 있습니다. 하얗게 바랜 부분이나 탄 부분은 빛이 너무 강하다는 뜻일 수 있습니다. | Pale leggy growth may mean little light; bleached or burnt may mean too strong. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | 잎이 노랗게 변하는 데에는 여러 원인이 있을 수 있습니다. 몇 가지 질문에 답해 주시면 원인을 좁혀 드리겠습니다. | Several causes. Answer questions to narrow. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | 뿌리가 화분 안에서 빙빙 감기거나 배수 구멍으로 나오면 보통 더 큰 화분이 필요합니다. | If roots coil or exit holes usually needs bigger pot. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | 오프라인에서는 답할 수 없습니다. | Can't answer offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | 원인은 여러 가지일 수 있습니다. 몇 가지 질문에 답하면 좁혀 드리겠습니다. | Several causes. Answer to narrow. | OK |
| 379 | paulTipTreat | How do I treat this? | 어떻게 처치하나요? | How to treat? | OK |
| 380 | paulTipCause | What caused it? | 원인이 무엇인가요? | What is the cause? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | 건강하게 유지하려면 어떻게 하나요? | How to keep healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | 식물 이름을 알려 주거나 사진을 보내 주세요. | Tell name or send photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | {name}에 대한 관리 정보는 아직 없습니다. | No care info for {name} yet. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | 증상 검사 열기 | Open symptom check | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | 알림이 꺼져 있습니다. 휴대폰 설정에서 GrowLog 알림을 켜 주세요. | Notifications off. Turn on in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | 설정 열기 | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | 어떻게 내려받으시겠습니까? | How to download? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | **{name}**을(를) 보고 계세요. 무엇이 궁금하신가요? | You're viewing **{name}**. What are you curious about? (casual polite) | TONE. Casual-polite ending while the rest of the app is formal. Use the formal ending. |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | 저는 폴입니다. 물주기, 빛, 해충, 식물의 이상한 점 등 무엇이든 물어보세요. | I'm Paul. Ask anything: water, light, pests, oddities. | OK |
| 390 | notConnected | Not connected | 연결 안 됨 | Not connected | OK |
| 391 | clearChat | Clear chat | 채팅 지우기 | Clear chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | 채팅에는 AI 연결이 필요합니다. 폴과 대화하려면 API 키를 추가하세요. | Chat needs AI connection. Add key to talk with Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | 채팅하려면 AI 연결 | Connect AI to chat | OK |
| 394 | sendLabel | Send | 보내기 | Send | OK |
| 395 | addToWishlist | Add to wishlist | 위시리스트에 추가 | Add to wish list | OK |
| 396 | addWish | Add wish | 위시 추가 | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | 키워 보고 싶은 식물 목록을 만들어 보세요. | Make a list of plants you want to grow. | OK |
| 398 | wishedOn | Wished: {date} | 등록일: {date} | Added: {date} | OK |
| 399 | removeNamed | Remove {name} | {name} 삭제 | Delete {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name} 삭제됨 | {name} deleted | OK |
| 401 | speciesExample | For example: Monstera deliciosa | 예: Monstera deliciosa | Example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | 이 식물에 필요한 관리를 켜세요. 알림은 오늘부터 시작됩니다. | Turn on care this plant needs. Notices start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | 사진을 찍거나 갤러리에서 선택하세요 | Take photo or choose from gallery | OK |
| 404 | addAPhoto | Add a photo | 사진 추가 | Add photo | OK |
| 405 | changePhoto | Change photo | 사진 변경 | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | 아직 방이 없습니다 | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | 주방이나 발코니처럼 식물이 있는 곳별로 묶어 보세요. | Group by place like kitchen or balcony. | OK |
| 408 | newRoom | New room | 새 방 | New room | OK |
| 409 | editRoom | Edit room | 방 편집 | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, other{식물 {count}개}} | {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | 식물 식별 | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | GrowLog가 식물을 인식하는 방법을 선택하세요. | Choose how GrowLog recognises plants. | OK |
| 413 | offUseModel | Use the offline model | 오프라인 모델 사용 | Use offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | 한 번만 내려받으면 됩니다. 인터넷 없이 작동하며 사진이 이 휴대폰에만 남습니다. | Download once. Works without internet; photos stay on phone. | OK |
| 415 | offUseKey | Use my own AI key | 내 AI 키 사용 | Use my AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Anthropic, OpenAI, Google Gemini 등을 연결하세요. 무료 요금제도 있습니다. | Connect Anthropic, OpenAI, Google Gemini etc. Free plans too. | OK |
| 417 | offDownloadTitle | Download the offline model | 오프라인 모델 내려받기 | Download offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | 약 {size}MB입니다. 어떻게 내려받으시겠습니까? | About {size}MB. How to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | Wi-Fi만 | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | 권장. Wi-Fi에 연결되면 바로 시작합니다. | Recommended. Starts when on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | 모바일 데이터 사용 | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | 지금 시작합니다. 데이터 요금제를 일부 사용할 수 있습니다. | Starts now. May use data plan. | OK |
| 423 | offBack | Back | 뒤로 | Back | OK |
| 424 | offStopped | Download stopped | 내려받기가 중지되었습니다 | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | Wi-Fi를 기다리는 중 | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | 이 휴대폰이 Wi-Fi에 연결되면 자동으로 시작됩니다. | Starts automatically on Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | 오프라인 모델 내려받는 중 | Downloading model | OK |
| 428 | offStarting | Starting… | 시작하는 중… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done}MB / {total}MB · {pct}% | {done}MB / {total}MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | 이 화면을 닫고 앱을 계속 사용해도 됩니다. 내려받기는 계속됩니다. | Close and keep using; continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | 인터넷에 연결되어 있지 않습니다. 확인 후 다시 시도하세요. | No internet. Check, retry. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | 연결 시간이 초과되었습니다. 다시 시도하세요. | Timed out. Retry. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | 서버에 제대로 연결할 수 없었습니다. 나중에 다시 시도하세요. | Couldn't reach server. Later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | 내려받기가 중간에 끊겼습니다. 다시 시도하세요. | Cut midway. Retry. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | 내려받은 파일이 손상되었습니다. 다시 시도하세요. | File damaged. Retry. | OK |
| 436 | offFailedGeneric | The download did not finish. | 내려받기가 끝나지 않았습니다. | Download not finished. | OK |
| 437 | offIdentify | Identify | 식별 | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | 이 휴대폰에서 식별하는 중… | Identifying on phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | 인터넷이 필요 없습니다. 몇 초 걸릴 수 있습니다. | No internet needed. May take seconds. | OK |
| 440 | offWentWrong | Something went wrong | 문제가 발생했습니다 | Problem occurred | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | 이 사진을 휴대폰에서 식별하지 못했습니다. 더 선명한 사진으로 다시 시도하세요. | Couldn't identify on phone. Clearer photo. | OK |
| 442 | offAskAiInstead | Ask the AI instead | 대신 AI에게 물어보기 | Ask AI instead | OK |
| 443 | offNotSure | I'm not sure what this is | 이게 무엇인지 확실하지 않습니다 | Not sure what this is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | 아직 아는 식물처럼 보이지 않습니다. 밝은 곳에서 잎이나 식물 전체를 더 가까이서 찍어 보세요. | Doesn't yet look like a known plant. Shoot closer in bright place. | MEANING SHIFT. Proposed: "제가 아는 식물은 아닌 것 같습니다. …" |
| 445 | offTakeAnother | Take another photo | 다른 사진 찍기 | Take another | OK |
| 446 | offSecondOpinion | Second opinion with AI | AI에게 두 번째 의견 받기 | AI second opinion | OK |
| 447 | offLooksLikeThis | Looks like this | 이것과 비슷합니다 | Similar to this | OK |
| 448 | offWhichOne | Which one is it? | 어느 것인가요? | Which one? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | 이 휴대폰에서 식별했습니다. 맞지 않으면 다른 것을 선택하세요. | Identified on phone. If wrong choose another. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | 가장 가까운 후보입니다. 맞는 것을 탭하세요. | Closest candidates. Tap right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | 건강 상태는 오프라인에서 확인하지 않습니다. 저장한 뒤 AI 키로 식물 화면의 닥터에서 건강 점검을 하세요. | Health not checked offline. Save then use Doctor with AI key. | OK |
| 452 | offLikely | Likely · {pct}% | 가능성 높음 · {pct}% | Likely · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | 식물 식별 설정 | Set up identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | 오프라인 모델을 내려받거나 내 AI 키를 연결하세요 | Download model or connect key | OK |
| 455 | offDownloadingCard | Downloading offline model | 오프라인 모델 내려받는 중 | Downloading model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · 탭하여 진행 상황 보기 | {pct}% · tap for progress | OK |
| 457 | offReady | Offline model ready | 오프라인 모델 준비 완료 | Model ready | OK |
| 458 | offModelLabel | Offline model | 오프라인 모델 | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | 설치됨. 인터넷 없이 식물을 식별합니다. 탭하여 삭제. | Installed. Identifies offline. Tap to delete. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | 내려받는 중… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | 내려받아 인터넷 없이 식물 식별하기 | Download to identify offline | OK |
| 462 | offRemoveTitle | Remove the offline model? | 오프라인 모델을 삭제하시겠습니까? | Delete model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | 나중에 다시 내려받을 수 있습니다. 식물과 사진은 영향을 받지 않습니다. | Can redownload later. Plants, photos unaffected. | OK |
| 464 | offRemove | Remove | 삭제 | Delete | OK |
| 465 | offCareTitle | Care starting points | 관리 시작 기준 | Care starting values | OK |
| 466 | offCareWater | Water about every {days} days | 약 {days}일마다 물주기 | Water every ~{days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | 약 {days}일마다 비료주기 | Feed every ~{days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | 일반적인 안내입니다. 식물 페이지에서 바꿀 수 있습니다. | General guide. Change on plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | 밝은 간접광 | Bright indirect | OK |
| 470 | offLightMedium | Medium light | 보통 밝기 | Medium brightness | OK |
| 471 | offLightLow | Low light is fine | 약한 빛도 괜찮음 | Weak light OK | OK |
| 472 | offLightDirect | Bright light with some direct sun | 밝은 빛과 약간의 직사광선 | Bright with some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | 증상 체크 | Symptom check | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | 몇 가지 질문에 답하고 무엇이 문제일지 알아보세요. 사진, 키, 인터넷이 필요 없습니다. | Answer questions to learn problem. No photo, key, internet. | OK |
| 475 | symptomForPlant | Checking {name} | {name} 확인 중 | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | 문제가 어디에 있습니까? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | 무엇이 보입니까? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | 어떻게 보입니까? | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | 식물 주변은 어떤 상황인가요? | What are surroundings? | OK |
| 480 | symptomPickHint | Choose all that apply. | 해당하는 것을 모두 선택하세요. | Choose all that apply. | OK |
| 481 | symptomNext | Next | 다음 | Next | OK |
| 482 | symptomSeeResults | See results | 결과 보기 | See results | OK |
| 483 | symptomResultsTitle | Likely causes | 가능성 높은 원인 | Likely causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | 원인을 좁히지 못했습니다. 돌아가 세부 정보를 더하거나 AI 키로 사진을 스캔해 보세요. | Couldn't narrow. Go back or scan with AI key. | OK |
| 485 | symptomMostLikely | Most likely | 가장 유력 | Most likely | OK |
| 486 | symptomPossible | Possible | 가능성 있음 | Possible | OK |
| 487 | symptomLessLikely | Less likely | 가능성 낮음 | Unlikely | OK |
| 488 | symptomCheckFirst | Check first | 먼저 확인 | Check first | OK |
| 489 | symptomWhatToDo | What to do | 해야 할 일 | What to do | OK |
| 490 | symptomPrevention | Prevention | 예방 | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | 걱정해야 할 때 | When to worry | OK |
| 492 | symptomStartOver | Start over | 다시 시작 | Start again | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | 일반적인 안내일 뿐입니다. 식물을 자세히 살펴보고 더 나빠지면 전문가의 도움을 받으세요. | General guide. Watch; if worse get expert. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | 관리 가이드에 일치하는 항목이 없습니다. 직접 입력할 수 있습니다. | No match in guide. You can type it. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | 가이드에서 관리 일정을 채웠습니다. | Filled schedule from guide. | OK |
| 496 | scanOnDevice | On this phone | 이 휴대폰에서 | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | 라이선스 및 크레딧 | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | 식물 식별 | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | 오프라인 식별기는 Imageomics Institute가 MIT 라이선스로 공개한 BioCLIP 2를 ONNX Runtime(MIT)에서 실행합니다. | Offline runs BioCLIP 2 (MIT, Imageomics) on ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | 글꼴 및 아이콘 | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | Fraunces 및 Inter 글꼴(SIL Open Font License). Phosphor Icons(MIT). | Fraunces, Inter (SIL OFL). Phosphor Icons (MIT). | OK |
| 502 | creditsGuide | Care guide | 관리 가이드 | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | 관리 가이드와 증상 체크는 GrowLog를 위해 작성된 일반적인 안내이며 전문가의 조언을 대신하지 않습니다. | Guide and check are general, not expert advice. | OK |
| 504 | openSourceLicences | Open-source licences | 오픈소스 라이선스 | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | 여유 공간이 부족합니다. 오프라인 모델에는 약 {size}MB의 여유 공간이 필요합니다. | Not enough space. Needs about {size}MB. | OK |
| 506 | storageSection | Storage | 저장 공간 | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | 임시 파일 및 사용하지 않는 파일 | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | {size}을(를) 지울 수 있습니다 | Can erase {size} | OK |
| 509 | storageNothing | Nothing to clear | 지울 항목이 없습니다 | Nothing to erase | OK |
| 510 | storageClear | Clear | 지우기 | Erase | OK |
| 511 | storageCleared | Cleared {size} | {size}을(를) 지웠습니다 | Erased {size} | OK |
| 512 | privacyChoices | Privacy choices | 개인정보 선택 | Privacy choices | OK |
| 513 | rateGrowLog | Rate GrowLog | GrowLog 평가하기 | Rate GrowLog | OK |

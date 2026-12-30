# Japanese back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Japanese, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

Interface strings: 514. Flagged: 4.

| # | Key | English | Japanese | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | 再試行 | Retry | OK |
| 2 | errorTitle | Something went wrong | 問題が発生しました | A problem occurred | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | ご不便をおかけして申し訳ございません。アプリを再起動するか、もう一度お試しください。 | We are very sorry for the trouble. Restart the app or try again. | OK |
| 4 | today | Today | 今日 | Today | OK |
| 5 | yesterday | Yesterday | 昨日 | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count}日前 | {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count}週間前 | {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count}か月前 | {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count}年前 | {count} years ago | OK |
| 10 | notScheduled | Not scheduled | 未設定 | Not set | OK |
| 11 | overdue | Overdue | 期限切れ | Expired | OK |
| 12 | tomorrow | Tomorrow | 明日 | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | {count}日後 | In {count} days | OK |
| 14 | careDueToday | {careType} today | 本日{careType} | Today's {careType} | OK |
| 15 | careOverdue | {careType} overdue | {careType}が期限切れ | {careType} has expired | WRONG MEANING, visible. "期限切れ" means expired: "肥料が期限切れ" reads "the fertiliser has expired". Proposed: "{careType}の予定日超過". |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {count}日後に{careType} | {careType} in {count} days | OK |
| 17 | careTypeWater | Water | 水やり | Watering | OK |
| 18 | careTypeFertilize | Fertilize | 施肥 | Applying fertiliser | OK |
| 19 | careTypeMist | Mist | 霧吹き | Misting | OK |
| 20 | careTypeRepot | Repot | 植え替え | Repotting | OK |
| 21 | careTypePrune | Prune | 剪定 | Pruning | OK |
| 22 | careTypeTreat | Treat | 処置 | Treatment | OK |
| 23 | searchPlants | Search plants | 植物を検索 | Search plants | OK |
| 24 | searchHint | Search plants... | 植物を検索… | Search plants… | OK |
| 25 | needsCare | Needs Care | お世話が必要 | Care needed | OK |
| 26 | rooms | Rooms | 部屋 | Rooms | OK |
| 27 | seeAll | See All | すべて見る | See all | OK |
| 28 | myGarden | My Garden | マイガーデン | My garden | OK |
| 29 | noPlantsYet | No plants yet | まだ植物がありません | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | +ボタンをタップして最初の植物を追加してください | Tap + to add your first plant | OK |
| 31 | addPlant | Add Plant | 植物を追加 | Add plant | OK |
| 32 | edit | Edit | 編集 | Edit | OK |
| 33 | markAsDead | Mark as Dead | 枯れた植物としてマーク | Mark as withered plant | OK |
| 34 | revivePlant | Revive Plant | 植物を復活させる | Revive plant | OK |
| 35 | sharePhotos | Share Photos | 写真を共有 | Share photos | OK |
| 36 | delete | Delete | 削除 | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | 植物を削除しますか？ | Delete the plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | {plantName}とそのすべての写真が完全に削除されます。 | {plantName} and all its photos will be permanently deleted. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | この操作は元に戻せません。 | This cannot be undone. | OK |
| 40 | cancel | Cancel | キャンセル | Cancel | OK |
| 41 | navGarden | Garden | ガーデン | Garden | OK |
| 42 | navSchedule | Schedule | スケジュール | Schedule | OK |
| 43 | navWishlist | Wishlist | ウィッシュリスト | Wish list | OK |
| 44 | navSettings | Settings | 設定 | Settings | OK |
| 45 | navAddPlant | Add new plant | 新しい植物を追加 | Add new plant | OK |
| 46 | plantNotFound | Plant not found | 植物が見つかりません | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | 成長タイムラインを見る | See growth timeline | OK |
| 48 | photos | Photos | 写真 | Photos | OK |
| 49 | addPhoto | Add Photo | 写真を追加 | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {plantName}の{careType}を記録しました | Recorded {careType} of {plantName} | OK |
| 51 | growthTimelineTitle | Growth Timeline | 成長タイムライン | Growth timeline | OK |
| 52 | beforeLabel | Before | 前 | Before | OK |
| 53 | afterLabel | After | 後 | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | スライダーをドラッグして成長を比較 | Drag the slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | {plantName}の成長 — GrowLogで記録 | Growth of {plantName}, recorded with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | 植物を追加 | Add plant | OK |
| 57 | plantNameLabel | Plant name * | 植物の名前 * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | 種類（任意） | Type (optional) | OK |
| 59 | selectRoom | Select room | 部屋を選択 | Select room | OK |
| 60 | careSchedule | Care Schedule | お世話スケジュール | Care schedule | OK |
| 61 | waterEvery | Water every | 水やり間隔 | Watering interval | OK |
| 62 | fertilizeEvery | Fertilize every | 施肥間隔 | Feeding interval | OK |
| 63 | mistEvery | Mist every | 霧吹き間隔 | Misting interval | OK |
| 64 | repotEvery | Repot every | 植え替え間隔 | Repotting interval | OK |
| 65 | pruneEvery | Prune every | 剪定間隔 | Pruning interval | OK |
| 66 | treatEvery | Treat every | 処置間隔 | Treatment interval | OK |
| 67 | daysSuffix | days | 日ごと | days each | OK |
| 68 | notesLabel | Notes (optional) | メモ（任意） | Memo (optional) | OK |
| 69 | savePlant | Save Plant | 植物を保存 | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | 植物の名前は必須です | Plant name required | OK |
| 71 | settingsTitle | Settings | 設定 | Settings | OK |
| 72 | theme | Theme | テーマ | Theme | OK |
| 73 | themeSystem | System | システム | System | OK |
| 74 | themeLight | Light | ライト | Light | OK |
| 75 | themeDark | Dark | ダーク | Dark | OK |
| 76 | notifications | Notifications | 通知 | Notifications | OK |
| 77 | backupRestore | Backup & Restore | バックアップと復元 | Backup and restore | OK |
| 78 | exportData | Export Data | データをエクスポート | Export data | OK |
| 79 | importData | Import Data | データをインポート | Import data | OK |
| 80 | about | About | アプリについて | About the app | OK |
| 81 | version | Version | バージョン | Version | OK |
| 82 | privacyPolicy | Privacy Policy | プライバシーポリシー | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | 利用規約 | Terms of use | OK |
| 84 | support | Support | サポート | Support | OK |
| 85 | proFeatures | Pro Features | Pro機能 | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | Proにアップグレード | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | 購入を復元 | Restore purchases | OK |
| 88 | adFree | Ad-free experience | 広告なし体験 | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | AI植物識別 | AI plant identification | OK |
| 90 | cloudSync | Cloud Sync | クラウド同期 | Cloud sync | OK |
| 91 | monthly | Monthly | 月払い | Monthly payment | OK |
| 92 | yearly | Yearly | 年払い | Yearly payment | OK |
| 93 | roomsTitle | Rooms | 部屋 | Rooms | OK |
| 94 | addRoom | Add Room | 部屋を追加 | Add room | OK |
| 95 | roomNameLabel | Room name | 部屋の名前 | Room name | OK |
| 96 | save | Save | 保存 | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | 部屋を削除しますか？ | Delete room? | OK |
| 98 | wishlistTitle | Wishlist | ウィッシュリスト | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | 購入予定の植物 | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | ウィッシュリストにアイテムがありません | No items in wish list | OK |
| 101 | moveToGarden | Move to Garden | ガーデンに移動 | Move to garden | OK |
| 102 | careScheduleTitle | Care Schedule | お世話スケジュール | Care schedule | OK |
| 103 | upcoming | Upcoming | 今後の予定 | Upcoming | OK |
| 104 | overdueTab | Overdue | 期限切れ | Expired | OK |
| 105 | all | All | すべて | All | OK |
| 106 | noUpcomingCare | No upcoming care | 今後のお世話はありません | No upcoming care | OK |
| 107 | noOverdueCare | No overdue care | 期限切れのお世話はありません | No expired care | OK |
| 108 | noPhotosYet | No photos yet | まだ写真がありません | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | 傾向を見るにはさらに測定値を追加してください | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | {duration}の成長 | Growth of {duration} | OK |
| 111 | heightLabel | Height | 高さ | Height | OK |
| 112 | leavesLabel | Leaves | 葉の数 | Number of leaves | OK |
| 113 | undo | Undo | 元に戻す | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | GrowLogで記録した私の植物の成長 | My plant's growth recorded with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | {plantName}の成長 — GrowLogで記録 | Growth of {plantName}, recorded with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | GrowLogバックアップ | GrowLog backup | OK |
| 117 | noSchedule | No schedule | スケジュールなし | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | 植物カード {plantName} | Plant card {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}、植物{count}株 | {roomName}, {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | {date}の写真 | Photo of {date} | OK |
| 121 | logCareAccessibility | Log {careType} | {careType}を記録 | Record {careType} | OK |
| 122 | takePhoto | Take Photo | 写真を撮る | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | ギャラリーから選択 | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | 植物の追加に失敗しました | Adding plant failed | OK |
| 125 | failedToUpdatePlant | Failed to update plant | 植物の更新に失敗しました | Updating plant failed | OK |
| 126 | failedToDeletePlant | Failed to delete plant | 植物の削除に失敗しました | Deleting plant failed | OK |
| 127 | failedToLogCare | Failed to log care | お世話の記録に失敗しました | Recording care failed | OK |
| 128 | failedToAddPhoto | Failed to add photo | 写真の追加に失敗しました | Adding photo failed | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | 測定値の追加に失敗しました | Adding measurement failed | OK |
| 130 | failedToClearData | Failed to clear all data | すべてのデータの消去に失敗しました | Erasing all data failed | OK |
| 131 | failedToExportBackup | Failed to export backup | バックアップのエクスポートに失敗しました | Exporting backup failed | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | 成長タイムラインを見るには2枚以上の写真を追加してください | Add 2 or more photos to see the timeline | OK |
| 133 | navHome | Home | ホーム | Home | OK |
| 134 | scansTab | Scans | スキャン | Scan | OK |
| 135 | scanAPlant | Scan a plant | 植物をスキャン | Scan plant | OK |
| 136 | greetingMorning | Good morning | おはようございます | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | こんにちは | Hello | OK |
| 138 | greetingEvening | Good evening | こんばんは | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | 植物をスキャンまたは追加して、ガーデンを始めましょう | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | ガーデンのお世話は完了しています | Garden care is complete | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, other{今日は{count}株の植物にお世話が必要です}} | Today {count} plants need care | OK |
| 142 | headerChangeLanguage | Change language | 言語を変更 | Change language | OK |
| 143 | headerToLight | Switch to light theme | ライトテーマに切り替え | Switch to light theme | OK |
| 144 | headerToDark | Switch to dark theme | ダークテーマに切り替え | Switch to dark theme | OK |
| 145 | heroBadge | PLANT SCAN | 植物スキャン | Plant scan | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | カメラを向けて、植物の種類と健康状態を調べ、お世話の手順を確認しましょう。 | Point the camera, check type and health, and see care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | 植物を識別し、健康状態を調べて、お世話プランを始めましょう。 | Identify plant, check health, start care plan. | OK |
| 148 | openCamera | Open camera | カメラを開く | Open camera | OK |
| 149 | gallery | Gallery | ギャラリー | Gallery | OK |
| 150 | myScans | My scans | マイスキャン | My scans | OK |
| 151 | askPaul | Ask Paul | ポールに聞く | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | AI接続設定 | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | AI接続済み · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | APIキーを追加 | Add API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | 植物のスキャンとチャットに必要です | Needed for scans and chat | OK |
| 156 | healthHealthy | Healthy | 健康 | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | 様子を見ましょう | Let's watch it | OK |
| 158 | healthAttention | Needs attention | 要注意 | Caution needed | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}、{date}にスキャン | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | このスキャンを削除しますか？ | Delete this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name}は履歴から削除されます。 | {name} will be deleted from history. | OK |
| 162 | noScansTitle | No scans yet | まだスキャンはありません | No scans yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | ホーム画面で植物をスキャンすると、ここに表示されます。 | Scan a plant on home and it shows here. | OK |
| 164 | deleteScanTooltip | Delete scan | スキャンを削除 | Delete scan | OK |
| 165 | plantsTab | Plants | 植物 | Plants | OK |
| 166 | clearSearch | Clear search | 検索をクリア | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | ガーデンは空です | Garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | 植物をスキャンするか、手動で追加しましょう。 | Scan or add by hand. | OK |
| 169 | noPlantsMatch | No plants match | 一致する植物がありません | No matching plants | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | 別の検索条件や部屋をお試しください。 | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | この端末にカメラが見つかりませんでした。 | No camera found on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | カメラへのアクセスがオフです。端末の設定で許可するか、写真を選んでください。 | Camera access is off. Allow in settings or pick a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | カメラを起動できませんでした。写真を選ぶこともできます。 | Camera could not start. You can pick a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | 写真を撮影できませんでした。もう一度お試しください。 | Photo could not be taken. Try again. | OK |
| 175 | closeCamera | Close camera | カメラを閉じる | Close camera | OK |
| 176 | flashLabel | Flash | フラッシュ | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | 葉1枚か植物全体がフレームに収まるようにしてください | Fit one leaf or whole plant in frame | OK |
| 178 | useSystemCamera | Use the phone camera app | 端末のカメラアプリを使う | Use device camera app | OK |
| 179 | todaysCare | Today’s care | 今日のお世話 | Today's care | OK |
| 180 | recentScans | Recent scans | 最近のスキャン | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | このフィルターに一致する植物はありません。 | No plants match this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name}を削除しました | Deleted {name} | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | 追加した植物はここにカードとして表示されます。 | Added plants show here as cards. | OK |
| 184 | openPlant | Open plant | 植物を開く | Open plant | OK |
| 185 | plusMore | +{count} more | 他{count}件 | {count} others | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | {plantName}の{careType}を完了にする | Complete {careType} of {plantName} | OK |
| 187 | allCaughtUp | All caught up | すべて完了です | All complete | OK |
| 188 | noCareScheduledYet | No care scheduled yet | まだお世話の予定がありません | No care plans yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | 次：{plant}の{care} {when} | Next: {care} of {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | 植物を開いて水やりの予定を設定すると、ここにタスクが表示されます。 | Open a plant and set watering to see tasks. | OK |
| 191 | dueNow | Due now | 今すぐ | Right now | OK |
| 192 | dueNowCount | Due now · {count} | 今すぐ · {count} | Right now · {count} | OK |
| 193 | thisWeek | This week | 今週 | This week | OK |
| 194 | later | Later | 後で | Later | OK |
| 195 | nothingComingUp | Nothing coming up | 予定はありません | No plans | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | 植物の予定されたお世話がここに表示されます。 | Scheduled care shows here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | 植物をスキャンまたは追加して、お世話の予定を始めましょう。 | Scan or add a plant to start care plans. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}、植物を開く | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | {count, plural, other{{count}日遅れ}} | {count} days late | OK |
| 200 | speciesNotSet | Species not set | 種類は未設定 | Type not set | OK |
| 201 | roomsFilterLabel | {name} filter | {name}フィルター | {name} filter | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | 保存できませんでした。もう一度お試しください。 | Could not save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | 植物をスキャンするにはAPIキーを追加してください。 | Add API key to scan plants. | OK |
| 204 | languageTitle | Language | 言語 | Language | OK |
| 205 | phoneDefault | Phone default | 端末の設定に従う | Follow device setting | OK |
| 206 | backLabel | Back | 戻る | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | スキャン中に問題が発生しました。もう一度お試しください。 | Problem during scan. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | {name}をガーデンに追加しました | Added {name} to garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | 植物を保存できませんでした。もう一度お試しください。 | Could not save plant. Try again. | OK |
| 210 | lookingClosely | Looking closely… | じっくり確認中… | Checking carefully… | OK |
| 211 | scanDidNotFinish | The scan did not finish | スキャンが完了しませんでした | Scan didn't complete | OK |
| 212 | tryAgain | Try again | もう一度試す | Try once more | OK |
| 213 | checkMyApiKey | Check my API key | APIキーを確認 | Check API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | 植物には見えません | Doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | 葉1枚か植物全体を、はっきり近くで撮った写真でもう一度お試しください。 | Try again with a clear close photo of a leaf or whole plant. | OK |
| 216 | confidenceHigh | High confidence | 信頼度：高 | Confidence: high | OK |
| 217 | confidenceMedium | Medium confidence | 信頼度：中 | Confidence: medium | OK |
| 218 | confidenceLow | Low confidence | 信頼度：低 | Confidence: low | OK |
| 219 | whatToDo | What to do | 対処法 | What to do | OK |
| 220 | keepHealthy | Keep it healthy | 健康を保つには | To keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | AIのアドバイスは誤っている場合があります。深刻な問題は近くの園芸店に相談してください。 | AI advice may be wrong. For serious problems ask a nearby garden shop. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | 一部の詳細が届きませんでした。 | Some details didn't arrive. | OK |
| 223 | getDetails | Get details | 詳細を取得 | Get details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | この結果にはお世話の間隔が含まれていません。保存後、植物ページでお世話のスケジュールを設定してください。 | This result has no care interval. After saving set a schedule on the plant page. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | 短い動画を2本見ると30分間広告なし | Watch 2 short videos for 30 minutes without ads | OK |
| 226 | rewardWatch | Watch | 見る | Watch | OK |
| 227 | rewardWatchMore | Watch more | もっと見る | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | 2本中{n}本を視聴済み | {n} of 2 watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | {time}まで広告なし | No ads until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | 明日{time}まで広告なし | No ads until tomorrow {time} | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | 延長して、広告なしをもっと長く | Extend to be ad-free longer | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | この1時間の分は以上です。{time}にまた視聴できます | That's all for this hour. Watch again at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | まだ動画の準備ができていません。しばらくしてからもう一度お試しください。 | Video not ready. Try shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | 最後まで視聴すると特典がもらえます。 | Watch to the end for the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | このキーは受け付けられませんでした。確認してもう一度お試しください。 | Key not accepted. Check and retry. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | このキーは上限に達しました。しばらく待つか、別のプロバイダーを使ってください。 | Key at limit. Wait or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | AIサービスは現在混み合っています。しばらくしてからもう一度お試しください。 | AI service busy. Try shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | AIサービスに接続できませんでした。インターネット接続を確認してください。 | Could not connect to AI service. Check internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | AIサービスの応答に時間がかかりすぎました。もう一度お試しいただくか、別のモデルやプロバイダーをお使いください。 | AI took too long. Retry or use another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | AIから空の回答が返されました。もう一度お試しください。 | AI returned empty answer. Retry. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | AIサービスがエラーを返しました（{code}）。 | AI service returned error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | 接続中のAIモデルは写真を読み取れません。別のプロバイダーまたはモデルを接続してください。 | Connected model can't read photos. Connect another. | OK |
| 243 | aiErrPasteKey | Paste your key first. | 先にキーを貼り付けてください。 | Paste key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | このキーで使えるモデルがありません。 | No usable model for this key. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | 植物名と健康状態が示される前にAIの回答が途切れました。もう一度お試しください。 | Answer cut off before plant name and health. Retry. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | お答えできませんでした：{reason} | Couldn't answer: {reason} | OK |
| 247 | aiActive | Active | 使用中 | In use | OK |
| 248 | aiSaved | Saved | 保存済み | Saved | OK |
| 249 | useThisProvider | Use this | これを使う | Use this | OK |
| 250 | reminderTitleWater | Water {plant} | 水やり：{plant} | Watering: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | 肥料：{plant} | Fertiliser: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | 霧吹き：{plant} | Misting: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | 植え替え：{plant} | Repotting: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | 剪定：{plant} | Pruning: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | 処置：{plant} | Treatment: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | 水やりの時間です：{plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | 肥料をあげる時間です：{plant} | Time to give fertiliser: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | 霧吹きの時間です：{plant} | Time to mist: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | 植え替えの時間です：{plant} | Time to repot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | 剪定の時間です：{plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | 処置の時間です：{plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | 植物のお世話リマインダー | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | 水やりや肥料など、植物のお世話の通知 | Notices for watering, fertiliser and care | OK |
| 264 | unknownPlant | Unknown plant | 不明な植物 | Unknown plant | OK |
| 265 | careNounWater | Watering | 水やり | Watering | OK |
| 266 | careNounFertilize | Fertilizing | 肥料 | Fertiliser (the substance) | WRONG WORD. "肥料" is the substance; the care task is "施肥" or "肥料やり". Proposed: "肥料やり". |
| 267 | careNounMist | Misting | 霧吹き | Misting | OK |
| 268 | careNounRepot | Repotting | 植え替え | Repotting | OK |
| 269 | careNounPrune | Pruning | 剪定 | Pruning | OK |
| 270 | careNounTreat | Treatment | 処置 | Treatment | OK |
| 271 | severityLabel | Severity: {level} | 重症度：{level} | Severity: {level} | OK |
| 272 | severityNone | None | なし | None | OK |
| 273 | severityLow | Low | 低 | Low | OK |
| 274 | severityMedium | Medium | 中 | Medium | OK |
| 275 | severityHigh | High | 高 | High | OK |
| 276 | severityCritical | Critical | 重大 | Serious | OK |
| 277 | suggestedCare | Suggested care | おすすめのお世話 | Recommended care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | AIによる目安です。植物に慣れたら調整してください。 | AI guide. Adjust once used to the plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, other{{count}日ごと}} | Every {count} days | OK |
| 280 | lightLabel | Light | 日当たり | Sunlight | OK |
| 281 | lightLow | Low | 少ない | Little | OK |
| 282 | lightMedium | Medium | 中程度 | Moderate | OK |
| 283 | lightBrightIndirect | Bright indirect | 明るい間接光 | Bright indirect light | OK |
| 284 | lightDirect | Direct sun | 直射日光 | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | {name}に保存しました | Saved to {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | ガーデンにあります · 開く | In the garden · Open | OK |
| 287 | saving | Saving… | 保存中… | Saving… | OK |
| 288 | saveToGarden | Save to garden | ガーデンに保存 | Save to garden | OK |
| 289 | moreOptions | More options | その他のオプション | Other options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | 植物の健康状態を調べるにはAPIキーを追加してください。 | Add API key to check health. | OK |
| 291 | photoAddedTo | Photo added to {name} | {name}に写真を追加しました | Added photo to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | 写真を保存できませんでした。もう一度お試しください。 | Could not save photo. Retry. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | この植物についてポールに聞く | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | お世話の予定を編集 | Edit care plan | OK |
| 295 | doctorCheckHealth | Doctor: check health | ドクター：健康チェック | Doctor: health check | OK |
| 296 | addedOn | Added: {date} | 追加日：{date} | Date added: {date} | OK |
| 297 | careTitle | Care | お世話 | Care | OK |
| 298 | editScheduleAction | Edit schedule | 予定を編集 | Edit plan | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | お世話の予定はまだありません。「予定を編集」から追加できます。 | No care plan yet. Add from Edit plan. | OK |
| 300 | logCareNow | Log care now | 今すぐお世話を記録 | Record care now | OK |
| 301 | growthTitle | Growth | 成長 | Growth | OK |
| 302 | doctorTitle | Doctor | ドクター | Doctor | OK |
| 303 | notesTitle | Notes | メモ | Memo | OK |
| 304 | dueToday | Due today | 今日が期限 | Due today | OK |
| 305 | dueTomorrow | Due tomorrow | 明日が期限 | Due tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | {careType}を完了にする | Complete {careType} | OK |
| 307 | logCareType | Log {careType} | {careType}を記録 | Record {careType} | OK |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | 写真を撮って{name}の様子を確認しましょう。チェック結果はここに保存されます。 | Take a photo to check {name}. Results saved here. | OK |
| 309 | checkHealth | Check health | 健康チェック | Health check | OK |
| 310 | historyTitle | History | 履歴 | History | OK |
| 311 | lookingHealthy | Looking healthy | 健康そうです | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | お世話ごとの間隔（日数）です。リマインダーはこれに従います。 | Interval in days per care. Reminders follow this. | OK |
| 313 | addShort | Add | 追加 | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | {careType}の日数を減らす | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | {careType}の日数を増やす | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | 今と、少し後にも写真を追加すると、{name}の成長がわかります。「写真を追加」をタップしてください。 | Add a photo now and later to see {name} grow. Tap add photo. | OK |
| 317 | photoFirst | First | 最初 | First | OK |
| 318 | photoLatest | Latest | 最新 | Latest | OK |
| 319 | photosCount | {count} photos | 写真{count}枚 | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {days}日間で写真{count}枚 | {count} photos in {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | ブラウザで {url} を開いてください。 | Open {url} in browser. | OK |
| 322 | aiStarting | Starting… | 開始中… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | 問題が発生しました。もう一度お試しください。 | Problem occurred. Retry. | OK |
| 324 | connectAiTitle | Connect AI | AIに接続 | Connect to AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | スキャンとチャットは、あなたが選ぶAIプロバイダーを使います。キーを貼り付けて「接続」をタップしてください。 | Scan and chat use your chosen AI provider. Paste key and tap Connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | キーはこの端末に暗号化されて保存されます。選んだプロバイダーにのみ送信され、GrowLogには届きません。 | Key encrypted on this device, sent only to chosen provider, not to GrowLog. | OK |
| 327 | switchProvider | Switch provider | プロバイダーを切り替え | Switch provider | OK |
| 328 | chooseProvider | Choose a provider | プロバイダーを選択 | Choose provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | {provider}のキーを貼り付け | Paste {provider} key | OK |
| 330 | hideKey | Hide key | キーを隠す | Hide key | OK |
| 331 | showKey | Show key | キーを表示 | Show key | OK |
| 332 | pasteAction | Paste | 貼り付け | Paste | OK |
| 333 | getAKey | Get a key | キーを取得 | Get key | OK |
| 334 | connectAction | Connect | 接続 | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | {provider}に接続済み | Connected to {provider} | OK |
| 336 | modelLabel | Model | モデル | Model | OK |
| 337 | modelNamed | Model: {model} | モデル：{model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | このモデルはチャットはできましたが写真を読み取れなかったため、スキャンはオフです。上で別のモデルを選ぶか、プロバイダーを切り替えてください。 | This model could chat but not read photos, so scan is off. Choose another above or switch. | OK |
| 339 | removeKey | Remove key | キーを削除 | Delete key | OK |
| 340 | connectedLabel | Connected | 接続済み | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | 従量課金 | Pay as used | OK |
| 342 | hintFreeTier | Free tier available | 無料枠あり | Free tier | OK |
| 343 | hintCheckPricing | Check pricing | 料金を確認 | Check price | OK |
| 344 | hintSomeFree | Some free models | 一部無料モデルあり | Some free models | OK |
| 345 | couldNotOpen | Could not open {url} | {url}を開けませんでした | Could not open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | バックアップファイルが無効です | Invalid backup file | OK |
| 347 | backupImported | Backup imported | バックアップをインポートしました | Imported backup | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | 購入に失敗しました。もう一度お試しください。 | Purchase failed. Retry. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | 購入を復元しました | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | 以前の購入は見つかりませんでした | No past purchases | OK |
| 351 | settingsAiConnected | AI connected: {provider} | AI接続済み：{provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | すべてのデータを消去 | Erase all data | OK |
| 353 | websiteLabel | Website | ウェブサイト | Website | OK |
| 354 | helpSupport | Help & Support | ヘルプとサポート | Help and support | OK |
| 355 | contactUs | Contact us | お問い合わせ | Contact | OK |
| 356 | paulStarter1 | How often should I water it? | どのくらいの頻度で水やりすればいいですか？ | How often should I water? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | なぜ葉が黄色くなるのですか？ | Why do leaves turn yellow? | OK |
| 358 | paulStarter3 | Does it need more light? | もっと光が必要ですか？ | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | いつ植え替えればいいですか？ | When should I repot? | OK |
| 360 | paulStarter5 | How often should I feed it? | どのくらいの頻度で肥料をあげればいいですか？ | How often should I feed? | OK |
| 361 | paulPickPlant | Choose a plant | 植物を選ぶ | Choose plant | OK |
| 362 | paulPickPlantTitle | Which plant? | どの植物ですか？ | Which plant? | OK |
| 363 | paulYourGarden | Your garden | あなたの庭 | Your yard | INCONSISTENT. "あなたの庭" while the app calls it "ガーデン". Proposed: "あなたのガーデン". |
| 364 | paulSearchPlants | Search plant names | 植物名で検索 | Search by plant name | OK |
| 365 | paulWorksOffline | Works offline | オフラインで使えます | Usable offline | OK |
| 366 | paulCheckProblem | Check a plant problem | 植物の不調を調べる | Check plant trouble | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}：まずは約{days}日おきに水やりをしてください。光、鉢、季節、気候に合わせて調整してください。 | {name}: first water about every {days} days. Adjust for light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}：まずは約{days}日おきに肥料をあげてください。 | {name}: first feed about every {days} days. | OK |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name}には定期的な肥料は必要ありません。 | {name} needs no regular fertiliser. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name}は弱い光で一番よく育ちます。 | {name} grows best in weak light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name}は中程度の光で一番よく育ちます。 | {name} grows best in medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name}は明るい間接光で一番よく育ちます。 | {name} grows best in bright indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name}は直射日光で一番よく育ちます。 | {name} grows best in direct sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | 色が薄く間延びした成長は光不足のサイン、白っぽく抜けたり焼けたりした部分は光の当たりすぎのサインかもしれません。 | Pale stretched growth may mean little light; bleached or burnt, too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | 葉が黄色くなる原因はいくつか考えられます。いくつか質問に答えていただければ、絞り込みます。 | Several causes of yellow leaves. Answer questions to narrow. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | 根が鉢の中でぐるぐる巻いたり、鉢底の穴から出てきたら、たいていより大きな鉢が必要です。 | If roots coil or exit holes, usually needs bigger pot. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | オフラインではお答えできません。 | Can't answer offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | 原因はいくつか考えられます。いくつかの質問に答えると絞り込めます。 | Several causes. Answer questions to narrow. | OK |
| 379 | paulTipTreat | How do I treat this? | どう処置すればいいですか？ | How to treat? | OK |
| 380 | paulTipCause | What caused it? | 原因は何ですか？ | What is the cause? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | 健康に保つにはどうすればいいですか？ | How to keep healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | 植物の名前を教えるか、写真を送ってください。 | Tell the name or send a photo. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | {name}のお世話データはまだありません。 | No care data yet for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | 症状チェッカーを開く | Open symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | リマインダーがオフです。スマートフォンの設定でGrowLogの通知をオンにしてください。 | Reminders off. Turn on GrowLog notifications in phone settings. | OK |
| 386 | remindersOpenSettings | Open settings | 設定を開く | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | どの方法でダウンロードしますか？ | How to download? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | **{name}**を見ています。何を知りたいですか？ | Looking at **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | ポールです。水やり、日当たり、害虫、植物の気になる様子など、何でも聞いてください。 | I'm Paul. Ask anything: water, light, pests, odd looks. | OK |
| 390 | notConnected | Not connected | 未接続 | Not connected | OK |
| 391 | clearChat | Clear chat | チャットを消去 | Erase chat | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | チャットにはAI接続が必要です。ポールと話すにはAPIキーを追加してください。 | Chat needs AI connection. Add key to talk with Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | チャットするにはAIを接続 | Connect AI to chat | OK |
| 394 | sendLabel | Send | 送信 | Send | OK |
| 395 | addToWishlist | Add to wishlist | ウィッシュリストに追加 | Add to wish list | OK |
| 396 | addWish | Add wish | ウィッシュを追加 | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | 育ててみたい植物のリストを作りましょう。 | Make a list of plants you want to grow. | OK |
| 398 | wishedOn | Wished: {date} | 登録日：{date} | Registered: {date} | OK |
| 399 | removeNamed | Remove {name} | {name}を削除 | Delete {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name}を削除しました | Deleted {name} | OK |
| 401 | speciesExample | For example: Monstera deliciosa | 例：Monstera deliciosa | Example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | この植物に必要なお世話をオンにしてください。リマインダーは今日から始まります。 | Turn on care this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | 写真を撮るか、ギャラリーから選んでください | Take photo or choose from gallery | OK |
| 404 | addAPhoto | Add a photo | 写真を追加 | Add photo | OK |
| 405 | changePhoto | Change photo | 写真を変更 | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | まだ部屋がありません | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | キッチンやバルコニーなど、置き場所ごとに植物をまとめましょう。 | Group by place, like kitchen or balcony. | OK |
| 408 | newRoom | New room | 新しい部屋 | New room | OK |
| 409 | editRoom | Edit room | 部屋を編集 | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, other{{count}株}} | {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | 植物を識別 | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | GrowLogが植物を認識する方法を選んでください。 | Choose how GrowLog recognises plants. | OK |
| 413 | offUseModel | Use the offline model | オフラインモデルを使う | Use offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | ダウンロードは1回だけ。インターネットなしで使え、写真はこの端末の中に残ります。 | One download. Works without internet, photos stay on device. | OK |
| 415 | offUseKey | Use my own AI key | 自分のAIキーを使う | Use my own AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Anthropic、OpenAI、Google Geminiなどを接続できます。無料枠もあります。 | Connect Anthropic, OpenAI, Google Gemini etc. Free tiers too. | OK |
| 417 | offDownloadTitle | Download the offline model | オフラインモデルをダウンロード | Download offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | 約{size} MB。どの方法でダウンロードしますか？ | About {size} MB. How to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | Wi-Fiのみ | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | おすすめ。Wi-Fiに接続するとすぐ始まります。 | Recommended. Starts when on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | モバイルデータを使う | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | 今すぐ開始します。データ通信量の一部を使う場合があります。 | Starts now. May use data. | OK |
| 423 | offBack | Back | 戻る | Back | OK |
| 424 | offStopped | Download stopped | ダウンロードを停止しました | Download stopped | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | Wi-Fiを待っています | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | この端末がWi-Fiに接続されると自動で始まります。 | Starts automatically on Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | オフラインモデルをダウンロード中 | Downloading model | OK |
| 428 | offStarting | Starting… | 開始しています… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done}MB / {total}MB · {pct}% | {done}MB / {total}MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | この画面を閉じてアプリを使い続けられます。ダウンロードは続行されます。 | Close and keep using; download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | インターネットに接続されていません。確認してもう一度お試しください。 | No internet. Check and retry. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | 接続がタイムアウトしました。もう一度お試しください。 | Timed out. Retry. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | サーバーに正しく接続できませんでした。後でもう一度お試しください。 | Server connection failed. Later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | ダウンロードが途中で止まりました。もう一度お試しください。 | Download stopped midway. Retry. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | ダウンロードしたファイルが壊れていました。もう一度お試しください。 | File was corrupt. Retry. | OK |
| 436 | offFailedGeneric | The download did not finish. | ダウンロードが完了しませんでした。 | Download didn't complete. | OK |
| 437 | offIdentify | Identify | 識別 | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | この端末で識別しています… | Identifying on this device… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | インターネットは不要です。数秒かかることがあります。 | No internet needed. May take seconds. | OK |
| 440 | offWentWrong | Something went wrong | 問題が発生しました | Problem occurred | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | この写真を端末で識別できませんでした。より鮮明な写真でもう一度お試しください。 | Couldn't identify on device. Try clearer photo. | OK |
| 442 | offAskAiInstead | Ask the AI instead | 代わりにAIに聞く | Ask AI instead | OK |
| 443 | offNotSure | I'm not sure what this is | これが何か分かりません | Don't know what this is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | まだ知っている植物には見えません。葉や植物全体を、明るい場所でもっと近くから撮ってみてください。 | Doesn't look like a known plant yet. Shoot closer in bright place. | MEANING SHIFT. Proposed: "私の知っている植物ではないようです。…" |
| 445 | offTakeAnother | Take another photo | 別の写真を撮る | Take another | OK |
| 446 | offSecondOpinion | Second opinion with AI | AIでセカンドオピニオン | Second opinion by AI | OK |
| 447 | offLooksLikeThis | Looks like this | これに似ています | Similar to this | OK |
| 448 | offWhichOne | Which one is it? | どれですか？ | Which? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | この端末で識別しました。違う場合は別のものを選んでください。 | Identified on device. If wrong pick another. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | 最も近い候補です。正しいものをタップしてください。 | Closest candidates. Tap the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | 健康状態はオフラインでは確認できません。保存後、AIキーを使って植物のドクターで健康チェックをしてください。 | Health not checked offline. Save then use Doctor with AI key. | OK |
| 452 | offLikely | Likely · {pct}% | 可能性が高い · {pct}% | Likely · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | 植物の識別を設定 | Set up identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | オフラインモデルをダウンロードするか、自分のAIキーを接続してください | Download model or connect own key | OK |
| 455 | offDownloadingCard | Downloading offline model | オフラインモデルをダウンロード中 | Downloading model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · タップで進行状況を表示 | {pct}% · tap for progress | OK |
| 457 | offReady | Offline model ready | オフラインモデルの準備完了 | Model ready | OK |
| 458 | offModelLabel | Offline model | オフラインモデル | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | インストール済み。インターネットなしで植物を識別します。タップで削除。 | Installed. Identifies offline. Tap to delete. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | ダウンロード中… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | ダウンロードして、インターネットなしで植物を識別 | Download to identify offline | OK |
| 462 | offRemoveTitle | Remove the offline model? | オフラインモデルを削除しますか？ | Delete offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | 後でもう一度ダウンロードできます。植物と写真には影響しません。 | Can download later. Plants and photos unaffected. | OK |
| 464 | offRemove | Remove | 削除 | Delete | OK |
| 465 | offCareTitle | Care starting points | お世話の目安 | Care guide values | OK |
| 466 | offCareWater | Water about every {days} days | 約{days}日ごとに水やり | Water every about {days} days | OK |
| 467 | offCareFeed | Feed about every {days} days | 約{days}日ごとに施肥 | Feed every about {days} days | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | 一般的な目安です。植物のページで変更できます。 | General guide. Change on plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | 明るい間接光 | Bright indirect light | OK |
| 470 | offLightMedium | Medium light | 中程度の明るさ | Medium brightness | OK |
| 471 | offLightLow | Low light is fine | 暗めでも育ちます | Grows even in dim | OK |
| 472 | offLightDirect | Bright light with some direct sun | 明るい場所で、少し直射日光も | Bright place, some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | 症状チェッカー | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | いくつかの質問に答えて、考えられる原因を調べましょう。写真もキーもインターネットも不要です。 | Answer questions to find causes. No photo, key, internet. | OK |
| 475 | symptomForPlant | Checking {name} | {name}をチェック中 | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | どこに問題がありますか？ | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | 何が見えますか？ | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | どんな様子ですか？ | What does it look like? | OK |
| 479 | symptomStepContext | What is going on around the plant? | 植物の周りはどんな状況ですか？ | What are surroundings like? | OK |
| 480 | symptomPickHint | Choose all that apply. | 当てはまるものをすべて選んでください。 | Select all that apply. | OK |
| 481 | symptomNext | Next | 次へ | Next | OK |
| 482 | symptomSeeResults | See results | 結果を見る | See results | OK |
| 483 | symptomResultsTitle | Likely causes | 考えられる原因 | Possible causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | 原因を絞り込めませんでした。戻って詳細を追加するか、AIキーで写真をスキャンしてください。 | Couldn't narrow. Go back or scan with AI key. | OK |
| 485 | symptomMostLikely | Most likely | 最も可能性が高い | Most likely | OK |
| 486 | symptomPossible | Possible | 可能性あり | Possible | OK |
| 487 | symptomLessLikely | Less likely | 可能性は低め | Less likely | OK |
| 488 | symptomCheckFirst | Check first | まず確認 | Check first | OK |
| 489 | symptomWhatToDo | What to do | 対処法 | What to do | OK |
| 490 | symptomPrevention | Prevention | 予防 | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | 心配すべきとき | When to worry | OK |
| 492 | symptomStartOver | Start over | やり直す | Start over | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | 一般的な目安です。植物をよく観察し、悪化する場合は専門家に相談してください。 | General guide. Watch; if worse ask expert. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | お世話ガイドに一致するものがありません。自分で入力することもできます。 | No match in guide. You can also type it yourself. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | ガイドからお世話スケジュールを入力しました。 | Entered schedule from guide. | OK |
| 496 | scanOnDevice | On this phone | この端末で | On this device | OK |
| 497 | licencesAndCredits | Licences and credits | ライセンスとクレジット | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | 植物の識別 | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | オフライン識別には、Imageomics InstituteがMITライセンスで公開しているBioCLIP 2を、ONNX Runtime（MIT）上で使用しています。 | Offline uses BioCLIP 2 (MIT) by Imageomics Institute on ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | フォントとアイコン | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | フォントはFrauncesとInter（SIL Open Font License）、アイコンはPhosphor Icons（MIT）です。 | Fraunces and Inter (SIL OFL); Phosphor Icons (MIT). | OK |
| 502 | creditsGuide | Care guide | お世話ガイド | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | お世話ガイドと症状チェッカーはGrowLog向けに書かれた一般的な目安であり、専門家の助言に代わるものではありません。 | Guide and checker are general, not a substitute for experts. | OK |
| 504 | openSourceLicences | Open-source licences | オープンソースライセンス | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | 空き容量が足りません。オフラインモデルには約{size}MBの空きが必要です。 | Not enough space. Model needs about {size}MB. | OK |
| 506 | storageSection | Storage | ストレージ | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | 一時ファイルと未使用のファイル | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | {size}を削除できます | Can delete {size} | OK |
| 509 | storageNothing | Nothing to clear | 削除するものはありません | Nothing to delete | OK |
| 510 | storageClear | Clear | 削除 | Delete | OK |
| 511 | storageCleared | Cleared {size} | {size}を削除しました | Deleted {size} | OK |
| 512 | privacyChoices | Privacy choices | プライバシー設定 | Privacy settings | OK |
| 513 | rateGrowLog | Rate GrowLog | GrowLogを評価する | Rate GrowLog | OK |

## Symptom Checker labels (59, all OK)

| English | Japanese |
|---|---|
| Leaves | 葉 |
| Stems | 茎 |
| Roots or soil | 根または土 |
| Whole plant | 植物全体 |
| Flowers | 花 |
| Yellowing leaves | 葉が黄色くなる |
| Brown tips or edges | 先端や縁が茶色い |
| Brown spots | 茶色い斑点 |
| Black spots | 黒い斑点 |
| Wilting or drooping | しおれる・垂れ下がる |
| White powdery coating | 白い粉状のもの |
| White cotton-like fluff | 白い綿のような塊 |
| Sticky residue | ベタベタする |
| Black film that wipes off | 拭き取れる黒い膜 |
| Fine webbing | 細かいクモの巣状の糸 |
| Visible insects | 虫が見える |
| Tiny flies | 小さなハエ |
| Holes or chewed leaves | 穴や食べられた跡 |
| Long, stretched growth | ひょろ長く伸びる |
| Curling or distorted leaves | 葉が巻く・変形する |
| Mushy or soft base | 根元が柔らかくぶよぶよ |
| No new growth | 新しい成長がない |
| Pale or bleached patches | 色が抜けた薄い部分 |
| Small or pale new leaves | 新しい葉が小さい・色が薄い |
| Leaves dropping | 葉が落ちる |
| Blister-like bumps under leaves | 葉の裏の水ぶくれのような膨らみ |
| Hard brown bumps on stems or leaves | 茎や葉の硬い茶色いこぶ |
| Tiny pale dots on leaves | 葉に小さな白っぽい点 |
| White or grey crust on soil or pot | 土や鉢に白や灰色の塩類の皮膜 |
| Grey fuzzy mould | 灰色のふわふわしたカビ |
| Orange or rusty powdery spots | オレンジや赤茶色の粉状の斑点 |
| Older leaves first | 古い葉から |
| New leaves first | 新しい葉から |
| Along the edges | 縁に沿って |
| Between green veins | 緑の葉脈の間 |
| Patchy, in spots | まだらに点在 |
| Even across the plant | 全体にまんべんなく |
| Soil stays wet for days | 土が何日も湿ったまま |
| Soil is bone dry for long periods | 土が長期間カラカラに乾く |
| Watering is irregular | 水やりが不規則 |
| Pot has no drainage hole | 鉢に排水穴がない |
| Soil is hard or water runs straight through | 土が固い、または水がそのまま抜ける |
| Roots circle the pot or poke out the holes | 根が鉢の中でぐるぐる巻き、または穴から出ている |
| Low light spot | 光の少ない場所 |
| Strong direct sun | 強い直射日光 |
| Near a heater or very hot spot | 暖房の近くや非常に暑い場所 |
| Cold window or draft | 冷たい窓際やすきま風 |
| Very dry air | 空気が非常に乾燥 |
| Humid with little air movement | 湿度が高く空気が動かない |
| Hard or chlorinated tap water | 硬水または塩素の強い水道水 |
| Not fed for six months or more | 半年以上肥料を与えていない |
| Fed heavily or often | 肥料を多く、または頻繁に与えた |
| Moved to a new spot recently | 最近置き場所を変えた |
| Repotted recently | 最近植え替えた |
| Bought recently | 最近購入した |
| Winter or cool season | 冬または涼しい季節 |
| Plant just finished flowering | 花が終わったところ |
| A nearby plant has pests | 近くの植物に害虫がいる |
| Otherwise growing well | それ以外は順調に育っている |

## Symptom Checker problems (41; 1 flagged, quantities match)

- powdery_mildew, step 4: UNCLEAR. "水1リットルに重曹小さじ1を吹きかけます" reads as spraying the soda onto the water. Proposed: "水1リットルに重曹小さじ1を溶かしてスプレーします".

| Problem | Japanese (all fields) | Back-translation (condensed) |
|---|---|---|
| overwatering | 水のやりすぎ / 土が湿ったままで、根が十分に空気を得られません。 / 指を土に3〜5cm差し込みます。まだ湿っていれば水やりを待ちます。 / 上の数センチが乾くまで水やりをやめます。 ; 鉢から水が抜けることを確認し、受け皿の水を捨てます。 ; 土が全体にびしょ濡れなら、明るく風通しのよい場所に移して乾きを早めます。 / 土の表面が乾いてから水を与え、排水穴のある鉢を使います。 / 根元が柔らかくなったりにおったりしたら、根腐れとして扱ってください。 | Overwatering: wet soil; finger 3–5 cm; wait till top dry; empty saucer; bright airy; holed pot; soft/smelly: root rot. |
| underwatering | 水不足 / 植物が必要な量の水を得られていません。 / 鉢を持ち上げてみます。軽くて土の奥まで乾いていれば水が足りません。 / 鉢底から水が出るまでゆっくり与え、受け皿の水を捨てます。 ; 土が鉢の縁から縮んで離れていたら、鉢ごと20〜30分、下から水に浸します。 ; 数日後にもう一度確認し、決まったリズムを作ります。 / 土を定期的に確認し、少しずつではなくたっぷり水を与えます。 / 数週間規則的に水を与えても葉が乾いたままなら、根が傷んでいる可能性があります。 | Underwatering: light pot; water till out; bottom soak 20–30 min; water plenty; dry after weeks: roots. |
| inconsistent_watering | 水やりのムラ / 湿りすぎと乾きすぎの繰り返しが根にストレスを与えます。 / 思い出してください。土がびしょ濡れからカラカラへ、何度も変わっていませんか？ / 簡単なルールを決めます。毎週同じ日に土を確認します。 ; そのたびにたっぷり与え、次の水やりの前に表面を乾かします。 ; リズムが安定したら、傷んだ葉を切り取ります。 / カレンダーだけでなく、土の状態で判断します。 / 安定した水やりでも新しい葉が傷むなら、光と根を確認してください。 | Irregular: swings; same weekday; water well; trim; soil not calendar. |
| root_rot | 根腐れ / 根が濡れたままになって死に、柔らかくなるため、植物が水を吸えません。 / 植物を鉢から抜きます。健康な根は硬くて淡い色です。腐った根は茶色か黒で、ぐずぐずして酸っぱいにおいがします。 / 植物を抜き、柔らかく黒ずんだ根をすべて清潔なはさみで切ります。 ; 新しい水はけのよい土を入れた、穴のある清潔な鉢に植え替えます。 ; その後は水を控えめにし、明るい間接光に置きます。 / 水はけのよい土を使い、鉢を水に浸けたままにしないでください。 / 根の半分以上を失った、または茎の根元がぶよぶよの場合、回復しないことがあります。可能なら健康な茎から挿し木を取りましょう。 | Root rot: unpot; brown/black sour; cut; draining mix; bright indirect; over half gone: may not recover. |
| edema | 浮腫（水ぶくれ） / 根が葉の放出量より多く水を吸い、細胞が膨らんで小さなこぶになります。 / 葉の裏に水ぶくれのような小さな膨らみがないか見ます。茶色くコルク状になることもあります。 / 水やりの回数を減らし、水やりの間に土をもう少し乾かします。 ; 光と風通しをもっと与えます。 ; 完全に傷んだ葉以外は取らないでください。できたこぶは治りません。 / 空気が涼しく湿っているときの水やりを避け、よく光の当たる場所に置きます。 / こぶに加えて茎や葉が柔らかい場合は、根腐れがないか根を確認してください。 | Edema: bumps; water less; light, air; soft too: roots. |
| tap_water_burn | 水道水のミネラルや塩素による焼け / 水道水の塩類や塩素が蓄積して葉先を焼きます。 / 土や鉢の縁の白い塩類の付着と、茶色く乾いた葉先を探します。 / 水道水は一晩汲み置きするか、雨水や浄水を使います。 ; 数か月に一度、たっぷりの水で土を洗い流して塩類を出します。 ; お好みで茶色い先を清潔なはさみで切ります。緑には戻りません。 / できるだけ軟水を使い、ときどき鉢を洗い流します。 / 被害が広がり続けるなら、湿度と肥料も確認してください。 | Mineral/chlorine: white deposit; stand overnight; flush; trim; else humidity, feed. |
| low_humidity | 湿度不足 / 乾燥した空気は、植物が補うより速く葉の縁から水分を奪います。 / 複数の葉の先が茶色くカサカサで、特に暖房のある冬なら乾燥した空気のサインです。 / 暖房器具、送風口、すきま風から離します。 ; 植物をまとめて置くか、加湿器を使います。 ; 水やりは安定させます。霧吹きはほとんど効果がなく、斑点の原因になることもあります。 / 湿度を好む植物は、ラジエーターやエアコンから離して置きます。 / 規則的なお世話でも全体が枯れてくるなら、ハダニなどの害虫を探してください。 | Dry air: crisp tips; away from heat; humidifier; misting little; else mites. |
| too_little_light | 光不足 / 光が足りず、植物が伸びて成長が鈍っています。 / 新しい成長と古い成長を比べます。葉の間隔が大きく開き、新しい葉が小さく淡い色なら光不足です。 / 明るい場所、できれば間接光の入る窓辺に移します。 ; 均一に育つよう、1〜2週間ごとに鉢を回します。 ; 春に、長く葉のない茎を切り戻すとよりこんもり育ちます。 / 部屋の明るさに合う植物を選ぶか、植物育成ライトを使います。 / 明るい場所でも悪化し続けるなら、水やりと根を確認してください。 | Low light: stretch; brighter; turn; prune spring; grow light. |
| too_much_light | 直射日光の当たりすぎ（葉焼け） / 強い日光が葉の組織を焼き、色の薄い部分や茶色い部分を残します。 / 被害は窓側に出て、乾いているか色が抜けています。 / 窓から離すか、薄手のカーテンで光をやわらげます。 ; 健康な葉は切らず、ひどく焼けた葉だけを取ります。 ; 日当たりを増やす場合は少しずつ慣らします。 / 1〜2週間かけて、徐々に光を増やします。 / 新しい葉も焼けるなら、その場所は強すぎるので植物を移してください。 | Sunburn: window side; curtain; remove badly burnt; 1–2 weeks. |
| light_change | 光環境の急な変化 / まったく違う場所に移すと、慣れるまで葉を落としたり黄色くなったりします。 / 最近、別の部屋や窓、または季節による光の変化はありませんでしたか？ / 新しい場所に置いたまま、数週間は動かさないでください。 ; 水やりは安定して続けます。 ; 慣れる間に多少葉が落ちることを見込みます。 / できるだけ少しずつ場所を変えます。 / 4〜6週間たっても悪化が続くなら、ほかの原因を確認してください。 | Light change: moved; leave weeks; after 4–6 weeks other causes. |
| cold_draft | 寒さ・すきま風による傷み / 冷たい空気で葉の細胞が崩れ、濡れたような暗い斑点ができます。 / 冷たいガラスに接していないか、ドアの近くやすきま風の当たる場所でないか確認します。 / 冷たい窓やすきま風から離します。 ; 冷涼を好む植物でない限り、約12〜15℃以上に保ちます。 ; ひどく傷んだ葉を切り取ります。 / 熱帯の植物は暖かく保ち、寒い時期は開いた窓から離します。 / 茎が柔らかくなったり黒くなったりしたら、茎腐れとして扱ってください。 | Cold: wet dark patches; above 12–15 °C; soft/black: stem rot. |
| heat_stress | 高温ストレス / 高温で植物が乾き、しおれや焼けが起こります。 / ヒーター、ラジエーター、非常に熱くなる窓辺の近くにないか確認します。 / 涼しい日陰に移します。 ; 土を確認し、乾いていれば水を与えます。 ; 温風の出口から離します。 / 非常に暑い場所を避け、夏は窓から少し離します。 / 移動後も葉がカサカサのままなら、害虫と根を確認してください。 | Heat: heater; shade; water if dry. |
| nitrogen_deficiency | 窒素不足 / 窒素が足りず、植物が新しい成長へ養分を回すため、古い葉が淡くなります。 / 古い葉が全体に均一に黄色くなり、成長が遅く、最後の施肥から長い時間がたっていないか見ます。 / バランスのよい観葉植物用肥料を、表示の半量で与えます。 ; 肥料は成長期、通常は春と夏だけ与えます。 ; 乾いた植物やストレスのある植物には与えません。先に水を与えます。 / 成長期は定期的に、控えめな量で与えます。 / 数回の施肥後も黄変が続くなら、根、光、水やりを確認してください。 | Nitrogen: even yellow old leaves; half dose; growth season; water first. |
| magnesium_deficiency | マグネシウム不足 / 古い葉の葉脈の間が黄色くなり、葉脈は緑のままです。 / 古い葉で、緑の葉脈とその間の黄色を探します。 / 微量要素入りのバランスのよい肥料を半量で与えます。 ; 水やりと排水が正常か確認します。状態の悪い根は養分を吸えません。 ; マグネシウム不足と確信できない限り、エプソムソルトは加えないでください。 / 成長期には総合肥料を使います。 / 多くの葉へ急速に広がるなら、根と水やりを確認してください。 | Magnesium: green veins; half dose micro; no Epsom unless sure. |
| iron_deficiency | 鉄分不足 / 植物が鉄分を利用できず、新しい葉の葉脈の間が黄色くなります。 / 新しい葉で、緑の葉脈と黄色い組織を探します。 / 表示どおりの量のキレート鉄入り肥料を使います。 ; 土が水浸しでないか確認します。濡れた根は鉄の吸収を妨げます。 ; 水道水がとても硬いなら、より軟らかい水を使います。 / 水のやりすぎと非常に硬い水を避けます。 / 水やりと施肥を直しても新しい葉が黄色いままなら、根を確認してください。 | Iron: new leaves; chelated label dose; softer water. |
| fertiliser_burn | 肥料焼け / 肥料が多すぎると塩類が残り、根や葉の縁を焼きます。 / 施肥の直後に、土の白い塩類の付着と茶色くカサカサの縁がないか見ます。 / たっぷりの水で鉢を3〜4回、完全に排水させながら洗い流します。 ; 少なくとも2か月は施肥をやめます。 ; 表面の塩類の層を除き、厚い場合はその層を新しい土に替えます。 / 半量で、成長期だけ、湿った土に与えます。 / 洗い流した後も根が暗く柔らかいなら、根の傷みを確認してください。 | Fertiliser burn: flush 3–4; stop 2 months; half dose moist. |
| rootbound | 根詰まり / 根が鉢いっぱいに広がり、十分な水や養分を吸えません。 / 植物を鉢から抜きます。外側をぐるぐる回る根の密なマットがあれば根詰まりです。 / ひと回り大きい鉢（2〜5cm幅広）に新しい用土で植え替えます。 ; 植え替え前に外側の根を優しくほぐします。 ; その後たっぷり水を与え、1週間は強い日差しを避けます。 / 成長に応じて、1〜2年ごとに春に植え替えます。 / 植え替え後に状態が悪くなったら、根腐れを確認してください。 | Root-bound: 2–5 cm wider; loosen; no strong sun a week; 1–2 years. |
| compacted_soil | 土の締まり / 古い土や重い土は締まり、水がたまったり根を素通りしたりします。 / 水を与えて観察します。水が上にたまる、または下から一気に出るなら土が固まっています。 / 表面の土を竹串などで優しくほぐします。 ; パーライトやバークを混ぜた新しい通気のよい土に植え替えます。 ; 水が染み込むよう、ゆっくり数回に分けて与えます。 / 1〜2年ごとに用土を新しくします。 / 植え替え後もしおれ続けるなら、根を確認してください。 | Compacted: skewer; perlite/bark; stages; 1–2 years. |
| poor_drainage | 排水不良 / 水が鉢から出られず、根が水に浸かったままになります。 / 鉢に排水穴があり、受け皿が空か確認します。 / 穴のある鉢に替えるか、栽培ポットのままカバーポットに入れます。 ; 水はけのよい用土を使います。 ; 水やり後は受け皿の水を捨てます。 / 必ず排水穴のある鉢を使います。 / 土が臭う、または根元が柔らかいなら、根腐れを確認してください。 | Poor drainage: holes; grow pot in cover; smell: rot. |
| mineral_crust | 土のミネラルの皮膜 / 水や肥料の塩類が白や灰色の皮膜として蓄積します。 / 土や鉢の縁に硬い白や灰色の皮膜がないか探します。 / 皮膜を削り取り、上の2cmの土を入れ替えます。 ; 澄んだ水が出るまで鉢を洗い流します。 ; できれば軟らかい水を使います。 / ときどき洗い流し、肥料のやりすぎを避けます。 / 葉先の褐変が続くなら、新しい用土に植え替えてください。 | Crust: scrape 2 cm; flush; repot. |
| spider_mites | ハダニ / 小さなダニが汁を吸い、淡い点と細かい糸を残します。 / 葉の下に白い紙を当てて軽くたたきます。動く小さな点や糸があればハダニです。 / ほかの植物から隔離します。 ; 湿らせた布で葉の表と裏を拭くか、シャワーで洗い流します。 ; 薄めた中性洗剤（水1リットルに数滴）を吹きかけます。先に1枚の葉で試し、数週間、5〜7日ごとに繰り返します。 ; ダニは乾燥を好むので、湿度を上げます。 / 葉の裏を定期的に確認し、非常に乾燥した空気を避けます。 / 糸が広がる、または葉が黄変して急速に落ちるなら、処置を続け、隔離を保ちます。 | Spider mites: white paper; isolate; wipe/shower; neutral detergent drops per litre, 5–7 days; humidity. |
| mealybugs | コナカイガラムシ / 白い綿毛に覆われた小さく柔らかい虫が、主に葉の付け根で汁を吸います。 / 葉の付け根や茎に、白い綿のような塊がないか探します。 / 植物を隔離します。 ; 消毒用アルコールを含ませた綿棒で一匹ずつ触れます（先に1枚の葉で試します）。 ; 薄めた中性洗剤で全体を拭き、数週間毎週繰り返します。 / 新しい植物は、ほかの植物の近くに置く前に点検します。 / 根まで広がった（土の中に白い綿毛）なら、植え替えて土も処置します。 | Mealybugs: cotton; disinfectant alcohol swab; soap weekly; roots: repot. |
| scale | カイガラムシ / 茎や葉の小さく硬いこぶが汁を吸い、ベタベタした分泌物を残します。 / 茎や葉脈に、爪でこそげ取れる茶色またはベージュのこぶがないか探します。 / 植物を隔離します。 ; 消毒用アルコールを含ませた綿棒でこそげ取るか拭き取ります。 ; 薄めた中性洗剤で全体を拭き、数週間毎週繰り返します。 / 購入時や植え替え時に茎と葉の裏を確認します。 / 悪化し続けるなら、処置をより長く繰り返し、隔離を続けてください。 | Scale: nail; alcohol; soap weekly. |
| fungus_gnats | キノコバエ / 小さな黒っぽいハエが、常に湿った土に卵を産みます。 / 特に水やり後、土の周りに小さな黒いハエがいないか見ます。 / 水やりの間に、上の3〜5cmの土を乾かします。 ; 成虫を捕らえるため、黄色い粘着トラップを使います。 ; 土の上に砂や小石を薄く敷きます。 / 土を常に湿らせたままにしないでください。 / 植物もしおれるなら、根腐れを確認してください。 | Fungus gnats: dry 3–5 cm; yellow traps; sand/gravel. |
| thrips | アザミウマ（スリップス） / 細く小さな虫が葉をこすり、銀色の筋と変形した新芽を残します。 / 葉を白い紙の上で軽くたたきます。アザミウマは動く小さな暗色の細片に見えます。 / 植物を隔離します。 ; 葉を拭き、薄めた中性洗剤を吹きかけます。 ; 数週間、5〜7日ごとに繰り返します。 / 新しい植物や花は、室内に入れる前に点検します。 / 数週間後も新芽が変形したままなら、処置を続けてください。 | Thrips: silver lines; paper; 5–7 days. |
| aphids | アブラムシ / 柔らかい虫が新芽に群がり、汁を吸います。 / 柔らかい新芽やつぼみに、小さな緑、黒、茶色の群れがないか見ます。 / 植物を洗い流すか、アブラムシを拭き取ります。 ; 薄めた中性洗剤を吹きかけます。 ; いなくなるまで数日おきに繰り返します。 / 柔らかい新芽を定期的に確認します。 / すぐ戻るなら、植物を隔離して処置を続けてください。 | Aphids: shoots; rinse; soap; few days. |
| whiteflies | コナジラミ / 小さな白い虫が、植物に触れると舞い上がります。 / 植物を軽く揺らします。小さな白いハエの群れが舞い上がればコナジラミです。 / 植物を隔離します。 ; 成虫には黄色い粘着トラップを使います。 ; 葉の裏を拭き、5〜7日ごとに薄めた中性洗剤を吹きかけます。 / 葉の裏を定期的に確認します。 / 発生が続くなら、数週間処置を繰り返してください。 | Whiteflies: shake; traps; undersides 5–7 days. |
| chewing_pests | 食害性の害虫（イモムシ、ナメクジ、甲虫） / 大きめの害虫が葉に穴を開けたり、縁をボロボロにしたりします。 / 葉の裏や土の中を、できれば夕方に、イモムシ、ナメクジ、カタツムリ、甲虫がいないか探します。ぬめりの跡も手がかりです。 / 害虫を手で取り除き、植物から遠くへ離します。 ; 近くの植物、特に屋外のものや最近室内に入れたものを確認します。 ; ひどく傷んだ葉を取り除きます。 / 屋外に出した植物は、室内に戻す前に点検します。 / 見える害虫を取っても被害が続くなら、日没後にもう一度確認してください。 | Chewing pests: evening; hand; neighbours; after sunset. |
| powdery_mildew | うどんこ病 / カビが葉に白い粉状の膜を作ります。 / 粉は拭き取れ、葉の表側に現れます。 / 植物を隔離します。 ; ひどく侵された葉を取り除きます。 ; 風通しをよくし、葉を乾いた状態に保ちます。 ; 水1リットルに重曹小さじ1を吹きかけます（先に1枚の葉で試します）。またはうどんこ病用と表示のある製品を使います。 / 植物の間隔を空け、葉を濡らさないようにします。 / 繰り返し再発するなら、より長く処置し、湿度を下げてください。 | Powdery mildew: wipes off; "spray 1 tsp soda onto 1 litre of water" (does not say dissolve); or labelled product. |
| fungal_leaf_spot | カビによる葉の斑点 / カビが茶色や黒の斑点を作り、濃い輪や黄色い縁取りがよく見られます。 / 斑点の縁がはっきりしているか、黄色い縁取りがあり、葉が濡れた後に出ているか見ます。 / 斑点の多い葉を取り除きます。 ; 葉を濡らさないようにし、風通しをよくします。 ; 夕方に水やりをしないでください。 / 葉ではなく、土に水を与えます。 / 斑点が新しい葉へ急速に広がるなら、処置を続け、植物を隔離してください。 | Fungal spots: halo; remove; no evening water; water soil. |
| bacterial_leaf_spot | 細菌による葉の斑点 / 黄色い縁取りのある、水が染みたような角ばった斑点は細菌感染のサインです。 / 濡れたり油っぽく見えたりして、葉脈で区切られた斑点を探します。 / 感染した葉を取り除いて捨てます。堆肥には入れません。 ; 葉を乾いた状態に保ち、その後は手と道具を洗います。 ; 植物を隔離します。 / 土に水を与え、水はねを避けます。 / 急速に広がるなら、ほかの植物を守るため処分を検討してください。 | Bacterial spots: angular; not compost; wash; consider disposal. |
| grey_mould | 灰色かび病（ボトリチス） / 湿って空気が動かない環境で、枯れたり傷んだりした組織に灰色のふわふわしたカビが生えます。 / 花、枯れ葉、茎に灰色の綿毛状のものがないか探します。 / 侵された部分を取り除いて捨てます。 ; 風通しをよくし、湿度を下げます。 ; 枯れた葉や花を定期的に取り除きます。 / 枯れた部分を片づけ、植物に風を通します。 / 健康な茎に広がるなら、植物を隔離してください。 | Grey mould: fuzz; remove; air; isolate. |
| rust | さび病 / カビがオレンジや赤茶色の粉状の斑点を作り、葉の裏に多く見られます。 / 斑点を軽くこすります。指にオレンジ色の粉が付けばさび病を疑います。 / 侵された葉を取り除きます。 ; 葉を乾いた状態に保ち、風通しをよくします。 ; 植物を隔離します。 / 土に水を与え、葉を乾いた状態に保ちます。 / 広がり続けるなら、処置を続け、植物を隔離してください。 | Rust: orange powder; remove; dry; isolate. |
| anthracnose | 炭疽病 / 暗くくぼんだ斑点と、先端や縁から始まる乾いた褐変を起こすカビの病気です。 / 縁のある暗い、やや陥没した斑点と、縁から進む褐変を探します。 / 侵された葉を取り除きます。 ; 葉を乾いた状態に保ち、風通しをよくします。 ; 植物を詰め込まないようにします。 / 葉を濡らさず、植物の間隔を空けます。 / 広がるなら、植物を隔離してください。 | Anthracnose: sunken; remove; don't crowd. |
| stem_rot | 茎腐れ / 根元や茎が柔らかく黒ずみます。濡れて冷たい環境で起こりがちです。 / 茎の根元を軽く押します。柔らかい、ぶよぶよ、または黒ければ腐っています。 / 腐った部分より上の健康な緑の組織で、清潔なはさみで切ります。 ; 可能なら健康な挿し穂を水または新しい土で発根させます。 ; 腐った部分は捨て、鉢は再利用前に洗います。 / 水のやりすぎと、冷たく湿った環境を避けます。 / 腐りが主茎に達したら、植物は助からないかもしれません。挿し穂を確保してください。 | Stem rot: cut above; root cuttings; may not survive. |
| sooty_mould | すす病 / 汁を吸う虫が残した甘い分泌物の上に、黒い膜が生えます。 / 葉を湿らせた布で拭きます。黒い膜が取れて葉がベタつくなら、すす病です。 / 黒い膜を湿らせた布で拭き取ります。 ; 分泌物の原因となる虫（アブラムシ、カイガラムシ、コナカイガラムシなど）を探して処置します。 ; 葉を清潔に保ちます。 / まず害虫を処置します。カビは害虫に続いて出ます。 / 膜が再び出るなら、害虫がまだいます。 | Sooty mould: wipes; treat pests first. |
| old_leaf_drop | 古い葉の自然な落葉 / 植物は時間とともに最も古い葉を落とします。 / 下の1〜2枚だけで、残りの植物は健康そうですか？ / 何もする必要はありません。落ちた葉を取り除いて整えます。 ; いつものお世話を続けます。 / 防ぐ必要はありません。成長の一部です。 / 一度に多くの葉が落ちるなら、水やりと光を確認してください。 | Old leaf drop: one or two; nothing; many: water, light. |
| dormancy | 冬の休眠 / 日が短く涼しい時期は、多くの植物が成長を遅らせたり止めたりします。 / 冬で、ほかは健康ですか？ / 水やりを減らし、施肥を止めます。 ; 一番明るい場所に置きます。 ; 春になったらいつものお世話を再開します。 / 涼しい季節は水やりと施肥を減らします。 / 葉が黄色くなったり柔らかくなったりしたら、水のやりすぎを確認してください。 | Winter rest: water less, no feed; spring. |
| repot_shock | 植え替えショック / 傷んだ根が回復するのに数週間かかるため、葉が垂れたり落ちたりすることがあります。 / この1か月以内に植え替えましたか？ / 土を少し湿らせた状態に保ち、濡らしすぎないでください。 ; 2週間は直射日光を避けます。 ; 約1か月は施肥しません。 / 根を丁寧に扱い、成長期に植え替えます。 / 6週間後も悪化が続くなら、根腐れを確認してください。 | Repot shock: slightly moist; no sun 2 weeks; no feed a month; 6 weeks: rot. |
| settling_in | 購入後の慣れ / 新しい家は光、湿度、温度が違うため、数枚の葉を落としたり黄色くなったりするのはよくあります。 / ここ数週間のうちに購入または移動しましたか？ / 適した光のある安定した場所に置き、そっとしておきます。 ; 土が乾いたときだけ水を与えます。 ; 数週間は植え替えや施肥を避けます。 / 新しい植物には安定した場所と、慣れるための数週間を与えます。 / 1か月を過ぎても悪化が続くなら、害虫と水やりを確認してください。 | Settling in: stable spot; water when dry; past a month: pests. |
| flower_fade | 花が自然に終わる / 花は終わるとしおれて茶色くなります。これは自然なことです。 / 最近、花が終わりましたか？ / しおれた花と花茎を取り除きます。 ; いつものお世話を続けます。 ; 花の後に少し休む植物もあります。 / 防ぐ必要はありません。 / 葉も黄色くなったり落ちたりするなら、水やりと光を確認してください。 | Flower fade: remove spent; usual care; rest. |

## Plant names (97 of 107, read against the Latin name, none flagged)

アジアンタム = Adiantum, アグラオネマ = Aglaonema commutatum, アロカシア・アマゾニカ = Alocasia amazonica, アロカシア・ゼブリナ = Alocasia zebrina, アロエ・ベラ = Aloe vera, アンスリウム = Anthurium andraeanum, アスパラガス・プルモーサス = Asparagus setaceus, ハラン = Aspidistra elatior, シマオオタニワタリ = Asplenium nidus, トックリラン = Beaucarnea recurvata, ベゴニア・マクラータ = Begonia maculata, レックスベゴニア = Begonia rex, カラジウム = Caladium bicolor, カラテア・ランシフォリア = Calathea lancifolia, カラテア・マコヤナ = Calathea makoyana, カラテア・オルビフォリア = Calathea orbifolia, テーブルヤシ = Chamaedorea elegans, オリヅルラン = Chlorophytum comosum, クンシラン = Clivia miniata, クロトン = Codiaeum variegatum, コリウス = Coleus scutellarioides, サトイモ = Colocasia esculenta, センネンボク = Cordyline fruticosa, カネノナルキ = Crassula ovata, シクラメン = Cyclamen persicum, レモングラス = Cymbopogon citratus, シノブ = Davallia, ディフェンバキア = Dieffenbachia seguine, 幸福の木 = Dracaena fragrans, サンセベリア = Dracaena trifasciata, ヤエヤマヤシ = Dypsis lutescens, エケベリア・エレガンス = Echeveria elegans, 金鯱 = Echinocactus grusonii, ポトス = Epipremnum aureum, ハナキリン = Euphorbia milii, ユーフォルビア・トリゴナ = Euphorbia trigona, ヤツデ = Fatsia japonica, ベンジャミン = Ficus benjamina, インドゴムノキ = Ficus elastica, カシワバゴムノキ = Ficus lyrata, ガジュマル = Ficus microcarpa, オオイタビ = Ficus pumila, フィットニア = Fittonia albivenis, クチナシ = Gardenia jasminoides, ガステリア = Gasteria, 十二の巻 = Haworthia fasciata, セイヨウキヅタ = Hedera helix, ハイビスカス = Hibiscus rosa-sinensis, ケンチャヤシ = Howea forsteriana, サクララン = Hoya carnosa, アジサイ = Hydrangea macrophylla, ヒポエステス = Hypoestes phyllostachya, アフリカホウセンカ = Impatiens walleriana, ハゴロモジャスミン = Jasminum polyanthum, カランコエ = Kalanchoe blossfeldiana, ラベンダー = Lavandula angustifolia, リトープス = Lithops, マミラリア = Mammillaria, マランタ = Maranta leuconeura, スペアミント = Mentha spicata, モンステラ・アダンソニー = Monstera adansonii, モンステラ = Monstera deliciosa, ネフロレピス = Nephrolepis exaltata, バジル = Ocimum basilicum, バニーカクタス = Opuntia microdasys, オレガノ = Origanum vulgare, オキザリス・トライアングラリス = Oxalis triangularis, パキラ = Pachira aquatica, ゼラニウム = Pelargonium, スイカペペロミア = Peperomia argyreia, ペペロミア・オブツシフォリア = Peperomia obtusifolia, パセリ = Petroselinum crispum, コチョウラン = Phalaenopsis, セロウム = Philodendron bipinnatifidum, ヒメカズラ = Philodendron hederaceum, シンノウヤシ = Phoenix roebelenii, ピレア・ペペロミオイデス = Pilea peperomioides, ビカクシダ = Platycerium bifurcatum, プレクトランサス = Plectranthus, ラフィドフォラ・テトラスペルマ = Rhaphidophora tetrasperma, カンノンチク = Rhapis excelsa, リプサリス = Rhipsalis, ローズマリー = Rosmarinus officinalis, セントポーリア = Saintpaulia ionantha, セージ = Salvia officinalis, ヤドリフカノキ = Schefflera actinophylla, ホンコンカポック = Schefflera arboricola, シャコバサボテン = Schlumbergera truncata, グリーンネックレス = Senecio rowleyanus, スパティフィラム = Spathiphyllum wallisii, ストレリチア = Strelitzia reginae, ストレプトカルパス = Streptocarpus, シンゴニウム = Syngonium podophyllum, タイム = Thymus vulgaris, ムラサキオモト = Tradescantia spathacea, ユッカ = Yucca elephantipes, ザミオクルカス = Zamioculcas zamiifolia

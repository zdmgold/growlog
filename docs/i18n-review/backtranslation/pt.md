# Portuguese back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Portuguese, then compared with the English.
An AI checking AI translations: not a native-speaker review.

**Fixed in the app after this review.** The table below shows the text as it was when reviewed.

Interface strings: 514. Flagged: 12.

| # | Key | English | Portuguese | Back-translation | Verdict |
|---|---|---|---|---|---|
| 0 | appName | GrowLog | GrowLog | GrowLog | OK |
| 1 | retry | Retry | Tentar novamente | Try again | OK |
| 2 | errorTitle | Something went wrong | Algo deu errado | Something went wrong | OK |
| 3 | errorMessage | We're sorry for the inconvenience. Please restart the app or try again. | Lamentamos o inconveniente. Reinicie o app ou tente novamente. | Sorry for the inconvenience. Restart the app or try again. | OK |
| 4 | today | Today | Hoje | Today | OK |
| 5 | yesterday | Yesterday | Ontem | Yesterday | OK |
| 6 | daysAgo | {count, plural, =1{1 day ago} other{{count} days ago}} | {count, plural, =1{Há 1 dia} other{Há {count} dias}} | 1 day ago / {count} days ago | OK |
| 7 | weeksAgo | {count, plural, =1{1 week ago} other{{count} weeks ago}} | {count, plural, =1{Há 1 semana} other{Há {count} semanas}} | 1 week ago / {count} weeks ago | OK |
| 8 | monthsAgo | {count, plural, =1{1 month ago} other{{count} months ago}} | {count, plural, =1{Há 1 mês} other{Há {count} meses}} | 1 month ago / {count} months ago | OK |
| 9 | yearsAgo | {count, plural, =1{1 year ago} other{{count} years ago}} | {count, plural, =1{Há 1 ano} other{Há {count} anos}} | 1 year ago / {count} years ago | OK |
| 10 | notScheduled | Not scheduled | Não agendado | Not scheduled | OK |
| 11 | overdue | Overdue | Atrasado | Late | OK |
| 12 | tomorrow | Tomorrow | Amanhã | Tomorrow | OK |
| 13 | careDueInDays | In {count, plural, =1{1 day} other{{count} days}} | Em {count, plural, =1{1 dia} other{{count} dias}} | In 1 day / {count} days | OK |
| 14 | careDueToday | {careType} today | {careType} hoje | {careType} today | OK |
| 15 | careOverdue | {careType} overdue | {careType} atrasado | {careType} late | GENDER, visible. "Rega atrasado", "Adubação atrasado", "Poda atrasado": 5 of the 6 care words are feminine. Proposed: "Atrasado: {careType}". |
| 16 | careDueWithType | {careType} in {count, plural, =1{1 day} other{{count} days}} | {careType} em {count, plural, =1{1 dia} other{{count} dias}} | {careType} in 1 day / {count} days | OK |
| 17 | careTypeWater | Water | Regar | To water | OK |
| 18 | careTypeFertilize | Fertilize | Adubar | To fertilise | OK |
| 19 | careTypeMist | Mist | Nebulizar | To mist | INCONSISTENT. "Nebulizar" on buttons, "Borrifar" in reminders. Use "Borrifar". |
| 20 | careTypeRepot | Repot | Trocar de vaso | Change pot | OK |
| 21 | careTypePrune | Prune | Podar | To prune | OK |
| 22 | careTypeTreat | Treat | Tratar | To treat | OK |
| 23 | searchPlants | Search plants | Pesquisar plantas | Search plants | OK |
| 24 | searchHint | Search plants... | Pesquisar plantas... | Search plants... | OK |
| 25 | needsCare | Needs Care | Precisa de cuidado | Needs care | OK |
| 26 | rooms | Rooms | Cômodos | Rooms | OK |
| 27 | seeAll | See All | Ver todos | See all | OK |
| 28 | myGarden | My Garden | Meu jardim | My garden | OK |
| 29 | noPlantsYet | No plants yet | Ainda sem plantas | No plants yet | OK |
| 30 | noPlantsSubtitle | Tap the + button to add your first plant | Toque no botão + para adicionar sua primeira planta | Tap + to add your first plant | OK |
| 31 | addPlant | Add Plant | Adicionar planta | Add plant | OK |
| 32 | edit | Edit | Editar | Edit | OK |
| 33 | markAsDead | Mark as Dead | Marcar como morta | Mark as dead | OK |
| 34 | revivePlant | Revive Plant | Reviver planta | Revive plant | OK |
| 35 | sharePhotos | Share Photos | Compartilhar fotos | Share photos | OK |
| 36 | delete | Delete | Excluir | Delete | OK |
| 37 | deletePlantTitle | Delete Plant? | Excluir planta? | Delete plant? | OK |
| 38 | deletePlantMessage | This will permanently delete {plantName} and all its photos. | Isso excluirá permanentemente {plantName} e todas as suas fotos. | This will permanently delete {plantName} and all its photos. | OK |
| 39 | deletePlantSimpleMessage | This cannot be undone. | Esta ação não pode ser desfeita. | This cannot be undone. | OK |
| 40 | cancel | Cancel | Cancelar | Cancel | OK |
| 41 | navGarden | Garden | Jardim | Garden | OK |
| 42 | navSchedule | Schedule | Agenda | Schedule | OK |
| 43 | navWishlist | Wishlist | Lista de desejos | Wish list | OK |
| 44 | navSettings | Settings | Configurações | Settings | OK |
| 45 | navAddPlant | Add new plant | Adicionar nova planta | Add new plant | OK |
| 46 | plantNotFound | Plant not found | Planta não encontrada | Plant not found | OK |
| 47 | viewGrowthTimeline | View Growth Timeline | Ver linha do tempo | View timeline | OK |
| 48 | photos | Photos | Fotos | Photos | OK |
| 49 | addPhoto | Add Photo | Adicionar foto | Add photo | OK |
| 50 | careLoggedSnackbar | {careType} logged for {plantName} | {careType} registrado para {plantName} | {careType} recorded for {plantName} | GENDER. "Rega registrado". Proposed: "Cuidado registrado: {careType} ({plantName})". |
| 51 | growthTimelineTitle | Growth Timeline | Linha do tempo de crescimento | Growth timeline | OK |
| 52 | beforeLabel | Before | Antes | Before | OK |
| 53 | afterLabel | After | Depois | After | OK |
| 54 | sliderHint | Drag the slider to compare growth | Arraste o controle deslizante para comparar o crescimento | Drag the slider to compare growth | OK |
| 55 | shareGrowthText | {plantName} growth — tracked with GrowLog | Crescimento de {plantName} — acompanhado com o GrowLog | Growth of {plantName}, followed with GrowLog | OK |
| 56 | addPlantScreenTitle | Add Plant | Adicionar planta | Add plant | OK |
| 57 | plantNameLabel | Plant name * | Nome da planta * | Plant name * | OK |
| 58 | speciesLabel | Species (optional) | Espécie (opcional) | Species (optional) | OK |
| 59 | selectRoom | Select room | Selecionar cômodo | Select room | OK |
| 60 | careSchedule | Care Schedule | Agenda de cuidados | Care schedule | OK |
| 61 | waterEvery | Water every | Regar a cada | Water every | OK |
| 62 | fertilizeEvery | Fertilize every | Adubar a cada | Fertilise every | OK |
| 63 | mistEvery | Mist every | Nebulizar a cada | Mist every | INCONSISTENT. "Nebulizar" on buttons, "Borrifar" in reminders. Use "Borrifar". |
| 64 | repotEvery | Repot every | Trocar de vaso a cada | Change pot every | OK |
| 65 | pruneEvery | Prune every | Podar a cada | Prune every | OK |
| 66 | treatEvery | Treat every | Tratar a cada | Treat every | OK |
| 67 | daysSuffix | days | dias | days | OK |
| 68 | notesLabel | Notes (optional) | Notas (opcional) | Notes (optional) | OK |
| 69 | savePlant | Save Plant | Salvar planta | Save plant | OK |
| 70 | plantNameRequired | Plant name is required | O nome da planta é obrigatório | Plant name is required | OK |
| 71 | settingsTitle | Settings | Configurações | Settings | OK |
| 72 | theme | Theme | Tema | Theme | OK |
| 73 | themeSystem | System | Sistema | System | OK |
| 74 | themeLight | Light | Claro | Light | OK |
| 75 | themeDark | Dark | Escuro | Dark | OK |
| 76 | notifications | Notifications | Notificações | Notifications | OK |
| 77 | backupRestore | Backup & Restore | Backup e restauração | Backup and restore | OK |
| 78 | exportData | Export Data | Exportar dados | Export data | OK |
| 79 | importData | Import Data | Importar dados | Import data | OK |
| 80 | about | About | Sobre | About | OK |
| 81 | version | Version | Versão | Version | OK |
| 82 | privacyPolicy | Privacy Policy | Política de privacidade | Privacy policy | OK |
| 83 | termsOfService | Terms of Service | Termos de serviço | Terms of service | OK |
| 84 | support | Support | Suporte | Support | OK |
| 85 | proFeatures | Pro Features | Recursos Pro | Pro features | OK |
| 86 | upgradeToPro | Upgrade to Pro | Atualizar para Pro | Upgrade to Pro | OK |
| 87 | restorePurchases | Restore Purchases | Restaurar compras | Restore purchases | OK |
| 88 | adFree | Ad-free experience | Experiência sem anúncios | Ad-free experience | OK |
| 89 | aiPlantId | AI Plant ID | Identificação de plantas por IA | AI plant identification | OK |
| 90 | cloudSync | Cloud Sync | Sincronização na nuvem | Cloud sync | OK |
| 91 | monthly | Monthly | Mensal | Monthly | OK |
| 92 | yearly | Yearly | Anual | Yearly | OK |
| 93 | roomsTitle | Rooms | Cômodos | Rooms | OK |
| 94 | addRoom | Add Room | Adicionar cômodo | Add room | OK |
| 95 | roomNameLabel | Room name | Nome do cômodo | Room name | OK |
| 96 | save | Save | Salvar | Save | OK |
| 97 | deleteRoomTitle | Delete Room? | Excluir cômodo? | Delete room? | OK |
| 98 | wishlistTitle | Wishlist | Lista de desejos | Wish list | OK |
| 99 | plantsToBuy | Plants to buy | Plantas para comprar | Plants to buy | OK |
| 100 | noWishlistItems | No wishlist items | Nenhum item na lista de desejos | No item in wish list | OK |
| 101 | moveToGarden | Move to Garden | Mover para o jardim | Move to garden | OK |
| 102 | careScheduleTitle | Care Schedule | Agenda de cuidados | Care schedule | OK |
| 103 | upcoming | Upcoming | Próximos | Upcoming | OK |
| 104 | overdueTab | Overdue | Atrasados | Late | OK |
| 105 | all | All | Todos | All | OK |
| 106 | noUpcomingCare | No upcoming care | Nenhum cuidado próximo | No care coming up | OK |
| 107 | noOverdueCare | No overdue care | Nenhum cuidado atrasado | No late care | OK |
| 108 | noPhotosYet | No photos yet | Ainda sem fotos | No photos yet | OK |
| 109 | addMeasurementsHint | Add more measurements to see trends | Adicione mais medições para ver as tendências | Add more measurements to see trends | OK |
| 110 | growthOver | Growth over {duration} | Crescimento em {duration} | Growth in {duration} | OK |
| 111 | heightLabel | Height | Altura | Height | OK |
| 112 | leavesLabel | Leaves | Folhas | Leaves | OK |
| 113 | undo | Undo | Desfazer | Undo | OK |
| 114 | shareDefaultText | My plant growth with GrowLog | O crescimento da minha planta com o GrowLog | My plant's growth with GrowLog | OK |
| 115 | sharePlantPhotosText | {plantName} growth journey — tracked with GrowLog | Crescimento de {plantName} — acompanhado com o GrowLog | Growth of {plantName}, followed with GrowLog | OK |
| 116 | shareBackupText | GrowLog backup | Backup do GrowLog | GrowLog backup | OK |
| 117 | noSchedule | No schedule | Sem agenda | No schedule | OK |
| 118 | plantCardAccessibility | {plantName} plant card | Cartão da planta {plantName} | Card of plant {plantName} | OK |
| 119 | roomCardAccessibility | {roomName}, {count, plural, =1{1 plant} other{{count} plants}} | {roomName}, {count, plural, =1{1 planta} other{{count} plantas}} | {roomName}, 1 plant / {count} plants | OK |
| 120 | photoAccessibility | Photo from {date} | Foto de {date} | Photo from {date} | OK |
| 121 | logCareAccessibility | Log {careType} | Registrar {careType} | Record {careType} | OK |
| 122 | takePhoto | Take Photo | Tirar foto | Take photo | OK |
| 123 | chooseFromGallery | Choose from Gallery | Escolher da galeria | Choose from gallery | OK |
| 124 | failedToAddPlant | Failed to add plant | Falha ao adicionar planta | Failed to add plant | OK |
| 125 | failedToUpdatePlant | Failed to update plant | Falha ao atualizar planta | Failed to update plant | OK |
| 126 | failedToDeletePlant | Failed to delete plant | Falha ao excluir planta | Failed to delete plant | OK |
| 127 | failedToLogCare | Failed to log care | Falha ao registrar cuidado | Failed to record care | OK |
| 128 | failedToAddPhoto | Failed to add photo | Falha ao adicionar foto | Failed to add photo | OK |
| 129 | failedToAddMeasurement | Failed to add measurement | Falha ao adicionar medição | Failed to add measurement | OK |
| 130 | failedToClearData | Failed to clear all data | Falha ao limpar todos os dados | Failed to clear all data | OK |
| 131 | failedToExportBackup | Failed to export backup | Falha ao exportar backup | Failed to export backup | OK |
| 132 | twoPhotosRequired | Add at least 2 photos to see growth timeline | Adicione pelo menos 2 fotos para ver a linha do tempo de crescimento | Add at least 2 photos to see the growth timeline | OK |
| 133 | navHome | Home | Início | Home | OK |
| 134 | scansTab | Scans | Scans | Scans | OK |
| 135 | scanAPlant | Scan a plant | Escanear uma planta | Scan a plant | OK |
| 136 | greetingMorning | Good morning | Bom dia | Good morning | OK |
| 137 | greetingAfternoon | Good afternoon | Boa tarde | Good afternoon | OK |
| 138 | greetingEvening | Good evening | Boa noite | Good evening | OK |
| 139 | statusEmptyGarden | Scan or add a plant to begin your garden | Escaneie ou adicione uma planta para começar seu jardim | Scan or add a plant to start your garden | OK |
| 140 | statusUpToDate | Your garden is up to date | Seu jardim está em dia | Your garden is up to date | OK |
| 141 | statusDue | {count, plural, =1{1 plant needs care today} other{{count} plants need care today}} | {count, plural, =1{1 planta precisa de cuidados hoje} other{{count} plantas precisam de cuidados hoje}} | 1 plant needs care today / {count} plants need care today | OK |
| 142 | headerChangeLanguage | Change language | Mudar idioma | Change language | OK |
| 143 | headerToLight | Switch to light theme | Mudar para o tema claro | Change to light theme | OK |
| 144 | headerToDark | Switch to dark theme | Mudar para o tema escuro | Change to dark theme | OK |
| 145 | heroBadge | PLANT SCAN | SCAN DE PLANTAS | PLANT SCAN | OK |
| 146 | heroSubWithPlants | Point your camera to identify it, check its health and get care steps. | Aponte a câmera para identificá-la, verificar a saúde e receber passos de cuidado. | Point the camera to identify it, check health and get care steps. | OK |
| 147 | heroSubNoPlants | Identify a plant, check its health and start its care plan. | Identifique uma planta, verifique a saúde e comece o plano de cuidados. | Identify a plant, check health and start the care plan. | OK |
| 148 | openCamera | Open camera | Abrir câmera | Open camera | OK |
| 149 | gallery | Gallery | Galeria | Gallery | OK |
| 150 | myScans | My scans | Meus scans | My scans | OK |
| 151 | askPaul | Ask Paul | Perguntar ao Paul | Ask Paul | OK |
| 152 | aiConnectionSettings | AI connection settings | Configurações da conexão de IA | AI connection settings | OK |
| 153 | aiConnectedTo | AI connected · {provider} | IA conectada · {provider} | AI connected · {provider} | OK |
| 154 | addYourApiKey | Add your API key | Adicione sua chave de API | Add your API key | OK |
| 155 | neededForScansChat | Needed for plant scans and chat | Necessária para escanear plantas e conversar | Needed to scan plants and chat | OK |
| 156 | healthHealthy | Healthy | Saudável | Healthy | OK |
| 157 | healthWatch | Keep an eye on it | De olho nela | Keeping an eye on it | OK |
| 158 | healthAttention | Needs attention | Precisa de atenção | Needs attention | OK |
| 159 | scannedLabel | {name}, scanned {date} | {name}, escaneada {date} | {name}, scanned {date} | OK |
| 160 | deleteScanTitle | Delete this scan? | Excluir este scan? | Delete this scan? | OK |
| 161 | deleteScanMessage | {name} will be removed from your history. | {name} será removido do seu histórico. | {name} will be removed from your history. | GENDER. "{name} será removido" while "excluída" and "adicionada" are used for plants. Proposed: "{name} será removida do seu histórico." |
| 162 | noScansTitle | No scans yet | Ainda não há scans | No scans yet | OK |
| 163 | noScansMessage | Scan a plant from the home screen and it will appear here. | Escaneie uma planta na tela inicial e ela aparecerá aqui. | Scan a plant on the home screen and it will appear here. | OK |
| 164 | deleteScanTooltip | Delete scan | Excluir scan | Delete scan | OK |
| 165 | plantsTab | Plants | Plantas | Plants | OK |
| 166 | clearSearch | Clear search | Limpar busca | Clear search | OK |
| 167 | gardenEmptyTitle | Your garden is empty | Seu jardim está vazio | Your garden is empty | OK |
| 168 | gardenEmptyMessage | Scan a plant or add one by hand. | Escaneie uma planta ou adicione uma manualmente. | Scan a plant or add one manually. | OK |
| 169 | noPlantsMatch | No plants match | Nenhuma planta encontrada | No plant found | OK |
| 170 | noPlantsMatchMessage | Try another search or room. | Tente outra busca ou outro cômodo. | Try another search or room. | OK |
| 171 | cameraNoneFound | No camera was found on this device. | Nenhuma câmera foi encontrada neste dispositivo. | No camera found on this device. | OK |
| 172 | cameraDenied | Camera access is turned off. Allow it in your phone settings, or pick a photo instead. | O acesso à câmera está desativado. Permita-o nas configurações do celular ou escolha uma foto. | Camera access is off. Allow it in phone settings or choose a photo. | OK |
| 173 | cameraStartFailed | The camera could not start. You can pick a photo instead. | Não foi possível iniciar a câmera. Você pode escolher uma foto. | Could not start the camera. You can choose a photo. | OK |
| 174 | cameraCaptureFailed | The photo could not be taken. Please try again. | Não foi possível tirar a foto. Tente novamente. | Could not take the photo. Try again. | OK |
| 175 | closeCamera | Close camera | Fechar câmera | Close camera | OK |
| 176 | flashLabel | Flash | Flash | Flash | OK |
| 177 | cameraHint | Fill the frame with a leaf or the whole plant | Preencha o quadro com uma folha ou a planta toda | Fill the frame with a leaf or the whole plant | OK |
| 178 | useSystemCamera | Use the phone camera app | Usar o app de câmera do celular | Use the phone's camera app | OK |
| 179 | todaysCare | Today’s care | Cuidados de hoje | Today's care | OK |
| 180 | recentScans | Recent scans | Scans recentes | Recent scans | OK |
| 181 | noPlantsFilter | No plants match this filter. | Nenhuma planta corresponde a este filtro. | No plant matches this filter. | OK |
| 182 | plantDeletedSnack | {name} deleted | {name} excluída | {name} deleted | OK |
| 183 | gardenCardsHint | Plants you add appear here as specimen cards. | As plantas que você adicionar aparecerão aqui como fichas. | Plants you add will appear here as cards. | OK |
| 184 | openPlant | Open plant | Abrir planta | Open plant | OK |
| 185 | plusMore | +{count} more | +{count} mais | +{count} more | OK |
| 186 | markCareDoneFor | Mark {careType} done for {plantName} | Marcar {careType} como feito para {plantName} | Mark {careType} as done for {plantName} | GENDER. "Rega como feito". Proposed: "Concluir: {careType} ({plantName})". |
| 187 | allCaughtUp | All caught up | Tudo em dia | All up to date | OK |
| 188 | noCareScheduledYet | No care scheduled yet | Ainda não há cuidados agendados | No care scheduled yet | OK |
| 189 | nextCareLine | Next: {care} {plant} {when} | Próximo: {care} {plant} {when} | Next: {care} {plant} {when} | OK |
| 190 | setupScheduleHint | Open a plant and set a watering schedule to see tasks here. | Abra uma planta e defina um cronograma de rega para ver as tarefas aqui. | Open a plant and set a watering schedule to see tasks here. | OK |
| 191 | dueNow | Due now | Pendentes agora | Pending now | OK |
| 192 | dueNowCount | Due now · {count} | Pendentes agora · {count} | Pending now · {count} | OK |
| 193 | thisWeek | This week | Esta semana | This week | OK |
| 194 | later | Later | Mais tarde | Later | OK |
| 195 | nothingComingUp | Nothing coming up | Nada programado | Nothing scheduled | OK |
| 196 | scheduledCareHint | Scheduled care for your plants will show here. | Os cuidados agendados das suas plantas aparecerão aqui. | Your plants' scheduled care will appear here. | OK |
| 197 | scanOrAddForSchedule | Scan or add a plant to start its care schedule. | Escaneie ou adicione uma planta para iniciar o cronograma de cuidados. | Scan or add a plant to start the care schedule. | OK |
| 198 | openPlantLabel | {name}, open plant | {name}, abrir planta | {name}, open plant | OK |
| 199 | overdueDays | Overdue {count, plural, =1{1 day} other{{count} days}} | Atrasado há {count, plural, =1{1 dia} other{{count} dias}} | Late by 1 day / {count} days | OK |
| 200 | speciesNotSet | Species not set | Espécie não definida | Species not set | OK |
| 201 | roomsFilterLabel | {name} filter | filtro {name} | filter {name} | OK |
| 202 | couldNotSaveRetry | Could not save that. Please try again. | Não foi possível salvar. Tente novamente. | Could not save. Try again. | OK |
| 203 | addApiKeyToScan | Add your API key to scan plants. | Adicione sua chave de API para escanear plantas. | Add your API key to scan plants. | OK |
| 204 | languageTitle | Language | Idioma | Language | OK |
| 205 | phoneDefault | Phone default | Padrão do celular | Phone default | OK |
| 206 | backLabel | Back | Voltar | Back | OK |
| 207 | scanFailedGeneric | Something went wrong while scanning. Please try again. | Algo deu errado durante o scan. Tente novamente. | Something went wrong during the scan. Try again. | OK |
| 208 | addedToGarden | {name} added to your garden | {name} adicionada ao seu jardim | {name} added to your garden | OK |
| 209 | couldNotSavePlant | Could not save the plant. Please try again. | Não foi possível salvar a planta. Tente novamente. | Could not save the plant. Try again. | OK |
| 210 | lookingClosely | Looking closely… | Observando com atenção… | Watching carefully… | OK |
| 211 | scanDidNotFinish | The scan did not finish | O scan não foi concluído | The scan did not finish | OK |
| 212 | tryAgain | Try again | Tentar novamente | Try again | OK |
| 213 | checkMyApiKey | Check my API key | Verificar minha chave de API | Check my API key | OK |
| 214 | notAPlantTitle | That doesn’t look like a plant | Isso não parece uma planta | That doesn't look like a plant | OK |
| 215 | notAPlantMessage | Try again with a clear, close photo of a leaf or the whole plant. | Tente novamente com uma foto nítida e próxima de uma folha ou da planta toda. | Try again with a clear close photo of a leaf or whole plant. | OK |
| 216 | confidenceHigh | High confidence | Confiança alta | High confidence | OK |
| 217 | confidenceMedium | Medium confidence | Confiança média | Medium confidence | OK |
| 218 | confidenceLow | Low confidence | Confiança baixa | Low confidence | OK |
| 219 | whatToDo | What to do | O que fazer | What to do | OK |
| 220 | keepHealthy | Keep it healthy | Mantenha-a saudável | Keep it healthy | OK |
| 221 | aiMayBeWrong | AI guidance can be wrong. For a serious problem, check with a local nursery. | A orientação da IA pode estar errada. Em caso de problema grave, consulte um viveiro local. | AI guidance may be wrong. For a serious problem, consult a local nursery. | OK |
| 222 | scanDetailsMissing | Some details didn't arrive. | Alguns detalhes não chegaram. | Some details did not arrive. | OK |
| 223 | getDetails | Get details | Obter detalhes | Get details | OK |
| 224 | scanNoCareNumbers | This result came with no care numbers. After saving, set a care schedule on the plant page. | Este resultado não trouxe dados de cuidado. Depois de salvar, defina um cronograma de cuidados na página da planta. | This result brought no care data. After saving, set a care schedule on the plant page. | OK |
| 225 | rewardOfferTitle | Watch 2 short videos and get half an hour ad-free | Assista a 2 vídeos curtos e ganhe meia hora sem anúncios | Watch 2 short videos and get half an hour without ads | OK |
| 226 | rewardWatch | Watch | Assistir | Watch | OK |
| 227 | rewardWatchMore | Watch more | Assistir mais | Watch more | OK |
| 228 | rewardProgress | {n} of 2 videos watched | {n} de 2 vídeos assistidos | {n} of 2 videos watched | OK |
| 229 | rewardAdFreeUntil | Ad-free until {time} | Sem anúncios até {time} | Ad-free until {time} | OK |
| 230 | rewardAdFreeUntilTomorrow | Ad-free until tomorrow {time} | Sem anúncios até amanhã às {time} | Ad-free until tomorrow at {time} | OK |
| 231 | rewardExtend | Extend and stay ad-free longer | Estenda e fique mais tempo sem anúncios | Extend and stay longer ad-free | OK |
| 232 | rewardCapped | That’s all for this hour. More videos are available at {time} | É tudo por esta hora. Mais vídeos estarão disponíveis às {time} | That's all for this hour. More videos available at {time} | OK |
| 233 | rewardNotReady | No video is ready yet. Try again in a moment. | Nenhum vídeo está pronto ainda. Tente de novo em instantes. | No video ready yet. Try again shortly. | OK |
| 234 | rewardClosedEarly | Watch the whole video to earn the reward. | Assista ao vídeo inteiro para ganhar a recompensa. | Watch the whole video to get the reward. | OK |
| 235 | aiErrKeyRejected | That key was not accepted. Check it and try again. | Essa chave não foi aceita. Verifique-a e tente novamente. | That key was not accepted. Check and try again. | OK |
| 236 | aiErrQuota | This key has reached its limit. Wait a while, or use another provider. | Essa chave atingiu o limite. Aguarde um pouco ou use outro provedor. | That key hit the limit. Wait a little or use another provider. | OK |
| 237 | aiErrBusy | The AI service is busy right now. Please try again in a moment. | O serviço de IA está ocupado agora. Tente novamente em instantes. | The AI service is busy now. Try again shortly. | OK |
| 238 | aiErrNetwork | Could not reach the AI service. Check your internet connection. | Não foi possível acessar o serviço de IA. Verifique sua conexão com a internet. | Could not access the AI service. Check your internet. | OK |
| 239 | aiErrTimeout | The AI service took too long to answer. Try again, or use another model or provider. | O serviço de IA demorou demais para responder. Tente de novo ou use outro modelo ou provedor. | The AI service took too long. Try again or use another model or provider. | OK |
| 240 | aiErrEmpty | The AI sent back an empty answer. Please try again. | A IA devolveu uma resposta vazia. Tente novamente. | The AI returned an empty answer. Try again. | OK |
| 241 | aiErrOther | The AI service returned an error ({code}). | O serviço de IA retornou um erro ({code}). | The AI service returned an error ({code}). | OK |
| 242 | aiErrNoVision | The connected AI model cannot read photos. Connect a different provider or model. | O modelo de IA conectado não consegue ler fotos. Conecte outro provedor ou modelo. | The connected AI model can't read photos. Connect another provider or model. | OK |
| 243 | aiErrPasteKey | Paste your key first. | Cole sua chave primeiro. | Paste your key first. | OK |
| 244 | aiErrNoModels | This key has no usable models. | Essa chave não tem modelos utilizáveis. | That key has no usable models. | OK |
| 245 | aiErrCutOff | The AI answer was cut off before it named the plant and its health. Please try again. | A resposta da IA foi cortada antes de nomear a planta e sua saúde. Tente novamente. | The AI answer was cut before naming the plant and its health. Try again. | OK |
| 246 | paulCouldNotAnswer | I could not answer: {reason} | Não consegui responder: {reason} | I couldn't answer: {reason} | OK |
| 247 | aiActive | Active | Ativo | Active | OK |
| 248 | aiSaved | Saved | Salvo | Saved | OK |
| 249 | useThisProvider | Use this | Usar este | Use this one | OK |
| 250 | reminderTitleWater | Water {plant} | Regar: {plant} | Water: {plant} | OK |
| 251 | reminderTitleFertilize | Fertilize {plant} | Adubar: {plant} | Fertilise: {plant} | OK |
| 252 | reminderTitleMist | Mist {plant} | Borrifar: {plant} | Spray: {plant} | OK |
| 253 | reminderTitleRepot | Repot {plant} | Trocar de vaso: {plant} | Change pot: {plant} | OK |
| 254 | reminderTitlePrune | Prune {plant} | Podar: {plant} | Prune: {plant} | OK |
| 255 | reminderTitleTreat | Treat {plant} | Tratar: {plant} | Treat: {plant} | OK |
| 256 | reminderBodyWater | Time to water your {plant} | Hora de regar: {plant} | Time to water: {plant} | OK |
| 257 | reminderBodyFertilize | Time to fertilize your {plant} | Hora de adubar: {plant} | Time to fertilise: {plant} | OK |
| 258 | reminderBodyMist | Time to mist your {plant} | Hora de borrifar: {plant} | Time to spray: {plant} | OK |
| 259 | reminderBodyRepot | Time to repot your {plant} | Hora de trocar de vaso: {plant} | Time to change pot: {plant} | OK |
| 260 | reminderBodyPrune | Time to prune your {plant} | Hora de podar: {plant} | Time to prune: {plant} | OK |
| 261 | reminderBodyTreat | Time to treat your {plant} | Hora de tratar: {plant} | Time to treat: {plant} | OK |
| 262 | notificationChannelName | Plant Care Reminders | Lembretes de cuidado das plantas | Plant care reminders | OK |
| 263 | notificationChannelDescription | Reminders for watering, fertilizing, and other plant care tasks | Lembretes para regar, adubar e outras tarefas de cuidado das plantas | Reminders to water, fertilise and other care tasks | OK |
| 264 | unknownPlant | Unknown plant | Planta desconhecida | Unknown plant | OK |
| 265 | careNounWater | Watering | Rega | Watering | OK |
| 266 | careNounFertilize | Fertilizing | Adubação | Fertilising | OK |
| 267 | careNounMist | Misting | Borrifação | Spraying | OK |
| 268 | careNounRepot | Repotting | Troca de vaso | Pot change | OK |
| 269 | careNounPrune | Pruning | Poda | Pruning | OK |
| 270 | careNounTreat | Treatment | Tratamento | Treatment | OK |
| 271 | severityLabel | Severity: {level} | Gravidade: {level} | Severity: {level} | OK |
| 272 | severityNone | None | Nenhuma | None | OK |
| 273 | severityLow | Low | Baixa | Low | OK |
| 274 | severityMedium | Medium | Média | Medium | OK |
| 275 | severityHigh | High | Alta | High | OK |
| 276 | severityCritical | Critical | Crítica | Critical | OK |
| 277 | suggestedCare | Suggested care | Cuidados sugeridos | Suggested care | OK |
| 278 | suggestedCareHint | Starting points from the AI. Adjust them once you know your plant. | Pontos de partida da IA. Ajuste quando conhecer sua planta. | AI starting points. Adjust when you know your plant. | OK |
| 279 | everyNDays | {count, plural, =1{every day} other{every {count} days}} | {count, plural, =1{todo dia} other{a cada {count} dias}} | every day / every {count} days | OK |
| 280 | lightLabel | Light | Luz | Light | OK |
| 281 | lightLow | Low | Pouca | Little | OK |
| 282 | lightMedium | Medium | Média | Medium | OK |
| 283 | lightBrightIndirect | Bright indirect | Indireta e forte | Indirect and strong | OK |
| 284 | lightDirect | Direct sun | Sol direto | Direct sun | OK |
| 285 | savedToPlant | Saved to {name} | Salvo em {name} | Saved in {name} | OK |
| 286 | inYourGardenOpen | In your garden · Open | No seu jardim · Abrir | In your garden · Open | OK |
| 287 | saving | Saving… | Salvando… | Saving… | OK |
| 288 | saveToGarden | Save to garden | Salvar no jardim | Save to garden | OK |
| 289 | moreOptions | More options | Mais opções | More options | OK |
| 290 | addApiKeyToCheck | Add your API key to check plant health. | Adicione sua chave de API para verificar a saúde da planta. | Add your API key to check plant health. | OK |
| 291 | photoAddedTo | Photo added to {name} | Foto adicionada a {name} | Photo added to {name} | OK |
| 292 | couldNotSavePhoto | Could not save that photo. Please try again. | Não foi possível salvar a foto. Tente novamente. | Could not save the photo. Try again. | OK |
| 293 | askPaulAboutPlant | Ask Paul about this plant | Perguntar ao Paul sobre esta planta | Ask Paul about this plant | OK |
| 294 | editCareSchedule | Edit care schedule | Editar cronograma de cuidados | Edit care schedule | OK |
| 295 | doctorCheckHealth | Doctor: check health | Doutor: verificar saúde | Doctor: check health | OK |
| 296 | addedOn | Added: {date} | Adicionada: {date} | Added: {date} | OK |
| 297 | careTitle | Care | Cuidados | Care | OK |
| 298 | editScheduleAction | Edit schedule | Editar cronograma | Edit schedule | OK |
| 299 | noScheduleYet | No care schedule yet. Tap Edit schedule to add one. | Ainda não há cronograma de cuidados. Toque em Editar cronograma para adicionar. | No care schedule yet. Tap Edit schedule to add. | OK |
| 300 | logCareNow | Log care now | Registrar cuidado agora | Record care now | OK |
| 301 | growthTitle | Growth | Crescimento | Growth | OK |
| 302 | doctorTitle | Doctor | Doutor | Doctor | OK |
| 303 | notesTitle | Notes | Notas | Notes | OK |
| 304 | dueToday | Due today | Para hoje | For today | OK |
| 305 | dueTomorrow | Due tomorrow | Para amanhã | For tomorrow | OK |
| 306 | markCareDone | Mark {careType} done | Marcar {careType} como feito | Mark {careType} as done | GRAMMAR (code). The verb is passed in: "Marcar Regar como feito". |
| 307 | logCareType | Log {careType} | Registrar {careType} | Record {careType} | GRAMMAR (code). "Registrar Regar". |
| 308 | doctorIntro | Take a photo and check how {name} is doing. Each check is kept here. | Tire uma foto e veja como {name} está. Cada verificação fica guardada aqui. | Take a photo and see how {name} is. Each check is kept here. | OK |
| 309 | checkHealth | Check health | Verificar saúde | Check health | OK |
| 310 | historyTitle | History | Histórico | History | OK |
| 311 | lookingHealthy | Looking healthy | Parece saudável | Looks healthy | OK |
| 312 | scheduleSheetHint | How many days between each kind of care. Reminders follow this. | Quantos dias entre cada tipo de cuidado. Os lembretes seguem isso. | How many days between each care type. Reminders follow this. | OK |
| 313 | addShort | Add | Adicionar | Add | OK |
| 314 | fewerDaysFor | Fewer days for {careType} | Menos dias para {careType} | Fewer days for {careType} | OK |
| 315 | moreDaysFor | More days for {careType} | Mais dias para {careType} | More days for {careType} | OK |
| 316 | growthEmpty | Add a photo now and another later to see how {name} grows. Tap Add photo. | Adicione uma foto agora e outra depois para ver como {name} cresce. Toque em Adicionar foto. | Add a photo now and another later to see how {name} grows. Tap Add photo. | OK |
| 317 | photoFirst | First | Primeira | First | OK |
| 318 | photoLatest | Latest | Mais recente | Most recent | OK |
| 319 | photosCount | {count} photos | {count} fotos | {count} photos | OK |
| 320 | photosSpan | {count} photos over {days} days | {count} fotos em {days} dias | {count} photos in {days} days | OK |
| 321 | openKeyPageFallback | Open {url} in your browser. | Abra {url} no navegador. | Open {url} in the browser. | OK |
| 322 | aiStarting | Starting… | Iniciando… | Starting… | OK |
| 323 | somethingWentWrong | Something went wrong. Please try again. | Algo deu errado. Tente novamente. | Something went wrong. Try again. | OK |
| 324 | connectAiTitle | Connect AI | Conectar IA | Connect AI | OK |
| 325 | aiSetupIntro | Scanning and chat use an AI provider you choose. Paste your key and tap Connect. | O scan e o chat usam um provedor de IA à sua escolha. Cole sua chave e toque em Conectar. | Scan and chat use an AI provider of your choice. Paste your key and tap Connect. | OK |
| 326 | aiPrivacyNote | Your key is stored encrypted on this phone. It is sent only to the provider you pick, never to us. | Sua chave fica armazenada criptografada neste celular. Ela é enviada apenas ao provedor que você escolher, nunca a nós. | Your key is stored encrypted on this phone. Sent only to the provider you choose, never to us. | OK |
| 327 | switchProvider | Switch provider | Trocar de provedor | Change provider | OK |
| 328 | chooseProvider | Choose a provider | Escolha um provedor | Choose a provider | OK |
| 329 | pasteYourKey | Paste your {provider} key | Cole sua chave do {provider} | Paste your {provider} key | OK |
| 330 | hideKey | Hide key | Ocultar chave | Hide key | OK |
| 331 | showKey | Show key | Mostrar chave | Show key | OK |
| 332 | pasteAction | Paste | Colar | Paste | OK |
| 333 | getAKey | Get a key | Obter uma chave | Get a key | OK |
| 334 | connectAction | Connect | Conectar | Connect | OK |
| 335 | connectedToProvider | Connected to {provider} | Conectado a {provider} | Connected to {provider} | OK |
| 336 | modelLabel | Model | Modelo | Model | OK |
| 337 | modelNamed | Model: {model} | Modelo: {model} | Model: {model} | OK |
| 338 | noVisionWarning | This model could chat but could not read photos, so scanning is off. Pick another model above or switch provider. | Este modelo conseguiu conversar, mas não ler fotos, então o scan está desativado. Escolha outro modelo acima ou troque de provedor. | This model could chat but not read photos, so scanning is off. Choose another model above or change provider. | OK |
| 339 | removeKey | Remove key | Remover chave | Remove key | OK |
| 340 | connectedLabel | Connected | Conectado | Connected | OK |
| 341 | hintPayAsYouGo | Pay as you go | Pague pelo uso | Pay for use | OK |
| 342 | hintFreeTier | Free tier available | Plano gratuito disponível | Free plan available | OK |
| 343 | hintCheckPricing | Check pricing | Confira os preços | Check prices | OK |
| 344 | hintSomeFree | Some free models | Alguns modelos gratuitos | Some free models | OK |
| 345 | couldNotOpen | Could not open {url} | Não foi possível abrir {url} | Could not open {url} | OK |
| 346 | invalidBackupFile | Invalid backup file | Arquivo de backup inválido | Invalid backup file | OK |
| 347 | backupImported | Backup imported | Backup importado | Backup imported | OK |
| 348 | purchaseFailedRetry | Purchase failed. Please try again. | A compra falhou. Tente novamente. | The purchase failed. Try again. | OK |
| 349 | purchasesRestoredMsg | Purchases restored | Compras restauradas | Purchases restored | OK |
| 350 | noPreviousPurchases | No previous purchases found | Nenhuma compra anterior encontrada | No previous purchase found | OK |
| 351 | settingsAiConnected | AI connected: {provider} | IA conectada: {provider} | AI connected: {provider} | OK |
| 352 | clearAllData | Clear All Data | Limpar todos os dados | Clear all data | OK |
| 353 | websiteLabel | Website | Site | Site | OK |
| 354 | helpSupport | Help & Support | Ajuda e suporte | Help and support | OK |
| 355 | contactUs | Contact us | Fale conosco | Talk to us | OK |
| 356 | paulStarter1 | How often should I water it? | Com que frequência devo regá-la? | How often should I water it? | OK |
| 357 | paulStarter2 | Why are the leaves turning yellow? | Por que as folhas estão amarelando? | Why are the leaves yellowing? | OK |
| 358 | paulStarter3 | Does it need more light? | Precisa de mais luz? | Does it need more light? | OK |
| 359 | paulStarter4 | When should I repot it? | Quando devo trocar o vaso dela? | When should I change its pot? | OK |
| 360 | paulStarter5 | How often should I feed it? | Com que frequência devo adubá-la? | How often should I fertilise it? | OK |
| 361 | paulPickPlant | Choose a plant | Escolher uma planta | Choose a plant | OK |
| 362 | paulPickPlantTitle | Which plant? | Qual planta? | Which plant? | OK |
| 363 | paulYourGarden | Your garden | Seu jardim | Your garden | OK |
| 364 | paulSearchPlants | Search plant names | Buscar nomes de plantas | Search plant names | OK |
| 365 | paulWorksOffline | Works offline | Funciona offline | Works offline | OK |
| 366 | paulCheckProblem | Check a plant problem | Verificar um problema da planta | Check a plant problem | OK |
| 367 | paulAnsWater | {name}: water about every {days} days to start with. Adjust to your light, pot, season and climate. | {name}: regue a cada {days} dias, como ponto de partida. Ajuste conforme a luz, o vaso, a estação e o clima. | {name}: water every {days} days as a starting point. Adjust to light, pot, season, climate. | OK |
| 368 | paulAnsFeed | {name}: feed about every {days} days to start with. | {name}: aduba a cada {days} dias, como ponto de partida. | {name}: fertilise (casual form) every {days} days as a starting point. | GRAMMAR. "aduba" is the wrong form beside "regue". Proposed: "adube". |
| 369 | paulAnsFeedNone | {name} does not need regular feeding. | {name} não precisa de adubação regular. | {name} needs no regular fertilising. | OK |
| 370 | paulAnsLightLow | {name} does best in low light. | {name} se dá melhor com pouca luz. | {name} does better with little light. | OK |
| 371 | paulAnsLightMedium | {name} does best in medium light. | {name} se dá melhor com luz média. | {name} does better with medium light. | OK |
| 372 | paulAnsLightBright | {name} does best in bright, indirect light. | {name} se dá melhor com luz forte indireta. | {name} does better with strong indirect light. | OK |
| 373 | paulAnsLightDirect | {name} does best in direct sun. | {name} se dá melhor ao sol direto. | {name} does better in direct sun. | OK |
| 374 | paulAnsLightMore | Pale or stretched growth can mean too little light. Bleached or scorched patches can mean too much. | Crescimento pálido ou esticado pode indicar pouca luz. Manchas desbotadas ou queimadas podem indicar luz demais. | Pale or stretched growth may mean little light. Faded or burnt spots may mean too much. | OK |
| 375 | paulAnsYellow | Yellow leaves have several possible causes. Answer a few questions and I will narrow it down. | Folhas amarelas podem ter várias causas. Responda a algumas perguntas e eu vou reduzir as opções. | Yellow leaves can have several causes. Answer some questions and I'll reduce the options. | OK |
| 376 | paulAnsRepot | A plant usually needs a bigger pot when roots circle the pot or poke out of the drainage holes. | Uma planta geralmente precisa de um vaso maior quando as raízes dão voltas no vaso ou saem pelos furos de drenagem. | A plant usually needs a bigger pot when roots circle or come out of drainage holes. | OK |
| 377 | paulAnsCantOffline | I can't answer that offline. | Não consigo responder isso offline. | I can't answer that offline. | OK |
| 378 | paulAnsProblem | Several things can cause that. Answer a few questions and I will narrow it down. | Várias coisas podem causar isso. Responda algumas perguntas e eu vou afunilar. | Several things can cause it. Answer some questions and I'll narrow it down. | OK |
| 379 | paulTipTreat | How do I treat this? | Como trato isso? | How do I treat this? | OK |
| 380 | paulTipCause | What caused it? | O que causou isso? | What caused this? | OK |
| 381 | paulTipKeep | How do I keep it healthy? | Como a mantenho saudável? | How do I keep it healthy? | OK |
| 382 | paulAnsNeedPlant | Tell me the plant's name, or send me a photo of it. | Diga o nome da planta ou envie uma foto dela. | Say the plant's name or send a photo of it. | OK |
| 383 | paulAnsNoData | I don’t have care details for {name} yet. | Ainda não tenho dados de cuidado para {name}. | I don't yet have care data for {name}. | OK |
| 384 | paulActOpenChecker | Open the symptom checker | Abrir o verificador de sintomas | Open symptom checker | OK |
| 385 | remindersOffHint | Reminders are off. Turn on notifications for GrowLog in your phone settings. | Os lembretes estão desativados. Ative as notificações do GrowLog nas configurações do telefone. | Reminders are off. Turn on GrowLog notifications in phone settings. | INCONSISTENT. "telefone" here, "celular" elsewhere. Use "celular". |
| 386 | remindersOpenSettings | Open settings | Abrir configurações | Open settings | OK |
| 387 | offDownloadHowPlain | How should it download? | Como deseja baixar? | How do you want to download? | OK |
| 388 | paulGreetingPlant | You are looking at **{name}**. What would you like to know? | Você está vendo **{name}**. O que gostaria de saber? | You're seeing **{name}**. What would you like to know? | OK |
| 389 | paulGreeting | I am Paul. Ask me about watering, light, pests, or anything that looks wrong with a plant. | Eu sou o Paul. Pergunte sobre rega, luz, pragas ou qualquer coisa estranha em uma planta. | I'm Paul. Ask about watering, light, pests or anything odd on a plant. | OK |
| 390 | notConnected | Not connected | Não conectado | Not connected | OK |
| 391 | clearChat | Clear chat | Limpar conversa | Clear conversation | OK |
| 392 | paulNeedsConnection | Chat needs an AI connection. Add your API key to talk to Paul. | O chat precisa de uma conexão de IA. Adicione sua chave de API para falar com o Paul. | Chat needs an AI connection. Add your API key to talk to Paul. | OK |
| 393 | connectAiToChat | Connect AI to chat | Conecte a IA para conversar | Connect AI to chat | OK |
| 394 | sendLabel | Send | Enviar | Send | OK |
| 395 | addToWishlist | Add to wishlist | Adicionar à lista de desejos | Add to wish list | OK |
| 396 | addWish | Add wish | Adicionar desejo | Add wish | OK |
| 397 | wishlistEmptyMessage | Keep a list of plants you would like to grow. | Mantenha uma lista das plantas que gostaria de cultivar. | Keep a list of plants you'd like to grow. | OK |
| 398 | wishedOn | Wished: {date} | Desejada: {date} | Wished: {date} | OK |
| 399 | removeNamed | Remove {name} | Remover {name} | Remove {name} | OK |
| 400 | plantRemovedSnack | {name} removed | {name} removida | {name} removed | OK |
| 401 | speciesExample | For example: Monstera deliciosa | Por exemplo: Monstera deliciosa | For example: Monstera deliciosa | OK |
| 402 | addPlantCareHint | Switch on the care this plant needs. Reminders start from today. | Ative os cuidados de que esta planta precisa. Os lembretes começam hoje. | Turn on the care this plant needs. Reminders start today. | OK |
| 403 | photoPickerHint | Take a photo or pick one from your gallery | Tire uma foto ou escolha uma da sua galeria | Take a photo or choose one from your gallery | OK |
| 404 | addAPhoto | Add a photo | Adicionar uma foto | Add a photo | OK |
| 405 | changePhoto | Change photo | Alterar foto | Change photo | OK |
| 406 | noRoomsTitle | No rooms yet | Ainda não há cômodos | No rooms yet | OK |
| 407 | roomsEmptyMessage | Group plants by where they live, like Kitchen or Balcony. | Agrupe as plantas pelo lugar onde ficam, como Cozinha ou Varanda. | Group plants by where they are, like Kitchen or Balcony. | OK |
| 408 | newRoom | New room | Novo cômodo | New room | OK |
| 409 | editRoom | Edit room | Editar cômodo | Edit room | OK |
| 410 | plantCountLabel | {count, plural, =1{1 plant} other{{count} plants}} | {count, plural, =1{1 planta} other{{count} plantas}} | 1 plant / {count} plants | OK |
| 411 | offIdentifyTitle | Identify plants | Identificar plantas | Identify plants | OK |
| 412 | offIdentifyChoose | Choose how GrowLog should recognise your plants. | Escolha como o GrowLog deve reconhecer suas plantas. | Choose how GrowLog should recognise your plants. | OK |
| 413 | offUseModel | Use the offline model | Usar o modelo offline | Use the offline model | OK |
| 414 | offUseModelSub | One-time download. Works without internet and keeps your photos on this phone. | Download único. Funciona sem internet e mantém suas fotos neste telefone. | One download. Works without internet and keeps your photos on this phone. | INCONSISTENT. "telefone" here, "celular" elsewhere. Use "celular". |
| 415 | offUseKey | Use my own AI key | Usar minha própria chave de IA | Use my own AI key | OK |
| 416 | offUseKeySub | Connect Anthropic, OpenAI, Google Gemini and more. Free tiers also available. | Conecte Anthropic, OpenAI, Google Gemini e mais. Também há planos gratuitos. | Connect Anthropic, OpenAI, Google Gemini and more. There are also free plans. | OK |
| 417 | offDownloadTitle | Download the offline model | Baixar o modelo offline | Download the offline model | OK |
| 418 | offDownloadHow | About {size} MB. How should it download? | Cerca de {size} MB. Como deseja baixar? | About {size} MB. How do you want to download? | OK |
| 419 | offWifiOnly | Wi-Fi only | Somente Wi-Fi | Wi-Fi only | OK |
| 420 | offWifiOnlySub | Recommended. Starts as soon as you are on Wi-Fi. | Recomendado. Começa assim que você estiver no Wi-Fi. | Recommended. Starts as soon as you're on Wi-Fi. | OK |
| 421 | offMobileData | Use mobile data | Usar dados móveis | Use mobile data | OK |
| 422 | offMobileDataSub | Starts now. This may use part of your data plan. | Começa agora. Pode usar parte do seu pacote de dados. | Starts now. May use part of your data package. | OK |
| 423 | offBack | Back | Voltar | Back | OK |
| 424 | offStopped | Download stopped | Download interrompido | Download interrupted | OK |
| 425 | offWaitingWifi | Waiting for Wi-Fi | Aguardando Wi-Fi | Waiting for Wi-Fi | OK |
| 426 | offWaitingWifiSub | It will start by itself when this phone connects to Wi-Fi. | Começará sozinho quando este celular se conectar ao Wi-Fi. | Will start by itself when this phone connects to Wi-Fi. | OK |
| 427 | offDownloading | Downloading the offline model | Baixando o modelo offline | Downloading offline model | OK |
| 428 | offStarting | Starting… | Iniciando… | Starting… | OK |
| 429 | offProgress | {done} MB of {total} MB · {pct}% | {done} MB de {total} MB · {pct}% | {done} MB of {total} MB · {pct}% | OK |
| 430 | offKeepUsing | You can close this and keep using the app. The download continues. | Você pode fechar isto e continuar usando o app. O download continua. | You can close this and keep using the app. Download continues. | OK |
| 431 | offErrNoInternet | No internet connection. Check it and try again. | Sem conexão com a internet. Verifique e tente novamente. | No internet. Check and try again. | OK |
| 432 | offErrTimeout | The connection timed out. Try again. | A conexão expirou. Tente novamente. | Connection expired. Try again. | OK |
| 433 | offErrServer | The server could not be reached properly. Try again later. | Não foi possível acessar o servidor corretamente. Tente mais tarde. | Could not access the server properly. Try later. | OK |
| 434 | offErrIncomplete | The download was cut short. Try again. | O download foi interrompido. Tente novamente. | Download interrupted. Try again. | OK |
| 435 | offErrDamaged | The downloaded file was damaged. Try again. | O arquivo baixado estava danificado. Tente novamente. | Downloaded file was damaged. Try again. | OK |
| 436 | offFailedGeneric | The download did not finish. | O download não foi concluído. | Download not completed. | OK |
| 437 | offIdentify | Identify | Identificar | Identify | OK |
| 438 | offIdentifying | Identifying on this phone… | Identificando neste celular… | Identifying on this phone… | OK |
| 439 | offNoInternetNeeded | No internet needed. This can take a few seconds. | Não precisa de internet. Pode levar alguns segundos. | No internet needed. May take a few seconds. | OK |
| 440 | offWentWrong | Something went wrong | Algo deu errado | Something went wrong | OK |
| 441 | offIdentifyError | Could not identify this photo on the phone. Try again with a clearer photo. | Não foi possível identificar esta foto no celular. Tente com uma foto mais nítida. | Could not identify this photo on the phone. Try a sharper one. | OK |
| 442 | offAskAiInstead | Ask the AI instead | Perguntar à IA | Ask the AI | OK |
| 443 | offNotSure | I'm not sure what this is | Não tenho certeza do que é | I'm not sure what it is | OK |
| 444 | offNotSureHint | It doesn't look like a plant I know yet. Try a closer photo of a leaf or the whole plant in good light. | Ainda não parece uma planta que eu conheça. Tente uma foto mais de perto de uma folha ou da planta inteira com boa luz. | It doesn't yet look like a plant I know. Try a closer photo of a leaf or whole plant in good light. | MEANING SHIFT. Same as French, Spanish, German. Proposed: "Não parece nenhuma planta que eu conheça por enquanto." |
| 445 | offTakeAnother | Take another photo | Tirar outra foto | Take another photo | OK |
| 446 | offSecondOpinion | Second opinion with AI | Segunda opinião com IA | Second opinion with AI | OK |
| 447 | offLooksLikeThis | Looks like this | Parece com esta | Looks like this one | OK |
| 448 | offWhichOne | Which one is it? | Qual é? | Which is it? | OK |
| 449 | offConfidentSub | Identified on this phone. Pick another if it is not right. | Identificada neste celular. Escolha outra se não estiver certa. | Identified on this phone. Choose another if wrong. | OK |
| 450 | offPickSub | These are the closest matches. Tap the right one. | Estas são as correspondências mais próximas. Toque na certa. | These are the closest matches. Tap the right one. | OK |
| 451 | offHealthNote | Health isn't checked offline. After saving, use Doctor on the plant with an AI key for a health check. | A saúde não é verificada offline. Depois de salvar, use o Doutor na planta com uma chave de IA para verificar a saúde. | Health isn't checked offline. After saving use Doctor on the plant with an AI key. | OK |
| 452 | offLikely | Likely · {pct}% | Provável · {pct}% | Probable · {pct}% | OK |
| 453 | offSetupTitle | Set up plant identification | Configurar a identificação de plantas | Set up plant identification | OK |
| 454 | offSetupSub | Download the offline model or connect your own AI key | Baixe o modelo offline ou conecte sua própria chave de IA | Download the offline model or connect your own AI key | OK |
| 455 | offDownloadingCard | Downloading offline model | Baixando modelo offline | Downloading offline model | OK |
| 456 | offTapProgress | {pct}% · tap to see progress | {pct}% · toque para ver o progresso | {pct}% · tap for progress | OK |
| 457 | offReady | Offline model ready | Modelo offline pronto | Offline model ready | OK |
| 458 | offModelLabel | Offline model | Modelo offline | Offline model | OK |
| 459 | offSettingsInstalled | Installed. Identifies plants without internet. Tap to remove. | Instalado. Identifica plantas sem internet. Toque para remover. | Installed. Identifies plants without internet. Tap to remove. | OK |
| 460 | offSettingsDownloading | Downloading… {pct}% | Baixando… {pct}% | Downloading… {pct}% | OK |
| 461 | offSettingsNotInstalled | Download to identify plants without internet | Baixe para identificar plantas sem internet | Download to identify plants without internet | OK |
| 462 | offRemoveTitle | Remove the offline model? | Remover o modelo offline? | Remove the offline model? | OK |
| 463 | offRemoveBody | You can download it again later. Your plants and photos are not affected. | Você pode baixá-lo de novo depois. Suas plantas e fotos não são afetadas. | You can download it again later. Plants and photos not affected. | OK |
| 464 | offRemove | Remove | Remover | Remove | OK |
| 465 | offCareTitle | Care starting points | Pontos de partida para os cuidados | Care starting points | OK |
| 466 | offCareWater | Water about every {days} days | Regar a cada {days} dias, aproximadamente | Water every {days} days, approximately | OK |
| 467 | offCareFeed | Feed about every {days} days | Adubar a cada {days} dias, aproximadamente | Fertilise every {days} days, approximately | OK |
| 468 | offCareNote | General guidance. You can change it on the plant page. | Orientação geral. Você pode alterá-la na página da planta. | General guidance. You can change it on the plant page. | OK |
| 469 | offLightBrightIndirect | Bright, indirect light | Luz forte e indireta | Strong indirect light | OK |
| 470 | offLightMedium | Medium light | Luz média | Medium light | OK |
| 471 | offLightLow | Low light is fine | Tolera pouca luz | Tolerates little light | OK |
| 472 | offLightDirect | Bright light with some direct sun | Luz forte com um pouco de sol direto | Strong light with some direct sun | OK |
| 473 | symptomCheckerTitle | Symptom checker | Verificador de sintomas | Symptom checker | OK |
| 474 | symptomCheckerIntro | Answer a few questions to find out what may be wrong. No photo, key or internet needed. | Responda a algumas perguntas para descobrir o que pode estar errado. Não precisa de foto, chave nem internet. | Answer some questions to find what's wrong. No photo, key or internet needed. | OK |
| 475 | symptomForPlant | Checking {name} | Verificando {name} | Checking {name} | OK |
| 476 | symptomStepWhere | Where is the problem? | Onde está o problema? | Where is the problem? | OK |
| 477 | symptomStepWhat | What do you see? | O que você vê? | What do you see? | OK |
| 478 | symptomStepPattern | How does it look? | Como parece? | How does it look? | OK |
| 479 | symptomStepContext | What is going on around the plant? | O que está acontecendo ao redor da planta? | What's happening around the plant? | OK |
| 480 | symptomPickHint | Choose all that apply. | Escolha tudo o que se aplica. | Choose all that apply. | OK |
| 481 | symptomNext | Next | Próximo | Next | OK |
| 482 | symptomSeeResults | See results | Ver resultados | See results | OK |
| 483 | symptomResultsTitle | Likely causes | Causas prováveis | Probable causes | OK |
| 484 | symptomNothingFound | I could not narrow this down. Go back and add more details, or scan a photo with an AI key. | Não consegui chegar a uma conclusão. Volte e adicione mais detalhes, ou escaneie uma foto com uma chave de IA. | Couldn't reach a conclusion. Go back and add details, or scan a photo with an AI key. | OK |
| 485 | symptomMostLikely | Most likely | Mais provável | Most probable | OK |
| 486 | symptomPossible | Possible | Possível | Possible | OK |
| 487 | symptomLessLikely | Less likely | Menos provável | Less probable | OK |
| 488 | symptomCheckFirst | Check first | Verifique primeiro | Check first | OK |
| 489 | symptomWhatToDo | What to do | O que fazer | What to do | OK |
| 490 | symptomPrevention | Prevention | Prevenção | Prevention | OK |
| 491 | symptomWhenToWorry | When to worry | Quando se preocupar | When to worry | OK |
| 492 | symptomStartOver | Start over | Recomeçar | Start over | OK |
| 493 | symptomDisclaimer | General guidance only. Look closely at your plant, and get expert help if it gets worse. | Apenas orientação geral. Observe bem sua planta e procure ajuda especializada se piorar. | General guidance only. Watch your plant and seek expert help if worse. | OK |
| 494 | noSpeciesMatch | No match in the care guide. You can still type your own. | Nenhuma correspondência no guia de cuidados. Você ainda pode digitar o nome você mesmo. | No match in the care guide. You can still type the name yourself. | OK |
| 495 | speciesGuideFilled | Care schedule filled in from the guide. | Cronograma de cuidados preenchido a partir do guia. | Care schedule filled from the guide. | OK |
| 496 | scanOnDevice | On this phone | Neste celular | On this phone | OK |
| 497 | licencesAndCredits | Licences and credits | Licenças e créditos | Licences and credits | OK |
| 498 | creditsIdentifier | Plant identification | Identificação de plantas | Plant identification | OK |
| 499 | creditsIdentifierBody | The offline identifier uses BioCLIP 2, released by the Imageomics Institute under the MIT licence, running on ONNX Runtime (MIT). | O identificador offline usa o BioCLIP 2, publicado pelo Imageomics Institute sob a licença MIT, executado com o ONNX Runtime (MIT). | The offline identifier uses BioCLIP 2 from the Imageomics Institute under MIT, run with ONNX Runtime (MIT). | OK |
| 500 | creditsDesign | Fonts and icons | Fontes e ícones | Fonts and icons | OK |
| 501 | creditsDesignBody | Fraunces and Inter fonts (SIL Open Font Licence). Phosphor Icons (MIT). | Fontes Fraunces e Inter (SIL Open Font License). Ícones Phosphor (MIT). | Fraunces and Inter fonts (SIL OFL). Phosphor icons (MIT). | OK |
| 502 | creditsGuide | Care guide | Guia de cuidados | Care guide | OK |
| 503 | creditsGuideBody | The care guide and symptom checker are general guidance written for GrowLog. They are not a substitute for expert advice. | O guia de cuidados e o verificador de sintomas são orientações gerais escritas para o GrowLog. Não substituem o conselho de um especialista. | Care guide and symptom checker are general guidance written for GrowLog. They don't replace an expert. | OK |
| 504 | openSourceLicences | Open-source licences | Licenças de código aberto | Open source licences | OK |
| 505 | offErrNoSpace | Not enough free space. The offline model needs about {size} MB free. | Espaço livre insuficiente. O modelo offline precisa de cerca de {size} MB livres. | Not enough free space. The offline model needs about {size} MB. | OK |
| 506 | storageSection | Storage | Armazenamento | Storage | OK |
| 507 | storageTempLabel | Temporary and unused files | Arquivos temporários e sem uso | Temporary and unused files | OK |
| 508 | storageSubtitle | {size} can be cleared | {size} podem ser liberados | {size} can be freed | OK |
| 509 | storageNothing | Nothing to clear | Nada para limpar | Nothing to clear | OK |
| 510 | storageClear | Clear | Limpar | Clear | OK |
| 511 | storageCleared | Cleared {size} | {size} liberados | {size} freed | OK |
| 512 | privacyChoices | Privacy choices | Opções de privacidade | Privacy options | OK |
| 513 | rateGrowLog | Rate GrowLog | Avaliar o GrowLog | Rate GrowLog | OK |

## Symptom Checker labels (59, all OK)

| English | Portuguese |
|---|---|
| Leaves | Folhas |
| Stems | Caules |
| Roots or soil | Raízes ou solo |
| Whole plant | Planta inteira |
| Flowers | Flores |
| Yellowing leaves | Folhas amareladas |
| Brown tips or edges | Pontas ou bordas marrons |
| Brown spots | Manchas marrons |
| Black spots | Manchas pretas |
| Wilting or drooping | Murcha ou caída |
| White powdery coating | Pó branco na superfície |
| White cotton-like fluff | Tufos brancos como algodão |
| Sticky residue | Resíduo pegajoso |
| Black film that wipes off | Película preta que sai ao limpar |
| Fine webbing | Teias finas |
| Visible insects | Insetos visíveis |
| Tiny flies | Mosquinhas |
| Holes or chewed leaves | Furos ou folhas mordidas |
| Long, stretched growth | Crescimento longo e esticado |
| Curling or distorted leaves | Folhas enroladas ou deformadas |
| Mushy or soft base | Base mole ou molenga |
| No new growth | Sem brotos novos |
| Pale or bleached patches | Manchas claras ou desbotadas |
| Small or pale new leaves | Folhas novas pequenas ou pálidas |
| Leaves dropping | Folhas caindo |
| Blister-like bumps under leaves | Bolhas sob as folhas |
| Hard brown bumps on stems or leaves | Caroços marrons duros em caules ou folhas |
| Tiny pale dots on leaves | Pontinhos claros nas folhas |
| White or grey crust on soil or pot | Crosta branca ou cinza no solo ou no vaso |
| Grey fuzzy mould | Mofo cinza felpudo |
| Orange or rusty powdery spots | Manchas em pó laranja ou cor de ferrugem |
| Older leaves first | Primeiro as folhas mais velhas |
| New leaves first | Primeiro as folhas novas |
| Along the edges | Nas bordas |
| Between green veins | Entre as nervuras verdes |
| Patchy, in spots | Em manchas isoladas |
| Even across the plant | Por igual na planta toda |
| Soil stays wet for days | O solo fica molhado por dias |
| Soil is bone dry for long periods | O solo fica totalmente seco por muito tempo |
| Watering is irregular | A rega é irregular |
| Pot has no drainage hole | O vaso não tem furo de drenagem |
| Soil is hard or water runs straight through | O solo é duro ou a água escorre direto |
| Roots circle the pot or poke out the holes | As raízes dão voltas no vaso ou saem pelos furos |
| Low light spot | Local com pouca luz |
| Strong direct sun | Sol direto forte |
| Near a heater or very hot spot | Perto de um aquecedor ou local muito quente |
| Cold window or draft | Janela fria ou corrente de ar |
| Very dry air | Ar muito seco |
| Humid with little air movement | Úmido e com pouca circulação de ar |
| Hard or chlorinated tap water | Água da torneira dura ou com cloro |
| Not fed for six months or more | Sem adubo há seis meses ou mais |
| Fed heavily or often | Adubada muito ou com frequência |
| Moved to a new spot recently | Mudou de lugar recentemente |
| Repotted recently | Teve o vaso trocado recentemente |
| Bought recently | Foi comprada recentemente |
| Winter or cool season | Inverno ou estação fria |
| Plant just finished flowering | Acabou de florescer |
| A nearby plant has pests | Uma planta próxima tem pragas |
| Otherwise growing well | No mais, está crescendo bem |

## Symptom Checker problems (41; 1 flagged, quantities match)

- powdery_mildew, step 4: UNCLEAR (missed on first reading). "Borrife 1 colher de chá de bicarbonato em um litro de água (teste em uma folha) ou use um produto indicado para oídio." reads as spraying the soda into water; it should say to mix or dissolve it first, then spray, as the English does.

| Problem | Portuguese (all fields) | Back-translation (condensed) |
|---|---|---|
| overwatering | Excesso de rega / O solo fica molhado e as raízes não recebem ar suficiente. / Enfie um dedo de 3 a 5 cm no solo. Se ainda estiver úmido, espere antes de regar. / Pare de regar até que os primeiros centímetros estejam secos. ; Verifique se a água escorre pelo vaso e esvazie o pratinho. ; Se o solo estiver encharcado por inteiro, leve a planta a um local claro e arejado para secar mais rápido. / Regue só quando a superfície do solo estiver seca ao toque e use um vaso com furo de drenagem. / Se a base ficar mole ou cheirar mal, trate como podridão de raízes. | Overwatering: wet soil, no air; finger 3–5 cm; stop till top dry, drain, airy spot; holed pot; soft/smelly base: root rot. |
| underwatering | Falta de rega / A planta não está recebendo água suficiente para suas necessidades. / Levante o vaso: vaso leve e solo seco por dentro indicam sede. / Regue devagar até a água sair por baixo e depois esvazie o pratinho. ; Se o solo estiver descolado da borda do vaso, mergulhe o vaso em água por 20 a 30 minutos. ; Confira de novo em alguns dias e crie uma rotina regular. / Verifique o solo regularmente e regue bem, em vez de dar golinhos de água. / Se as folhas continuarem secas depois de algumas semanas de rega regular, as raízes podem estar danificadas. | Underwatering: light pot; water till out; soak 20–30 min; water well not sips; still dry after weeks: root damage. |
| inconsistent_watering | Rega irregular / Variações entre muito molhado e muito seco estressam as raízes. / Pense: o solo passou de encharcado a totalmente seco mais de uma vez? / Escolha uma rotina simples: verifique o solo no mesmo dia da semana. ; Regue bem a cada vez e deixe a superfície secar antes da próxima rega. ; Apare as folhas muito danificadas quando a rotina estiver estável. / Use o teste do solo, não só o calendário. / Se as folhas novas continuarem danificadas com rotina estável, veja a luz e as raízes. | Irregular: wet/dry swings; same weekday; water well, surface dries; trim; soil test; else light, roots. |
| root_rot | Podridão de raízes / As raízes ficam molhadas, morrem e amolecem, e a planta não consegue beber água. / Tire a planta do vaso. Raízes saudáveis são firmes e claras. Raízes podres são marrons ou pretas, moles e com cheiro azedo. / Retire a planta e corte todas as raízes moles e escuras com tesoura limpa. ; Troque a planta para substrato novo e bem drenado, em vaso limpo com furos. ; Regue pouco depois e mantenha a planta com luz forte e indireta. / Use um substrato bem drenado e nunca deixe o vaso parado na água. / Se mais da metade das raízes sumiu ou a base do caule está mole, a planta pode não se recuperar. Faça mudas de hastes saudáveis, se puder. | Root rot: unpot; brown/black sour; cut, new draining mix; bright indirect; over half gone: cuttings. |
| edema | Edema (bolhas de água) / As raízes absorvem mais água do que as folhas conseguem liberar, e as células incham em pequenas bolhas. / Procure sob as folhas pequenas bolhas que podem ficar marrons e corticosas. / Regue com menos frequência e deixe o solo secar um pouco mais entre as regas. ; Dê mais luz e ventilação à planta. ; Não remova as folhas, a menos que estejam muito danificadas. As bolhas existentes não desaparecem. / Evite regar quando o ar está frio e úmido e mantenha a planta bem iluminada. / Se houver bolhas e também caules ou folhas moles, verifique as raízes. | Edema: blisters; water less, more light/air; keep leaves; with softness check roots. |
| tap_water_burn | Queima por minerais ou cloro da água / Sais ou cloro da água da torneira se acumulam e queimam as pontas das folhas. / Procure uma crosta branca no solo ou na borda do vaso e pontas marrons e secas. / Deixe a água da torneira descansar uma noite antes de usar, ou use água da chuva ou filtrada. ; Lave o solo com bastante água a cada poucos meses para eliminar os sais. ; Apare as pontas marrons com tesoura limpa, se quiser. Elas não voltam a ficar verdes. / Use água mais macia quando puder e lave o vaso de vez em quando. / Se os danos continuarem aumentando, verifique também a umidade e o adubo. | Mineral/chlorine: white crust, brown tips; rest water overnight; flush; trim; else humidity, feed. |
| low_humidity | Pouca umidade do ar / O ar seco puxa a umidade das bordas das folhas mais rápido do que a planta consegue repor. / Pontas marrons e quebradiças em várias folhas, principalmente no inverno com aquecimento, indicam ar seco. / Afaste a planta de aquecedores, saídas de ar e correntes de ar. ; Agrupe plantas ou use um umidificador. ; Mantenha a rega regular. Borrifar ajuda muito pouco e pode causar manchas. / Mantenha plantas que gostam de umidade longe de radiadores e ar-condicionado. / Se a planta inteira secar apesar dos cuidados, procure pragas como ácaros. | Dry air: crisp tips; away from heat; humidifier; misting little help; else mites. |
| too_little_light | Pouca luz / A planta está esticando e desacelerando porque não recebe luz suficiente. / Compare o crescimento novo com o antigo. Grandes espaços entre folhas e folhas novas pequenas e pálidas indicam pouca luz. / Leve a planta a um local mais claro, de preferência perto de uma janela com luz indireta. ; Gire o vaso a cada uma ou duas semanas para um crescimento uniforme. ; Faça a poda das hastes longas e sem folhas na primavera para estimular um crescimento mais cheio. / Combine a planta com a luz do ambiente ou use uma luz de cultivo. / Se a planta continuar piorando em local claro, veja a rega e as raízes. | Low light: stretching; brighter; turn; prune spring; grow light; else water, roots. |
| too_much_light | Muita luz direta (queimadura de sol) / O sol forte queima o tecido da folha e deixa manchas claras ou marrons. / O dano fica no lado voltado para a janela e está seco ou desbotado. / Afaste a planta da janela ou filtre a luz com uma cortina fina. ; Não corte folhas saudáveis. Remova só as muito queimadas. ; Aumente a luz aos poucos se quiser levá-la para mais sol. / Aumente a luz gradualmente, ao longo de uma ou duas semanas. / Se as folhas novas também queimarem, o local é intenso demais e a planta deve mudar de lugar. | Sunburn: window side; move or curtain; remove only badly burnt; raise light 1–2 weeks. |
| light_change | Mudança brusca de luz / Mudar para um local muito diferente faz a planta perder ou amarelar folhas enquanto se adapta. / A planta mudou há pouco de cômodo, de janela ou com a luz da estação? / Deixe-a no novo local e evite mudá-la de novo por algumas semanas. ; Mantenha a rega regular. ; Espere alguma perda de folhas durante a adaptação. / Mude as plantas aos poucos sempre que puder. / Se o declínio continuar após quatro a seis semanas, verifique as outras causas. | Light change: recent move; leave weeks; some loss; after 4–6 weeks other causes. |
| cold_draft | Dano por frio ou corrente de ar / O ar frio faz as células da folha colapsarem, deixando manchas escuras com aspecto molhado. / Verifique se a planta está encostada em vidro frio, perto de uma porta ou em corrente de ar. / Afaste-a de vidros frios e correntes de ar. ; Mantenha-a acima de cerca de 12 a 15 °C, a menos que goste de frio. ; Apare as folhas muito danificadas. / Mantenha plantas tropicais aquecidas e longe de janelas abertas no frio. / Se o caule ficar mole ou preto, trate como podridão do caule. | Cold: wet-looking dark patches; above 12–15 °C; soft/black stem: stem rot. |
| heat_stress | Estresse por calor / Temperaturas altas ressecam a planta e causam murcha e queimaduras. / Verifique se a planta está perto de um aquecedor, radiador ou peitoril muito quente. / Leve-a para um local mais fresco e sombreado. ; Verifique o solo e regue se estiver seco. ; Mantenha-a longe de saídas de ar quente. / Evite locais muito quentes e afaste as plantas das janelas no verão. / Se as folhas continuarem secas após a mudança, procure pragas e verifique as raízes. | Heat: near heater; cooler shade; water if dry; else pests, roots. |
| nitrogen_deficiency | Falta de nitrogênio / A planta está com pouco nitrogênio, então as folhas velhas ficam pálidas enquanto ela leva nutrientes aos brotos novos. / Procure folhas velhas amarelando por igual, crescimento lento e muito tempo sem adubo. / Use um adubo equilibrado para plantas de interior na metade da dose do rótulo. ; Adube só na fase de crescimento, geralmente primavera e verão. ; Não adube uma planta seca ou estressada. Regue primeiro. / Adube regularmente durante o crescimento, em dose suave. / Se o amarelamento continuar após duas adubações, verifique raízes, luz e rega. | Nitrogen: even yellowing old leaves; half dose in growth; water first; after two feeds check roots. |
| magnesium_deficiency | Falta de magnésio / As folhas velhas amarelam entre as nervuras, enquanto as nervuras continuam verdes. / Procure folhas velhas com nervuras verdes e amarelo entre elas. / Use um adubo equilibrado com micronutrientes, na metade da dose. ; Verifique se a rega e a drenagem estão normais. Raízes em mau estado não absorvem nutrientes. ; Não adicione sal de Epsom, a menos que saiba que o problema é o magnésio. / Use um adubo completo durante a fase de crescimento. / Se atingir muitas folhas rapidamente, verifique raízes e rega. | Magnesium: green veins; half dose micronutrients; no Epsom unless sure. |
| iron_deficiency | Falta de ferro / As folhas novas amarelam entre as nervuras verdes porque o ferro não está disponível para a planta. / Procure folhas novas com tecido amarelo e nervuras verdes. / Use um adubo com ferro quelatado na dose do rótulo. ; Verifique se o solo não está encharcado, pois raízes molhadas bloqueiam a absorção de ferro. ; Use água mais macia se a da torneira for muito dura. / Evite excesso de rega e água muito dura. / Se as folhas novas continuarem amarelas após corrigir rega e adubo, verifique as raízes. | Iron: new leaves; chelated iron label dose; not sodden; softer water. |
| fertiliser_burn | Queima por adubo / Adubo demais deixa sais que queimam as raízes e as bordas das folhas. / Procure uma crosta branca no solo e bordas marrons e secas logo após adubar. / Lave o vaso com bastante água, deixando escoar por completo, três ou quatro vezes. ; Pare de adubar por pelo menos dois meses. ; Retire a crosta da superfície e troque por substrato novo se estiver espessa. / Adube na metade da dose, só na fase de crescimento e em solo úmido. / Se as raízes parecerem escuras e moles após a lavagem, verifique danos nas raízes. | Fertiliser burn: flush 3–4 times; stop 2 months; half dose moist soil. |
| rootbound | Planta com raízes apertadas / As raízes encheram o vaso e não absorvem água e nutrientes suficientes. / Tire a planta do vaso. Um emaranhado denso de raízes dando voltas por fora indica que está apertada. / Passe a planta para um vaso um tamanho maior (2 a 5 cm mais largo) com substrato novo. ; Solte com cuidado as raízes externas antes de trocar de vaso. ; Regue bem depois e mantenha longe do sol forte por uma semana. / Troque de vaso a cada um ou dois anos, na primavera, conforme o crescimento. / Se a planta estiver mal após trocar de vaso, verifique podridão de raízes. | Root-bound: 2–5 cm wider; loosen; no strong sun a week; 1–2 years. |
| compacted_soil | Solo compactado / Solo velho ou pesado se compacta, e a água empoça ou passa direto pelas raízes. / Regue e observe. Se a água empoça no topo ou sai de uma vez por baixo, o solo está compactado. / Solte com cuidado a parte de cima do solo com um palito. ; Passe a planta para substrato novo e arejado, com perlita ou casca. ; Regue devagar, em etapas, para a água penetrar. / Renove o substrato a cada um ou dois anos. / Se a planta continuar murchando após trocar de vaso, verifique as raízes. | Compacted: loosen with stick; perlite/bark; water in stages; renew 1–2 years. |
| poor_drainage | Drenagem ruim / A água não consegue sair do vaso e as raízes ficam na água. / Verifique se o vaso tem furos de drenagem e se o pratinho está vazio. / Passe a planta para um vaso com furos ou mantenha-a no vaso de cultivo dentro de um cachepô. ; Use um substrato bem drenado. ; Esvazie a água do pratinho depois de regar. / Use sempre um vaso com furos de drenagem. / Se o solo cheirar mal ou a base estiver mole, verifique podridão de raízes. | Poor drainage: holes; grow pot in cover; smell/soft: rot. |
| mineral_crust | Crosta mineral no solo / Sais da água e do adubo se acumulam como uma crosta branca ou cinza. / Procure uma crosta dura branca ou cinza no solo ou na borda do vaso. / Raspe a crosta e troque os 2 cm de cima do solo. ; Lave o vaso com água até sair limpa. ; Use água mais macia, se puder. / Lave de vez em quando e evite excesso de adubo. / Se as pontas das folhas continuarem ficando marrons, passe a planta para substrato novo. | Crust: scrape, replace 2 cm; flush; repot if tips brown. |
| spider_mites | Ácaros-aranha / Ácaros minúsculos sugam a seiva, deixando pontinhos claros e teias finas. / Segure uma folha de papel branco sob uma folha e bata de leve. Pontinhos que se movem ou teias indicam ácaros. / Isole a planta das outras. ; Limpe as folhas, na frente e atrás, com pano úmido, ou lave a planta no chuveiro. ; Borrife uma solução de sabão neutro (algumas gotas de detergente suave em um litro de água), teste antes em uma folha e repita a cada 5 a 7 dias por algumas semanas. ; Aumente a umidade, pois os ácaros adoram ar seco. / Verifique o verso das folhas com regularidade e evite ar muito seco. / Se as teias aumentarem ou as folhas amarelarem e caírem rápido, continue o tratamento e mantenha a planta isolada. | Spider mites: paper tap; isolate; wipe/shower; neutral soap drops per litre, every 5–7 days; humidity. |
| mealybugs | Cochonilhas-farinhentas / Insetos pequenos e moles cobertos de penugem branca sugam a seiva, geralmente nas axilas das folhas. / Procure aglomerados brancos como algodão nas axilas das folhas e nos caules. / Isole a planta. ; Toque cada inseto com um cotonete embebido em álcool 70% (teste antes em uma folha). ; Limpe a planta com solução de sabão neutro e repita toda semana por várias semanas. / Inspecione plantas novas antes de colocá-las perto das outras. / Se chegarem às raízes (penugem branca no solo), troque de vaso e trate o solo. | Mealybugs: cotton tufts; 70% alcohol swab test; soap weekly; in roots repot. |
| scale | Cochonilhas de carapaça / Pequenos caroços duros em caules e folhas sugam a seiva e deixam resíduo pegajoso. / Procure caroços marrons ou bege ao longo de caules ou nervuras que saem com a unha. / Isole a planta. ; Raspe ou limpe as cochonilhas com um cotonete embebido em álcool 70%. ; Limpe a planta com solução de sabão neutro e repita toda semana por algumas semanas. / Verifique caules e o verso das folhas ao comprar ou trocar de vaso. / Se a planta continuar piorando, repita o tratamento por mais tempo e mantenha-a isolada. | Scale: nail lifts; 70% alcohol; soap weekly. |
| fungus_gnats | Mosquinhas-do-solo / Mosquinhas escuras e minúsculas botam ovos em solo constantemente úmido. / Observe mosquinhas escuras ao redor do solo, principalmente depois de regar. / Deixe secar os 3 a 5 cm de cima do solo entre as regas. ; Use armadilhas adesivas amarelas para pegar os adultos. ; Cubra o solo com uma fina camada de areia ou cascalho. / Evite manter o solo constantemente úmido. / Se as plantas também murcharem, verifique podridão de raízes. | Fungus gnats: dry 3–5 cm; yellow traps; sand/gravel. |
| thrips | Tripes / Insetos finos e minúsculos raspam as folhas e deixam riscos prateados e brotos deformados. / Bata de leve uma folha sobre papel branco. Os tripes parecem fiapos escuros minúsculos que se movem. / Isole a planta. ; Limpe as folhas e borrife solução de sabão neutro. ; Repita a cada 5 a 7 dias por várias semanas. / Inspecione plantas e flores novas antes de trazê-las para dentro. / Se os brotos novos continuarem deformados após várias semanas, continue o tratamento. | Thrips: silver streaks; paper; soap 5–7 days. |
| aphids | Pulgões / Insetos moles se agrupam nos brotos novos e sugam a seiva. / Olhe os brotos tenros e botões: pequenos grupos verdes, pretos ou marrons. / Lave a planta ou limpe os pulgões. ; Borrife solução de sabão neutro. ; Repita a cada poucos dias até sumirem. / Verifique regularmente os brotos novos e tenros. / Se voltarem rápido, isole a planta e continue o tratamento. | Aphids: shoots; rinse, soap, every few days. |
| whiteflies | Moscas-brancas / Pequenos insetos brancos voam quando a planta é perturbada. / Sacuda a planta de leve. Uma nuvem de moscas brancas minúsculas indica moscas-brancas. / Isole a planta. ; Use armadilhas adesivas amarelas para os adultos. ; Limpe o verso das folhas e borrife solução de sabão neutro a cada 5 a 7 dias. / Verifique o verso das folhas com regularidade. / Se a infestação persistir, repita os tratamentos por várias semanas. | Whiteflies: shake; traps; undersides soap 5–7 days. |
| chewing_pests | Pragas mastigadoras (lagartas, lesmas, besouros) / Pragas maiores fazem furos ou bordas esfiapadas nas folhas. / Procure sob as folhas e no solo, de preferência à noite, lagartas, lesmas, caracóis ou besouros. Rastros de baba são uma pista. / Retire as pragas à mão e leve-as para longe da planta. ; Verifique plantas próximas, principalmente as de fora ou recém-trazidas para dentro. ; Remova as folhas muito danificadas. / Verifique as plantas que levar para fora e inspecione-as antes de trazê-las de volta. / Se o dano continuar depois de remover as pragas visíveis, procure de novo à noite. | Chewing pests: night search, slime; hand remove; neighbours; night again. |
| powdery_mildew | Oídio / Um fungo forma uma camada branca em pó nas folhas. / O pó sai ao limpar e aparece na face de cima da folha. / Isole a planta. ; Remova as folhas muito atingidas. ; Melhore a circulação de ar e mantenha as folhas secas. ; Borrife 1 colher de chá de bicarbonato em um litro de água (teste em uma folha) ou use um produto indicado para oídio. / Dê espaço às plantas e evite molhar as folhas. / Se continuar voltando, trate por mais tempo e reduza a umidade. | Powdery mildew: wipes off; 1 tsp bicarbonate per litre test or labelled product. |
| fungal_leaf_spot | Manchas foliares por fungo / Fungos causam manchas marrons ou pretas, muitas vezes com anel mais escuro ou halo amarelo. / Veja se as manchas têm borda definida ou halo amarelo e aparecem após folhas molhadas. / Remova as folhas muito manchadas. ; Evite molhar as folhas e melhore a circulação de ar. ; Não regue à noite. / Regue no solo, não nas folhas. / Se as manchas passarem rápido para folhas novas, continue o tratamento e isole a planta. | Fungal spots: rings/halo; remove; no evening watering; water soil. |
| bacterial_leaf_spot | Manchas foliares bacterianas / Manchas angulares encharcadas com halo amarelo são sinal de infecção bacteriana. / Procure manchas com aspecto molhado ou gorduroso, limitadas pelas nervuras. / Remova as folhas atingidas e descarte-as, não no composto. ; Mantenha as folhas secas e lave as mãos e as ferramentas depois. ; Isole a planta. / Regue no solo e evite respingos. / Se se espalhar rápido, considere descartar a planta para proteger as outras. | Bacterial spots: angular; bin not compost; wash; consider discarding. |
| grey_mould | Mofo-cinzento (botrytis) / Um mofo cinza e felpudo cresce em tecido morto ou danificado, em ar úmido e parado. / Procure felpa cinza em flores, folhas mortas ou caules. / Remova as partes atingidas e descarte-as. ; Aumente a ventilação e reduza a umidade. ; Retire folhas e flores mortas com regularidade. / Limpe o material morto e dê ar à planta. / Se passar para caules saudáveis, isole a planta. | Grey mould: fuzz; remove; air; isolate if healthy stems. |
| rust | Ferrugem / Um fungo causa manchas em pó laranja ou cor de ferrugem, muitas vezes sob as folhas. / Esfregue de leve uma mancha. Pó laranja no dedo sugere ferrugem. / Remova as folhas atingidas. ; Mantenha as folhas secas e melhore a circulação de ar. ; Isole a planta. / Regue no solo e mantenha as folhas secas. / Se continuar se espalhando, continue tratando e isole a planta. | Rust: orange powder; remove; dry; isolate. |
| anthracnose | Antracnose / Uma doença fúngica que causa manchas escuras e fundas e secamento marrom a partir das pontas e bordas. / Procure manchas escuras levemente fundas com margem e um amarronzamento que avança a partir das bordas. / Remova as folhas atingidas. ; Mantenha as folhas secas e melhore a circulação de ar. ; Não deixe as plantas apertadas. / Evite molhar as folhas e dê espaço às plantas. / Se se espalhar, isole a planta. | Anthracnose: sunken spots; remove; don't crowd. |
| stem_rot | Podridão do caule / A base ou o caule fica mole e escuro, muitas vezes por condições úmidas e frias. / Pressione de leve a base do caule. Se estiver mole, molenga ou preta, está apodrecendo. / Corte acima da podridão, em tecido verde saudável, com tesoura limpa. ; Enraíze mudas saudáveis em água ou substrato novo, se puder. ; Descarte as partes podres e limpe o vaso antes de reutilizar. / Não regue demais e evite frio úmido. / Se a podridão chegar ao caule principal, a planta pode não sobreviver. Salve mudas. | Stem rot: cut above; root cuttings; may die. |
| sooty_mould | Fumagina / Uma película preta cresce na secreção pegajosa deixada por insetos sugadores de seiva. / Limpe uma folha com pano úmido. Se a película preta sair e a folha estiver pegajosa, é fumagina. / Limpe a película com um pano úmido. ; Procure as pragas que produziram a secreção, como pulgões, cochonilhas ou cochonilhas-farinhentas, e trate-as. ; Mantenha as folhas limpas. / Trate primeiro as pragas. O mofo vem atrás delas. / Se a película voltar, ainda há pragas. | Sooty mould: wipes; treat aphids, scale, mealybugs first. |
| old_leaf_drop | Queda normal de folhas velhas / As plantas soltam as folhas mais velhas com o tempo. / São só uma ou duas folhas de baixo, enquanto o resto da planta está saudável? / Nenhuma ação é necessária. Retire as folhas caídas para manter tudo limpo. ; Mantenha sua rotina de cuidados. / Nada a prevenir. Faz parte do crescimento. / Se muitas folhas caírem de uma vez, verifique a rega e a luz. | Old leaf drop: one or two; nothing; many: water, light. |
| dormancy | Dormência de inverno / Muitas plantas desaceleram ou param de crescer quando os dias são curtos e frios. / É inverno e a planta está saudável no mais? / Regue com menos frequência e pare de adubar. ; Mantenha a planta no local mais claro. ; Retome os cuidados normais na primavera. / Reduza a rega e a adubação na estação fria. / Se as folhas amarelarem ou amolecerem, verifique excesso de rega. | Winter rest: water less, no feed; spring resume. |
| repot_shock | Choque da troca de vaso / Raízes perturbadas levam algumas semanas para se recuperar, e as folhas podem cair ou murchar. / A planta teve o vaso trocado no último mês? / Mantenha o solo levemente úmido, não molhado. ; Mantenha a planta longe do sol direto por duas semanas. ; Não adube por cerca de um mês. / Trate as raízes com cuidado e troque de vaso na fase de crescimento. / Se continuar piorando após seis semanas, verifique podridão de raízes. | Repot shock: lightly moist; no sun 2 weeks; no feed a month; 6 weeks: rot. |
| settling_in | Adaptação após a compra / Um novo lar significa luz, umidade e temperatura diferentes, então as plantas costumam perder ou amarelar algumas folhas. / A planta foi comprada ou mudada nas últimas semanas? / Coloque-a em um local estável com a luz adequada e deixe-a em paz. ; Regue só quando o solo estiver seco. ; Evite trocar de vaso ou adubar por algumas semanas. / Dê às plantas novas um local estável e algumas semanas para se adaptar. / Se o declínio continuar depois de um mês, verifique pragas e rega. | Settling in: stable spot; water when dry; past a month: pests, water. |
| flower_fade | Murcha natural das flores / As flores murcham e ficam marrons quando terminam, o que é natural. / A planta terminou de florescer há pouco? / Remova as flores murchas e as hastes florais. ; Mantenha sua rotina de cuidados. ; Algumas plantas descansam um pouco depois de florescer. / Nada a prevenir. / Se as folhas também amarelarem ou caírem, verifique a rega e a luz. | Flower fade: remove spent; usual care; rest. |

## Plant names (94 of 107, read against the Latin name, none flagged)

Avenca = Adiantum, Aglaonema = Aglaonema commutatum, Alocásia-amazônica = Alocasia amazonica, Alocásia-zebrina = Alocasia zebrina, Babosa = Aloe vera, Antúrio = Anthurium andraeanum, Aspargo-pluma = Asparagus setaceus, Aspidistra = Aspidistra elatior, Ninho-de-pássaro = Asplenium nidus, Pata-de-elefante = Beaucarnea recurvata, Begônia-maculata = Begonia maculata, Begônia-rex = Begonia rex, Caládio = Caladium bicolor, Calatéia = Calathea lancifolia, Calatéia-pavão = Calathea makoyana, Calatéia-orbifolia = Calathea orbifolia, Palmeira-camedórea = Chamaedorea elegans, Clorofito = Chlorophytum comosum, Clívia = Clivia miniata, Cróton = Codiaeum variegatum, Coleus = Coleus scutellarioides, Taro = Colocasia esculenta, Cordiline = Cordyline fruticosa, Árvore-de-jade = Crassula ovata, Ciclame = Cyclamen persicum, Capim-limão = Cymbopogon citratus, Comigo-ninguém-pode = Dieffenbachia seguine, Pau-d'água = Dracaena fragrans, Dracena-de-madagascar = Dracaena marginata, Espada-de-são-jorge = Dracaena trifasciata, Palmeira-areca = Dypsis lutescens, Echeveria = Echeveria elegans, Cadeira-de-sogra = Echinocactus grusonii, Jiboia = Epipremnum aureum, Coroa-de-cristo = Euphorbia milii, Aralia-do-japão = Fatsia japonica, Fícus-benjamina = Ficus benjamina, Falsa-seringueira = Ficus elastica, Fícus-lira = Ficus lyrata, Fícus-microcarpa = Ficus microcarpa, Fitônia = Fittonia albivenis, Gardênia = Gardenia jasminoides, Língua-de-boi = Gasteria, Haworthia = Haworthia fasciata, Hera = Hedera helix, Hibisco = Hibiscus rosa-sinensis, Palmeira-kentia = Howea forsteriana, Flor-de-cera = Hoya carnosa, Hortênsia = Hydrangea macrophylla, Confete = Hypoestes phyllostachya, Beijo-de-frade = Impatiens walleriana, Kalanchoe = Kalanchoe blossfeldiana, Mãe-de-milhares = Kalanchoe daigremontiana, Lavanda = Lavandula angustifolia, Pedras-vivas = Lithops, Mamilária = Mammillaria, Maranta = Maranta leuconeura, Hortelã = Mentha spicata, Costela-de-adão = Monstera deliciosa, Samambaia-de-boston = Nephrolepis exaltata, Manjericão = Ocimum basilicum, Orelha-de-coelho = Opuntia microdasys, Orégano = Origanum vulgare, Trevo-roxo = Oxalis triangularis, Monguba = Pachira aquatica, Gerânio = Pelargonium, Peperômia-melancia = Peperomia argyreia, Peperômia = Peperomia obtusifolia, Salsa = Petroselinum crispum, Orquídea-borboleta = Phalaenopsis, Guaimbê = Philodendron bipinnatifidum, Tamareira-anã = Phoenix roebelenii, Pilea = Pilea peperomioides, Chifre-de-veado = Platycerium bifurcatum, Incenso = Plectranthus, Mini monstera = Rhaphidophora tetrasperma, Palmeira-ráfis = Rhapis excelsa, Ripsális = Rhipsalis, Alecrim = Rosmarinus officinalis, Violeta-africana = Saintpaulia ionantha, Sálvia = Salvia officinalis, Cheflera = Schefflera actinophylla, Cheflera = Schefflera arboricola, Cacto-de-natal = Schlumbergera truncata, Rabo-de-burro = Sedum morganianum, Colar-de-pérolas = Senecio rowleyanus, Lírio-da-paz = Spathiphyllum wallisii, Ave-do-paraíso = Strelitzia reginae, Singônio = Syngonium podophyllum, Tomilho = Thymus vulgaris, Moisés-no-berço = Tradescantia spathacea, Trapoeraba-zebrina = Tradescantia zebrina, Iúca = Yucca elephantipes, Zamioculca = Zamioculcas zamiifolia

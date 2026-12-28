# Portuguese back-translation (28 Dec 2026)

Read one string at a time by the assistant, no agents and no translation service. Back-translation written from the Portuguese, then compared with the English.
An AI checking AI translations: not a native-speaker review.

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

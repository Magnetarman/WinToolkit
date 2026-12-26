# culture="it-IT"
ConvertFrom-StringData -StringData @'

# BEGIN language translations
# -- Informational — status, progress, notes

language.aiTranslated = false
language.code = it-IT
language.name = Italian
language.nativeName = Italiano

# END language translations


# BEGIN menu translations
# -- Informational — status, progress, notes

menu.back = Torna al menu precedente
menu.changeLanguage = Cambia lingua
menu.choice = Selezione
menu.chooseLanguage = Scegli una lingua
menu.closing = Chiusura in corso...
menu.exitSection = Uscita
menu.exitToolkit = Esci dal Toolkit
menu.invalidSelection = Nessuna selezione valida. Riprova.
menu.language = Lingua
menu.languageChanged = Lingua cambiata in {0}.
menu.main = Menu Principale
menu.multiPrompt = Inserisci uno o più numeri (es: 2 3 4 oppure 2,3,4) per eseguire le operazioni in sequenza
menu.multiPromptShort = Inserisci uno o più numeri
menu.noLanguages = Nessun file lingua trovato.
menu.pressEnter = Premi INVIO per tornare al menu...
menu.startedInteractive = WinToolkit avviato in modalità interattiva
menu.support = Per supporto: Github.com/Magnetarman

# END menu translations


# BEGIN system translations
# -- Informational — status, progress, notes

system.architecture = Architettura
system.bitlockerStatus = Stato Bitlocker
system.computerName = Nome PC
system.disk = Disco
system.edition = Edizione
system.free = Libero
system.infoTitle = INFORMAZIONI DI SISTEMA
system.version = Versione

# END system translations


# BEGIN bitlocker translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

bitlocker.status.notConfigured = Non configurato

# -- Informational — status, progress, notes

bitlocker.status.decrypting = Decrittografia in corso
bitlocker.status.encrypting = Crittografia in corso
bitlocker.status.off = Disattivato
bitlocker.status.on = Attivato
bitlocker.status.suspended = Sospeso
bitlocker.status.unknown = Sconosciuto

# END bitlocker translations


# BEGIN confirm translations
# -- Informational — status, progress, notes

confirm.profile.sure = Sei proprio sicuro?

# -- Warning — warnings, cautions, recoverable issues

confirm.profile.accept = Sì, accetto l'eliminazione definitiva degli account locali e dei dati dei profili
confirm.profile.warn1 = ATTENZIONE: questa opzione elimina definitivamente i profili utenti di Windows e gli account locali idonei, inclusi gli account i cui profili sono già stati eliminati. Sono esclusi l'utente corrente, gli account predefiniti o di sistema e gli utenti attivi.
confirm.profile.warn2 = Gli account locali eliminati e i dati contenuti nei profili eliminati saranno irrecuperabili.
confirm.profile.yes = Sì, elimina gli account locali e i profili utenti

# END confirm translations


# BEGIN run translations
# -- Informational — status, progress, notes

run.sequence = Esecuzione sequenziale di {0} operazioni...
run.start = Avvio: {0}

# -- Warning — warnings, cautions, recoverable issues

run.cancelled = Operazione annullata. Ritorno al menu principale.

# -- Error — errors, failures, critical issues

run.error = Errore durante {0}: {1}

# END run translations


# BEGIN summary translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

summary.changed = Modificato
summary.completed = Completato
summary.succeeded = Riuscito

# -- Informational — status, progress, notes

summary.detail = Dettaglio
summary.operation = Operazione
summary.skipped = Saltato
summary.status = Stato
summary.title = Riepilogo Esecuzione

# -- Error — errors, failures, critical issues

summary.error = Errore
summary.failed = Fallito

# END summary translations


# BEGIN reboot translations
# -- Informational — status, progress, notes

reboot.countdown = Riavvio sistema in
reboot.reminder = Ricorda di riavviare il sistema manualmente per completare le operazioni.
reboot.required = È necessario un riavvio per completare le operazioni.

# END reboot translations


# BEGIN gui translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

gui.complete = Completa

# -- Informational — status, progress, notes

gui.allExecuted = Tutti gli script sono stati eseguiti.
gui.architecture = Architettura: 
gui.availableFunctions = Funzioni disponibili
gui.bitlockerStatus = Stato Bitlocker: 
gui.disk = Disco: 
gui.diskFreeFormat = {0}% libero ({1} GB / {2} GB)
gui.executeScripts = Esegui script
gui.initialized = WinToolkit GUI inizializzato correttamente.
gui.instructions = Seleziona uno o più script e premi 'Esegui script'.
gui.languageLabel = Lingua
gui.limited = Limitata
gui.noneSelected = Nessuno script selezionato.
gui.outputLogs = Output e log
gui.pcName = Nome PC: 
gui.ram = RAM: 
gui.rebootPrompt = Il sistema richiede un riavvio per completare le operazioni. Riavviare ora?
gui.rebootTitle = Riavvio Richiesto
gui.scriptFeatures = Funzionalità script: 
gui.systemInfo = Informazioni di sistema
gui.unsupported = Non supportata
gui.version = Versione: 
gui.windowsEdition = Edizione Windows: 

# -- Error — errors, failures, critical issues

gui.sendErrorLogs = Invia log errori

# END gui translations


# BEGIN category translations
# -- Informational — status, progress, notes

category.driverGaming = Driver & Gaming
category.office = Office
category.support = Supporto
category.windows = Windows

# END category translations


# BEGIN script translations
# -- Informational — status, progress, notes

script.AutoVideoDriverInstall = Auto Install Driver Video [Nvidia-AMD]
script.DisableBitlocker = Disabilita Bitlocker
script.GamingToolkit = Gaming Toolkit
script.Install-Office = Installa Office Basic
script.OutlookRepair = Ripara Outlook Classic
script.Repair-Office = Ripara Office
script.Uninstall-Office = Rimuovi Office
script.VideoDriverReinstall = Reinstalla Driver Video
script.WinBackupDriver = Backup Driver PC
script.WinCleaner = Pulizia File Temporanei
script.WinDebloat = System Debloat & Ottimizzazione
script.WinExportLog = Esporta Log WinToolkit
script.WinReinstallStore = Winget/WinStore Reset
script.WinRepairToolkit = Riparazione Windows
script.WinUpdateReset = Reset Windows Update

# -- Warning — warnings, cautions, recoverable issues

script.WinDeleteUserProfiles = Elimina gli account Windows, i profili utenti e le cartelle residue

# END script translations


# BEGIN sourceText translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

sourceText.completed = Completato
sourceText.configured = configurato
sourceText.created = creato
sourceText.deleted = eliminata
sourceText.downloaded = scaricato
sourceText.enabled = attivato
sourceText.operationCompleted = Operazione completata!
sourceText.removed = Rimosso
sourceText.restored = ripristinate

# -- Informational — status, progress, notes

sourceText.applyingUnwrapping = Applicazione de-incapsulamento.
sourceText.automaticRestart = Riavvio automatico
sourceText.compilerPs1PipelineExecutedWithCode = Pipeline compiler.ps1 eseguita con codice
sourceText.coreScriptContentIsEmptyAfterLoadingAttempts = Core Script content è vuoto dopo i tentativi di caricamento.
sourceText.detected = rilevata
sourceText.detectedInternalFunctionIn = Rilevata funzione interna in
sourceText.download = scaricare
sourceText.in = tra
sourceText.moduleProcessed = Modulo processato
sourceText.modules = moduli
sourceText.operation = operazione
sourceText.pendingOperations = operazioni pendenti
sourceText.pressAnyKeyToExit = Premere un tasto per uscire
sourceText.pressAnyKeyToExit2 = Premi un tasto per uscire.
sourceText.readingSourceTemplate = Lettura template originario
sourceText.removal = Rimozione
sourceText.savingStandaloneExecutable = Salvataggio eseguibile stand-alone
sourceText.sources = sorgenti
sourceText.starting = Avvio
sourceText.startingAggregation = Inizio aggregazione
sourceText.startingSafeMinificationThroughThePowershellTokenizer = Avvio minificazione sicura via tokenizer PowerShell.
sourceText.startingWintoolkitBuildProcess = Avvio processo di build WinToolkit.
sourceText.stopped = arrestato
sourceText.summary = Riepilogo
sourceText.summaryBuildDashboard = BUILD DASHBOARD RIEPILOGATIVA
sourceText.systemRestart = Riavvio del sistema
sourceText.version = Versione

# -- Warning — warnings, cautions, recoverable issues

sourceText.cancelled = annullata
sourceText.notFound = non trovato
sourceText.warning = Avviso

# -- Error — errors, failures, critical issues

sourceText.criticalError = Errore critico
sourceText.failed = fallito
sourceText.initializationError = Errore di inzializzazione
sourceText.iOErrorWhileAggregatingModule = Errore I/O aggregando il modulo
sourceText.iOErrorWhileReadingSourceFiles = Errore I/O durante la lettura dei file sorgente
sourceText.unexpectedError = Errore imprevisto
sourceText.unexpectedErrorDuringMinification = Errore imprevisto durante la minificazione
sourceText.unknownError = Errore sconosciuto

# END sourceText translations


# BEGIN verb translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

verb.complete = Complete

# -- Informational — status, progress, notes

verb.active = Active
verb.backup = Backup
verb.block = Block
verb.check = Check
verb.clean = Clean
verb.compress = Compress
verb.configure = Configure
verb.copy = Copy
verb.create = Create
verb.delete = Delete
verb.detect = Detect
verb.disable = Disable
verb.download = Download
verb.enable = Enable
verb.export = Export
verb.extract = Extract
verb.found = Found
verb.inactive = Inactive
verb.inProgress = In progress
verb.install = Install
verb.move = Move
verb.note = Note
verb.notRequired = Not required
verb.operational = Operational
verb.prepare = Prepare
verb.present = Present
verb.reenable = Re-enable
verb.reinstall = Reinstall
verb.remove = Remove
verb.repair = Repair
verb.required = Required
verb.reset = Reset
verb.restart = Restart
verb.restore = Restore
verb.run = Run
verb.search = Search
verb.skip = Skip
verb.start = Start
verb.stop = Stop
verb.tip = Tip
verb.uninstall = Uninstall
verb.update = Update
verb.wait = Wait

# -- Warning — warnings, cautions, recoverable issues

verb.cancel = Cancel
verb.notFound = Not found
verb.notPresent = Not present
verb.warning = Warning

# -- Error — errors, failures, critical issues

verb.fail = Fail

# END verb translations


# BEGIN noun translations
# -- Informational — status, progress, notes

noun.archive = Archive
noun.attempt = Attempt
noun.cache = Cache
noun.change = Change
noun.code = Code
noun.component = Component
noun.computer = Computer
noun.directory = Directory
noun.disk = Disk
noun.driver = Driver
noun.exitCode = Exit code
noun.file = File
noun.folder = Folder
noun.font = Font
noun.gpu = GPU
noun.icon = Icon
noun.log = Log
noun.operation = Operation
noun.package = Package
noun.pendingOperation = Pending operation
noun.policy = Policy
noun.profile = Profile
noun.registry = Registry
noun.registryKey = Registry key
noun.script = Script
noun.service = Service
noun.shortcut = Shortcut
noun.status = Status
noun.summary = Summary
noun.system = System
noun.task = Task
noun.tool = Tool
noun.update = Update
noun.user = User
noun.version = Version
noun.videoDriver = Video driver
noun.window = Window

# -- Error — errors, failures, critical issues

noun.exception = Exception

# END noun translations


# BEGIN toolText translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

toolText.0DeletedCaches = {0} cache eliminate.
toolText.0ItemsNotRemovedMayBeBlockedByOpenSessionsOrHandles = {0} elementi non rimossi potrebbero essere bloccati da sessioni o handle aperti.
toolText.0OfficeFoldersRemoved = {0} cartelle Office rimosse.
toolText.0OfficeLinksRemoved = {0} collegamenti Office rimossi.
toolText.0OfficeRegistryKeysRemoved = {0} chiavi registro Office rimosse.
toolText.0OfficeTasksRemoved = {0} attività Office rimosse.
toolText.0Service1ConfiguredAs2 = {0} Servizio {1} configurato come {2}.
toolText.0Service1Restored = {0} Servizio {1} ripristinato.
toolText.0Service1StartedSuccessfully = {0} Servizio {1}: avviato correttamente.
toolText.archiveSavedToDesktop = Archivio salvato sul desktop.
toolText.attemptingFullRepairOnlineAsAFallback = Tentativo riparazione completa (online) come fallback.
toolText.autostart0RemovedFromRegistry = Avvio automatico '{0}' rimosso dal registro.
toolText.autostartLink0Removed = Collegamento avvio automatico '{0}' rimosso.
toolText.autoVideoDriverInstallFinished = Auto Video Driver Install terminato.
toolText.batchSwitchToNormalModeBatCreatedOnDesktop = Batch 'Switch to Normal Mode.bat' creato sul Desktop.
toolText.cleaningCompleted = Pulizia completata.
toolText.cleanupFailed01 = Pulizia non riuscita: {0} - {1}.
toolText.clientsInstalled = Client installati.
toolText.cimProfileRemoved0 = Profilo CIM rimosso: {0}.
toolText.cimRemoveFailed01 = Rimozione CIM non riuscita: {0} - {1}.
toolText.cimProfileDetectionFailed0 = Rilevazione profili tramite CIM non riuscita: {0}.
toolText.completed = COMPLETED
toolText.completedProfile01 = PROFILO COMPLETATO - {0} - {1:hh\:mm\:ss}
toolText.completedResidualFolder01 = CARTELLA RESIDUO COMPLETATA - {0} - {1}
toolText.compressionCompleted0MbReduction1 = Compressione completata: {0} MB (Riduzione: {1}%).
toolText.couldNotEnumerateRegistryProfileList0 = Impossibile enumerare il ProfileList del registro: {0}.
toolText.criteriaRemoved = Criteri eliminati.
toolText.debloatOperationsCompleted = Operazioni di debloat completate.
toolText.decryptionStartedCompletedSuccessfully = Decrittazione avviata/completata con successo.
toolText.directory0PartiallyDeleted = Directory {0} parzialmente eliminata.
toolText.directRemovalCompleted = Rimozione diretta completata.
toolText.directxDownloaded = DirectX scaricato.
toolText.directxInstallation = Installazione DirectX.
toolText.driverBackupCompletedSuccessfully = Backup driver completato con successo!
toolText.driverBackupToolkitFinished = Driver Backup Toolkit terminato.
toolText.excludedProfileBecauseSidMatchesCurrentUser0 = Profilo escluso perché il SID corrisponde all'utente corrente: {0} ({1}).
toolText.exportCompleted0Driver1Mb = Esportazione completata: {0} driver ({1} MB).
toolText.extractionCompleted = Estrazione completata.
toolText.failedToRemoveRegistryEntryForSid01 = Impossibile rimuovere la voce del registro per SID: {0} - {1}.
toolText.gameClientInstallation = Installazione client di gioco.
toolText.gamingToolkitCompleted = Gaming Toolkit completato!
toolText.getHelpCompletedSuccessfully = Get Help completato con successo.
toolText.installationCompleted = Installazione completata.
toolText.installed0 = Installato: {0}
toolText.installingBattleNet = Installazione Battle.net.
toolText.logsCompressedSuccessfullySavedFile0OnDesktop = Log compressi con successo! File salvato: '{0}' sul Desktop.
toolText.microsoftStoreReinstalledVia0 = Microsoft Store reinstallato tramite {0}.
toolText.microsoftStoreRestoredViaEmergencyMethod = Microsoft Store ripristinato tramite metodo di emergenza.
toolText.microsoftStoreSuccessfullyRestored = Microsoft Store ripristinato correttamente.
toolText.netframeworkEnabled = NetFramework abilitato.
toolText.netframeworkFeatureEnabled0 = Feature NetFramework abilitata: {0}.
toolText.noRemovableRegisteredProfilesFound = Nessun profilo registrato rimovibile trovato.
toolText.noRemovableResidualFolderFoundInCUsers = Nessuna cartella residua rimovibile trovata in C:\\Users.
toolText.officeclicktorunExeNotFoundOfficeMayNotBeInstalled = OfficeClickToRun.exe non trovato. Office potrebbe non essere installato.
toolText.scanpstNotFoundOutlookClassicMaybeNotInstalled = SCANPST.EXE non trovato nei percorsi standard. Outlook Classic potrebbe non essere installato.
toolText.outlookAlreadyRunningAttached = Outlook già in esecuzione: aggancio all'istanza attiva.
toolText.outlookNotRunningStartingCom = Outlook non in esecuzione: avvio nuova istanza COM in background...
toolText.outlookComInstanceCreated = Istanza COM di Outlook creata con successo.
toolText.cannotCreateOutlookCom0 = Impossibile creare l'oggetto COM di Outlook: {0}
toolText.cloudAccountCleaningDeletedItems = Account cloud (Exchange/IMAP): pulizia cache locale.
toolText.cannotAccessDeletedItems0 = Impossibile accedere alla cartella 'Posta Eliminata': {0}
toolText.deletedItemsFolderUnavailable = Cartella 'Posta Eliminata' non disponibile, salto.
toolText.cannotEnumerateDeletedItems0 = Impossibile enumerare gli elementi di 'Posta Eliminata': {0}
toolText.deletedItemsAlreadyEmpty = 'Posta Eliminata' già vuota.
toolText.found0ItemsToRemove = Trovati {0} elementi da rimuovere definitivamente.
toolText.cannotDeleteItem01 = Impossibile eliminare l'elemento {0}: {1}
toolText.deletedItemsCleanupComplete = Pulizia di 'Posta Eliminata' completata.
toolText.criticalErrorCloudCleanup0 = Errore critico durante la pulizia cloud: {0}
toolText.localArchiveConservativeApproach = Archivio locale (POP3/PST): approccio conservativo attivato.
toolText.cannotGetPstPath = Impossibile ottenere il percorso del file PST dallo store.
toolText.emptyPstPathSkipping = Percorso PST vuoto, salto per sicurezza.
toolText.pstFileNotFound0 = File PST non trovato sul disco: {0}
toolText.nonPstExtensionSkipping0 = Estensione non PST rilevata ({0}): salto per evitare falsi positivi.
toolText.pstFileFound0 = File PST individuato: {0}
toolText.startingScanpstFor0 = Avvio SCANPST.EXE per il file: {0}
toolText.scanpstGuiManualStartRequired = NOTA: la finestra di SCANPST si apre e richiede il clic manuale sul pulsante "Avvia".
toolText.scanpstStarted0 = SCANPST.EXE avviato (PID {0}).
toolText.waitForRepairToFinish = Attendere il termine della riparazione prima di chiudere lo script.
toolText.cannotStartScanpst0 = Impossibile avviare SCANPST.EXE: {0}
toolText.errorManagingPst0 = Errore durante la gestione dell'archivio PST: {0}
toolText.startingOutlookRepair = Avvio riparazione Outlook Classic.
toolText.outlookCacheCleanup = Pulizia cache Outlook.
toolText.searchingScanpst = [1/5] Ricerca di SCANPST.EXE...
toolText.connectingToOutlookCom = [2/5] Connessione a Outlook (COM)...
toolText.cannotProceedWithoutOutlookCom = Impossibile proseguire senza un oggetto COM di Outlook valido.
toolText.retrievingMapiNamespace = [3/5] Recupero del Namespace MAPI...
toolText.mapiNamespaceRetrieved = Namespace MAPI ottenuto con successo.
toolText.cannotRetrieveMapiNamespace0 = Impossibile ottenere il Namespace MAPI: {0}
toolText.scanningConfiguredStores = [4-5/5] Scansione degli Store configurati...
toolText.cannotAccessStoresCollection0 = Impossibile accedere alla raccolta Stores: {0}
toolText.configuredStoresInProfile0 = Store configurati nel profilo corrente: {0}
toolText.cannotAccessStore0Skipping = Impossibile accedere allo store {0}, salto.
toolText.store01ExchangeStoreType2 = --- Store [{0}]: {1} | ExchangeStoreType={2} ---
toolText.releasingComObjects = [5/5] Rilascio oggetti COM e chiusura...
toolText.outlookRepairCompleted = Riparazione Outlook completata!
toolText.criticalErrorRepairingOutlook = Errore critico nella riparazione di Outlook.
toolText.outlookRepairFinished = Outlook Repair terminato.
toolText.outlookRepairSessionEnded = Sessione OutlookRepair terminata.
toolText.scanpstFound0 = SCANPST.EXE trovato: {0}
toolText.imapCacheOptimization = Ottimizzazione cache IMAP (ultimi 6 mesi).
toolText.imapCacheSetTo6Months = Cache IMAP limitata agli ultimi 6 mesi. I messaggi più vecchi vengono scaricati su richiesta.
toolText.imapCacheRegistryFailed0 = Impossibile applicare l'impostazione cache IMAP: {0}
toolText.imapCacheRestartOutlook = Riavviare Outlook per applicare la modifica della cache.
toolText.officeInstallFinished = Office Install terminato.
toolText.officeRemovalComplete = Rimozione Office completata!
toolText.officeRepairComplete = Riparazione Office completata!
toolText.officeRepairFinished = Office Repair terminato.
toolText.officeUninstallFinished = Office Uninstall terminato.
toolText.operationCompleted = Operazione completata.
toolText.operationsCompletedSuccessfully0 = Operazioni completate con successo: {0}.
toolText.planActivated = Piano attivato.
toolText.planCreated = Piano creato.
toolText.registeredProfilesRemoved0 = Profili registrati rimossi: {0}
toolText.localAccountsSelectedForAutomaticRemoval0 = Account locali selezionati per la rimozione automatica: {0}
toolText.localAccountRemoved01 = Account locale rimosso: {0} ({1}).
toolText.localAccountRemovalFailed01 = Impossibile rimuovere l'account locale {0}: {1}
toolText.localAccountStillExists0 = L'account locale esiste ancora dopo l'eliminazione: {0}
toolText.localAccountProtected0 = L'account locale {0} è protetto o in uso; eliminazione ignorata.
toolText.localAccountsRemoved0 = Account locali rimossi: {0}
toolText.reinstalled0 = Reinstallato: {0}.
toolText.reinstallingXboxGameBarApp = Reinstallazione Xbox Game Bar & App.
toolText.removalNotCompleted = Rimozione non completata.
toolText.removed0 = Rimosso: {0}
toolText.removed02 = Rimosso: {0}.
toolText.repairCompletedSuccessfully = Riparazione completata con successo!
toolText.registryEntryRemovedForSid01 = Voce del registro rimossa per SID: {0} ({1}).
toolText.residualFoldersRemoved0 = Cartelle residue rimosse: {0}
toolText.restartRecommendedToCompleteCleanupOfUnremovedProfiles = Riavvio consigliato per completare la pulizia dei profili non rimossi.
toolText.runtimesCompleted = Runtime completati.
toolText.safeModeConfiguredForNextBoot = Modalità provvisoria configurata per il prossimo avvio.
toolText.service0OptimizedSuccessfully = Servizio {0} ottimizzato correttamente.
toolText.serviceOptimization01 = Ottimizzazione servizio: {0} ({1}).
toolText.setupComplete = Configurazione completata.
toolText.stableDriverDownloadedToDesktop0 = Driver stabile scaricato sul desktop: {0}
toolText.startingOfficeBasicInstallation = Avvio installazione Office Basic.
toolText.systemOptimizedForGaming = Sistema ottimizzato per il gaming.
toolText.taskEnabled0 = Task abilitato: {0}.
toolText.telemetryAndPrivacyOfficeDisabled = Telemetria e Privacy Office disabilitate.
toolText.unableToActivatePlan = Impossibile attivare piano.
toolText.unableToCompletelyDelete0FileInUse = Impossibile eliminare completamente {0} - file in uso.
toolText.unigetUiInstallationFinishedWithCode0 = Installazione UniGet UI terminata con codice: {0}.
toolText.unigetUiInstalled = UniGet UI installato.
toolText.unigetUiInstalledSuccessfully = UniGet UI installato correttamente.
toolText.updatedCriteria = Criteri aggiornati.
toolText.updatedGroupPolicy = Criteri di gruppo aggiornati.
toolText.updatedSources = Sorgenti aggiornate.
toolText.versionDetected0 = Versione rilevata: {0}.
toolText.videoDriverReinstallFinished = Video Driver Reinstall terminato.
toolText.windowsUpdateHasBeenRestoredToDefaultValues = Windows Update è stato RIPRISTINATO ai valori predefiniti!
toolText.wingetAvailable = Winget disponibile.
toolText.wingetRestoredAndOperational = Winget ripristinato e operativo.
toolText.xboxReinstalled = Xbox reinstallati.

# -- Informational — status, progress, notes

toolText.01Starting2 = [{0}/{1}] Avvio {2}.
toolText.01Status2 = {0} {1} - Stato: {2}
toolText.0Code1 = {0}: codice {1}.
toolText.0Reverting1To2 = {0} Ripristino {1} a {2}.
toolText.0Service1StartingOrDelayed = {0} Servizio {1}: avvio in corso o ritardato.
toolText.0Service1Stopped = {0} Servizio {1} arrestato.
toolText.0ServiceProcessing1 = {0} Elaborazione servizio: {1}.
toolText.0V1 = {0} v{1}
toolText.alertsGenerated0 = Avvisi generati: {0}.
toolText.attemptedVia0 = Tentativo tramite: {0}.
toolText.autostartCleaner = Pulizia avvio automatico.
toolText.autovideodriverinstallSessionEnded = AutoVideoDriverInstall sessione terminata.
toolText.battleNetProcessDidNotStartProperly = Battle.net: processo non avviato correttamente.
toolText.blockingAutomaticDriversFromWindowsUpdate = Blocco driver automatici da Windows Update.
toolText.chkdskCommandSentRebootToPerformDeepDiskRepair = Comando chkdsk inviato. Riavvia per eseguire la riparazione profonda del disco.
toolText.cleanupGpcacheCacheAndWsusSettings = Pulizia cache GPCache e impostazioni WSUS.
toolText.createBackupAndLogDirectories = Directory backup e log create.
toolText.dduExtractedToDesktop = DDU estratto sul Desktop.
toolText.decryptionInProgressInBackground = Decrittazione in corso in background.
toolText.deletingLocalPolicies = Eliminazione criteri locali.
toolText.directories01 = Directory ({0}/{1})
toolText.directxProcessDidNotStartCorrectly = DirectX: processo non avviato correttamente.
toolText.disablebitlockerSessionEnded = DisableBitlocker sessione terminata.
toolText.doNotDisturbActive = Non disturbare attivo.
toolText.driverWuLockSet = Blocco WU driver impostato.
toolText.elimination0 = Eliminazione {0}
toolText.emergencyAttemptViaAppxmanifest = Tentativo di emergenza tramite AppXManifest.
toolText.energyProfileConfiguration = Configurazione profilo energetico.
toolText.excludedProfile01 = Profilo escluso: {0} ({1}).
toolText.existingPlanFound = Piano esistente trovato.
toolText.extractingDduToDesktop = Estrazione DDU sul Desktop.
toolText.finalCleaning = Pulizia finale.
toolText.found0OfficePackages = Trovati {0} pacchetti Office.
toolText.getHelpStartedTheRemovalInAnExternalWindowWaitingForCompletion = Get Help ha avviato la rimozione in una finestra esterna. Attesa completamento...
toolText.gpuDetected0 = GPU rilevata: {0}.
toolText.gpuNotDetectedOnlyDduWillBePlacedOnTheDesktop = GPU non rilevata: solo DDU verrà posizionato sul Desktop.
toolText.inProgress0Seconds = In corso... ({0} secondi)
toolText.inSafeModeRunDduToCleanTheDriversThenReinstallWithTheDesktopInstallerFinallyUseBatchToRetu = In Safe Mode: esegui DDU per pulire i driver, poi reinstalla con l'installer sul Desktop. Infine usa il batch per tornare alla modalità normale.
toolText.installOfficeSessionEnded = Install-Office sessione terminata.
toolText.intelGpuDownloadDriversManuallyFromIntelIfNecessary = GPU Intel: scarica driver manualmente da Intel se necessario.
toolText.location0 = Posizione: {0}
toolText.noFilesToCompressInBackupDirectory = Nessun file da comprimere nella directory backup.
toolText.noKnownStableDriversFoundIUseAutodetectFallback = Nessun driver stabile conosciuto trovato. Uso fallback autodetect.
toolText.noLogFilesCopiedCheckPermissionsAndThatTheFilesExist = Nessun file log copiato. Verifica i permessi e che i file esistano.
toolText.noProblemsDetected = Nessun problema rilevato.
toolText.noRemovableResidualFoldersFound = Nessuna cartella residua rimovibile trovata.
toolText.noteARebootIsRequiredToFullyApplyAllChanges = Nota: È necessario un riavvio per applicare completamente tutte le modifiche.
toolText.noThirdPartyDriversFoundToExport = Nessun driver di terze parti trovato da esportare.
toolText.officeCacheCleaner = Pulizia cache Office.
toolText.officeFolderCleaning = Pulizia cartelle Office.
toolText.performingAWindowsUpdateClientReset = Esecuzione reset client Windows Update...
toolText.policyUpdate = Aggiornamento criteri.
toolText.pressAnyKeyToContinue = Premi un tasto per continuare.
toolText.profileExcludedDueToTimeThreshold0LastUse1 = Profilo escluso per soglia temporale: {0}, ultimo uso {1}.
toolText.rebootRequiredForDeepRepair = Riavvio necessario per riparazione profonda.
toolText.recommendedReboot0 = Riavvio consigliato: {0}
toolText.registeredProfilesSelectedForAutomaticRemoval = Profili registrati selezionati per la rimozione automatica:
toolText.reinstallation0 = Reinstallazione: {0}.
toolText.removingOffice = Rimozione Office
toolText.removingOldArchive = Rimozione archivio precedente.
toolText.removingPreviousBackups = Rimozione backup precedenti.
toolText.repairOfficeSessionEnded = Repair-Office sessione terminata.
toolText.residualFolderExcludedBecauseItIsStillAssociatedWithWin32Userprofile01 = Cartella residua esclusa perché ancora associata a Win32_UserProfile: {0} ({1}).
toolText.residualFolderExcludedBecauseReparsePointSymlink01 = Cartella residua esclusa perché reparse point/symlink: {0} ({1}).
toolText.residualFolderExcludedBecauseSidStillRegistered01 = Cartella residua esclusa perché il SID è ancora registrato in ProfileList: {0} ({1}).
toolText.residualFolderExcludedForProtectedName01 = Cartella residua esclusa per nome protetto: {0} ({1}).
toolText.residualFoldersSelectedForAutomaticRemoval0 = Cartelle residue selezionate per la rimozione automatica: {0}
toolText.restartMicrosoftStoreServices = Restart servizi Microsoft Store.
toolText.restartNotRequired = Riavvio non necessario.
toolText.reverted0BakDllTo1Dll = Ripristinato {0}_BAK.dll a {1}.dll.
toolText.ruleExecution = Esecuzione regole
toolText.serviceStopped0 = Servizio arrestato: {0}.
toolText.sessionStartedOn0 = Sessione avviata su {0}.
toolText.startingRemovalOfResidualFolders = Avvio rimozione cartelle residue.
toolText.startingStoreWingetReinstallation = Avvio reinstallazione Store & Winget.
toolText.startResidualFolder01 = AVVIO CARTELLA RESIDUO - {0} - {1}
toolText.storeCacheReset = Cache dello Store ripristinata.
toolText.summaryOfOperations = RIEPILOGO OPERAZIONI
toolText.systemHealthyDeepRepairNotNecessary = Sistema in salute. Riparazione profonda non necessaria.
toolText.temporaryEnvironmentCleaning = Pulizia ambiente temporaneo.
toolText.thisOperationMayTakeAFewMinutes = Questa operazione può richiedere alcuni minuti.
toolText.totalSize0Mb = Dimensione totale: {0} MB
toolText.uninstallOfficeSessionEnded = Uninstall-Office sessione terminata.
toolText.usingDirectRemovalForWindows1122h2OrEarlier = Utilizzo rimozione diretta per Windows 11 22H2 o precedenti.
toolText.videodriverreinstallSessionEnded = VideoDriverReinstall sessione terminata.
toolText.waitingForResourcesToBeReleased = Attesa liberazione risorse.
toolText.wevtutilCl01 = Wevtutil cl [{0}]: {1}
toolText.wevtutilSlOutput0 = uscita wevtutil sl: {0}
toolText.winbackupdriverSessionEnded = WinBackupDriver sessione terminata.
toolText.winDeleteUserProfilesSessionEnded = WinDeleteUserProfiles sessione terminata.
toolText.windebloatSessionEnded = WinDebloat sessione terminata.
toolText.winexportlogSessionEnded = WinExportLog sessione terminata.

# -- Warning — warnings, cautions, recoverable issues

toolText.0DllNotFoundAndNoBackupAvailable = {0}.dll non trovato e nessun backup disponibile.
toolText.0Error0x800f0806PendingOperationsThisIsNotACriticalError = {0}: Errore 0x800f0806 (operazioni pendenti). Questo non è un errore critico.
toolText.0FilesIgnoredBecauseTheyAreInUseOrNotAccessible = {0} file ignorati perché in uso o non accessibili.
toolText.0Service1NotFoundOnTheSystem = {0} Servizio {1} non trovato nel sistema.
toolText.0Unable123 = {0} Impossibile {1} {2} - {3}.
toolText.battleNetTimedOut = Timeout Battle.net.
toolText.clearEventlog0 = Cancella registro eventi: {0}
toolText.clearEventlog01 = Cancella registro eventi [{0}]: {1}
toolText.commandTimesOutAfter0Hours = Comando timeout dopo {0} ore.
toolText.directxTimeout = Timeout DirectX.
toolText.disablingAutomaticEncryptionInTheRegistry = Disabilitazione crittografia automatica nel registro.
toolText.driverWuBlockError0IContinueAnyway = Errore blocco WU driver: {0}. Proseguo comunque.
toolText.failedToExportSfcCbsLogFileInUse = Impossibile esportare il log CBS di SFC (file in uso).
toolText.gethelpcmdExeNotFound = GetHelpCmd.exe non trovato.
toolText.gpuNotDetectedDriverNotAvailableForAutomaticInstallation = GPU non rilevata: driver non disponibile per l'installazione automatica.
toolText.gpupdateCompletedWithCode0IContinueAnyway = gpupdate completato con codice: {0}. Proseguo comunque.
toolText.gpupdateDidNotRespondIContinueAnyway = gpupdate non ha risposto. Proseguo comunque.
toolText.gpupdateTerminatedWithErrorsOrTimedOut = gpupdate terminato con errori o timeout.
toolText.itemsNotRemoved0 = Elementi non rimossi: {0}
toolText.manageBdeExitCode0BitlockerMayAlreadyBeDownOrInError = Codice uscita manage-bde: {0}. BitLocker potrebbe essere già disattivo o in errore.
toolText.nonInteractiveModeNoConfirmationWillBeRequestedBeforeCancellations = Modalità non interattiva: nessuna conferma verrà richiesta prima delle cancellazioni.
toolText.officePostInstallationConfiguration = Configurazione post-installazione Office.
toolText.officePostRepairSetup = Configurazione post-riparazione Office.
toolText.pressAnyKeyToExit = Premere un tasto per uscire.
toolText.remainingFolderCleanupSkipped = Pulizia cartelle residue saltata.
toolText.resetWindowsUpdateSettings = Ripristino impostazioni Windows Update.
toolText.residualFolderCleanupSkippedForSkipresidualfoldercleanupParameter = Pulizia cartelle residue saltata per parametro SkipResidualFolderCleanup.
toolText.resourceCleanupAndWindebloatSessionShutdown = Pulizia risorse e chiusura sessione WinDebloat.
toolText.resourceCleanupCompleted = Pulizia risorse completata.
toolText.systemDetected0TheScriptIsDesignedForWindows11 = Sistema rilevato: {0}. Lo script è pensato per Windows 11.
toolText.theLogsFolder0WasNotFoundUnableToExport = La cartella dei log '{0}' non è stata trovata. Impossibile esportare.
toolText.unableToCheckBitlockerStatus0 = Impossibile verificare lo stato BitLocker: {0}
toolText.unableToDetectWindowsVersion0 = Impossibile rilevare versione Windows: {0}
toolText.unableToDownloadDduAnnulment = Impossibile scaricare DDU. Annullamento.
toolText.unableToReinstallMicrosoftStoreViaAutomaticMethods = Impossibile reinstallare Microsoft Store tramite metodi automatici.
toolText.unableToRemove0FoldersMayBeInUse = Impossibile rimuovere {0} cartelle (potrebbero essere in uso).
toolText.unigetUiRequireManualVerification = UniGet UI richiedere verifica manuale.
toolText.unlimitedPasswordExpirationSetting = Impostazione scadenza password illimitata.
toolText.waasmedicsvcSettingsReset = Impostazioni WaaSMedicSvc ripristinate.
toolText.warningTheSystemWillRebootIntoSafeMode = ATTENZIONE: Il sistema si riavvierà in modalità provvisoria.
toolText.warningTheSystemWillRestartAutomatically = Attenzione: il sistema verrà riavviato automaticamente.
toolText.warningUnableToEnableAutomaticRestart0 = Avviso: Impossibile abilitare riavvio automatico - {0}.
toolText.warningUnableToEnableDriver0 = Avviso: Impossibile abilitare driver - {0}.
toolText.warningUnableToEnableTaskIn01 = Avviso: Impossibile abilitare task in {0} - {1}.
toolText.warningUnableToResetSomePolicies0 = Avviso: Impossibile ripristinare alcuni criteri - {0}.
toolText.warningUnableToResetSomeSettings0 = Avviso: Impossibile ripristinare alcune impostazioni - {0}.
toolText.warningUnableToRestoreService01 = Avviso: Impossibile ripristinare servizio {0} - {1}.
toolText.warningUnableToRestoreSomeRegistryKeys0 = Avviso: Impossibile ripristinare alcune chiavi di registro - {0}
toolText.windowsUpdateClientResetNotCompletedPossibleTimeout = Reset client Windows Update non completato (possibile timeout).
toolText.windowsUpdateServicesReset = Ripristino configurazione servizi Windows Update.
toolText.windowsUpdateSettingsReset = Impostazioni Windows Update ripristinate.
toolText.wingetNotAvailableStartingAutomaticRecovery = Winget non disponibile. Avvio ripristino automatico...
toolText.wingetNotAvailableUnigetUiRequiresWinget = Winget non disponibile. UniGet UI richiede Winget.

# -- Error — errors, failures, critical issues

toolText.01Installation2 = [{0}/{1}] Installazione: {2}
toolText.0CheckScheduledAtNextReboot = {0}: controllo schedulato al prossimo riavvio.
toolText.0DllAlreadyPresentInTheOriginalLocation = {0}.dll già presente nella posizione originale.
toolText.0ErrorsDetectedNewAttempt = {0} errori rilevati. Nuovo tentativo.
toolText.0ShuttingDown1TookTooLongOrFailed = {0} Arresto di {1} ha richiesto troppo tempo o è fallito.
toolText.0Status1Starting2 = {0} - Stato: {1} | Avvio: {2}.
toolText.archiveMoveError0 = Errore spostamento archivio: {0}
toolText.attemptFailedILlTryForceDeletion = Tentativo fallito, provo con eliminazione forzata.
toolText.attempting01SystemRepair = Tentativo {0}/{1} - Riparazione sistema.
toolText.cachetaskDisableError0 = Errore di disabilitazione di CacheTask: {0}
toolText.cachetaskEnableError0 = Errore di abilitazione CacheTask: {0}
toolText.canBeUsedToReinstallAllDriversWithoutRedownloadingThem = Utilizzabile per reinstallare tutti i driver senza riscaricarli.
toolText.checkByOpeningSettingsUpdateSecurity = Verifica aprendo Impostazioni > Aggiornamento e sicurezza.
toolText.checkCriticalSystemServices = Verifica servizi di sistema critici.
toolText.checkPresenceOfLogFolder = Verifica presenza cartella log.
toolText.checkResidualFoldersInTheUsersDirectory = Controllo cartelle residue nella directory utenti.
toolText.checkTheLogsForTechnicalDetails = Controlla i log per dettagli tecnici.
toolText.checkWingetAvailability = Verifica disponibilità Winget.
toolText.cleaned0ItemsIn1 = Puliti {0} elementi in {1}.
toolText.cleaningScheduledTasks = Pulizia attività pianificate.
toolText.cleaningWindowsUpdateStatusBeforeStartingCleanup = Pulizia stato Windows Update prima di avviare Cleanup...
toolText.cmdkeyDelete0Error1 = tasto cmdeliminazione errore [{0}]: {1}
toolText.cmdkeyListError0 = errore nell'elenco dei tasti cmd: {0}
toolText.commandExecution0 = Esecuzione comando: {0}.
toolText.compressingLogsSomeFilesInUseMayBeIgnored = Compressione dei log in corso. Potrebbe essere ignorato qualche file in uso.
toolText.computer0 = Computer: {0}
toolText.criticalError0SeeTheLogInLocalappdataWintoolkitLogsOrIn1 = Errore critico: {0}. Consulta il log in %LOCALAPPDATA%\\WinToolkit\\logs o in {1}
toolText.criticalErrorDuringDriverReinstallation0 = Errore critico durante reinstallazione driver: {0}
toolText.criticalErrorInInstallOffice = Errore critico in Install-Office
toolText.criticalErrorInRepairOffice = Errore critico in Repair-Office
toolText.criticalErrorInUninstallOffice = Errore critico in Uninstall-Office
toolText.criticalErrorRepairingOffice0 = Errore critico durante riparazione Office: {0}
toolText.criticalErrorWhileRemovingOffice0 = Errore critico durante rimozione Office: {0}
toolText.currentUserProtected0 = Utente corrente protetto: {0}
toolText.dduExtractionError0 = Errore estrazione DDU: {0}.
toolText.deletionOfWindowsUpdateComponents = Eliminazione componenti Windows Update.
toolText.detailsOfErrorsAndWarnings = Dettaglio Errori e Warning:
toolText.detectingGpuConfiguration = Rilevamento configurazione GPU in corso...
toolText.directory0Deleted = Directory {0} eliminata.
toolText.directory0DeletedForcedMethod = Directory {0} eliminata (metodo forzato).
toolText.directory0NotPresent = Directory {0} non presente.
toolText.disasterRecoveryFailed0 = Ripristino di emergenza fallito: {0}.
toolText.doNotDisturbActivation = Attivazione Non disturbare.
toolText.downloadFailedInstallationCancelled = Download fallito. Installazione annullata.
toolText.driversViaWindowsUpdateEnabled = Driver tramite Windows Update abilitati.
toolText.enableWindowsUpdateAutomaticRestart = Abilitazione riavvio automatico Windows Update.
toolText.enablingDriversViaWindowsUpdate = Abilitazione driver tramite Windows Update.
toolText.enablingNetframework = Abilitazione NetFramework.
toolText.enablingWindowsUpdateAndRelatedServices = Abilitazione Windows Update e servizi correlati.
toolText.environmentInitializationError0 = Errore inizializzazione ambiente: {0}
toolText.error = Errore!
toolText.errorAlsoDuringOnlineRepair0 = Errore anche durante riparazione online: {0}.
toolText.errorCopyingFiles0 = Errore durante la copia dei file: {0}.
toolText.errorDuringDirectxInstallation0 = Errore durante installazione DirectX: {0}
toolText.errorDuringDriverInstallation0 = Errore durante installazione driver: {0}
toolText.errorDuringEnergyPlanActivation0 = Errore durante attivazione piano energetico: {0}.
toolText.errorDuringEnergyPlanDuplication0 = Errore durante duplicazione piano energetico: {0}
toolText.errorDuringFocusAssistConfiguration0 = Errore durante configurazione Focus Assist: {0}
toolText.errorDuringGetHelpProcess0 = Errore durante processo Get Help: {0}.
toolText.errorDuringQuickRepair0 = Errore durante riparazione rapida: {0}.
toolText.errorEditingRegistry0 = Errore durante la modifica del registro - {0}.
toolText.errorEnablingNetframeworkFeature0Code1 = Errore abilitazione feature NetFramework {0}: codice {1}.
toolText.errorExportingDriver0 = Errore durante esportazione driver: {0}
toolText.errorExtractingArchiveGetHelp0 = Errore durante estrazione archivio Get Help: {0}.
toolText.errorInAutovideodriverinstall = Errore in AutoVideoDriverInstall
toolText.errorInstallingBattleNet0 = Errore durante installazione Battle.net: {0}
toolText.errorInstallingOffice0 = Errore durante installazione Office: {0}
toolText.errorInstallingUnigetUi0 = Errore durante installazione UniGet UI: {0}.
toolText.errorInVideodriverreinstall = Errore in VideoDriverReinstall
toolText.errorOptimizing01 = Errore durante l'ottimizzazione di {0}: {1}.
toolText.errorRestartingService0 = Errore durante riavvio servizio: {0}
toolText.errorRunningGetHelp0SwitchingToAlternativeMethod = Errore durante esecuzione Get Help: {0}. Passaggio a metodo alternativo.
toolText.errorSchedulingChkdskForDeepRepair = Errore durante la schedulazione di chkdsk per la riparazione profonda.
toolText.errorsEncountered0 = Errori riscontrati: {0}.
toolText.errorStoppingService0 = Errore durante arresto servizio: {0}
toolText.errorWhileDirectlyRemovingOffice0 = Errore durante rimozione diretta Office: {0}.
toolText.exception01 = Eccezione {0} : {1}.
toolText.extractionGetHelp = Estrazione Get Help.
toolText.failedResidualFolder0 = CARTELLA RESIDUA ERRATA - {0}
toolText.failedToCreateFile0 = Impossibile creare il file: {0}
toolText.failedToCreateParentDirectory0 = Impossibile creare la directory principale: {0}
toolText.failedToCreateSafeModeBatch0 = Impossibile creare batch Safe Mode: {0}.
toolText.failedToNormalizeRegisteredProfileLocalpath0 = Impossibile normalizzare LocalPath profilo registrato: {0}
toolText.failedProfile0 = PROFILO FALLITO - {0}
toolText.finalArchive0 = Archivio finale: {0}
toolText.finalCheckOfTheStatusOfTheServices = Verifica finale dello stato dei servizi.
toolText.folderRemoved0 = Cartella rimossa: {0}.
toolText.folderRemovedAfterAclReset0 = Cartella rimossa dopo reimpostazione ACL: {0}.
toolText.getHelpFailed0AttemptedAlternativeMethod = Get Help fallito: {0}. Tentativo metodo alternativo.
toolText.gpcacheCacheDeleted = Cache GPCache eliminata.
toolText.gpcacheCacheNotPresent = Cache GPCache non presente.
toolText.individualRestartSuppressedAFinalRebootWillBeHandled = Riavvio individuale soppresso. Verrà gestito un riavvio finale.
toolText.initializingBackupEnvironment = Inizializzazione ambiente backup.
toolText.initializingDriveCDecryption = Inizializzazione decrittazione drive C:.
toolText.initializingTheWindowsUpdateResetScript = Inizializzazione dello Script di Reset Windows Update.
toolText.installationError0Code1 = Errore installazione {0} (codice: {1}).
toolText.installationFailed = Installazione fallita.
toolText.installingNetRuntimeAndVcredist = Installazione runtime .NET e VCRedist.
toolText.lastActivityThresholdProfilesNotUsedForAtLeast0Days = Soglia ultima attività: profili non usati da almeno {0} giorni.
toolText.launchQuickRepairOffline = Avvio riparazione rapida (offline).
toolText.log0 = Log: {0}
toolText.method0Failed1 = Metodo {0} fallito: {1}.
toolText.method0FailedExitcode1 = Metodo {0} non riuscito (ExitCode: {1}).
toolText.microsoftStoreNotRestored = Microsoft Store non ripristinato.
toolText.movingArchiveToDesktop = Spostamento archivio su desktop.
toolText.noRegistryKeysToRemove = Nessuna chiave di registro da rimuovere.
toolText.officeRegistryCleaner = Pulizia registro Office.
toolText.officeResidueCleaning = Pulizia residui Office.
toolText.packetVerificationError01 = Errore verifica pacchetto {0}: {1}
toolText.pendingOperationsRequiringRebootDetectedDismCouldFail = Rilevate operazioni pendenti che richiedono riavvio. DISM potrebbe fallire.
toolText.persistentErrorsDetectedStartDeepRepair = Rilevati errori persistenti. Avvio riparazione profonda.
toolText.planCreationError = Errore creazione piano.
toolText.preparingArchiveCompression = Preparazione compressione archivio.
toolText.preparingToDownloadTheNecessaryTools = Preparazione download strumenti necessari...
toolText.profilePath0 = Percorso profili: {0}
toolText.rebootTheSystemToCompletePendingOperations = Riavviare il sistema per completare le operazioni in sospeso.
toolText.rehabilitationOfScheduledTasks = Riabilitazione task pianificati.
toolText.reinstallingMicrosoftStore = Reinstallazione Microsoft Store in corso.
toolText.remnantFolderRemovalFailed01 = Rimozione cartella residua fallita: {0} - {1}
toolText.removalViaGetHelp = Rimozione tramite Get Help.
toolText.removingOfficeLinks = Rimozione collegamenti Office.
toolText.resetWaasmedicsvcSettings = Ripristino impostazioni WaaSMedicSvc.
toolText.resetWindowsLocalPolicies = Ripristino criteri locali Windows.
toolText.resetWindowsUpdateRegistrySettings = Ripristino impostazioni registro Windows Update.
toolText.resetWingetUnhandledException0 = Reset-Winget eccezione non gestita: {0}
toolText.restartRecommendedBeforePerformingRepairs = Consigliato riavviare prima di eseguire le riparazioni.
toolText.restorationOfUpdateServices = Ripristino servizi di update.
toolText.restoringRenamedDlls = Ripristino DLL rinominate.
toolText.restoringWindowsUpdateRegistryKeys = Ripristino chiavi di registro Windows Update.
toolText.safeModeConfigurationError0 = Errore configurazione Safe Mode: {0}.
toolText.scanningRegisteredLocalProfiles = Scansione profili locali registrati in corso.
toolText.searchForOfficeInstallations = Ricerca installazioni Office.
toolText.searchTheRegistry = Ricerca nel registro.
toolText.send0DesktopViaTelegramHttpsTMeMagnetarmanOrEmailMeMagnetarmanComForDiagnostics = Invia '{0}' (Desktop) via Telegram [https://t.me/MagnetarMan] o email [me@magnetarman.com] per la diagnostica.
toolText.servicesRegistryAndPoliciesHaveBeenConfiguredSuccessfully = Servizi, registro e criteri sono stati configurati correttamente.
toolText.sessionCompletedProfilesRemoved0ResidualFoldersRemoved1Errors2Duration3 = Sessione completata. Profili rimossi: {0}. Cartelle residue rimosse: {1}. Errori: {2}. Durata: {3}.
toolText.sfcLogSavedIn0 = Log SFC salvato in: {0}
toolText.sourceUpdateError0 = Errore aggiornamento sorgenti: {0}.
toolText.standardResidualFolderRemovalFailed01 = Rimozione standard cartella residua fallita: {0} - {1}
toolText.standardFolderCleanupFailed01 = Pulizia standard cartella fallita: {0} - {1}.
toolText.startAutomaticRemovalOf0RegisteredProfiles = Avvio rimozione automatica di {0} profili registrati.
toolText.startDeepRepairOfDiskCOnNextReboot = Avvio riparazione profonda del disco C: al prossimo riavvio.
toolText.startingAutomaticVideoDriverInstallation = Avvio installazione automatica driver video.
toolText.startingCompleteMicrosoftOfficeRemoval = Avvio rimozione completa Microsoft Office.
toolText.startingInstallationProcess = Avvio processo installazione.
toolText.startingOfficeDirectRemoval = Avvio rimozione diretta Office.
toolText.startingOfficeRepair = Avvio riparazione Office.
toolText.startingServiceDebloatProcess = Avvio processo di debloat dei servizi.
toolText.startingVideoDriverReinstallationRepairProcedure = Avvio procedura reinstallazione/riparazione driver video.
toolText.startingWindowsUpdateServicesRepair = Avvio riparazione servizi Windows Update.
toolText.startOfEssentialServices = Avvio servizi essenziali.
toolText.stoppingOfficeServices = Arresto servizi Office.
toolText.summary0Folders1RegistryKeys2Links3TasksRemoved = Riepilogo: {0} cartelle, {1} chiavi registro, {2} collegamenti, {3} attività rimosse.
toolText.systemInitialization = Inizializzazione sistema.
toolText.theSystemRequiresARebootToApplyAllChanges = Il sistema necessita di un riavvio per applicare tutte le modifiche.
toolText.tipSomeFilesMayBeRecreatedAfterReboot = Suggerimento: Alcuni file potrebbero essere ricreati dopo il riavvio.
toolText.unableToDownloadAmdInstallerAnnulment = Impossibile scaricare installer AMD. Annullamento.
toolText.unableToDownloadNvcleanstallAnnulment = Impossibile scaricare NVCleanstall. Annullamento.
toolText.unableToMarkDiskDirtyFsutil = Impossibile marcare il disco come dirty (fsutil).
toolText.unexpectedErrorDuringResetWinget0 = Errore imprevisto durante Reset-Winget: {0}.
toolText.unigetUiInstallation = Installazione UniGet UI.
toolText.unknownErrorZipFileWasNotCreated = Errore sconosciuto: il file ZIP non è stato creato.
toolText.usingGetHelpMethodForWindows1123h2 = Utilizzo metodo Get Help per Windows 11 23H2+.
toolText.warningFailedToDeleteGpcacheCache0 = Avviso: Impossibile eliminare cache GPCache - {0}.
toolText.warningFailedToRemoveWsusSettings0 = Avviso: Impossibile rimuovere impostazioni WSUS - {0}.
toolText.warningFailedToRepair0Dll1 = Avviso: Impossibile ripristinare {0}.dll - {1}.
toolText.warningFailedToRestoreWaasmedicsvc0 = Avviso: Impossibile ripristinare WaaSMedicSvc - {0}.
toolText.windowsBuiltInDriversAreNotExported = I driver integrati di Windows non vengono esportati.
toolText.windowsLocalPoliciesRestored = Criteri locali Windows ripristinati.
toolText.windowsUpdateAutomaticRestartEnabled = Riavvio automatico Windows Update abilitato.
toolText.windowsUpdateClientResetSuccessfully = Client Windows Update reimpostato correttamente.
toolText.windowsUpdateRegistrySettingsReset = Impostazioni registro Windows Update ripristinate.
toolText.windowsUpdateServicesStopping = Arresto servizi Windows Update.
toolText.windowsUpdateShouldNowWorkNormally = Windows Update dovrebbe ora funzionare normalmente.
toolText.windowsVersionDetection = Rilevamento versione Windows.
toolText.wingetRestoreFailed = Ripristino Winget fallito.
toolText.wingetRestoreFailedUnableToProceedWithGamingToolkit = Ripristino Winget fallito. Impossibile procedere con Gaming Toolkit.
toolText.wingetSourcesUpdate = Aggiornamento sorgenti Winget.
toolText.wsusSettingsNotPresent = Impostazioni WSUS non presenti.
toolText.wsusSettingsRemoved = Impostazioni WSUS rimosse.
toolText.youCanTryAnAlternativeMethodOrManualRemoval = Puoi provare un metodo alternativo o rimozione manuale.

# BEGIN debloat translations
toolText.applyingFileExplorerPersonalizations = Applicazione personalizzazioni File Explorer...
toolText.appInstalling = Installazione di {0}...
toolText.appInstalled = {0} installato.
toolText.appNotInstalled = {0} non installato (uscita {1}).
toolText.advancedSystemTweaksApplied = Tweak avanzati di sistema applicati.
toolText.advancedTweaksApplied = Tweak avanzati applicati.
toolText.copilotComponentsRemoved = Componenti Copilot rimossi.
toolText.copilotShortcutsRemoved = Collegamenti Copilot rimossi.
toolText.customAssetDeploymentCompleted = Deploy asset personalizzati completato.
toolText.deployingCustomAssets = Deploy asset di configurazione personalizzati...
toolText.errorApplyingExplorerRegistryKeys = Errore durante l''applicazione delle chiavi di registro (Explorer): {0}.
toolText.errorDeployingNilesoftShellConfig = Errore deploy configurazione Nilesoft Shell: {0}.
toolText.errorDeployingOhMyPoshTheme = Errore deploy tema Oh My Posh: {0}.
toolText.errorDeployingPowerShellProfile = Errore deploy profilo PowerShell: {0}.
toolText.errorDeployingPowerToysConfigs = Errore deploy configurazioni PowerToys: {0}.
toolText.errorDeployingTerminalSettings = Errore deploy impostazioni Terminal: {0}.
toolText.errorDisablingCopilot = Errore disabilitazione Copilot: {0}.
toolText.errorDuringAdvancedTweaks = Errore durante i tweak avanzati: {0}.
toolText.errorRestartingExplorer = Errore riavvio Explorer.exe: {0}.
toolText.errorRemovingCopilotShortcuts = Errore rimozione collegamenti Copilot: {0}.
toolText.errorRemovingTeamsFree = Errore rimozione Teams Free: {0}.
toolText.explorerNotActiveAfterRestart = Explorer.exe non risulta attivo dopo il riavvio.
toolText.explorerRestartAttemptedUncertain = Explorer.exe riavvio tentato, stato incerto.
toolText.explorerRestarted = Explorer.exe riavviato.
toolText.explorerRestartedSuccessfully = Explorer.exe riavviato correttamente.
toolText.fileExplorerPersonalizationsApplied = Personalizzazioni File Explorer applicate.
toolText.microsoftTeamsRemoved = Microsoft Teams (Free) rimosso.
toolText.nilesoftShellConfigDeployed = Configurazione Nilesoft Shell deployata.
toolText.ohMyPoshThemeDeployed = Tema Oh My Posh deployato.
toolText.powerShellProfileDeployed = Profilo PowerShell deployato.
toolText.powerToysConfigsDeployed = Configurazioni PowerToys deployate.
toolText.requiredAppInstallation = Avvio installazione applicazioni richieste...
toolText.requiredAppInstallationCompleted = Installazione applicazioni richieste completata.
toolText.restartingExplorer = Riavvio affidabile di Explorer.exe...
toolText.runningAdvancedTweaks = Esecuzione tweak avanzati di sistema (Copilot, IPv4, Menu Classico)...
toolText.terminalSettingsDeployedFor = Impostazioni Terminal deployate per {0}.
toolText.unableToDisableWSearch = Impossibile disabilitare WSearch: {0}.
toolText.windowsSearchDisabled = Windows Search disabilitato.
toolText.winGetNotAvailableSkipping = WinGet non disponibile, salto {0}.
# END debloat translations

# END toolText translations


# BEGIN toolText.extra translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

toolText.extra.01Completed = {0} / {1} completati
toolText.extra.chromiumBrowserCacheCleaner = Pulizia Cache Browser Chromium.
toolText.extra.cleanmgrCompleted = CleanMgr completato.
toolText.extra.cleanmgrConfigurationEnabledForWindowsOldStateflags0066 = Configurazione CleanMgr attivata per Windows.old (StateFlags0066).
toolText.extra.cleanPrintQueueIn01FilesRemoved = Coda di stampa pulita in {0} ({1} file rimossi)
toolText.extra.cleanupWininetWebcacheCache = Pulizia cache WinInet/WebCache.
toolText.extra.commandCompleted = Comando completato.
toolText.extra.commandCompletedWithCode0 = Comando completato con codice {0}
toolText.extra.directxInstalledCode0 = DirectX installato (codice: {0}).
toolText.extra.removalCompleted = Rimozione completata
toolText.extra.repairCompleted = Riparazione completata
toolText.extra.restorePointCleanupCompleted = Pulizia punti di ripristino completata
toolText.extra.service0RestartedSuccessfully = Servizio {0} riavviato con successo
toolText.extra.serviceStoppedAndStateSavedAutoRestartEnabled = Servizio arrestato e stato salvato - riavvio automatico abilitato
toolText.extra.unableToCleanCompletely0 = Impossibile pulire completamente {0}

# -- Informational — status, progress, notes

toolText.extra.0ShadowCopiesDetectedRemovingOld1 = Rilevate {0} shadow copies. Rimozione di {1} vecchie.
toolText.extra.attentionYouAreCleaningWithWindowsUpdateInProgressRefreshYourSystemAndTryAgainToPerformAFu = ATTENZIONE! - Stai effettuando la pulizia con Windows Update in corso. Aggiorna il sistema e riprova per eseguire la pulizia completa
toolText.extra.basicConfiguration = Configurazione Basic
toolText.extra.battleNetCode0 = Battle.net: codice {0}
toolText.extra.checkServiceStatus0 = Verifica stato servizio {0}.
toolText.extra.cleaning0 = Pulizia {0}
toolText.extra.cleaningAndDisablingAiChromeOptguide = Pulizia e disattivazione AI Chrome (OptGuide).
toolText.extra.cleanmgrConfiguration = Configurazione CleanMgr.
toolText.extra.directxInstallation = Installazione DirectX
toolText.extra.disasterRecoveryStore = Ripristino di emergenza Store
toolText.extra.diskCheck = Controllo disco
toolText.extra.dismDriverExport = Esportazione driver DISM
toolText.extra.groupPolicyUpdateMayTake12Minutes = Aggiornamento criteri di gruppo (può impiegare 1-2 minuti)
toolText.extra.installation0 = Installazione {0}
toolText.extra.installingBattleNet = Installazione Battle.net
toolText.extra.invalidArchivePath0 = Percorso archivio non valido: {0}
toolText.extra.logProcessing = Elaborazione registro
toolText.extra.multipleStateFilesFoundServiceWillNotBeRestartedAutomatically = Multiple state files found, servizio non verrà riavviato automaticamente
toolText.extra.noShadowCopyDetected = Nessuna shadow copy rilevata.
toolText.extra.officeBasicInstallation = Installazione Office Basic
toolText.extra.onlyOneShadowCopyFoundNoRemovalNecessary = Trovata una sola shadow copy. Nessuna rimozione necessaria.
toolText.extra.preparingToRestartTheSystem = Preparazione riavvio sistema
toolText.extra.profilePathDoesNotExist0 = Il percorso profili non esiste: {0}
toolText.extra.rebootingIn = Riavvio in
toolText.extra.rebootRequired = Riavvio necessario
toolText.extra.rebootToApplyChanges = Riavvio per applicare le modifiche
toolText.extra.remnantCleanupUpdates = Pulizia Residui Aggiornamenti
toolText.extra.removal0 = Rimozione: {0}
toolText.extra.removingOfficeUsingGetHelp = Rimozione Office tramite Get Help
toolText.extra.removingRegisteredProfiles = Rimozione profili registrati
toolText.extra.removingResidualFoldersInCUsers = Rimozione cartelle residue in C:\\Users
toolText.extra.restartInSafeModeForDdu = Riavvio in Safe Mode per DDU
toolText.extra.restartRecommendedAfterProfileCleanup = Riavvio consigliato dopo pulizia profili
toolText.extra.safeModeConfigurationBcdedit = Configurazione Safe Mode (bcdedit)
toolText.extra.service0ActiveStopping = Servizio {0} attivo, arresto in corso.
toolText.extra.service0DownCheckRestart = Servizio {0} non attivo, verifica riavvio.
toolText.extra.service0WasNotActivePreviously = Servizio {0} non era attivo precedentemente
toolText.extra.serviceStoppedManualRestartRequired = Servizio arrestato - riavvio manuale richiesto
toolText.extra.spoolerServiceRestarted = Servizio Spooler riavviato.
toolText.extra.spoolerServiceStopped = Servizio Spooler arrestato.
toolText.extra.storeInstallationViaWinget = Installazione Store tramite Winget
toolText.extra.systemFileChecker1 = Controllo file di sistema (1)
toolText.extra.systemFileChecker2 = Controllo file di sistema (2)
toolText.extra.systemRebootIn = Riavvio sistema in
toolText.extra.thoroughDiskCheck = Controllo disco approfondito
toolText.extra.unigetUiInstallation = Installazione UniGet UI
toolText.extra.uninstallation0 = Disinstallazione {0}
toolText.extra.waitingForStart0 = Attesa avvio {0}
toolText.extra.windowsImageRecovery = Ripristino immagine Windows

# -- Warning — warnings, cautions, recoverable issues

toolText.extra.backupDirectoryNotFound0 = Directory backup non trovata: {0}
toolText.extra.iTheWindowsOldFolderMayRequireARebootForCompleteRemoval = ℹ La cartella Windows.old potrebbe richiedere un riavvio per la rimozione completa.
toolText.extra.registryKeyPreviousInstallationsNotFoundStandardExecutionAttempt = Chiave registro 'Previous Installations' non trovata. Tentativo di esecuzione standard.
toolText.extra.restartingSpoolerService = ▶ Riavvio servizio Spooler.
toolText.extra.service0NotFoundSkip = Servizio {0} non trovato, skip
toolText.extra.startingService0 = ▶ Avvio servizio {0}.
toolText.extra.stoppingService0 = Arresto servizio {0}.
toolText.extra.stoppingSpoolerService = Arresto servizio Spooler.
toolText.extra.timeoutReachedDuringDismExport = Timeout raggiunto durante l'esportazione DISM

# -- Error — errors, failures, critical issues

toolText.extra.0NotCompletedAbortedDueToTimeout = {0} NON completato (interrotto per Timeout).
toolText.extra.analysisAndCleaningOfShadowCopiesKeepLatest = Analisi e pulizia shadow copies (mantieni ultima).
toolText.extra.chromeAiPolicySettingError0 = Errore impostazione policy Chrome AI: {0}
toolText.extra.cleaningCredentials = Pulizia Credenziali.
toolText.extra.cleaningEventLogsClassicModern = Pulizia Event Logs (classici + moderni).
toolText.extra.cleaningFirefoxCacheCrashes = Pulizia Firefox (Cache & Crashes).
toolText.extra.cleanSystemRestorePoints = Pulizia punti di ripristino sistema.
toolText.extra.commandError0 = Errore comando: {0}
toolText.extra.criticalErrorDuringBackup = Errore critico durante backup
toolText.extra.directxError0 = DirectX errore: {0}
toolText.extra.errorCleaningRestorePoints0 = Errore durante la pulizia punti di ripristino: {0}
toolText.extra.errorCleaningSpooler0 = Errore durante la pulizia Spooler: {0}
toolText.extra.errorCompressingLogs = Errore durante la compressione dei log
toolText.extra.errorInInvokeRepaircommand0 = Errore in Invoke-RepairCommand [{0}]
toolText.extra.failedToWriteToRegistryForCleanmgr0 = Impossibile scrivere nel registro per CleanMgr: {0}
toolText.extra.improvedManagementOfDiagtrackService = Gestione migliorata servizio DiagTrack.
toolText.extra.noWindowsOldFolderDetected = Nessuna cartella Windows.old rilevata.
toolText.extra.optguideFolderSetToReadOnly0 = Cartella OptGuide impostata in sola lettura: {0}
toolText.extra.printQueueCleaningSpooler = Pulizia coda di stampa (Spooler).
toolText.extra.readOnlySettingErrorFor01 = Errore impostazione read-only per {0} : {1}
toolText.extra.registerError01 = Errore registro {0} : {1}
toolText.extra.removal02 = Rimozione: {0}
toolText.extra.removalError01 = Errore rimozione {0} : {1}
toolText.extra.removedKey0 = Rimossa chiave {0}
toolText.extra.removingOptguideFolder0 = Rimozione cartella OptGuide: {0}
toolText.extra.serviceError01 = Errore servizio {0} : {1}
toolText.extra.shadowCopyManagementError0 = Errore gestione shadow copies: {0}
toolText.extra.systemProtectionKeptActiveForSafety = Protezione sistema mantenuta attiva per sicurezza
toolText.extra.windowsOldFolderDetectedStartingSafeRemovalWithNativeCleanmgr = Rilevata cartella Windows.old. Avvio rimozione sicura con Native CleanMgr.
toolText.extra.windowsUpdateCacheCleaner = Pulizia cache di Windows Update.

# END toolText.extra translations


# BEGIN toolText.extra2 translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

toolText.extra2.oldShadowCopiesRemovedLastPreservedCopy = Vecchie shadow copies rimosse. Ultima copia preservata.
toolText.extra2.printQueueSpoolerCleanedAndRestartedSuccessfully = Print Queue Spooler pulito e riavviato con successo.
toolText.extra2.waitingForCleanmgrToCompleteMayTakeAFewMinutes = Attesa completamento CleanMgr (può richiedere alcuni minuti)...
toolText.extra2.windowsOldSuccessfullyRemoved = Windows.old rimosso con successo.

# -- Informational — status, progress, notes

toolText.extra2.desktopDirectoryNotAccessible0 = Directory desktop non accessibile: {0}
toolText.extra2.theScriptMustBeRunFromAPowershellConsoleStartedAsAdministrator = Lo script deve essere eseguito da una console PowerShell avviata come amministratore.

# -- Warning — warnings, cautions, recoverable issues

toolText.extra2.set01 = Impostato {0}\\{1}

# END toolText.extra2 translations


# BEGIN toolText.extra3 translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

toolText.extra3.0CompletedSuccessfully = {0} completed successfully.

# -- Informational — status, progress, notes

toolText.extra3.configuring0 = Configuring {0}
toolText.extra3.starting0 = Starting {0}
toolText.extra3.stopping0 = Stopping {0}

# -- Error — errors, failures, critical issues

toolText.extra3.0CompletedWith1Errors = {0} completato con errori {1}.

# END toolText.extra3 translations


# BEGIN uiText translations
# -- Affirmative — positive outcomes (success, completion, confirmations)

sourceText.completedSuccessfully = Completato con successo
uiText.battleNetInstalled = Battle.net installato.
uiText.browserOpenForReportingOnGithub = Browser aperto per la segnalazione su GitHub.
uiText.buildCompletedWithMinorAnomaliesOrSkippedModules = La build è stata completata con anomalie minori o moduli saltati.
uiText.bypassedUserConfirmationFor0DefaultResponseYes = Conferma utente bypassata per: '{0}'. Risposta predefinita 'Sì'.
uiText.classicAndModernEventLogsDeleted = Event Log classici e moderni cancellati.
uiText.cleanWininetWebcache = Cache WinInet/WebCache pulita.
uiText.completed = Completato
uiText.completed0 = Completato: {0}.
uiText.completeOfficeRepairOnline = Riparazione Completa Office (Online)
uiText.configurationComplete = Configurazione completata.
uiText.coreScriptDownloadedSuccessfully = Core Script scaricato con successo.
uiText.countdownBypassed01Seconds = Conto alla rovescia bypassato: '{0}' ({1} secondi).
uiText.defaultTerminalNotSupportedOnThisBuild = Questa build di Windows non supporta l'impostazione del terminale predefinito: passaggio saltato.
uiText.deepTestPassedWingetCommunicatesCorrectlyWithRepositories = Test profondo superato: Winget comunica correttamente con i repository.
uiText.deepValidationPassedWingetCommunicatesWithRepositories = Validazione profonda superata: Winget comunica con i repository.
uiText.downloadCompleted0 = Download completato: {0}.
uiText.downloaded0 = Scaricato: {0}.
uiText.dynamicMenuGenerated0Categories = Menu dinamico generato: {0} categorie.
uiText.environmentReadyForInstallation = Ambiente pronto per l'installazione.
uiText.executebuttonConfiguredWithPillShapedStyleAndPlayIcon = ExecuteButton configurato con stile pill-shaped e icona Play.
uiText.functionsAvailableTuiMenuSuppressed = Funzioni disponibili, menu TUI soppresso
uiText.getSysteminfoFunctionAvailable = Funzione Get-SystemInfo disponibile.
uiText.gitAlreadyInstalled = Git già installato.
uiText.gitInstalledSuccessfully = Git installato con successo.
uiText.gitInstalledViaWinget = Git installato via winget.
uiText.gitIsAlreadyOperational = Git è già operativo.
uiText.iconAvailabilityCheckCompleted = Verifica disponibilità icona completata.
uiText.initializationCompleteGuiReadyToUse = INIZIALIZZAZIONE COMPLETATA - GUI pronta all'uso.
uiText.attemptingNativeAppxInstallFromBundle = Provo installazione nativa Appx da bundle scaricato.
uiText.jetbrainsmonoNerdFontAlreadyInstalled = JetBrainsMono Nerd Font già installato.
uiText.jobInProgressStoppedAndRemoved = Job in corso fermato e rimosso.
uiText.loadedDependencies = Dipendenze caricate.
uiText.menuStructureLoadedCategories0 = Struttura del menu caricata (categorie: {0}).
uiText.microsoftAppInstallerUpdated = Microsoft.AppInstaller presente e aggiornato.
uiText.nerdFontsInstalledSuccessfully = Nerd Fonts installati con successo.
uiText.noPendingUpdatesDetected = Nessun aggiornamento pendente rilevato
uiText.officeOptimizedTelemetryPrivacyAndScheduledTasksRemoved = Office ottimizzato: telemetria, privacy e task pianificati rimossi.
uiText.operationalWingetVersion0 = Winget operativo (versione: {0}).
uiText.operationCompleted = Operazione completata!
uiText.pathAndWingetPermissionsUpdated = PATH e permessi winget aggiornati.
uiText.phase1CompletedOperationalWinget = Fase 1 completata. Winget operativo.
uiText.powershell7AlreadyInstalled = PowerShell 7 già installato.
uiText.powershell7InstalledSuccessfully = PowerShell 7 installato con successo.
uiText.powershell7ProfileConfigured = Profilo PowerShell 7 configurato.
uiText.processed0 = Elaborato: {0}
uiText.repairWingetpackagemanagerCompletedHigherVersionAlreadyPresent = Repair-WinGetPackageManager completato (versione superiore già presente).
uiText.repairWingetpackagemanagerIgnoredHigherVersionAlreadyPresent = Repair-WinGetPackageManager ignorato (versione superiore già presente).
uiText.selectedScript0 = Script selezionato: {0}.
uiText.shortcutCreatedSuccessfully = Scorciatoia creata con successo.
uiText.success = [SUCCESSO]
uiText.successLoaded0 = [SUCCESSO] Caricato: {0}.
uiText.supportLogPackageCreated0 = Pacchetto log supporto creato: {0}.
uiText.systemInformationPanelUpdated3BlockLayout = Pannello delle informazioni di sistema aggiornato (layout a 3 blocchi).
uiText.systemRestartRequiredToCompleteUpdates = È necessario riavviare il sistema per completare gli aggiornamenti
uiText.unableToDownloadCoreScriptAndNoCacheAvailableConfiguredForFallback = Impossibile scaricare Core Script e nessuna cache disponibile/configurata per il fallback.
uiText.updatedFolderPermissions0 = Permessi cartella aggiornati: {0}.
uiText.updatedPath0 = PATH aggiornato: {0}.
uiText.updateServicesRestored = Servizi di aggiornamento ripristinati.
uiText.updateServicesSuccessfullySuspended = Servizi di aggiornamento sospesi correttamente.
uiText.url0 = URL: {0}.
uiText.validAndUpdatedLocalCacheV0CacheUsage = Cache locale valida e aggiornata (v{0}). Utilizzo cache.
uiText.vcRedistInstalled = VC++ Redist installato.
uiText.visualCRedistributableAlreadyPresent = Visual C++ Redistributable già presente.
uiText.visualCRedistributableInstalled = Visual C++ Redistributable installato.
uiText.weStronglyRecommendThatYouCompleteAllOngoingUpdates = Si consiglia vivamente di completare tutti gli aggiornamenti in corso,
uiText.windowCreatedSuccessfully = Finestra creata con successo.
uiText.windowsTerminalAppxInstallationSuccessful = Installazione Appx di Windows Terminal riuscita.
uiText.windowsTerminalInstalledViaWinget = Windows Terminal installato via winget.
uiText.windowsTerminalIsAlreadyInstalled = Windows Terminal è già installato.
uiText.windowsTerminalSetAsDefault = Windows Terminal impostato come predefinito.
uiText.windowsTerminalSettingsUpdated0 = Settings Windows Terminal aggiornati ({0}).
uiText.windowsUpdateCacheCleared = La cache di Windows Update è stata cancellata.
uiText.wingetAlreadyOperationalNoRepairsNecessary = Winget già operativo. Nessuna riparazione necessaria.
uiText.wingetClientModuleInstalled = Modulo WinGet Client installato.
uiText.wingetCoreInstalled = Winget Core installato.
uiText.wingetCoreSuccessfullyInstalled = Winget Core installato con successo.
uiText.wingetDatabaseRestoredVersion0 = Database Winget ripristinato (versione: {0}).
uiText.wingetInstalledAndWorking = Winget installato e funzionante.
uiText.wingetIsAlreadyOperational = Winget è già operativo.
uiText.wingetMsixBundleInstallationSuccessful = Installazione Winget MSIX Bundle riuscita.
uiText.wingetNotYetReadyAttempt012SRemainWait = Winget non ancora pronto (tentativo {0}/{1}, restano {2} s). Attesa...
uiText.wingetReadyAndDatabaseUnlockedAttempt01 = Winget pronto e database sbloccato (tentativo {0}/{1}).
uiText.wingetRestoredQuickly = Winget ripristinato velocemente.
uiText.wingetSuccessfullyRestoredAndTested = Winget ripristinato e testato con successo.
uiText.wintoolkitProgressTagActivity0StatusCompletedPercent100 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: Completato | Percentuale: 100%.

# -- Informational — status, progress, notes

cleanerRule.adobeMediaBrowserKey = Chiave del browser Adobe Media
cleanerRule.cacheHistoryCleanup = Pulizia della cache/cronologia
cleanerRule.chromiumBrowsersCacheChromeEdgeBraveVivaldi = Cache dei browser Chromium (Chrome, Edge, Brave, Vivaldi)
cleanerRule.cleanmgrConfig = Configurazione CleanMgr
cleanerRule.cleanupExplorerThumbnailIconCache = Pulizia: cache delle miniature/icone di Explorer
cleanerRule.cleanupWindowsPrefetchCache = Pulizia: cache di precaricamento di Windows
cleanerRule.clearWindowsUpdateCache = Svuota la cache di Windows Update
cleanerRule.cookiesCleanup = Pulizia dei cookie
cleanerRule.credentialManager = Gestore credenziali
cleanerRule.developerTelemetryTraces = Telemetria e tracce per sviluppatori
cleanerRule.dnsFlush = Svuotamento DNS
cleanerRule.edgeLegacyHtmlCache = Cache Edge Legacy (HTML).
cleanerRule.emptyRecycleBin = Cestino vuoto
cleanerRule.enhancedDiagtrackManagement = Gestione DiagTrack migliorata
cleanerRule.firefoxBrowserCache = Cache del browser Firefox
cleanerRule.flashPlayerTraces = Tracce di Flash Player
cleanerRule.formDataCleanup = Pulizia dei dati del modulo
cleanerRule.googleChromeAiOptguideModel = Modello OptGuide AI di Google Chrome
cleanerRule.internetCookiesCleanup = Pulizia dei cookie di Internet
cleanerRule.listaryIndex = Indice Listario
cleanerRule.minimizeDism = Riduci al minimo DISM
cleanerRule.operaJavaCache = Cache di Opera e Java
cleanerRule.printQueueSpooler = Coda di stampa (Spooler)
cleanerRule.regeditLastKey = Regedit ultima chiave
cleanerRule.searchHistoryFiles = Cerca file di cronologia
cleanerRule.serviceProfilesTemp = Profili di servizio Temp
cleanerRule.srumData = Dati SRUM
cleanerRule.startDps = Avvia DPS
cleanerRule.stopDps = Interrompi il DPS
cleanerRule.systemComponentLogs = Registri di sistema e componenti
cleanerRule.systemRestorePoints = Punti di ripristino del sistema
cleanerRule.systemTempFiles = File temporanei di sistema
cleanerRule.temporaryInternetFiles = File temporanei Internet
cleanerRule.userRegistryHistoryValuesOnly = Cronologia del registro utenti: solo valori
cleanerRule.userTempFiles = File temporanei dell'utente
cleanerRule.visualStudioLicenses = Licenze di Visual Studio
cleanerRule.windowsAppDownloadCacheUser = Cache download/app Windows - Utente
cleanerRule.windowsOld = Windows.vecchio
cleanerRule.wininetCacheUser = Cache WinInet - Utente
cleanerRule.winsxsCleanup = Pulizia WinSxS
cleanerRule.winutilData = Dati WinUtil
gui.editionVersionsFormat = Edizione GUI v{0} | Core v{1}
gui.hardware = Hardware
sourceText.active = Attivo
sourceText.automatic = Automatico
sourceText.check = controllo
sourceText.configure = configurare
sourceText.file = file
sourceText.inactive = Inattivo
sourceText.manual = Manuale
sourceText.start = inizio
toolText.extra.officeSetup = Configurazione dell'ufficio
uiText.01Seconds = {0} - {1} secondi
uiText.0In1 = {0} in {1}
uiText.0In12 = {0} in {1}: {2}
uiText.0In1Seconds = {0} tra {1} secondi
uiText.0OfficeProcessesClosed = {0} processi Office chiusi.
uiText.addingStoreViaDism = Aggiunta Store via DISM
uiText.andSaveItIn0 = e salvalo in: {0}.
uiText.appxManifestStoreRegistration = Registrazione AppX Manifest Store
uiText.attemptingToInstallPowershell7ViaWinget = Tentativo installazione PowerShell 7 via Winget.
uiText.attemptingToInstallWindowsTerminalViaWinget = Tentativo installazione Windows Terminal via winget.
uiText.automaticStartToolkitLogInjectionPolicy0 = Politica: inserimento automatico di Start-ToolkitLog per {0}.
uiText.carryingOutBasicChecks = Esecuzione controlli base.
uiText.check0 = Verifica {0}.
uiText.closingInterferingProcesses = Chiusura processi interferenti.
uiText.command0ExitCode1Duration2 = Comando {0} (Codice di uscita: {1}, Durata: {2})
uiText.commandContext = Contesto del comando
uiText.commandOutput0 = Uscita di comando ({0})
uiText.compatibleSystemRecentWin1110 = Sistema compatibile (Win11/10 recente).
uiText.compatibleSystemWin10 = Sistema compatibile (Win10).
uiText.consoleMinimized = Console ridotta a icona.
uiText.continuingBuildWithoutMinification = Continuare a costruire senza minimizzare.
uiText.coreForJob0 = Base per il lavoro: {0}.
uiText.creatingWpfWindow = Creazione della finestra WPF.
uiText.dependencyFound0 = Trovata dipendenza: {0}.
uiText.desktopShortcutCreation = Creazione scorciatoia desktop.
uiText.detected0StableDriverMatchesFromDriveroverridesJson = Rilevate {0} corrispondenze driver stabili da DriverOverrides.json.
uiText.disablingBitlocker = Disattivazione BitLocker
uiText.download02 = Scarica {0}
uiText.downloadAndInstallWingetBundle = Download e installazione Winget Bundle (con dipendenze).
uiText.downloadIcon = Scarica l'icona.
uiText.downloadMsixBundleFromMicrosoft = Scarica MSIXBundle da Microsoft.
uiText.downloadWingetDependencies = Download dipendenze Winget dal repository ufficiale.
uiText.doYouReallyThinkThisScriptCanDoAnythingForThisVersion = Davvero pensi che questo script possa fare qualcosa per questa versione?
uiText.doYouWantToTakeARiskYN = Vuoi rischiare? [Y/N]
uiText.emptyPrecompiledModule0InsertingDevelopmentStub = Modulo precompilato vuoto: '{0}'. Inserimento stub di sviluppo.
uiText.runningPackageManagerRepair = Esecuzione di Repair-WinGetPackageManager.
uiText.executing0Seconds = Esecuzione in corso... ({0} secondi)
uiText.execution0Sec = Esecuzione: {0} sec
uiText.fallbackAperturaMicrosoftStorePerWindowsTerminal = Fallback: Apertura Microsoft Store per terminale Windows.
uiText.fallbackDownloadGitFromGitHub = Fallback: scarica Git da GitHub...
uiText.fallbackDownloadMsixBundleDirect = Fallback: Download MSIXBundle diretto da Microsoft.
uiText.fileIgnored01 = File ignorato: {0} - {1}
uiText.functionDevelopmentInProgress = Sviluppo delle funzioni in corso.
uiText.gitInstallation = Installazione Git...
uiText.guiVersion0 = Versione GUI: {0}
uiText.info = [INFORMAZIONI]
uiText.infoAdministratorPrivilegesConfirmed = [INFO] Privilegi di amministratore confermati.
uiText.infoLoggingInitializedTo0 = [INFO] Registrazione inizializzata su {0}.
uiText.installingMicrosoftWingetClientModule = Installazione modulo Microsoft.WinGet.Client.
uiText.installingPowershell7InProgress = Installazione PowerShell 7 in corso.
uiText.installingVisualCRedistributable = Installazione Visual C++ Redistributable...
uiText.installingWingetMsixbundleWithDependencies = Installazione Winget MSIXBundle (con dipendenze)...
uiText.interferingProcessesClosed = Processi interferenti chiusi.
uiText.invalidDriveroverridesJson0 = DriverOverrides.json non valido: {0}
uiText.loadingCoreScript = Caricamento dello script principale.
uiText.loadingForms = Caricamento moduli
uiText.localCacheExpiredAge0MinutesDownloadToUpdate = Cache locale scaduta (età: {0} minuti). Download per aggiornare.
uiText.manifestReRegistrationAppxmanifestXmlPreventsLeaks = Re-registrazione manifest: AppxManifest.xml previene leak.
uiText.microsoftAppInstallerPresentForcingUpdate = Microsoft.AppInstaller già presente. Aggiornamento forzato all'ultima release.
uiText.moduloWingetClient0 = Client Modulo WinGet: {0}.
uiText.noKnownStableDriversFoundForTheDetectedGpus = Nessun driver stabile conosciuto trovato per le GPU rilevate.
uiText.nugetProviderNotInstallable = NuGet provider non installabile.
uiText.operationalWingetVersion02 = Winget operativo (versione: {0}).
uiText.pendingSystemUpdatesHaveBeenDetected = Sono stati rilevati aggiornamenti di sistema pendenti:
uiText.phase1CoreRecoveryVcAppxDependenciesMsixbundle = Fase 1: Ripristino Core (VC++, dipendenze AppX, MSIXBundle).
uiText.powershell0 = PowerShell: {0}.
uiText.powershell7InstallatoViaWinget = PowerShell 7 installato tramite Winget.
uiText.powershellJob0StartedId1 = Job PowerShell '{0}' avviato (ID: {1}).
uiText.preparation = Preparazione
uiText.preparingTheNextScript = Preparazione prossimo script.
uiText.pressEnterToExit = Premere Invio per uscire
uiText.clearingWingetCache = Pulizia cache Winget.
uiText.quickOfficeRepairOffline = Riparazione Rapida Office (Offline)
uiText.rebootYourSystemAndThenRestartWintoolkitBeforeContinuing = riavviare il sistema e poi riavviare WinToolkit prima di proseguire.
uiText.retrievingLatestPowershellRelease = Recupero ultima versione di PowerShell.
uiText.reinstallation0 = Reinstallazione {0}
uiText.repairWingetpackagemanagerCompletato = Riparazione-WinGetPackageManager completata.
uiText.repairWingetpackagemanagerEseguito = Repair-WinGetPackageManager eseguito.
uiText.reportCoreVersion0 = Versione principale: {0}
uiText.reportDate0 = Data: {0}
uiText.reRegisterManifestAppxmanifestXml = Re-registrazione manifest: AppxManifest.xml.
uiText.resetAppInstaller = Reimposta il programma di installazione dell'app.
uiText.resettingMicrosoftStoreCache = Reimposta cache Microsoft Store (wsreset)
uiText.resetClientUpdate = Reimposta aggiornamento client
uiText.resetPackageMicrosoftDesktopappinstaller = Reset pacchetto Microsoft.DesktopAppInstaller.
uiText.resetStatusFile0 = Reset file stato: {0}.
uiText.resettingWindowsUpdateServices = Ripristino servizi Windows Update.
uiText.resetWingetSources = Reset sorgenti Winget.
uiText.retrieveUrlLatestReleaseOfWindowsTerminal = Recupero URL ultima release di Windows Terminal.
uiText.runningGitInstaller = Esecuzione installer Git...
uiText.sendSupportArchive0 = Invia l'archivio sul tuo desktop ({0}) a GitHub, descrivendo i problemi riscontrati per contribuire a migliorare lo strumento.
uiText.serviceRestarted0 = Servizio riavviato: {0}.
uiText.serviceStop0 = Arresto servizio: {0}...
uiText.startingDownloadProcess = Avvio download in corso...
uiText.startingPowershellEnvironmentSetupPsp = Avvio configurazione ambiente PowerShell (PSP).
uiText.startingService0 = Avvio servizio: {0}...
uiText.startingWinToolkitSetup = Avvio configurazione Win Toolkit.
uiText.system01 = Sistema: {0} ({1})
uiText.systemNotSupportedByWingetWindows101709Required = Sistema non supportato da Winget (richiesto Windows 10 1709+).
uiText.ohMyPoshThemeDownloaded = Tema Oh My Posh scaricato.
uiText.temporarilySuspendWindowsUpdateServicesToAvoidConflicts = Sospensione temporanea servizi Windows Update per evitare conflitti.
uiText.attemptingPackageManagerRepair = Tentativo Repair-WinGetPackageManager.
uiText.attemptingWingetRepairViaPackageManager = Tentativo di riparazione Winget (Repair-WinGetPackageManager).
uiText.unexpectedBehaviorInSomeOrAllWintoolkitFeatures = comportamento imprevisto in alcune o tutte le funzionalità di WinToolkit.
uiText.userChoices0 = Scelte dell'utente: {0}
uiText.userConfirmationPrompt0Response1 = Richiesta di conferma dell'utente: {0} | Risposta: {1}
uiText.ver0Build1 = {0} (Build {1})
uiText.checkingPowershell7 = Verifica PowerShell 7.
uiText.verifyGitInstallation = Verifica installazione Git...
uiText.visualCRedistributableInstallation = Installazione Visual C++ Redistributable.
uiText.windebloatToolkit = Kit degli strumenti WinDebloat
uiText.windows10Build0NonSupportaWinget = La build di Windows 10 {0} non supporta Winget.
uiText.windows81PartialCompatibility = Windows 8.1: Compatibilità parziale.
uiText.windowsTerminalConfiguration = Configurazione Windows Terminal.
uiText.windowsTerminalInstallationInProgress = Installazione Windows Terminal in corso.
uiText.windowsUpdateInstallationServiceIsRunning = Il servizio di installazione degli aggiornamenti di Windows è in esecuzione
uiText.wingetNotSupportedOnWindows0 = Winget non supportato su Windows {0}.
uiText.wingetPresentButNotRespondingCorrectlyExitcode0 = Winget presente ma non risponde correttamente (ExitCode: {0}).
uiText.wintoolkitConfirmationBypassTagMessage0 = [WINTOOLKIT_CONFIRMATION_BYPASS_TAG] Messaggio: {0}.
uiText.wintoolkitCountdownBypassTagMessage0Seconds1 = [WINTOOLKIT_COUNTDOWN_BYPASS_TAG] Messaggio: {0} | Secondi: {1}.
uiText.wintoolkitInputBypassTagPrompt0 = [WINTOOLKIT_INPUT_BYPASS_TAG] Richiesta: {0}
uiText.wintoolkitProgressTagActivity0Status1Percent100 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: {1} | Percentuale: 100%.
uiText.wintoolkitProgressTagActivity0Status1Percent2 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: {1} | Percentuale: {2}%.
uiText.wintoolkitProgressTagActivity0Status1Percent2Icon3Spinner4 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: {1} | Percentuale: {2}% | Icona: {3} | Spinner: {4}.
uiText.wintoolkitProgressTagActivity0Status1SecondiPercent2 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: {1} secondi. | Percentuale: {2}%.
uiText.wintoolkitProgressTagActivity0StatusInEsecuzionePercent1 = [WINTOOLKIT_PROGRESS_TAG] Attività: {0} | Stato: In esecuzione. | Percentuale: {1}%.
uiText.wintoolkitProgressTagActivity0StatusRunning1SecondsPercent2 = [WINTOOLKIT_PROGRESS_TAG] Activity: {0} | Status: Esecuzione in corso. ({1} secondi) | Percent: {2}%.
uiText.wintoolkitRawHostOutputTag0 = [WINTOOLKIT_RAW_HOST_OUTPUT_TAG]{0}
uiText.wintoolkitSessionTerminatedByUser = Sessione WinToolkit terminata dall'utente.
uiText.wintoolkitStyledMessageTag01 = [WINTOOLKIT_STYLED_MESSAGE_TAG] {0}: {1}
uiText.wintoolkitStyledMessageTagInfoHeader0 = [WINTOOLKIT_STYLED_MESSAGE_TAG] Informazioni: INTESTAZIONE: {0}.

# -- Warning — warnings, cautions, recoverable issues

cleanerRule.clearEventLogs = Cancella registri eventi
uiText.01AttemptFailed2ILlTryAgain = Tentativo {0}/{1} fallito: {2}. Riprovo...
uiText.0Discontinued = {0} interrotto.
uiText.0IsEmptyUsingFallbackStaticMenu = \\{0} è vuoto, utilizzando il menu statico di fallback.
uiText.0NotFoundAfterLoading = \\{0} non trovato dopo il caricamento.
uiText.asset0NotFound = Asset '{0}' non trovato.
uiText.attentionGitHasNotBeenInstalledOrItMayNotWorkProperly = Attenzione: Git non è stato installato oppure potrebbe non funzionare correttamente.
uiText.cannotGetParametersForFunction01 = Impossibile ottenere i parametri per la funzione '{0}': {1}.
uiText.checkboxReadingError0 = Errore lettura checkbox: {0}.
uiText.chromePolicySet01 = Policy Chrome impostata: {0} = {1}
uiText.cleanedValuesIn0 = Puliti valori in {0}
uiText.compressArchiveNotAvailableGuiReportSavedIn0 = Compress-Archive non disponibile. Report GUI salvato in: {0}.
uiText.coreScriptNotFoundAt0WithinJob = Script principale non trovato in {0} all'interno del lavoro.
uiText.couldNotCheckBitlockerStatus0 = Impossibile verificare lo stato di Bitlocker: {0}.
uiText.couldNotConfigureExecutebutton = Impossibile configurare ExecuteButton.
uiText.couldNotGetLocalPathForEmoji0Skipping = Impossibile ottenere il percorso locale per l'emoji '{0}'. Saltare.
uiText.couldNotLoadCategorysystemIcon = Impossibile caricare l'icona CategorySystem.
uiText.couldNotLoadExecutebuttonIcon = Impossibile caricare l'icona ExecuteButton.
uiText.couldNotLoadOutputlogIcon = Impossibile caricare l'icona OutputLog.
uiText.couldNotLoadSomeIcons0 = Impossibile caricare alcune icone: {0}.
uiText.couldNotLoadTooliconimage0 = Impossibile caricare ToolIconImage: {0}.
uiText.crashAccessViolationExitcode0RipristinoDatabase = Arresto anomalo di ACCESS_VIOLATION (codice di uscita: {0}). Banca dati Ripristino.
uiText.crashDetectedExitcode0AccessViolationAdvancedRecoveryAttempt = Crash rilevato (ExitCode: {0} = ACCESS_VIOLATION). Tentativo ripristino avanzato.
uiText.deepOptimizationOfMicrosoftOffice = Ottimizzazione profonda di Microsoft Office.
uiText.deepTestFailedExitcode0Details1 = Test profondo fallito: ExitCode={0}. Dettagli: {1}.
uiText.deepValidationFailedExitcode0Details1 = Validazione profonda fallita (ExitCode={0}). Dettagli: {1}
uiText.downloadFailed0 = Download fallito: {0}.
uiText.driveroverridesJsonNotFoundIn0 = DriverOverrides.json non trovato in {0}
uiText.duration0 = Durata: {0}
uiText.emptyInputTryAgain = Input vuoto. Riprova.
uiText.errorReadingLocalCacheVersion0 = Errore lettura versione cache locale: {0}.
uiText.failedToGetRemoteVersion0AForcedDownloadOrFallbackMayBeRequired = Fallito recupero versione remota: {0}. Potrebbe essere necessario un download forzato o fallback.
uiText.failedToLoadOrDownloadWindowIcon0 = Impossibile caricare o scaricare l'icona della finestra: {0}.
uiText.failedToSetDefaultTerminal0 = Impossibile impostare terminale predefinito: {0}.
uiText.fontInstallationViaWingetQuickMethod = Installazione font tramite WinGet (Metodo Rapido).
uiText.function0NotFoundAfterDotSourcingWithinJob = Funzione '{0}' non trovata dopo il dot-sourcing all'interno del lavoro.
uiText.iInteractiveInputBypassedFor0DefaultChoiceY = ℹ Input interattivo bypassato per: '{0}'. Scelta predefinita 'Y'.
uiText.importantWarning = AVVERTENZA IMPORTANTE
uiText.interactiveInputDetected0NotSupportedInGuiMode = Input interattivo rilevato: {0} - Non supportato in modalità GUI.
uiText.invalidChoiceEnterNumbersBetween0 = Scelta non valida. Inserisci numeri compresi tra {0}.
uiText.microsoftAppInstallerInstallationFailed = Impossibile installare Microsoft.AppInstaller.
uiText.microsoftAppInstallerNotFoundInstalling = Microsoft.AppInstaller non trovato. Installazione in corso.
uiText.newCoreVersion0AvailableCurrent1DownloadInProgress = Nuova versione Core ({0}) disponibile (attuale: {1}). Download in corso.
uiText.noEndpointFoundInTemplateSkipping0 = Nessun endpoint trovato nel modello. Saltare: {0}.
uiText.noGuiOrCoreLogFilesFoundForReporting = Nessun file log della GUI o del Core trovato per la segnalazione.
uiText.noPs1ModulesFound0OperationCanceled = Nessun modulo .ps1 trovato in {0}. Operazione annullata.
uiText.pendingRebootDetectedForWindowsUpdates = Rilevato riavvio pendente per aggiornamenti Windows
uiText.persistentCrashAfterDatabaseRestore = Crash persistente dopo ripristino database.
uiText.persistentCrashStartingCompleteReinstallationOfWinget = Crash persistente. Avvio reinstallazione completa Winget.
uiText.phase1InsufficientStartingPhase2AdvancedRecovery = Fase 1 insufficiente. Avvio Fase 2: Ripristino Avanzato.
uiText.proceedWithCaution = PROCEDERE CON ATTENZIONE
uiText.quickRecoveryFailedAttemptAdvancedSlowerMethod = Ripristino veloce fallito. Tentativo metodo avanzato (più lento).
uiText.repairOperationTimedOut = Timeout: l'operazione ha superato il limite di tempo ed è stata terminata.
uiText.restoreCompletedButWingetMayNotWork = Ripristino completato ma winget potrebbe non funzionare.
uiText.runningCommand01Timeout2S = Comando in esecuzione: {0} {1} (Timeout: {2}s)
uiText.settingWindowsTerminalAsDefaultViaRegistry = Impostazione Windows Terminal come predefinito via Registry.
uiText.skipped0 = Saltato: {0}
uiText.systemInfoNotAvailable = Info sistema non disponibili.
uiText.systemRebootCancelled = Riavvio del sistema annullato.
uiText.templateFileNotFoundIn0 = File template non trovato in: {0}
uiText.theGuiCannotContinueWithoutTheCoreScript = La GUI non può continuare senza lo script principale.
uiText.timediffMeasure = MISURA TIMEDIFF
uiText.timeoutAfter0Seconds = Timeout dopo {0} secondi.
uiText.timeoutReachedAfter0SecondsProcessTermination = Timeout raggiunto dopo {0} secondi, terminazione processo...
uiText.toolsFolderNotFoundIn0 = Cartella tools non trovata in: {0}
uiText.unableToCheckWindowsUpdateStatus0 = Impossibile verificare stato aggiornamenti Windows: {0}
uiText.unableToClose0 = Impossibile chiudere: {0}.
uiText.unableToExtractNumericPartFromLocale0IAssume000ForComparison = Impossibile estrarre la parte numerica dalla versione locale '{0}'. Assumo 0.0.0 per confronto.
uiText.unableToExtractNumericPartFromRemoteVersion0IAssume000ForComparison = Impossibile estrarre la parte numerica dalla versione remota '{0}'. Assumo 0.0.0 per confronto.
uiText.unableToExtractRemoteVersionFromCoreScriptIAssume000ForComparison = Impossibile estrarre versione remota dal Core Script. Assumo 0.0.0 per confronto.
uiText.unableToExtractVersionFromLocalCacheIAssume000ForComparison = Impossibile estrarre la versione dalla cache locale. Assumo 0.0.0 per confronto.
uiText.unableToExtractVersionFromNewlyDownloadedCore = Impossibile estrarre versione dal Core appena scaricato.
uiText.unableToInstallWindowsTerminalViaAnyAutomaticMethod = Impossibile installare Windows Terminal tramite qualsiasi metodo automatico.
uiText.unableToOpenBrowser0 = Impossibile aprire il browser: {0}.
uiText.unableToSetPermissionsOn01 = Impossibile impostare permessi su '{0}': {1}.
uiText.unableToStartExternalProcess = Impossibile avviare il processo esterno.
uiText.warn = [AVVISARE]
uiText.warningInstallingSubsequentPackagesViaWingetMayFail = Attenzione: l'installazione dei pacchetti successivi via Winget potrebbe fallire.
uiText.windowsTerminalAssetMsixbundleNotFound = Asset .msixbundle di Windows Terminal non trovato.
uiText.windowsUpdateInstallationServiceCurrentlyRunning = Servizio installazione aggiornamenti Windows attualmente in esecuzione
uiText.wingetDidNotRespondWithin0SecondsIContinueAnyway = Winget non ha risposto entro {0} secondi. Proseguo comunque.
uiText.wingetDoesnTRespondFastRecoveryAttemptCore = Winget non risponde. Tentativo di ripristino veloce (Core).
uiText.wingetInstalledDeepValidationWithAnomaliesPossibleNetworkOrDbProblems = Winget installato. Validazione profonda con anomalie (possibili problemi di rete o DB).
uiText.wingetNotFoundInPath = Winget non trovato nel PATH.
uiText.wingetNotFoundInSystem = Winget non trovato nel sistema.
uiText.wingetNotFunctionalAfterAllAttempts = Winget non funzionale dopo tutti i tentativi.
uiText.wingetReturnedCode0TheFontMayRequireATerminalRestart = WinGet ha restituito codice {0}. Il font potrebbe richiedere un riavvio del terminale.
uiText.wintoolkitStyledMessageTagWarningTimeoutReachedAfter0SecondsTerminatingProcess = [WINTOOLKIT_STYLED_MESSAGE_TAG][Warning] Timeout raggiunto dopo {0} secondi, terminazione processo.

# -- Error — errors, failures, critical issues

cleanerRule.errorReports = Rapporti di errore
sourceText.completedWithErrors = Completato con errori
uiText.0CompletedWithErrors1 = {0} completato con errori: {1}.
uiText.0Failed1 = {0} fallito: {1}.
uiText.advancedInstallationViaMicrosoftWingetClientModule = Installazione avanzata tramite modulo Microsoft.WinGet.Client.
uiText.appxInstallFailed01 = Installazione di AppX non riuscita ({0}): {1}
uiText.archiveCopyFailed = Copia dell'archivio non riuscita.
uiText.assetUrlRetrievalError0 = Errore recupero URL asset: {0}.
uiText.cached0 = Salvato in cache: {0}.
uiText.checkForJetbrainsmonoNerdFont = Verifica presenza JetBrainsMono Nerd Font.
uiText.checkingMicrosoftAppInstallerPackage = Verifica del pacchetto Microsoft.AppInstaller.
uiText.checkWingetFunctionality = Verifica funzionalità Winget.
uiText.closingOfficeProcesses = Chiusura processi Office.
uiText.coreVersion0 = Versione principale: {0}.
uiText.coreVersionDownloaded0 = Versione Core scaricata: {0}.
uiText.coreVersionFromFallbackCache0 = Versione Core da cache fallback: {0}.
uiText.couldNotMinimizeConsoleNonCritical = Impossibile minimizzare la console (non critico).
uiText.criticalError0 = Errore critico: {0}.
uiText.criticalErrorDuringSetup0 = Errore critico durante il setup: {0}.
uiText.criticalErrorInReset0 = Errore critico nel reset: {0}
uiText.criticalErrorWhileLoadingCore0 = ERRORE CRITICO durante caricamento Core: {0}.
uiText.deepTestExecutionOfWingetSearchForPacketsOnTheNetwork = Esecuzione test profondo di Winget (ricerca pacchetti in rete).
uiText.deepValidationError0 = Errore validazione profonda: {0}.
uiText.dismExportFailedWithExitcode0 = Esportazione DISM non riuscita con ExitCode: {0}.
uiText.download0 = Scarica {0}...
uiText.downloadCoreScriptFromGitHub = Scarica Core Script da GitHub.
uiText.downloadError0 = Errore download: {0}
uiText.downloadFailedAfter0Attempts1 = Download fallito dopo {0} tentativi: {1}.
uiText.downloadingIconFor0From1 = Icona di download per '{0}' da {1}.
uiText.driveroverridesJsonDownloadFailedUseLocalCacheIfAvailable = Download DriverOverrides.json fallito, uso cache locale se disponibile.
uiText.ensuringAllRequiredIconsAreAvailableLocally = Garantire che tutte le icone richieste siano disponibili localmente.
uiText.error = [ERRORE]
uiText.errorAdministratorPrivilegesRequired = [ERRORE] Sono richiesti privilegi di amministratore.
uiText.errorDuring01 = Errore durante {0}: {1}
uiText.errorDuringDatabaseRestore0 = Errore durante ripristino database: {0}.
uiText.errorDuringDotSourcingCore0 = Errore durante dot-sourcing Core: {0}.
uiText.errorDuringIconSynchronization0 = Errore durante la sincronizzazione delle icone: {0}.
uiText.errorDuringInitializationLoaded0 = Errore durante inizializzazione Loaded: {0}.
uiText.errorDuringWingetDeepTest0 = Errore durante il test profondo di Winget: {0}.
uiText.errorDuringWingetTest0 = Errore durante test Winget: {0}.
uiText.errorExecutingFunction0WithinJob1 = Errore durante l'esecuzione della funzione '{0}' all'interno del lavoro: {1}.
uiText.errorFailedToCreateIconDirectory0 = [ERRORE] Impossibile creare la directory delle icone: {0}.
uiText.errorFailedToInitializeLogging0 = [ERRORE] Impossibile inizializzare la registrazione. {0}.
uiText.errorFailedToLoad01 = [ERRORE] Impossibile caricare: {0} - {1}.
uiText.errorGeneratingDynamicMenu0 = Errore durante la generazione del menu dinamico: {0}.
uiText.errorInstallingFont0 = Errore durante l'installazione font: {0}.
uiText.errorInterruptingJob0 = Errore durante l'interruzione del job: {0}.
uiText.errorPreparingGuiLogs0 = Errore durante la preparazione dei log GUI: {0}.
uiText.errorRestoringDatabase0 = Errore durante ripristino database: {0}.
uiText.errorRestoringWinget0 = Errore durante il ripristino Winget: {0}.
uiText.errors0 = Errori: {0}
uiText.errorSendingLog0 = Errore invio log: {0}.
uiText.errorStartingJob01 = Errore avvio job '{0}': {1}.
uiText.errorUpdatingSystemInformation0 = Errore durante l'aggiornamento delle informazioni di sistema: {0}.
uiText.exceptionInStartDeepdiskrepair = Eccezione in Start-DeepDiskRepair
uiText.exceptionWhileRunningExternalCommand = Eccezione durante l'esecuzione del comando esterno
uiText.failedToCreateWindow0 = Impossibile creare la finestra: {0}.
uiText.failedToDotSourceCoreScriptWithinJob0 = Impossibile eseguire il dot-source dello script Core all'interno del lavoro: {0}.
uiText.failedToDownloadIcon01 = Impossibile scaricare l'icona '{0}': {1}.
uiText.failedToInstallWingetClientModule0 = Impossibile installare modulo WinGet Client: {0}.
uiText.failedToRestart01 = Impossibile riavviare '{0}': {1}.
uiText.failedToRetrieveSystemInformationFromCore = Impossibile recuperare le informazioni di sistema da Core.
uiText.fatalErrorCoreScriptLoadingFailed = ERRORE IRREVERSIBILE: caricamento dello script principale non riuscito.
uiText.finalFile0Kb1Lines = File finale: {0} KB ({1} righe)
uiText.finalTestAfterReinstallation = Test finale dopo reinstallazione.
uiText.generatingDynamicMenuFromCore0 = Generazione del menu dinamico dal Core \\{0}.
uiText.getSysteminfoFunctionNotFound = Funzione Get-SystemInfo NON trovata!
uiText.gitInstallationError0 = Errore installazione Git: {0}
uiText.gpuAnalysisErrorReadingWin32Videocontroller0 = Analisi GPU: errore durante lettura Win32_VideoController: {0}
uiText.guiWindowClosedAttemptToStopTheJobInProgress = Finestra GUI chiusa. Tentativo di fermare il job in corso.
uiText.httpError01 = Errore HTTP {0}: {1}
uiText.individualRestartSuppressedAFinalRebootWillBeHandled = Riavvio individuale soppresso. Verrà gestito un riavvio finale.
uiText.installationFailedCode0 = Installazione fallita. Codice: {0}
uiText.installationFailedCode02 = Installazione fallita. Codice: {0}.
uiText.irreversibleFailureWritingFinalFile0 = Errore irreversibile durante la scrittura del file finale sul disco: {0}.
uiText.lifeProtectionActivated0 = PROTEZIONE VITALE ATTIVATA: {0}
uiText.loadingCoreFunctionsIntoMemoryGlobalScope = Caricamento funzioni Core in memoria (Global Scope).
uiText.localCoreVersionFound0Numeric1 = Versione Core locale trovata: {0} (Numerica: {1}).
uiText.microsoftAppInstallerUpdateError0 = Errore durante l'aggiornamento di Microsoft.AppInstaller: {0}.
uiText.moduleStatistics = STATISTICHE DEL MODULO
uiText.monitoringTimerRestarted = Timer monitoraggio riavviato.
uiText.noLocalCacheFoundForcedDownload = Nessuna cache locale trovata. Download forzato.
uiText.noteFontsViaWingetRequireRestartingTerminalOrExplorerToBeVisible = Nota: i font via WinGet richiedono il riavvio del Terminale (o di Explorer) per essere visibili.
uiText.pleaseWaitOperationInProgress = Attendere prego, operazione in corso.
uiText.powershellInstallationError0 = Errore installazione PowerShell: {0}.
uiText.preparingGuiErrorLogForReporting = Preparazione log errori GUI per la segnalazione.
uiText.pressAnyKeyToCancel = Premi un tasto qualsiasi per annullare...
uiText.profileConfigurationError0 = Errore configurazione profilo: {0}.
uiText.profileDirectoryUnavailable0 = Impossibile preparare la cartella del profilo PowerShell: {0}
uiText.profileNotInstalled0 = Il profilo PowerShell non è stato installato in {0}.
uiText.ohMyPoshThemeDownloadFailed0 = Il tema Oh My Posh non è stato scaricato o validato in {0}.
uiText.elevationSwitchedAccount0 = L'elevazione ha cambiato account: l'installazione avviata da {0} è in esecuzione come {1}. Profilo, tema e scorciatoia desktop vengono installati per {0}.
uiText.wingetRpcFailureDetected = WinGet non è riuscito con errore 0x800706BA: il server di distribuzione di App Installer non è disponibile, quindi i pacchetti non possono essere installati.
uiText.wingetRpcRecovered = WinGet è stato ripristinato dopo la registrazione del pacchetto App Installer.
uiText.wingetRpcRecoveryFailed = WinGet resta inutilizzabile: il server di distribuzione di App Installer non è raggiungibile.
uiText.hostsFileResetOnlyOnSourceFailure0 = Le sorgenti WinGet o Store non sono raggiungibili: vengono rimosse le voci di hosts che le bloccano. Le voci di privacy che hai aggiunto tu vengono mantenute.
uiText.defenderActiveDisablePrompt0 = Windows Defender è attivo. Si consiglia di disattivare temporaneamente la protezione in tempo reale. Premi INVIO dopo averlo disattivato, oppure premilo di nuovo per continuare comunque ({0}/{1}).
uiText.defenderPressEnterAfterDisabling0 = Premi INVIO dopo aver disattivato Windows Defender, oppure premilo di nuovo per continuare comunque.
uiText.defenderDisabledContinuing0 = Windows Defender è disattivato: si prosegue con l'installazione.
uiText.defenderStillActiveContinuing0 = Windows Defender è ancora attivo: si prosegue comunque. Alcune installazioni potrebbero fallire.
uiText.defenderActiveNonInteractive0 = Windows Defender è attivo. La protezione in tempo reale potrebbe causare il fallimento di alcune installazioni.
uiText.userScopeAligned0 = I tool installati durante l'installazione sono stati aggiunti al PATH di {0} ({1}). Apri un nuovo terminale per usarli.
uiText.userScopeAlreadyAligned0 = Il PATH di {0} contiene già i tool installati.
uiText.userScopeNotAligned0 = I tool sono stati installati nell'account elevato e non è stato possibile aggiungerli al PATH di {0} ({1}). Esegui di nuovo start.ps1 dalla tua sessione per installarli per il tuo utente.
uiText.forcedReinstallAppInstaller0 = Reinstallazione forzata del pacchetto Microsoft.DesktopAppInstaller.
uiText.quickRecoveryFailedAttemptForcedPackageReinstall = WinGet continua a non funzionare: tento una reinstallazione forzata di Microsoft.DesktopAppInstaller e Microsoft.WinGet.Client.
uiText.ram0Gb = RAM: {0} GB
uiText.reduction01LinesRemoved = Riduzione: {0} % ({1} righe rimosse)
uiText.reductionOffFlagMinifyNotDetected = Riduzione: OFF (Flag -Minify non rilevato)
uiText.remoteCoreScriptVersionRecovery = Recupero versione Core Script remota.
uiText.remoteCoreVersionDetected0Numeric1 = Versione Core remota rilevata: {0} (Numerica: {1}).
uiText.repairModuleFailed0 = Modulo Riparazione fallito: {0}.
uiText.repairWingetpackagemanagerFallito0 = Errore di riparazione di WinGetPackageManager: {0}.
uiText.repeatTestAfterDatabaseRestore = Ripetizione test dopo ripristino database.
uiText.resourceInitializationCoreScriptLoading = INIZIALIZZAZIONE RISORSE - Caricamento Core Script.
uiText.ripristinoDatabaseWinget = Ripristino database Winget.
uiText.shortcutCreationError0 = Errore creazione scorciatoia: {0}.
uiText.sources0Kb1Lines = Fonti: {0} KB ({1} righe)
uiText.standardWindowsTerminalInstallationFailed0FallbackToTheMicrosoftStore = Installazione Standard di Windows Terminal fallita: {0}. Fallback al Microsoft Store.
uiText.startExecution0 = Avvio esecuzione: {0}.
uiText.startingWingetAdvancedRepair = Avvio riparazione avanzata Winget...
uiText.startingWingetCoreRecoveryProcedure = Avvio procedura di ripristino Winget (Core).
uiText.startWingetDatabaseRecovery = Avvio ripristino database Winget.
uiText.startingWingetInstallVerification = Avvio procedura installazione/verifica Winget.
uiText.storageAndCompression = STOCCAGGIO E COMPRESSIONE
uiText.systemClockResynced = Orologio di sistema risincronizzato.
uiText.takingOwnershipFor0 = Assunzione proprietà per {0}.
uiText.terminalSettingsUpdateError0 = Errore aggiornamento settings terminal: {0}.
uiText.thisMayCauseMalfunctionsErrorsOrBehavior = Questo potrebbe causare malfunzionamenti, errori o comportamenti
uiText.tipManuallyDownloadWintoolkitPs1From = Suggerimento: Scarica manualmente WinToolkit.ps1 da:
uiText.total0CheckboxesFound = Trovati {0} checkbox totali.
uiText.trashEmptied = Cestino svuotato
uiText.unableToExtractOrInstallDependenciesFromTheOfficialZipError0 = Impossibile estrarre o installare le dipendenze dallo zip ufficiale. Errore: {0}.
uiText.unableToInstallWinget = Impossibile installare Winget.
uiText.unhandledException01 = ECCEZIONE NON GESTITA: {0} | {1}
uiText.unknownErrorsOccurred = Si sono verificati errori sconosciuti durante l'esecuzione dello script.
uiText.usingLocalCacheExpiredOrOlderButAvailableAsAFallback = Utilizzo cache locale (scaduta o meno recente, ma disponibile) come fallback.
uiText.windowsTerminalAppxInstallationFailed = Installazione di Windows Terminal Appx non riuscita.
uiText.windowsUpdateStatusCheck = Controllo stato aggiornamenti Windows...
uiText.wingetAdvancedInstallationError0 = Errore installazione avanzata Winget: {0}.
uiText.wingetCommandError0 = Errore comando Winget: {0}.
uiText.wingetCoreInstallationFailed = L'installazione di Winget Core non è riuscita.
uiText.wingetDeepValidationConnectivityDatabaseIntegrity = Validazione profonda Winget (connettività + integrità database).
uiText.wingetInstallationFailedOrFailedExitcode0FallbackToDirectDownload = Installazione Winget fallita o non riuscita (ExitCode: {0}). Fallback al download diretto.
uiText.wingetInstallationForWindowsTerminalFailed = Installazione Winget per Windows Terminal non riuscita.
uiText.wingetInstallationForWindowsTerminalFailed0 = Installazione Winget per Windows Terminal fallita: {0}.
uiText.wingetIntegrityValidationInProgressTimeout0S = Validazione integrità Winget in corso (timeout: {0} s)...
uiText.wingetMsixBundleInstallationFailed = Installazione Winget MSIX Bundle fallita.
uiText.wintoolkitIsReadyOnTheDesktop = WinToolkit è Pronto sul Desktop!
uiText.wintoolkitLoadedInLibraryMode = WinToolkit caricato in modalità LIBRERIA
uiText.wintoolkitStyledMessageTagErrorErroreDurante01 = [WINTOOLKIT_STYLED_MESSAGE_TAG][Errore] Errore durante {0}: {1}.
uiText.schannelTls12ModeReactivated0 = SCHANNEL TLS 1.2 {0} riattivato.
uiText.schannelCipherReenabled0 = SCHANNEL cipher {0} riabilitato.
uiText.hostsFileModifiedBackupSaved0 = File hosts modificato; backup salvato in {0}.
uiText.previousInterruptionDetectedRestoringUpdateServices = Rilevata una precedente interruzione: ripristino dello stato dei servizi Windows Update.
uiText.updateServicesRestoreIncomplete0 = Ripristino servizi Windows Update incompleto: {0}
uiText.dosvcNotRestoredKnownLimitation = Servizio Windows Update dosvc (Ottimizzazione recapito) non è stato ripristinato: limite noto di Windows. Il setup prosegue.
uiText.existingProfileSaved0 = Profilo esistente salvato in {0}.
uiText.windowsTerminalSettingsOverwrittenBackup0 = Impostazioni Windows Terminal sovrascritte con la versione distribuita; backup: {0}.

uiText.networkMeteredOptimizing0 = Ottimizzazione rete per blocco connessione a consumo...
uiText.networkMeteredNoActiveConnection0 = Nessuna connessione attiva a Internet trovata per l'ottimizzazione.
uiText.networkMeteredPrivate0 = Rete '{0}' impostata come PRIVATA.
uiText.networkMeteredActivated0 = Connessione a consumo ATTIVATA per '{0}'.
uiText.networkMeteredError0 = Errore durante l'ottimizzazione rete: {0}
uiText.windowsUpdateSettingsConfiguring0 = Configurazione impostazioni Windows Update (Driver, Deferral, No-Reboot)...
uiText.windowsUpdateSettingsApplied0 = Impostazioni Windows Update applicate.
uiText.windowsUpdateSettingsError0 = Errore configurazione Windows Update: {0}
uiText.restartWindowsUpdateService0 = Riavvio servizio Windows Update...
uiText.restartWindowsUpdateServiceSuccess0 = Servizio Windows Update riavviato.
uiText.restartWindowsUpdateServiceError0 = Impossibile riavviare wuauserv: {0}
uiText.restoreNetworkConnection0 = Ripristino connessione di rete...
uiText.restoreNetworkNoActiveConnection0 = Nessuna connessione attiva a Internet trovata per il ripristino.
uiText.restoreNetworkPrivate0 = Rete '{0}' impostata come PRIVATA.
uiText.restoreNetworkMeteredRemoved0 = Flag connessione a consumo RIMOSSO per '{0}'.
uiText.restoreNetworkFileSharingEnabled0 = Condivisione file e stampanti attivata.
uiText.restoreNetworkFileSharingError0 = Impossibile attivare la condivisione file e stampanti: {0}
uiText.restoreNetworkRestored0 = Connessione ripristinata su '{0}'.
uiText.restoreNetworkError0 = Errore durante il ripristino rete: {0}

# END uiText translations

'@


## JÐWØ®LÐ ØS Package Manager (Unified Dispatcher)

**Sintassi Unificata del Package Manager (jdwos)**

Con l'introduzione del nuovo Unified Dispatcher (jdwos) la gestione dell'intero ecosistema diventa ancora più rapida e coerente, abbandonando i vecchi comandi frammentati a favore di una sintassi moderna e intuitiva con scorciatoie (ALIAS) integrate.

---

### ⚙️ Il Core Package Manager: .JDW

Il gestore pacchetti `jdw` è l'infrastruttura nativa e indipendente progettata per la gestione dei pacchetti proprietari `.jdw` su **[JÐWØ®LÐ ØS](https://jdworld.github.io/jdworldos/jdwos-blog/mr_jack/83/index.html)**. A differenza dei pacchetti standard, il PM non viene distribuito come binario precompilato, ma richiede un bootstrap iniziale direttamente dai sorgenti per garantire l'integrità del sistema.

---

### ⚙️ [Multi-Repository](https://jdworld.github.io/jdworldos/jdwos-blog/mr_jack/768/index.html) del JÐWØ®LÐ ØS

* **[Ufficiale](https://github.com/JDWorld/jdwos-repo/releases/tag/latest) - Il nucleo centrale del sistema:** Librerie condivise, Meta-Package Selector, Menù Grafico PyQt6, Fastfetch Custom, ecc.
* **[TUI-Repo](https://github.com/JDWorld/jdwos-tui/releases/tag/Latest) - L’arsenale dedicato esclusivamente alle Text User Interface proprietarie:** Inferno Core, Local Agent AI, Netbird, Nuke, Stream Player, ecc. 
* **[3TH-Party](https://github.com/JDWorld/jdwos-3th/releases/tag/Latest) - Applicazioni, Media Center, Emulatori, ecc. di terze parti, come ad esempio:** Popamp Plus, PCSX2, XVB Player, ArtCraft, ecc.

---

### 🛠️ Protocollo di Installazione Pulita (Bootstrap)

Per agganciare `jdwos-pm` al tuo terminale locale ed eliminare automaticamente le tracce di compilazione, esegui i seguenti comandi nel terminale di bordo:

```bash
git clone https://github.com/JDWorld/jdwos-pm
cd jdwos-pm && chmod +x setup.sh
sudo ./setup.sh # Pulizia automatica a fine installazione, zero residui!
```

**Note:** 
* Lo script `setup.sh` installerà i binari core e provvederà a piallare chirurgicamente la cartella temporanea scaricata da Git, lasciando il sistema operativo totalmente pulito da scorie residue.
* Al termine del setup base del **JÐWØ®LÐ ØS Package Manager**, il sistema installa automaticamente il **[Meta-Package Selector](https://jdworld.github.io/jdworldos/jdwos-packages/jdwos-tui/mr_jack/621/index.html)** (`jdwos-meta-pkg`) rendendolo subito disponibile via terminale, per visualizzarlo scrivere `jdwos meta-pkg`

---

### 🛠️ Tutti i Comandi del Packages Manager (jdwos)

**Comandi utente:**
```bash
# Visualizza schermata di aiuto degli Alias
jdwos alias

# Visualizza schermata di aiuto del Packages Manager
jdwos help

# Visualizza la scheda tecnica completa del pacchetto (.jdw) selezionato (CLOUD/LOCALE)
jdwos info nome-pacchetto

# Elenca tutti i Pacchetti (.jdw) installati nel sistema
jdwos list

# Elenca tutti i pacchetti (.jdw) disponibili sul cloud
jdwos list-cloud

# Cerca un pacchetto (.jdw) per nome, descrizione o tag
jdwos search nome-pacchetto
```

**Comandi root:**
```bash
# Installa il pacchetto (.jdw) selezionato
sudo jdwos install nome-pacchetto

# Rimozione Chirurgica del pacchetto (.jdw) selezionato
sudo jdwos remove nome-pacchetto

# Aggiorna il singolo pacchetto (.jdw) selezionato
sudo jdwos update nome-pacchetto

# Aggiorna tutti i pacchetti (.jdw) installati nel sistema
sudo jdwos update-all
```

---

### 📜 Regolamento e Licenza d'Uso

Il codice sorgente del Package Manager `jdwos` è ufficialmente rilasciato sotto licenza **BSD a 2 Clausole (Simplified BSD License)**. 

Questo garantisce all'utente la massima libertà d'uso e modifica, tutelando al contempo l'esclusività e la chiusura dei moduli di sviluppo privati.

```text
Copyright (c) 2026, JDWorld OS. All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
   list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.
```

---

**Sviluppato come parte del sistema operativo personalizzato [JÐWØ®LÐ ØS](https://JDWorld.github.io/jdworldos/)**

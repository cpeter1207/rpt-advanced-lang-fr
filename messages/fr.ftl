no-links =
    .text = AUCUNE LIAISON
    .tts = Aucune liaison
    .morse = AUCUNE LIAISON

incoming-text =
    .text = { $source } dit : { $body }
    .tts = { $kind ->
        [node] Le nœud { $source } dit : { $body }
       *[callsign] { $source } dit : { $body }
        }
    .morse = { $source } DIT { $body }

peer-connected-local =
    .text = { $peer } connecté
    .tts = { $peer } est connecté
    .morse = { $peer } CONNECTE

peer-disconnected-local =
    .text = { $peer } déconnecté
    .tts = { $peer } est déconnecté
    .morse = { $peer } DECONNECTE

link-status =
    .text = { $count ->
        [1] LIAISON { $peer } { $mode ->
            [transceive] ÉMISSION ET RÉCEPTION
            [monitor] ÉCOUTE
           *[local] LOCAL
        }
       *[other] { $count } LIAISONS { $peer } { $mode ->
            [transceive] ÉMISSION ET RÉCEPTION
            [monitor] ÉCOUTE
           *[local] LOCAL
        }
    }
    .tts = { $count ->
        [1] Liaison { $peer } { $mode ->
            [transceive] émission et réception
            [monitor] écoute
           *[local] local
        }
       *[other] { $count } liaisons { $peer } { $mode ->
            [transceive] émission et réception
            [monitor] écoute
           *[local] local
        }
    }
    .morse = { $count ->
        [1] LIAISON { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ECOUTE
           *[local] LOCAL
        }
       *[other] { $count } LIAISONS { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ECOUTE
           *[local] LOCAL
        }
    }

last-keyed-none =
    .text = AUCUNE ÉMISSION RÉCENTE
    .tts = Aucune station n’a encore émis
    .morse = AUCUNE TX RECENTE

last-keyed =
    .text = DERNIÈRE ÉMISSION : { $peer }
    .tts = Dernier nœud à avoir émis : { $peer }
    .morse = DERNIERE TX { $peer }

peer-connected-third-party =
    .text = { $first } CONNECTÉ À { $second }
    .tts = { $first } est connecté à { $second }
    .morse = { $first } CONNECTE A { $second }

peer-disconnected-third-party =
    .text = { $first } DÉCONNECTÉ DE { $second }
    .tts = { $first } est déconnecté de { $second }
    .morse = { $first } DECONNECTE DE { $second }

day-of-week =
    .text = { $day ->
        [sunday] dimanche
        [monday] lundi
        [tuesday] mardi
        [wednesday] mercredi
        [thursday] jeudi
        [friday] vendredi
        *[saturday] samedi
    }
    .tts = { $day ->
        [sunday] dimanche
        [monday] lundi
        [tuesday] mardi
        [wednesday] mercredi
        [thursday] jeudi
        [friday] vendredi
        *[saturday] samedi
    }
    .morse = { $day ->
        [sunday] DIMANCHE
        [monday] LUNDI
        [tuesday] MARDI
        [wednesday] MERCREDI
        [thursday] JEUDI
        [friday] VENDREDI
        *[saturday] SAMEDI
    }

greeting-morning =
    .text = Bonjour
    .tts = Bonjour
    .morse = BONJOUR

greeting-afternoon =
    .text = Bon après-midi
    .tts = Bon après-midi
    .morse = BON APRES MIDI

greeting-evening =
    .text = Bonsoir
    .tts = Bonsoir
    .morse = BONSOIR

time-announcement =
    .text = { $greeting_text }. Il est { $time }.
    .tts = { $greeting_tts }. Il est { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [douze] { $period ->
            [am] minuit
           *[pm] midi
        }
        [une] { $hour }{ $join }heure
       *[other] { $hour }{ $join }heures
    }{ $join }{ $exact_hour ->
        [yes] pile
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }et{ $join }{ $second }{ $join }{ $second_number ->
                [1] seconde
               *[other] secondes
            }
           *[no] { "" }
        }
    }{ $hour ->
        [douze] { "" }
       *[other] { $join }{ $period ->
            [am] du matin
           *[pm] { $hour ->
                [une] de l’après-midi
                [deux] de l’après-midi
                [trois] de l’après-midi
                [quatre] de l’après-midi
                [cinq] de l’après-midi
               *[other] du soir
            }
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $hour ->
        [une] heure
       *[other] heures
    }{ $join }{ $exact_hour ->
        [yes] pile
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }et{ $join }{ $second }{ $join }{ $second_number ->
                [1] seconde
               *[other] secondes
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $number ->
        [0] zéro{ $join }zéro
        [1] une
       *[other] zéro{ $join }{ clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] zéro
        [1] une
        [2] deux
        [3] trois
        [4] quatre
        [5] cinq
        [6] six
        [7] sept
        [8] huit
        [9] neuf
        [10] dix
        [11] onze
        [12] douze
        [13] treize
        [14] quatorze
        [15] quinze
        [16] seize
        [17] dix-sept
        [18] dix-huit
        [19] dix-neuf
        [20] vingt
        [21] vingt et une
        [22] vingt-deux
        [23] vingt-trois
        [24] vingt-quatre
        [25] vingt-cinq
        [26] vingt-six
        [27] vingt-sept
        [28] vingt-huit
        [29] vingt-neuf
        [30] trente
        [31] trente et une
        [32] trente-deux
        [33] trente-trois
        [34] trente-quatre
        [35] trente-cinq
        [36] trente-six
        [37] trente-sept
        [38] trente-huit
        [39] trente-neuf
        [40] quarante
        [41] quarante et une
        [42] quarante-deux
        [43] quarante-trois
        [44] quarante-quatre
        [45] quarante-cinq
        [46] quarante-six
        [47] quarante-sept
        [48] quarante-huit
        [49] quarante-neuf
        [50] cinquante
        [51] cinquante et une
        [52] cinquante-deux
        [53] cinquante-trois
        [54] cinquante-quatre
        [55] cinquante-cinq
        [56] cinquante-six
        [57] cinquante-sept
        [58] cinquante-huit
        [59] cinquante-neuf
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = nœud,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Il est { $time }.
    .morse = { $time }

site-temperature =
    .text = Température : { $temperature }
    .tts = La température est de { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } : indisponible
    .tts = { $label } : indisponible.
    .morse = { $label } INDISPO

site-query-unavailable =
    .text = Mesure du site indisponible
    .tts = La mesure demandée est indisponible.
    .morse = MESURE INDISPO

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label } : { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } : actif
    .tts = { $label } : actif.
    .morse = { $label } ACTIF

site-input-inactive =
    .text = { $label } : inactif
    .tts = { $label } : inactif.
    .morse = { $label } INACTIF

site-unit-volts =
    .text = volts
    .tts = volts
    .morse = V

site-unit-amps =
    .text = ampères
    .tts = ampères
    .morse = A

site-unit-celsius =
    .text = degrés Celsius
    .tts = degrés Celsius
    .morse = C

site-unit-watts =
    .text = watts
    .tts = watts
    .morse = W

site-unit-joules =
    .text = joules
    .tts = joules
    .morse = J

site-unit-rpm =
    .text = tr/min
    .tts = tours par minute
    .morse = TR MIN

site-unit-percent =
    .text = pour cent
    .tts = pour cent
    .morse = POUR CENT

loop-rejected =
    .text = LIAISON AU NŒUD { $node } REFUSÉE : RISQUE DE BOUCLE
    .tts = Connexion à { $node } refusée pour éviter une boucle de liaisons
    .morse = LIAISON A { $node } REFUSEE BOUCLE

remote-command-unsupported =
    .text = LE NŒUD { $node } NE GÈRE PAS LES COMMANDES DISTANTES
    .tts = { $node } ne gère pas les commandes distantes
    .morse = NOEUD { $node } SANS CMD DISTANTE

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nœud { $node } { $callsign }
       *[node] nœud { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nœud { $node } { $callsign }
       *[node] nœud { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NOEUD { $node } { $callsign }
       *[node] NOEUD { $node }
    }

priority-group-selected =
    .text = { $group } : NŒUD { $peer } CONNECTÉ
    .tts = { $group }. Nœud { $peer } connecté.
    .morse = { $group } NOEUD { $peer } CONNECTE

priority-group-unavailable =
    .text = { $group } INDISPONIBLE
    .tts = { $group } est indisponible
    .morse = { $group } INDISPO

scheduled-link-change =
    .text = { $direction ->
        [connect] Connexion à { $target } dans { $time_remaining }
       *[disconnect] Déconnexion de { $target } dans { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] CONNEXION A { $target } DANS { $time_remaining }
       *[disconnect] DECONNEXION DE { $target } DANS { $time_remaining }
        }

repeater-timed-out =
    .text = Le relais a atteint sa limite d’émission après { $duration }.
    .tts = Le relais a atteint sa limite d’émission après { $duration }.
    .morse = TEMPO RELAIS APRES { $duration }

repeater-timeout-cleared =
    .text = La temporisation du relais a été réinitialisée.
    .tts = La temporisation du relais a été réinitialisée.
    .morse = TEMPO RELAIS REINIT

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mois
           *[other] { $count } mois
            }
        [week] { $count ->
            [one] { $count } semaine
           *[other] { $count } semaines
            }
        [day] { $count ->
            [one] { $count } jour
           *[other] { $count } jours
            }
        [hour] { $count ->
            [one] { $count } heure
           *[other] { $count } heures
            }
        [minute] { $count ->
            [one] { $count } minute
           *[other] { $count } minutes
            }
       *[second] { $count ->
            [one] { $count } seconde
           *[other] { $count } secondes
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] MOIS
        [week] SEM
        [day] J
        [hour] H
        [minute] MIN
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } et { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Niveau de crête : { $peak_dbfs } dBFS. Niveau efficace : { $rms_dbfs } dBFS.
    .tts = Niveau de crête : { $peak_dbfs } dBFS. Niveau efficace : { $rms_dbfs } dBFS.
    .morse = CRETE { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = aucun chiffre
    .tts = aucun chiffre
    .morse = AUCUN CHIFFRE
pad-test-overflow =
    .text = trop de chiffres
    .tts = trop de chiffres
    .morse = TROP DE CHIFFRES
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] étoile
        [pound] dièse
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ETOILE
        [pound] DIESE
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Commande de la radio distante exécutée.
    .morse = DIST OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] La radio distante est occupée. Réessayez.
        [stopped] La radio distante est indisponible.
        [stale_source] Commande de la radio distante annulée.
       *[rejected] Échec de la commande de la radio distante. Erreur { $code }.
        }
    .morse = REMOTE { $reason ->
        [busy] OCCUPE
        [stopped] INDISPO
        [stale_source] ANNULE
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatts
        [3] D C S
        [4] décibels
        [5] mots par minute
        [6] rapport
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] MPM
        [6] RAPPORT
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Fréquence de réception
        [2] Fréquence d’émission
        [3] Mode
        [4] Largeur de la bande passante
        [5] V F O de réception
        [6] V F O d’émission
        [7] Fréquences séparées
        [8] Décalage du relais
        [9] Accord incrémental en réception
        [10] Accord incrémental en émission
        [11] Puissance d’émission
        [12] C T C S S en émission
        [13] C T C S S en réception
        [14] D C S en émission
        [15] D C S en réception
        [16] Encodage C T C S S
        [17] Décodage C T C S S
        [20] Commande d’alternat
        [21] Détection de porteuse
        [100] Gain audio
        [101] Gain radiofréquence
        [102] Gain du microphone
        [103] Silencieux
        [104] Compression
        [105] Contrôle automatique du gain
        [106] Décalage de fréquence intermédiaire
        [107] Préamplificateur
        [108] Atténuateur
        [109] Réduction du bruit
        [110] Filtre coupe-bande étroit
        [111] Vitesse du manipulateur
        [200] Antenne
        [300] Suppresseur de parasites impulsionnels
        [301] Réduction du bruit activée
        [302] Filtre coupe-bande automatique
        [303] Filtre coupe-bande manuel
        [304] Compresseur activé
        [305] Coupleur d’antenne activé
        [306] Écoute
        [307] Accord incrémental en réception activé
        [308] Accord incrémental en émission activé
        [400] Source d’encodage
        [401] Source du signal de décodage
        [402] Source de programmation du décodage
        [403] D C S d’émission inversé
        [404] D C S de réception inversé
       *[other] Réglage { $selector }
        }
    .morse = REG { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts } : { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Réglages demandés.
        [applied] Réglages appliqués.
        [observed] Réglages observés.
       *[memory] Réglages de la mémoire.
        } { $available ->
        [0] Indisponible.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] DEM
        [applied] APPL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N D
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Réception en hertz
        [tx_hz] Émission en hertz
        [mode] Mode
        [bandwidth_hz] Bande passante en hertz
        [rx_vfo] V F O de réception
        [tx_vfo] V F O d’émission
        [split] Fréquences séparées activées
        [offset_hz] Décalage en hertz
        [rit_hz] Accord incrémental en réception, en hertz
        [rit_enabled] Accord incrémental en réception activé
        [xit_hz] Accord incrémental en émission, en hertz
        [xit_enabled] Accord incrémental en émission activé
        [power_mw] Puissance en milliwatts
        [channel] Canal
        [encode_source] Source de l’encodeur
        [encode_control_source] Source de commande de l’encodeur
        [encode_enabled] Encodeur activé
        [encode_ctcss_tenths_hz] Encodage C T C S S en hertz
        [encode_dcs_bits] Code D C S d’encodage
        [encode_inverted] Encodage inversé
        [decode_source] Source du décodeur
        [decode_control_source] Source de commande du décodeur
        [decode_enabled] Décodeur activé
        [decode_ctcss_tenths_hz] Décodage C T C S S en hertz
        [decode_dcs_bits] Code D C S de décodage
        [decode_inverted] Décodage inversé
        [tx_inhibited] Émission inhibée
        [receive_permitted] Réception autorisée
        [serviced_ptt] Alternat appliqué
        [running] Balayage en cours
        [paused] Balayage en pause
        [list] Liste de balayage
        [activity_hold] Maintien sur activité
        [direction] Sens du balayage
        [priority] Mémoire prioritaire
        [failed_memory] Mémoire en échec
        [last_error] Dernière erreur de balayage
        [deadline_ms] Délai avant la prochaine action, en millisecondes
        [skipped] Éléments ignorés
        [dwell_ms] Temps d’arrêt, en millisecondes
        [resume_delay_ms] Délai de reprise, en millisecondes
       *[memory] Mémoire actuelle
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BP HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SEP
        [offset_hz] DEC HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PUI MW
        [channel] CAN
        [encode_source] ENC SRC
        [encode_control_source] ENC CMD
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CMD
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT ACT
        [running] BALAY
        [paused] PAUSE
        [list] LISTE
        [activity_hold] MAINTIEN
        [direction] SENS
        [priority] PRI
        [failed_memory] MEM ECHEC
        [last_error] ERR BALAY
        [deadline_ms] SUIV MS
        [skipped] OMIS
        [dwell_ms] ARRET MS
        [resume_delay_ms] REPRISE MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Bande latérale supérieure
            [4] Bande latérale inférieure
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P du contrôleur
            [2] Externe
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P du contrôleur
            [2] Externe
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] indisponible
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N D
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Mémoire
       *[scans] Liste de balayage
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] BALAY
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, code { $selector }. Lecture { $read }, écriture { $write }. { $minimum } à { $maximum } { remote-unit.tts }, { $places } décimales.
    .morse = REG { $selector } L { $read } E { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DEC { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Sélecteur { $selector }, choix { $value }.
    .morse = REG { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Plus de { $catalog ->
        [capabilities] réglages
        [memories] mémoires
       *[scans] listes de balayage
        }.
    .morse = FIN { $catalog ->
        [capabilities] REG
        [memories] MEM
       *[scans] BALAY
        }

dtmf-macro-stopped =
    .text = Macro de commandes arrêtée
    .tts = Macro de commandes arrêtée
    .morse = MACRO ARRETEE

phone-authentication =
    .text = { $state ->
        [login] Saisissez le numéro de boîte, puis la touche dièse
        [password] Saisissez le mot de passe, puis la touche dièse
        [authenticated] Boîte vocale authentifiée
        [unavailable] Opération demandée indisponible
        [failed] Échec de la commande
       *[retry] Échec de la connexion. Saisissez le numéro de boîte, puis la touche dièse
        }
    .tts = { $state ->
        [login] Saisissez votre numéro de boîte, puis la touche dièse
        [password] Saisissez votre code d’accès, puis la touche dièse
        [authenticated] Boîte vocale authentifiée
        [unavailable] Opération demandée indisponible
        [failed] Échec de la commande
       *[retry] Échec de la connexion. Saisissez le numéro de boîte, puis la touche dièse
        }
    .morse = { $state ->
        [login] BOITE DIESE
        [password] CODE DIESE
        [authenticated] ACCES OK
        [unavailable] OPERATION INDISPO
        [failed] ECHEC CMD
       *[retry] ECHEC ACCES BOITE DIESE
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Opération demandée indisponible
        [muted] Audio coupé
        [unmuted] Audio rétabli
        [failed] Échec de la commande
       *[completed] Commande exécutée
        }
    .morse = { $result ->
        [unavailable] OPERATION INDISPO
        [muted] AUDIO COUPE
        [unmuted] AUDIO RETABLI
        [failed] ECHEC CMD
       *[completed] CMD EXECUTEE
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] La ligne est occupée.
        [unanswered] Personne n’a répondu à l’appel.
        [declined] L’appel a été refusé.
       *[failed] L’appel n’a pas pu aboutir.
        }
    .morse = ECHEC APPEL

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Composez votre numéro de boîte, puis { $terminator }.
        [pin] Saisissez votre code, puis { $terminator }. { voice-menu-back.tts }
        [retry] Accès refusé. Composez votre numéro de boîte, puis { $terminator }.
        [menu] { $voice ->
                [shown] Écouter : 1. Laisser un message : 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Téléphone vers radio : 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Annonces : 4.
               *[hidden] { "" }
            } Terminez par { $terminator }.
        [folders] Tapez 1 pour les messages reçus, 2 pour les messages gardés. { voice-menu-back.tts }
        [inbox] 1 écouter, 2 passer, 3 garder, 4 supprimer. { voice-menu-back.tts }
        [empty] Plus de messages. { voice-menu-back.tts }
        [destination] Composez le numéro de boîte du destinataire, puis { $terminator }. { voice-menu-back.tts }
        [record-rf] Maintenez la touche d’émission pour enregistrer. Relâchez pour finir. { voice-menu-back.tts }
        [record-phone] Enregistrez après le signal. Terminez par { $terminator }. { voice-menu-back.tts }
        [review] Enregistrement prêt. 1 écouter, 2 refaire, 3 { $review_action ->
                [send] envoyer
               *[save] garder
            }. { voice-menu-back.tts }
        [saved] Enregistré.
        [full] La boîte de messages est pleine.
        [interval] Saisissez l’intervalle en minutes, puis { $terminator }. { voice-menu-back.tts }
        [announcement] Nouvelle annonce : 0. Parcourir les annonces : 1. { voice-menu-back.tts }
       *[unavailable] Opération demandée indisponible.
        }
    .morse = { $state ->
        [mailbox] Composez votre numero de boite, puis { $terminator }.
        [pin] Saisissez votre code, puis { $terminator }. { voice-menu-back.morse }
        [retry] Acces refuse. Composez votre numero de boite, puis { $terminator }.
        [menu] { $voice ->
                [shown] Ecouter : 1. Laisser un message : 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telephone vers radio : 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Annonces : 4.
               *[hidden] { "" }
            } Terminez par { $terminator }.
        [folders] Tapez 1 pour les messages recus, 2 pour les messages gardes. { voice-menu-back.morse }
        [inbox] 1 ecouter, 2 passer, 3 garder, 4 supprimer. { voice-menu-back.morse }
        [empty] Plus de messages. { voice-menu-back.morse }
        [destination] Composez le numero de boite du destinataire, puis { $terminator }. { voice-menu-back.morse }
        [record-rf] Maintenez la touche d'emission pour enregistrer. Relachez pour finir. { voice-menu-back.morse }
        [record-phone] Enregistrez apres le signal. Terminez par { $terminator }. { voice-menu-back.morse }
        [review] Enregistrement pret. 1 ecouter, 2 refaire, 3 { $review_action ->
                [send] envoyer
               *[save] garder
            }. { voice-menu-back.morse }
        [saved] Enregistre.
        [full] La boite de messages est pleine.
        [interval] Saisissez l'intervalle en minutes, puis { $terminator }. { voice-menu-back.morse }
        [announcement] Nouvelle annonce : 0. Parcourir les annonces : 1. { voice-menu-back.morse }
       *[unavailable] Operation demandee indisponible.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Pour revenir, tapez { $back } zéro, puis { $terminator }.
    .morse = Pour revenir, tapez { $back } zero, puis { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [1] { $callsign } a un nouveau message.
       *[other] { $callsign } a { $count } nouveaux messages.
        }
    .morse = { $count ->
        [1] { $callsign } a un nouveau message.
       *[other] { $callsign } a { $count } nouveaux messages.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 suivante. 2 intervalle. 3 remplacer l’enregistrement. { voice-menu-back.tts }
    .morse = { $name }. 1 suivante. 2 intervalle. 3 remplacer l'enregistrement. { voice-menu-back.morse }

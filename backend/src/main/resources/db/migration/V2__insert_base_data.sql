-- ######################### EQUIPMENT I NUMERKI #########################
INSERT INTO base_item_entity (name,
                              item_type,
                              slot_type,
                              base_rizz,
                              base_strength,
                              base_agility,
                              base_endurance,
                              base_luck,
                              base_price,
                              image_path,
                              description)

    -- ######################### EQUIPMENT #########################
        -- ######################### GLOWA #########################
VALUES ('Iron Visor of the Watch', 'EQUIPMENT', 'HEAD', 0, 0, 7, 10, 5, 40, 'item-helmet-1.png', 'Smells faintly of cold steel and campfires.'),
       ('Crimson Crusader Greathelm', 'EQUIPMENT', 'HEAD', 0, 4, 0, 14, 0, 40, 'item-helmet-2.png', ''),
       ('Gilded Winged Helm', 'EQUIPMENT', 'HEAD', 0, 2, 10, 9, 10, 52, 'item-helmet-3.png', ''),
       ('Steel Bascinet', 'EQUIPMENT', 'HEAD', 0, 3, 3, 8, 0, 35, 'item-helmet-4.png', ''),
       ('Templar''s Heavy Sallet', 'EQUIPMENT', 'HEAD', 0, 7, 3, 12, 5, 45, 'item-helmet-5.png', ''),

       -- ######################### SZYJA #########################
       ('Amulet of the Sanctum', 'EQUIPMENT', 'NECK', 5, 5, 5, 8, 0, 35, 'item-necklace-1.png', 'Engraved with "Vault 509" on the back.'),
       ('Oathkeeper''s Pendant', 'EQUIPMENT', 'NECK', 12, 0, 0, 0, 20, 40, 'item-necklace-2.png', 'Best not to wear this in rival territory.'),
       ('Relic of the High Cleric', 'EQUIPMENT', 'NECK', 8, 2, 0, 5, 0, 43, 'item-necklace-3.png', ''),
       ('Aegis Medallion', 'EQUIPMENT', 'NECK', 2, 5, 2, 8, 0, 39, 'item-necklace-4.png', ''),

       -- ######################### GORA CIALA #########################
       ('Silverguard Breastplate', 'EQUIPMENT', 'UPPER_BODY', 2, 0, 7, 17, 8, 48, 'item-armor-1.png', ''),
       ('Sunforged Scale Mail', 'EQUIPMENT', 'UPPER_BODY', 0, 4, 5, 20, 0, 45, 'item-armor-2.png', ''),
       ('Obsidian Shadowplate', 'EQUIPMENT', 'UPPER_BODY', 0, 0, 0, 25, 3, 44, 'item-armor-3.png', ''),
       ('Bastion Full Plate', 'EQUIPMENT', 'UPPER_BODY', 0, 7, 0, 23, 0, 48, 'item-armor-4.png', ''),
       ('Vanguard Brigandine', 'EQUIPMENT', 'UPPER_BODY', 3, 0, 15, 14, 5, 47, 'item-armor-5.png', ''),

       -- ######################### DOL CIALA #########################
       ('Battered Buckler', 'EQUIPMENT', 'LOWER_BODY', 0, 5, 0, 18, 1, 38, 'item-shield-1.png', ''),
       ('Tower Shield of Valor', 'EQUIPMENT', 'LOWER_BODY', 4, 1, 7, 14, 0, 45, 'item-shield-2.png', ''),
       ('Bulwark Kite Shield', 'EQUIPMENT', 'LOWER_BODY', 0, 5, 0, 20, 0, 50, 'item-shield-3.png', ''),
       ('Duelist''s Heater Shield', 'EQUIPMENT', 'LOWER_BODY', 0, 2, 10, 16, 1, 42, 'item-shield-4.png', ''),
       ('Sovereign Crest Shield', 'EQUIPMENT', 'LOWER_BODY', 1, 1, 1, 16, 5, 47, 'item-shield-5.png', ''),

       -- ######################### STOPY #########################
       ('High Paladin Greaves', 'EQUIPMENT', 'FEET', 0, 3, 0, 14, 0, 44, 'item-boots-1.png', 'Adds a commanding presence to your stature.'),
       ('Mire-Strider Sabatons', 'EQUIPMENT', 'FEET', 5, 0, 15, 9, 3, 43, 'item-boots-2.png', ''),
       ('Worn Squire Boots', 'EQUIPMENT', 'FEET', 0, 5, 5, 11, 5, 32, 'item-boots-3.png', 'Should hold together for another ten winters.'),
       ('Ironclad Sollerets', 'EQUIPMENT', 'FEET', 0, 3, 0, 17, 0, 42, 'item-boots-4.png', ''),
       ('Windrunner Boots', 'EQUIPMENT', 'FEET', 0, 0, 27, 7, 10, 35, 'item-boots-5.png', ''),

       -- ######################### NADGARSTEK #########################
       ('Sunstone Signet Ring', 'EQUIPMENT', 'WRIST', 9, 4, 0, 3, 0, 40, 'item-ring-1.png', ''),
       ('Chronomancer''s Band', 'EQUIPMENT', 'WRIST', 13, 0, 0, 0, 8, 40, 'item-ring-2.png', ''),
       ('Ring of the Radiant Crown', 'EQUIPMENT', 'WRIST', 11, 0, 0, 3, 17, 45, 'item-ring-3.png', ''),
       ('Warden''s Iron Ring', 'EQUIPMENT', 'WRIST', 3, 6, 2, 0, 0, 37, 'item-ring-4.png', ''),
       ('Archon''s Seal Ring', 'EQUIPMENT', 'WRIST', 16, 2, 0, 0, 5, 46, 'item-ring-5.png', ''),

       -- ######################### EMBLEM #########################
       ('Emberblade', 'EQUIPMENT', 'EMBLEM', 10, 10, 8, 0, 0, 45, 'item-sword.png', 'Barely holds a spark, yet looks impressive.'),
       ('Crimson Cleaver', 'EQUIPMENT', 'EMBLEM', 2, 15, 0, 0, 5, 50, 'item-axe.png', 'Bears the mark of a northern warlord.'),
       ('Apprentice''s Maul', 'EQUIPMENT', 'EMBLEM', 6, 12, 1, 1, 5, 40, 'item-hammer.png', 'Confiscated from a careless novice.'),
       ('Sentinel''s Pike', 'EQUIPMENT', 'EMBLEM', 0, 13, 3, 0, 8, 37, 'item-spear.png', ''),
       ('Swiftblade Gladius', 'EQUIPMENT', 'EMBLEM', 3, 8, 15, 0, 12, 35, 'item-short-sword.png', ''),
       ('Sanctified Morning Star', 'EQUIPMENT', 'EMBLEM', 14, 9, 0, 0, 10, 50, 'item-mace.png', ''),

        -- ######################### NUMERKI DO SZATNI #########################
       ('Mystery chest 1', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 1, 0, 'item-chest-1.png', 'Armorer will help you open it.'),
       ('Mystery chest 2', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 1, 0, 'item-chest-1.png', 'Armorer will help you open it.'),
       ('Mystery chest 3', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 1, 0, 'item-chest-1.png', 'Armorer will help you open it.'),
       ('Mystery chest 4', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 1, 0, 'item-chest-1.png', 'Armorer will help you open it.'),
       ('Mystery chest 5', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 1, 0, 'item-chest-1.png', 'Armorer will help you open it.'),
       ('Mystery chest 6', 'ITEM_TOKEN', 'NONE', 0, 0, 0, 0, 10, 0, 'item-chest-2.png', 'Armorer will help you open it.')
;

-- ######################### DRINKI #########################
INSERT INTO base_item_entity (name,
                              item_type,
                              slot_type,
                              base_rizz,
                              base_strength,
                              base_agility,
                              base_endurance,
                              base_luck,
                              base_price,
                              duration_in_seconds,
                              effect_type,
                              effect_value,
                              image_path,
                              is_premium,
                              description
)
-- ######################### 1 STRONA #########################
VALUES  ('Draught of Swiftness',       'DRINK', 'NONE', 0, 0, 30, 0, 0, 120, 1200, 'STAT_BONUS', 0, 'item-drink-1.png', FALSE, 'Chilled dark herbal infusion that sharpens your reflexes.'),
        ('Ironbark Brew',              'DRINK', 'NONE', 0, 30, 0, 0, 0, 170, 1500, 'STAT_BONUS', 0, 'item-drink-2.png', FALSE, 'A hearty golden ale brewed for seasoned defenders.'),
        ('Crimson Elixir of Insight',  'DRINK', 'NONE', 0, 0, 0, 35, 0, 160, 1800, 'STAT_BONUS', 0, 'item-drink-3.png', FALSE, 'Potent blood-cherry tonic favored by order scholars.'),
        ('Vial of Pure Might',         'DRINK', 'NONE', 35, 0, 0, 0, 0, 140, 900,  'STAT_BONUS', 0, 'item-drink-4.png', FALSE, 'Fiery distillate that surges raw power through your veins.'),
        ('Quicksilver Shot',           'DRINK', 'NONE', 0, 0, 70, 0, 0, 200, 600,  'STAT_BONUS', 0, 'item-drink-5.png', FALSE, 'A small, volatile draught granting blinding speed.'),
        ('Alchemist''s Spirit',        'DRINK', 'NONE', 0, 0, 0, 0, 40, 150, 1500, 'STAT_BONUS', 0, 'item-drink-6.png', FALSE, 'Ninety-five proof arcane essence—only for true veterans.'),
        ('Nectar of Mild Vigor',       'DRINK', 'NONE', 20, 0, 0, 0, 0, 130, 1200, 'STAT_BONUS', 0, 'item-drink-7.png', FALSE, 'A light, citrus-infused tonic for aspiring squires.'),
        ('Paladin''s Stout',           'DRINK', 'NONE', 0, 20, 0, 0, 0, 100, 2400, 'STAT_BONUS', 0, 'item-drink-8.png', FALSE, 'A heavy tavern specialty that bolsters stamina.'),
        -- ######################### 2 STRONA #########################
        ('Emerald Wind Tonic',         'DRINK', 'NONE', 0, 0, 65, 0, 0, 220, 1080, 'STAT_BONUS', 0, 'item-drink-9.png', FALSE, 'Refreshing infusion of crushed mint and wild lime.'),
        ('Sunfire Nectar',             'DRINK', 'NONE', 0, 0, 0, 0, 55, 250, 1260, 'STAT_BONUS', 0, 'item-drink-10.png', FALSE, 'Exotic golden elixir with a sweet, radiant aroma.'),
        ('Elixir of Sovereign Grace',  'DRINK', 'NONE', 0, 0, 0, 0, 0, 280, 1500, 'RIZZ_MULTIPLIER', 50, 'item-drink-11.png', FALSE, ''),
        ('Bloodfury Concoction',       'DRINK', 'NONE', 0, 0, 0, 0, 0, 240, 1500, 'STRENGTH_MULTIPLIER', 75, 'item-drink-12.png', FALSE, ''),
        ('Arcane Roast Infusion',      'DRINK', 'NONE', 0, 0, 0, 45, 0, 230, 1500, 'STAT_BONUS', 0, 'item-drink-13.png', FALSE, ''),
        ('Blessed Vintage of Fortune', 'DRINK', 'NONE', 0, 0, 0, 0, 0, 200, 1200, 'LUCK_MULTIPLIER', 100, 'item-drink-14.png', FALSE, 'A rare, aged reserve from the southern vineyards.'),
        ('Beer',                       'DRINK', 'NONE', 0, 0, 0, 0, 0, 25,2700,    'MONEY_MULTIPLIER', 100, 'item-drink-beer.png', TRUE,'A mug of really good local beer.'),
        ('Wine',                       'DRINK', 'NONE', 0, 0, 0, 0, 0, 25,2700,    'AURA_MULTIPLIER', 100, 'item-drink-wine.png', TRUE, 'A cup of old, local wine.')
;

-- ######################### OPONENCI #########################
    INSERT INTO opponent_entity (name,
                             base_rizz,
                             base_strength,
                             base_agility,
                             base_endurance,
                             base_luck,
                             image_path)
VALUES ('Gruba', 3, 6, 1, 43, 1, 'opponent_gruba.png'),
       ('Dresiarz', 5, 8, 5, 36, 2, 'opponent_dresiarz.png'),
       ('Hiszpan', 9, 6, 7, 29, 2, 'opponent_hiszpan.png'),
       ('Ochroniarz', 6, 10, 6, 48, 7, 'opponent_ochroniarz.png'),
       ('Blondyna', 13, 6, 8, 27, 3, 'opponent_blondyna.png'),
       ('Menel', 4, 5, 3, 31, 10, 'opponent_menel.png'),
       ('DJ', 10, 7, 5, 41, 4, 'opponent_dj.png'),
       ('Barmanka', 8, 6, 6, 33, 4, 'opponent_bartender.png'),

        -- ######################### BOSSY #########################
       ('Andrzej Miękkowski', 50, 0, 5, 500, 5, 'boss_andrzej.png'),
       ('Borys Piotrenko', 0, 80, 10, 1000, 30, 'boss_piotrenko.png'),
       ('Maciej Kabanos', 300, 0, 400, 3500, 100, 'boss_kabanos.png'),
       ('Janusz Szutkowski', 0, 800, 200, 10000, 1200, 'boss_szutkowski.png');
-- JAK COS TO TE PNG KABANOSA JEST TYMCZASOWE BO CZAT JEST UPO I JUZ MI SIE NIECHCE ZMIENIAC

-- ######################### QUESTY #########################
INSERT INTO quest_entity (title,
                          description,
                          quest_tier,
                          quest_type,
                          opponent_id,
                          image_path)
    -- ######################### LATWE QUESTY #########################
VALUES ('Rizzowanie grubej', 'Wydajesz się być zdesperowany. Spróbuj może zrizzować grubą.', 'EASY', 'RIZZ_FIGHT', 1,
        'rizz_quest1.png'),
       ('Wyjaśnij Hiszpana', 'Wkurza mnie już ten Erazmus, pokaż mu gdzie jego miejsce!', 'EASY', 'STRENGTH_FIGHT', 3,
        'fight_quest6.png'),
       ('Pozbądź się menela', 'Jakiś menel wtargnął nam do lokalu. Pozbędziesz się go?', 'EASY', 'STRENGTH_FIGHT', 6,
        'fight_quest7.png'),
       ('Ogarnij DJ-a', 'Przemów do rozsądku temu DJ-owi, żeby puścił coś normalnego.', 'EASY', 'STRENGTH_FIGHT', 7,
        'fight_quest8.png'),
       ('Samotny menel', 'Szkoda mi się zrobiło tego menela, weź idź z nim zatańcz czy coś.', 'EASY', 'RIZZ_FIGHT', 6,
        'rizz_quest7.png'),
       ('Poderwij dresiarza', 'Widzisz tego dresa na parkiecie? Założę się że go nie poderwiesz!', 'EASY', 'RIZZ_FIGHT',
        2, 'rizz_quest4.png'),
       ('Zajmij barmankę', 'Mam do ciebie sprawę. Weź na parkiet barmankę żeby ją czymś zająć, odwdzięczę się!', 'EASY',
        'RIZZ_FIGHT', 8, 'rizz_quest8.png'),

    -- ######################### SREDNIE QUESTY #########################
       ('Erazmus z Hiszpanii', 'Jakiś nowy Erazmus jest dzisiaj w klubie. Dam ci dychę jak uda ci się go wyrwać!',
        'MEDIUM', 'RIZZ_FIGHT', 3, 'rizz_quest2.png'),
       ('Gruba ma problem', 'Ktoś zapytał się czy gruba pije i teraz trzeba ją ogarnąć. Załatw to!', 'MEDIUM',
        'STRENGTH_FIGHT', 1, 'fight_quest5.png'),
       ('Dresiarz robi młyn', 'Jakiś dresiarz robi awanturę na parkiecie. Będę wdzięczny jak postawisz go do pionu.',
        'MEDIUM', 'STRENGTH_FIGHT', 2, 'fight_quest2.png'),
       ('Poderwij barmankę', 'Jak poderwiesz barmankę postawię ci browara. Może nawet dwa.', 'MEDIUM', 'RIZZ_FIGHT', 8,
        'rizz_quest8.png'),
       ('Wkurzająca barmanka', 'Już dłużej nie wytrzymam z tą barmanką. Pokaż jej gdzie jest jej miejsce!', 'MEDIUM',
        'STRENGTH_FIGHT', 8, 'fight_quest9.png'),
       ('Poderwij DJ-a', 'Weź tego DJ-a na parkiet, to może chociaż przez chwilę poleci coś normalnego.', 'MEDIUM',
        'RIZZ_FIGHT', 7, 'rizz_quest10.png'),

    -- ######################### TRUDNE QUESTY #########################
       ('Pijany ochroniarz', 'Jeden z ochroniarzy chyba trochę za dużo wypił i zaczyna odwalać. Pójdziesz go ogarnąć?',
        'HARD', 'STRENGTH_FIGHT', 4, 'fight_quest4.png'),
       ('Poderwij blondynę', 'Widzisz tą blondynę przy stole? Stawiam moją dniówkę, że jej nie poderwiesz.', 'HARD',
        'RIZZ_FIGHT', 5, 'rizz_quest4.png'),
       ('Zrizzuj ochroniarza', 'Ja cie nie podpuszczam, ale...', 'HARD', 'RIZZ_FIGHT', 4, 'rizz_quest9.png'),
       ('Wywal DJ-a z klubu', 'Wywal tego DJ-a z lokalu, już się nie da słuchać tego co on puszcza!', 'HARD',
        'STRENGTH_FIGHT', 7, 'fight_quest8.png'),
       ('Wywalić dresiarza', 'Ten dresiarz rzuca się do wszystkich, wyrzuć go z lokalu', 'HARD', 'STRENGTH_FIGHT', 2,
        'fight_quest2.png'),

    -- ######################### BOSS QUESTY #########################
       ('Członek samorządu',
        'Studenci wydziału pracują nad pewnym niebezpiecznym dla rządu projektem. Trzeba go jakoś przekabacić, by im go uwalił i pozbyć się ich z uczelni. Dasz radę to zrobić?',
        'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Andrzej Miękkowski'), ''),
       ('Psychol z polibudy',
        'Zwany także niekiedy "Bestią z Pieprzniczek", czyli miejscowości z której pochodzi. Absolutny szaleniec i zwyrol, ktoś musi się nim zająć. Zrobisz to?',
        'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Borys Piotrenko'), ''),
       ('Król parkietu',
        'Ten świr praktycznie non-stop jest w klubie, więc musi mieć sporą wiedzę jakie osoby się tu pojawiają. Jedyny sposób na zdobycie tych informacji to wzięcie go w obroty na parkiecie. Jesteś gotowy?',
        'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Maciej Kabanos'), ''),
       ('Szef Mafii Czopkowskiej',
        'Poszukiwany przez Interpol, CIA i wiele innych służb. Skrajnie niebezpieczny, nawet nie chcesz wiedzieć jakich zbrodni się dopuścił. Dostaliśmy cynk, że może przebywać gdzieś w tym klubie. Dasz radę?',
        'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Janusz Szutkowski'), '');

-- ######################### KLASY POSTACI #########################
INSERT INTO character_class_entity (class_name,
                                    base_endurance,
                                    base_rizz,
                                    base_strength,
                                    base_agility,
                                    base_luck,
                                    base_money)
VALUES ('Nerd', 40, 5, 5, 7, 33, 300),
       ('Erasmus', 45, 13, 7, 10, 5, 250),
       ('Dres', 50, 8, 12, 10, 1, 200);

-- ######################### POJAZDY #########################
INSERT INTO base_vehicle_entity (name,
                                 image_path,
                                 price,
                                 time_reduction_percent)
VALUES ('Rower składak', 'bicycle.png', 5, 10),
       ('Hulajnoga ksiajomi', 'scooter.png', 10, 15),
       ('Sejczento', 'sejczento.png', 20, 25),
       ('Olep asra', 'olep_asra.png', 50, 50),
       ('Bwm f67', 'bwm_f67.png', 100, 60),
       ('Traktor USRUS', 'tractor.png', 200, 90);

-- ######################### ADMIN #########################
INSERT INTO user_entity(email, username, password, role)
VALUES ('admin@admin.pl', 'admin', '$2a$10$Tan2ga6Pji.v1tk3GP5p4O2dnDIAj7vitFJGGjPNrKy4q/DXg6aaW', 'ADMIN');
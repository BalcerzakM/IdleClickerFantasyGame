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
VALUES ('Bandit', 1, 8, 5, 40, 4, 'opponent_bandit.png'),
       ('Bear', 1, 7, 2, 46, 2, 'opponent_bear.png'),
       ('Dark demon', 10, 10, 10, 40, 5, 'opponent_dark_demon.png'),
       ('Drowned', 1, 5, 1, 45, 1, 'opponent_drowned.png'),
       ('Fire elemental', 8, 3, 6, 32, 8, 'opponent_fire_elemental.png'),
       ('Giant toad', 2, 8, 1, 50, 2, 'opponent_frog.png'),
       ('Ghoul', 3, 7, 2, 45, 4, 'opponent_ghoul.png'),
       ('Goblin', 1, 6, 9, 38, 5, 'opponent_goblin.png'),
       ('Goblin mage', 7, 1, 8, 38, 8, 'opponent_goblin_mage.png'),
       ('Green demon', 13, 7, 4, 42, 10, 'opponent_green_demon.png'),
       ('Harpy', 7, 7, 7, 40, 5, 'opponent_harpy.png'),
       ('Ice golem', 5, 10, 1, 46, 5, 'opponent_ice_golem.png'),
       ('Lizardman', 1, 11, 8, 45, 10, 'opponent_lizardman.png'),
       ('Giant flytrap', 2, 9, 1, 40, 15, 'opponent_monster_plant.png'),
       ('Mountain orc', 3, 12, 5, 42, 3, 'opponent_mountain_orc.png'),
       ('Mummy', 5, 7, 3, 34, 8, 'opponent_mummy.png'),
       ('Orc', 2, 10, 6, 40, 5, 'opponent_orc.png'),
       ('Red demon', 12, 12, 6, 52, 3, 'opponent_red_demon.png'),
       ('Robber', 1, 6, 12, 35, 10, 'opponent_robber.png'),
       ('Sand beast', 2, 7, 10, 39, 1, 'opponent_sand_beast.png'),
       ('Sand golem', 4, 11, 7, 43, 5, 'opponent_sand_golem.png'),
       ('Scorpio', 1, 9, 5, 50, 18, 'opponent_scorpio.png'),
       ('Skeleton archer', 1, 7, 12, 36, 10, 'opponent_skeleton_archer.png'),
       ('Skeleton wizard', 6, 1, 7, 34, 10, 'opponent_skeleton_wizard.png'),
       ('Spider', 5, 8, 3, 45, 11, 'opponent_spider.png'),
       ('Thug', 9, 6, 8, 40, 7, 'opponent_thug.png'),
       ('Tiger', 1, 10, 10, 43, 9, 'opponent_tiger.png'),
       ('Treant', 7, 9, 3, 48, 5, 'opponent_treant.png'),
       ('Undead knight', 9, 9, 9, 45, 9, 'opponent_undead_knight.png'),
       ('Undead rider', 6, 12, 20, 48, 10, 'opponent_undead_rider.png'),
       ('Werewolf', 2, 12, 8, 42, 13, 'opponent_werewolf.png'),
       ('Wraith', 7, 1, 1, 35, 3, 'opponent_wraith.png'),


       -- ######################### BOSSY #########################
       ('Bandit King', 50, 0, 30, 500, 5, 'boss_bandit_king.png'),
       ('Orc Warlord', 0, 80, 20, 1000, 30, 'boss_orc_warlord.png'),
       ('Bog Matriarch', 300, 0, 50, 3500, 80, 'boss_bog_matriarch.png'),
       ('Corrupt Magnate', 0, 800, 150, 8000, 400, 'boss_corrupt_magnate.png'),
       ('Grand Necromancer', 1500, 0, 100, 12000, 1300, 'boss_grand_necromancer.png'),
       ('Fallen Paladin', 0, 2400, 800, 20000, 1000, 'boss_fallen_paladin.png'),
       ('Desert Pharaoh', 4000, 0, 200, 27000, 4000, 'boss_desert_pharaoh.png'),
       ('Stone Colossus', 0, 5500, 100, 40000, 1000, 'boss_stone_colossus.png'),
       ('Demon Lord', 9000, 0, 1000, 36000, 3000, 'boss_demon_lord.png'),
       ('Ancient Dragon', 0, 12000, 2000, 60000, 7000, 'boss_ancient_dragon.png');

-- ######################### QUESTY #########################
INSERT INTO quest_entity (title,
                          description,
                          quest_tier,
                          quest_type,
                          opponent_id,
                          image_path)
VALUES
    -- EASY STRENGTH_FIGHT (10)
    ('Roadside Toll', 'A bandit keeps robbing grain carts near the east bridge. Clear him out before dusk.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Bandit'), 'quest15.png'),
    ('Cave Bear Trouble', 'A hungry bear has claimed the northern berry trail. Drive it away so foragers can return.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Bear'), 'quest7.png'),
    ('Pier Haunting', 'Something bloated crawled out of the harbor and scared off the fishermen. Put it back under.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Drowned'), 'quest1.png'),
    ('Cellar Pests', 'Goblins broke into the tavern pantry again. Kick them out and save the ale.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Goblin'), 'quest9.png'),
    ('Back-Alley Cutpurse', 'A sneaky robber lifted the mayor''s pocket watch. Track him down and make him hand it over.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Robber'), 'quest15.png'),
    ('Graveyard Watch', 'A skeleton archer is taking potshots at anyone passing the cemetery fence. Snap its bow.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Skeleton archer'), 'quest4.png'),
    ('Swamp Obstacle', 'A giant toad is blocking the only dry path through the marsh. Knock it out of the way.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Giant toad'), 'quest2.png'),
    ('Fresh Grave', 'A ghoul was spotted digging behind the old chapel. Put it back to rest.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Ghoul'), 'quest13.png'),
    ('Dusty Guardian', 'A restless mummy wandered out of the ruins and terrified the dig crew. Wrap it up for good.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Mummy'), 'quest5.png'),
    ('Tavern Brawler', 'A local thug refuses to pay his tab and threatens the staff. Teach him some manners.', 'EASY', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Thug'), 'quest8.png'),

    -- MEDIUM STRENGTH_FIGHT (10)
    ('Highway Ambush', 'A seasoned bandit is holding merchants for ransom on the trade road. Break his camp.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Bandit'), 'quest15.png'),
    ('Scale & Steel', 'A lizardman warrior challenged our town guard to a duel. Answer the call and win.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Lizardman'), 'quest9.png'),
    ('Dune Stinger', 'A giant scorpio buried itself near the oasis well. Exterminate it before it poisons the water.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Scorpio'), 'quest14.png'),
    ('Orchard Trap', 'A massive giant flytrap is swallowing stray livestock at the edge of town. Cut it down.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Giant flytrap'), 'quest9.png'),
    ('Bridge Brute', 'An orc is demanding tribute from every wagon crossing the stone bridge. Remove him by force.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Orc'), 'quest7.png'),
    ('Mirage Stalker', 'A sand beast keeps tearing up desert caravans at night. Hunt it down in the dunes.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Sand beast'), 'quest5.png'),
    ('Webbed Hollow', 'A venomous spider has spun its nest across the mine entrance. Clear the shaft for the miners.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Spider'), 'quest14.png'),
    ('Glacier Wall', 'An ice golem tumbled down the pass and sealed the lumber road. Shatter it into slush.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Ice golem'), 'quest3.png'),
    ('Winged Thief', 'A harpy keeps snatching shiny goods from market stalls. Clip her wings before she strikes again.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Harpy'), 'quest15.png'),
    ('Ancient Bark', 'An angry treant uprooted itself and blocked the forest shrine. Beat it back into slumber.', 'MEDIUM', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Treant'), 'quest7.png'),

    -- HARD STRENGTH_FIGHT (10)
    ('Marsh Warlord', 'A fierce lizardman champion is rallying raiders in the swamp. Stop him before they march.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Lizardman'), 'quest9.png'),
    ('Jungle Apex', 'A ruthless tiger has been hunting patrols near the border fort. Take down the beast.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Tiger'), 'quest9.png'),
    ('Peak Crusher', 'A mountain orc descended from the cliffs and wrecked the watchtower. Send him packing.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Mountain orc'), 'quest6.png'),
    ('Colossus of Dust', 'A towering sand golem is crushing every expedition to the sunken temple. Crumble it.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Sand golem'), 'quest5.png'),
    ('Full Moon Terror', 'A werewolf tore through the sheepfolds last night. Slay the beast before the next sunset.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Werewolf'), 'quest13.png'),
    ('Cursed Champion', 'An undead knight guards the bridge to the old keep, slaying all challengers. Break his shield.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Undead knight'), 'quest4.png'),
    ('Phantom Charge', 'An undead rider patrols the valley road at breakneck speed. Unhorse him if you can.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Undead rider'), 'quest13.png'),
    ('Infernal Juggernaut', 'A red demon stormed the outer gates looking for a real fight. Give him one he will regret.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Red demon'), 'quest11.png'),
    ('Shadow Duelist', 'A dark demon issued an open challenge in the town square. Defeat him to lift the town''s dread.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Dark demon'), 'quest11.png'),
    ('Canyon Sovereign', 'An unusually tough scorpio has killed three hunters already. Bring back its stinger as proof.', 'HARD', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Scorpio'), 'quest8.png'),

    -- EASY RIZZ_FIGHT (10)
    ('Sparking Nuisance', 'A goblin mage keeps setting haystacks on fire with bad spells. Out-cast the little pyromaniac.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Goblin mage'), 'quest10.png'),
    ('Bone Apprentice', 'A skeleton wizard is practicing weak curses in the crypt. Teach him proper arcane discipline.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Skeleton wizard'), 'quest4.png'),
    ('Whispering Shade', 'A mournful wraith keeps haunting the library stacks. Banish it with a stronger spell.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Wraith'), 'quest3.png'),
    ('Hearth Rogue', 'A fire elemental escaped the blacksmith''s forge. Cool it down before it burns the roof.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Fire elemental'), 'quest11.png'),
    ('Croaking Curse', 'A giant toad swallowed an enchanted ring and now belches magic sparks. Un-hex the beast.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Giant toad'), 'quest2.png'),
    ('Hexed Corpse', 'A ghoul wandered out of a cursed swamp radiating dark magic. Purge the spell keeping it up.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Ghoul'), 'quest13.png'),
    ('Runic Sprout', 'A giant flytrap is emitting strange sleeping spores from its magical bloom. Counter its aura.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Giant flytrap'), 'quest9.png'),
    ('Shamanic Bluff', 'An orc claims to be a mighty sorcerer after finding a glowing rock. Expose him in a magic duel.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Orc'), 'quest7.png'),
    ('Sandstorm Spark', 'A sand beast kicked up an unnatural dust whirl. Dispel its wild magic and calm the road.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Sand beast'), 'quest5.png'),
    ('Howling Hex', 'A werewolf is howling under a faint moon curse. Break the enchantment clouding its mind.', 'EASY', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Werewolf'), 'quest8.png'),

    -- MEDIUM RIZZ_FIGHT (10)
    ('Arcane Trickster', 'A clever goblin mage stole a scroll from the academy. Win it back in a magical showdown.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Goblin mage'), 'quest10.png'),
    ('Crypt Necromancer', 'A skeleton wizard is raising dead rodents in the sewers. Silence his spells for good.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Skeleton wizard'), 'quest8.png'),
    ('Blazing Tempest', 'A volatile fire elemental is scorching the vineyard hills. Extinguish its arcane core.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Fire elemental'), 'quest11.png'),
    ('Siren Song', 'A harpy''s enchanting shriek is luring travelers off the cliffside. Shatter her spell.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Harpy'), 'quest15.png'),
    ('Frost Rune', 'An ice golem radiates a chilling aura that freezes every well nearby. Unbind its winter magic.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Ice golem'), 'quest6.png'),
    ('Tomb Curse', 'A mummy placed a plague hex on the museum curator. Beat it in a magical clash to break the curse.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Mummy'), 'quest5.png'),
    ('Silk Illusions', 'A spider has woven enchanted webs that trap travelers in waking dreams. Burn through its magic.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Spider'), 'quest14.png'),
    ('Street Charmer', 'A slick thug is scamming folks with rigged magic dice. Beat him at his own arcane game.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Thug'), 'quest15.png'),
    ('Whispering Grove', 'A treant is twisting the forest paths with ancient illusions. Overpower its nature magic.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Treant'), 'quest7.png'),
    ('Spectral Gallop', 'An undead rider leaves trails of ghost fire across the fields. Snuff out his necromantic aura.', 'MEDIUM', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Undead rider'), 'quest12.png'),

    -- HARD RIZZ_FIGHT (10)
    ('Void Duel', 'A dark demon is draining mana from the town''s ley lines. Outmatch him in pure arcane power.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Dark demon'), 'quest11.png'),
    ('Emerald Sovereign', 'A green demon is corrupting the court with wicked enchantments. Break his spell before noon.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Green demon'), 'quest10.png'),
    ('Pact of Ash', 'A red demon challenged the guild''s finest mages to a duel of wills. Show him real firepower.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Red demon'), 'quest11.png'),
    ('Oathbreaker''s Aura', 'An undead knight wields a blade drenched in dark sorcery. Shatter the hexes sustaining him.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Undead knight'), 'quest13.png'),
    ('Envy Incarnate', 'A green demon has turned the entire bazaar into a chaotic illusion. Dispel his grand trick.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Green demon'), 'quest10.png'),
    ('Shadow Magistrate', 'A dark demon demands a tribute of souls at the city gate. Refuse him with your strongest magic.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Dark demon'), 'quest11.png'),
    ('Hellfire Reckoning', 'A red demon opened a minor rift inside the old arena. Seal it by defeating its master.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Red demon'), 'quest11.png'),
    ('Silver-Tongued Fiend', 'A charismatic thug somehow hijacked a noble''s magic ward. Break his charm and take it back.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Thug'), 'quest15.png'),
    ('Heart of the Woods', 'An elder treant unleashed a storm of wild magic on the logging camp. Subdue its primal spirit.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Treant'), 'quest8.png'),
    ('Runed Legionnaire', 'An undead knight is summoning spectral banners from his cursed armor. Purge his dark magic.', 'HARD', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Undead knight'), 'quest13.png'),

    -- ######################### BOSS QUESTY #########################
    ('Hostile Takeover',
     'This self-proclaimed king is taxing the exact same roads I am. Go have a little chat and remind him who actually owns this territory. Think you can handle him?',
     'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Bandit King'), ''),

    ('Clearing the Toll',
     'An overgrown brute is blocking my finest smuggling route through the hills. Diplomacy failed, so I need someone to break his jaw and scatter his clan. Make it quick.',
     'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Orc Warlord'), ''),

    ('Potion Monopoly',
     'That old witch is selling cheap brews from the swamp and ruining my local prices. Outsmart her, break her little racket, and make sure she never brews again. Are you up for it?',
     'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Bog Matriarch'), ''),

    ('Hostile Audit',
     'A greedy noble started digging into my private ledgers and asking too many questions. Pay him a quiet visit and shut him up permanently. Consider it a service to the city.',
     'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Corrupt Magnate'), ''),

    ('Forbidden Archives',
     'This dusty mage is hoarding priceless relics and raising dead men in my favorite crypt. Beat him at his own arcane game so I can... safely secure those books. Ready?',
     'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Grand Necromancer'), ''),

    ('Loose Ends',
     'An old colleague of mine developed a sudden crisis of conscience and turned bitter. I need you to put him down before he starts telling fairy tales. No hesitation.',
     'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Fallen Paladin'), ''),

    ('Tomb Raider',
     'A cursed king is sitting on a mountain of gold that would look much better in my vault. Break his spell, claim the ruins, and leave the accounting to me. Deal?',
     'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Desert Pharaoh'), ''),

    ('Heavy Security',
     'A walking pile of rock is standing right in front of the richest vault I have ever found. Smash it into gravel and open the way for my crew. Show me what you have got.',
     'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Stone Colossus'), ''),

    ('Broken Contract',
     'I made a deal with this horned bastard years ago, and now he wants to collect early. Outmatch his dark magic and tear up the parchment. Do not keep me waiting.',
     'BOSS', 'RIZZ_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Demon Lord'), ''),

    ('The Ultimate Hoard',
     'Think of all the gold rotting away beneath that overgrown lizard. Slay the beast, clear the cave, and I promise we will both be very rich. Last job, I swear.',
     'BOSS', 'STRENGTH_FIGHT', (SELECT id FROM opponent_entity WHERE name = 'Ancient Dragon'), '');



-- ######################### KLASY POSTACI #########################
INSERT INTO character_class_entity (class_name,
                                    base_endurance,
                                    base_rizz,
                                    base_strength,
                                    base_agility,
                                    base_luck,
                                    base_money)
VALUES ('Crusader', 45, 5, 12, 15, 10, 250),
       ('Vanguard', 50, 7, 8, 5, 5, 250),
       ('Cleric', 40, 15, 5, 10, 15, 250);

-- ######################### POJAZDY #########################
INSERT INTO base_vehicle_entity (name,
                                 image_path,
                                 price,
                                 time_reduction_percent)
VALUES ('Pig', 'pig.png', 5, 10),
       ('Donkey', 'donkey.png', 10, 15),
       ('Pony', 'pony.png', 20, 25),
       ('Horse', 'horse.png', 50, 50),
       ('Stallion', 'better_horse.png', 100, 60),
       ('Unicorn', 'unicorn.png', 200, 90);

-- ######################### ADMIN #########################
INSERT INTO user_entity(email, username, password, role)
VALUES ('admin@admin.pl', 'admin', '$2a$10$Tan2ga6Pji.v1tk3GP5p4O2dnDIAj7vitFJGGjPNrKy4q/DXg6aaW', 'ADMIN');
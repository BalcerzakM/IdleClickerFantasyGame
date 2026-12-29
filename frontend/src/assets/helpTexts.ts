export const helpTexts: Record<string, { title: string; text: string }> = {
    "/": {
        title: "Tavern",
        text:
            `Welcome to Paladin's Call! 
            In the game, you move around by clicking on elements that animate when you hover over them, or by selecting a location from the navigation bar on the left (not every location is in the navigation!).
            Anywhere in the game, you can click the ℹ️ icon in the bottom-left corner to open a window with hints for where you currently are. You can close this window by clicking ❌ in the top-right corner of this notebook.
            To get started, look around by clicking the interactive elements in the tavern and checking ℹ️ in different locations.
            You are currently in the city's tavern. Here you'll find:
            - the Quests board, where you can start and complete quests to earn Coins and Aura,
            - the Tavern Keeper, where you can buy something to drink,
            - the exit to the City.
		`,
    },

    "/armory": {
        title: "Armory",
        text:
            `Here you can buy and equip your items. In the shop window on the right, hovering over one of the four items will show its stats as well as the stats of the item currently equipped in that slot. 
            You can buy the selected item by clicking "Buy". Its spot in the shop will be replaced with a new offer. For 1 Crystal, you can refresh the shop offer by clicking the button at the top of the shop window. The offer also resets daily around 6:00 AM. 
            You can sell an item by dragging it from your backpack onto the shop window. You can open the mystery chests the same way - dragging a chest onto the shop window will grant you an item.
            You can equip an item by dragging it from your backpack onto your character or into the slot above the backpack.
            All the info about the item statistics you can find by checking ℹ️ in the Character screen (click on your avatar).
            `,
    },

    "/quests": {
        title: "Quests",
        text:
            `At the Quests board, you can accept and complete quests. Quests are divided into two main types:
            - Magic Fight - tests your magical skills; you fight your opponent using Magic, and Agility grants an attack bonus to whichever character has the higher value,
            - Strength Fight - a physical fight based on Strength, while Agility increases your chance to dodge.
            After selecting a quest, you have to wait out a timer that scales with your Aura. During this time, you can do other things. Mounts reduce the waiting time. Once the countdown finishes, you can start the automatic fight against your opponent. Winning the fight rewards you with Coins and Aura.
            You may also receive a Mystery Chest, which you can open in the Armory to receive an item.
            `,
    },

    "/player": {
        title: "Character",
        text:
            `Here you can manage your equipment, stats, and vehicles.
            On the left side, you can see your backpack and equipped items. Hovering over them will display their stats. You can equip an item by dragging it from your backpack onto your character or the slots above. Below that, you'll see active effects gained from drinks bought at the Bar.
            On the right side, you'll see your stats, which you can upgrade using Crystals (1 Crystal = 1 stat point). Each stat does something different:
            - Magic determines your attack power in a Magic Fight,
            - Strength determines your attack power in a Strength Fight,
            - Agility gives an attack bonus in a Magic Fight to the character with the higher value (the bigger the difference, the bigger the bonus), while in a Strength Fight it increases your dodge chance,
            - Endurance is your character's health points,
            - Luck increases your critical hit chance (double damage) and gives a higher chance for a "Fortune's Favor" on the Crystal Ball.
            Below that, your currently owned Mount is displayed along with its rental expiration date. You can rent mount at the Stable.
            `,
    },

    "/city": {
        title: "City",
        text:
            `You are currently in the City. Here you'll find:
            - the Tavern, where you start quests and buy drinks,
            - the Wicked Tavern, where you can try your luck with Crystal Ball, do special quest for The Boss or buy crystals,
            - the Armory, where you can buy or sell equipment and open Mystery Chests,
            - the Stable where you can acquire a Mount,
            - the City Guard, where you can earn some extra cash guarding the city in your free time,
            - the Ranking, where you can check other players' progress and fight them,
            - the Clans, which opens the list of Clans.
            `,
    },

    "/crystal-ball": {
        title: "Crystal Ball",
        text:
            `Crystal Ball is a minigame where you can grow or shrink your fortune. Clicking the blinking number on the wizard's hand lets you enter the amount you want to bet. Then click the Crystal Ball and after a moment, the ball will show your score.
            Depending on the score, your bet will be multiplied accordingly - a low score can reduce or even zero out your bet, while a higher score can multiply it (even several times over).
            Some stats also affect the result: Luck increases your chance for a "Lucky Punch", which guarantees a great score, and Magic gives a small bonus to the score.
            `,
    },

    "/stable": {
        title: "Stable",
        text:
            `You are currently in the Stable, where you can:
            - rent a Mount from the Stableman,
            - go back to the City.
            `,
    },

    "/city-guard": {
        title: "City Guard",
        text:
            `At the City Guard, you can earn some extra cash working as a guard while AFK. Use the slider to choose how many hours you want to work. After clicking "Begin the shift", your shift will start.
		    During this time, you cannot do any quests or fight. You can cancel your shift early, but you won't receive any pay. Once the time is up, you'll be able to collect your earnings here.
	        `,
    },

    "/wicked-tavern": {
        title: "Wicked Tavern",
        text:
            `You are currently in the wicked tavern. Here you can:
            - get the premium currency, Crystals, from the Souls Merchant,
            - take on a boss fight in a special assignment from The Boss,
            - return to the City.
            `,
    },

    "/premium": {
        title: "Premium Shop",
        text:
            `Here you can get Paladin's Call premium currency - Crystals. Crystals allow you to:
            - reduce quest durations by renting Mounts,
            - refresh the armory offer,
            - buy special drinks,
            - increase your stats in the character panel.
            `,
    },

    "/mount": {
        title: "Stableman",
        text:
            `Here you can rent a selected mount for a set period of time. Each mount offers a different reduction to the waiting time for completing quests at the Quest board in the Tavern. Rentals cost Crystals and can be set for 1-7 days using the slider. 
            You can cancel a rental in the Character panel (click on your avatar).
            `,
    },

    "/ranking": {
        title: "Ranking",
        text:
            `Here you can browse the ranking of all players, view their info, and fight a selected player. In the top-right corner, you can search for a player by their character name.
            Clicking on a player will display their stats, avatar, and equipped items. Below their equipment is an "Attack" button, which lets you fight that player to earn rewards based on their Aura level.
            `,
    },

    "/boss": {
        title: "The Boss",
        text:
            `Here you can fight the next available boss. Unlike the opponents at the Quest board, bosses do not scale with your Aura, but they are stronger. You can only defeat each boss once, and beating one unlocks the next. Defeating bosses grants better rewards: more Coins, Aura, and a guaranteed Mystery Chest.
            `,
    },

    "/tavernkeeper": {
        title: "Tavern Keeper",
        text:
            `Here you can buy drinks that give you bonus effects. On the right side, just like in the Armory, you'll see the available drinks along with the bonuses they provide. Once purchased, a drink will appear in your Backpack. You can then use it by dragging it onto your equipment or avatar to receive its effect for a set duration.
            You can switch pages on the drink menu by clicking the "TURN OVER" button at the bottom. The drink offer is fixed (bonuses scale with your Aura).
            You can have a maximum of 4 active effects at the same time, and only one effect from the same drink.
            `,
    },

    "/clans": {
        title: "Clans List",
        text:
            `Here you can browse the list of Clans. You can join a Clan by clicking the "Join" button next to the Clan name. Then you have to wait for the leader to approve your request.
            Click the "My Clan" button to check your clan's details and manage your clan, or "Create your own Clan" to create it.
            Creating a Clan requires 3 crystals. 
            When you are already in a Clan you can start fight vote by clicking "Attack" on the target Clan.
            `,
    },

    "/my-gang": {
        title: "My Clan",
        text:
            `Here you can check details about you Clan, such as members, their aura levels, join requests and treasury.
            As a leader you can add players by accepting requests or directly by typing their name below the member list.
            By clicking "Attack" in the Clan list screen you can start fight vote against another Clan. When the vote threshold is reached leader can commence attack for 300 coins from the treasury.
            The fight can be watched in the "Last Clan Combat".
            `,
    },
};
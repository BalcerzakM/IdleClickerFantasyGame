import "../css/BossView.css";
import questCard from "../assets/scenes/other/special_quest_card.png";
import { useCallback, useEffect, useState } from "react";
import Arena from "../components/Arena";
import { useAlert } from "../context/AlertContext";
import { useCharacter } from "../context/CharacterContext";
import {questTypeLabels} from "../utils/enumLables.tsx";

interface SpecialQuestDto {
	questTitle: string;
	questDescription: string;
	questType: string;
	opponentName: string;
	opponentImagePath: string;
}

interface ActiveQuestDto {
	questTitle: string;
	questStartTime: string;
	questEndTime: string;
	imagePath: string;
}

function Boss() {
	const { showError } = useAlert();
	const { refreshCharacter } = useCharacter();

	const [bossQuest, setBossQuest] = useState<SpecialQuestDto | null>(null);
	const [combatResult, setCombatResult] = useState<any | null>(null);
	const [loading, setLoading] = useState(true);
	const [startingCombat, setStartingCombat] = useState(false);
	const [noBoss, setNoBoss] = useState(false);
	const [hasActiveDuty, setHasActiveDuty] = useState(false);
	const [activeQuest, setActiveQuest] = useState<ActiveQuestDto | null>(null);

	const fetchBossQuest = useCallback(async () => {
		try {
			setLoading(true);

			const res = await fetch("http://localhost:8080/api/boss");

			if (!res.ok) {
				const error = await res.json();
				if (res.status === 404) {
					setBossQuest(null);
					setNoBoss(true);
					return;
				}
				showError(error.message || " Failed to load the boss.");
				return;
			}

			const data: SpecialQuestDto = await res.json();
			setBossQuest(data);
		} catch (err) {
			console.error(err);
			showError("No server connection");
		} finally {
			setLoading(false);
		}
	}, [showError]);

	const checkActiveDuty = useCallback(async () => {
		try {
			const res = await fetch("http://localhost:8080/api/security");

			if (res.status === 404) {
				setHasActiveDuty(false);
				return;
			}

			if (!res.ok) {
				return;
			}

			setHasActiveDuty(true);
		} catch (err) {
			console.error(err);
		}
	}, []);

	const checkActiveQuest = useCallback(async () => {
		try {
			const res = await fetch("http://localhost:8080/api/quest/active");

			if (res.status === 404 || res.status === 409) {
				setActiveQuest(null);
				return;
			}

			if (!res.ok) {
				setActiveQuest(null);
				return;
			}

			const data: ActiveQuestDto = await res.json();
			setActiveQuest(data);
		} catch (err) {
			console.error(err);
			setActiveQuest(null);
		}
	}, []);

	useEffect(() => {
		fetchBossQuest();
		checkActiveDuty();
		checkActiveQuest();
	}, [fetchBossQuest, checkActiveDuty, checkActiveQuest]);

	const handleStartBossCombat = async () => {
		if (hasActiveDuty) {
			showError("You cannot fight a boss while on an active duty.");
			return;
		}

		if (activeQuest) {
			showError("You cannot fight a boss while on an active quest.");
			return;
		}

		try {
			setStartingCombat(true);

			const res = await fetch("http://localhost:8080/api/boss/combat", {
				method: "POST",
				headers: {
					"Content-Type": "application/json",
				},
			});

			if (!res.ok) {
				const error = await res.json();
				showError(error.message || " Failed to start combat.");
				return;
			}

			const data = await res.json();
			setCombatResult(data);
		} catch (err) {
			console.error(err);
			showError("No server connection");
		} finally {
			setStartingCombat(false);
		}
	};

	if (loading) {
		return <div className="boss-loading">Loading...</div>;
	}

	if (combatResult) {
		return (
			<Arena
				combatData={combatResult}
				onClose={() => {
					setCombatResult(null);
					refreshCharacter();
					fetchBossQuest();
				}}
			/>
		);
	}

	return (
		<div className="boss">
			<div className="boss-card">
				<img
					src={questCard}
					alt="boss_card"
					width={735}
					height={400}
					className="boss-card-img"
				/>
				{noBoss && (
					<div className="boss-card-content boss-card-empty">
						<div className="boss-info">
							<h2>No special quests available</h2>
							<p className="boss-description">Come back later</p>
						</div>
					</div>
				)}

				{bossQuest && (
					<div className="boss-card-content">
						<div className="boss-opponent">
							<img
								src={`/bosses/${bossQuest.opponentImagePath}`}
								alt={bossQuest.opponentName}
								className="boss-opponent-img"
							/>
							<p className="boss-opponent-name">
								Target: <span>{bossQuest.opponentName}</span>
							</p>
						</div>

						<div className="boss-info">
							<h2>{bossQuest.questTitle}</h2>

							<p className="boss-description">{bossQuest.questDescription}</p>

							<p className="boss-type">
								Combat type: <span>{questTypeLabels[bossQuest.questType].toUpperCase()}</span>
							</p>
							<button
								className="boss-fight-btn"
								onClick={handleStartBossCombat}
								disabled={startingCombat || hasActiveDuty || !!activeQuest}
							>
								{hasActiveDuty
									? "ACTIVE DUTY (CITY GUARD)"
									: activeQuest
										? "ACTIVE QUEST (TAVERN)"
										: startingCombat
											? "Start..."
											: "ACCEPT QUEST"}
							</button>
						</div>
					</div>
				)}
			</div>
		</div>
	);
}

export default Boss;

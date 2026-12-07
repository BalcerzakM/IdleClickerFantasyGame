import { useState, useEffect, useCallback } from "react";
import HeroPanel from "../components/HeroPanel";
import "../css/PlayerView.css";
import type { ItemsAndStatsDto } from "../components/HeroPanel";
import PremiumCurrencyImg from "../assets/other/currency_premium.png";
import { useAlert } from "../context/AlertContext";
import { useCharacter } from "../context/CharacterContext";
import {useHeroActions} from "../utils/UseHeroActions.tsx";

export type FullCharacterInfoDto = ItemsAndStatsDto & {
	vehicleName: string | null;
	vehicleImagePath: string | null;
	vehicleTimeReductionPercent: number;
	vehicleExpiryTime: string | null;
};

const UPGRADEABLE_STATS = [
	{ key: "RIZZ", label: "✨ Magic", field: "totalRizz" as const },
	{ key: "STRENGTH", label: "💪 Strength", field: "totalStrength" as const },
	{ key: "AGILITY", label: "🏃 Agility", field: "totalAgility" as const },
	{
		key: "ENDURANCE",
		label: "🛡️ Endurance",
		field: "totalEndurance" as const,
	},
	{ key: "LUCK", label: "🍀 Luck", field: "totalLuck" as const },
];

function Player() {
	const { showError } = useAlert();
	const { refreshCharacter } = useCharacter();

	const [hero, setHero] = useState<FullCharacterInfoDto | null>(null);
	const [loading, setLoading] = useState(true);

    const {
        hero: heroItems,
        fetchCharacterData,
        handleUseItem,
        highlightedSlot,
        handleHoverSlot,
    } = useHeroActions();

	/** Pobranie rozszerzonych danych postaci */
	const fetchPlayerDetails = useCallback(async () => {
		try {
			setLoading(true);
			const res = await fetch("http://localhost:8080/api/character/fullInfo");
            console.log("FULL INFO", res);
			if (!res.ok) {
				const error = await res.json();
				showError(error.message || " Failed to load the data.");
				return;
			}
			setHero(await res.json());
		} catch (err) {
			console.error(err);
			showError("No server connection.");
		} finally {
			setLoading(false);
		}
	}, [showError]);

	useEffect(() => {
		fetchPlayerDetails();
        fetchCharacterData();
	}, [fetchPlayerDetails, fetchCharacterData]);

	/** Zwiększenie statystyki (PATCH) */
	const handleIncrement = async (statName: string) => {
		try {
			const res = await fetch(
				`http://localhost:8080/api/character/statIncrement?stat=${statName}`,
				{ method: "PATCH" },
			);
			if (!res.ok) {
				const error = await res.json();
				showError(error.message || " Failed to increase stat.");
				return;
			}
			await fetchPlayerDetails();
			await refreshCharacter();
		} catch (err) {
			console.error(err);
			showError("No server connection.");
		}
	};

	const handleCancelVehicle = async () => {
		if (
			!window.confirm(
				"Are you sure you want to end the vehicle rental? Crystals will not be refunded!",
			)
		)
			return;

		try {
			const res = await fetch("http://localhost:8080/api/vehicles/cancel", {
				method: "DELETE",
			});
			if (!res.ok) {
				const error = await res.json();
				showError(error.message || " Failed to cancel the rent.");
				return;
			}
			// Odświeżamy dane postaci po udanym usunięciu
			await fetchPlayerDetails();
		} catch (err) {
			console.error(err);
			showError("No server connection");
		}
	};

	// const handleHoverSlot = (slotType: string | null) =>
	// 	setHighlightedSlot(slotType);

    const [now, setNow] = useState(Date.now());

    useEffect(() => {
        const interval = setInterval(() => {
            setNow(Date.now());
        }, 1000);

        return () => clearInterval(interval);
    }, []);

    useEffect(() => {
        if (!hero) return;

        if (hero.effects.some(
            e => new Date(e.effectEndTime).getTime() <= now
        )) {
            fetchPlayerDetails();
        }
    }, [hero, now, fetchPlayerDetails]);

	if (loading && !hero) {
		return <div className="player-loading">Loading...</div>;
	}

	const formatExpiryDate = (dateString: string | null) => {
		if (!dateString) return "";
		const date = new Date(dateString);
		return date.toLocaleString("pl-PL", {
			day: "2-digit",
			month: "2-digit",
			year: "numeric",
			hour: "2-digit",
			minute: "2-digit",
		});
	};

    return (
		<div className="player-container">
			{/* LEWA STRONA – HeroPanel */}
			{heroItems && (
				<HeroPanel
					hero={heroItems}
					onUseItem={async (itemId) => {
                        await handleUseItem(itemId);
                        await fetchCharacterData();
                        await fetchPlayerDetails();
                        await refreshCharacter();
                    }}
					highlightedSlot={highlightedSlot}
					onHoverSlot={handleHoverSlot}
				/>
			)}

			{/* PRAWA STRONA */}
			<div className="player-panel">
				<div className="player-header">
					<h2 className="player-name">{hero?.name}</h2>
				</div>

				<div className="player-stats">
					<h3>Statistics</h3>
					{UPGRADEABLE_STATS.map((stat) => (
						<div key={stat.key} className="player-stat-row">
							<span className="stat-label">{stat.label}</span>
							<span className="stat-value">{hero?.[stat.field] ?? 0}</span>
							<button
								className="stat-upgrade-btn"
								onClick={() => handleIncrement(stat.key)}
							>
								+{" "}
								<img src={PremiumCurrencyImg} alt="💎" width={14} height={14} />
							</button>
						</div>
					))}
				</div>

				{/* Okno pojazdu */}
				<div className="vehicle-slot">
					<h3>Mount</h3>
					{hero?.vehicleName ? (
						<div className="active-vehicle-info">
							<img
								src={`/vehicles/${hero.vehicleImagePath}`}
								alt={hero.vehicleName}
								className="active-vehicle-image"
								onError={(e) => (e.currentTarget.src = "/placeholder.png")}
							/>
							<h4 className="active-vehicle-name">{hero.vehicleName}</h4>
							<p className="active-vehicle-bonus">
								Time reduced by:{" "}
								<strong>{hero.vehicleTimeReductionPercent}%</strong>
							</p>
							<p className="active-vehicle-expiry">
								Rented until: {formatExpiryDate(hero.vehicleExpiryTime)}
							</p>
							<button
								className="cancel-vehicle-btn"
								onClick={handleCancelVehicle}
							>
								End rental
							</button>
						</div>
					) : (
						<div className="vehicle-placeholder">No mount currently</div>
					)}
				</div>
			</div>
		</div>
	);
}

export default Player;

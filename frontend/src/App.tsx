import { useEffect, useRef } from "react";
import { Routes, Route, useLocation } from "react-router-dom";
import NavBar from "./components/NavBar";
import ClubMain from "./views/ClubMain";
import Shop from "./views/Shop";
import Barman from "./views/Barman";
import Player from "./views/Player";
import Outside from "./views/Outside";
import Boxer from "./views/Boxer";
import Stable from "./views/Parking";
import CityGuard from "./views/Security";
import Wicked from "./views/Toilet";
import Premium from "./views/Premium";
import CarDealer from "./views/CarDealer";
import RankingView from "./views/RankingView";
import Boss from "./views/Boss";
import DrinkShop from "./views/DrinkShop";
import Clans from "./views/GangList";
import MyGang from "./views/MyGang";
import { HelpProvider } from "./context/HelpContext";
import HelpModal from "./components/HelpModal";
import { AudioProvider } from "./audio/AudioProvider";
import useAudio from "./audio/useAudio";

function AppContent() {
	const gameRef = useRef<HTMLDivElement | null>(null);
	const audio = useAudio();
	const location = useLocation();

	useEffect(() => {
		const gameElement = gameRef.current;
		if (!gameElement) return;
		const scaleGame = () => {
			const scaleX = window.innerWidth / 1700;
			const scaleY = window.innerHeight / 850;
			const scale = Math.min(scaleX, scaleY);
			gameElement.style.transform = `scale(${scale})`;
		};
		scaleGame();
		window.addEventListener("resize", scaleGame);
		return () => window.removeEventListener("resize", scaleGame);
	}, []);

	useEffect(() => {
		audio.playMusic("menu");
	}, []);

	useEffect(() => {
		const cleanMusicViews = ["/", "/barman", "/armory", "/drink-shop"];
		const clean = cleanMusicViews.includes(location.pathname);

		audio.setMusicMultiplier(clean ? 1 : 0.4);
		audio.setMusicMuffled(!clean, 700);
	}, [location.pathname, audio]);

	return (
		<HelpProvider>
			<div className="gameWrapper">
				<div id="root" className="app-root">
					<div ref={gameRef} className="game-content">
						<NavBar />
						<Routes>
							<Route index element={<ClubMain />} />
							<Route path="/armory" element={<Shop />} />
							<Route path="/quests" element={<Barman />} />
							<Route path="/player" element={<Player />} />
							<Route path="/city" element={<Outside />} />
							<Route path="/crystal-ball" element={<Boxer />} />
							<Route path="/stable" element={<Stable />} />
							<Route path="/city-guard" element={<CityGuard />} />
							<Route path="/wicked-tavern" element={<Wicked />} />
							<Route path="/premium" element={<Premium />} />
							<Route path="/stable" element={<CarDealer />} />
							<Route path="/ranking" element={<RankingView />} />
							<Route path="/boss" element={<Boss />} />
							<Route path="/tavernkeeper" element={<DrinkShop />} />
							<Route path="/clans" element={<Clans />} />
							<Route path="/my-gang" element={<MyGang />} />
						</Routes>
						<HelpModal />
					</div>
				</div>
			</div>
		</HelpProvider>
	);
}

export default function App() {
	return (
		<AudioProvider>
			<AppContent />
		</AudioProvider>
	);
}

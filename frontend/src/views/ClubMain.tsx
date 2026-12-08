import { useNavigate } from "react-router-dom";
import barmanHover from "../assets/scenes/hover/quests_hover.png";
import outsideHover from "../assets/scenes/hover/outside_hover.png";
import useAudio from "../audio/useAudio";
import { createAudioHandlers } from "../utils/AudioHelpers";
import drinksHover from "../assets/scenes/hover/Tavernkeeper_hover.png";


function ClubMain() {
	const navigate = useNavigate();
	const audio = useAudio();
	const { playHover, navigateWithClick } = createAudioHandlers(audio);

	return (
		<div className="clubMain">
			<div
				className="clubMain-quests"
				onMouseEnter={playHover}
				onClick={() => navigateWithClick(navigate, "/quests")}
			>
				<img
					src={barmanHover}
					alt="quests_hover"
					width={325}
					height={346}
					className="hover-image"
					
				/>
			</div>
			<p className="clubMain-questsTextBox">Quests</p>

			

			<div className="clubMain-outside">
				<img
					src={outsideHover}
					alt="outside_hover"
					width={725}
					height={204}
					className="hover-image"
					onClick={() => navigate("/city")}
				/>
			</div>
			<p className="clubMain-outsideTextBox">City</p>


            <div className="clubMain-drinks">
                <img
                    src={drinksHover}
                    alt="drinks_hover"
					width={250}
					height={191}
                    className="drinks-hover-image"
                    onClick={() => navigate("/tavernkeeper")}
                />
            </div>
            <p className="clubMain-drinksTextBox">Bartender</p>
		</div>
	);
}

export default ClubMain;

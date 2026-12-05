import { useNavigate } from "react-router-dom";
import tavernHover from "../assets/scenes/hover/tavern_hover.png";
import armoryHover from "../assets/scenes/hover/armory_hover.png";
import securityHover from "../assets/scenes/hover/security_hover.png";
import ParkingSign from "../assets/scenes/hover/parking_sign.png";
import rankingHover from "../assets/scenes/hover/ranking_hover.png";
import gangHover from "../assets/scenes/hover/gang_hover.png";

function Outside() {
	const navigate = useNavigate();

	return (
		<div className="outsideMain">
			<div className="outsideMain-tavern">
				<img
					src={tavernHover}
					alt="tavern_hover"
					width={444}
					height={264}
					className="hover-image"
					onClick={() => navigate("/")}
				/>
			</div>
			<p className="outsideMain-tavernTextBox">Taverna</p>

			<div className="outsideMain-armory">
				<img
					src={armoryHover}
					alt="armory_hover"
					width={426}
					height={289}
					className="hover-image"
					onClick={() => navigate("/armory")}
				/>
			</div>
			<p className="outsideMain-armoryTextBox">Armory</p>
			<img
				src={ParkingSign}
				alt="parking_sign"
				className="parking_sign_image"
			/>
			<div className="outsideMain-parking-sign">
				<img
					src={ParkingSign}
					alt="parking_sign_hover"
					className="hover-image"
					onClick={() => navigate("/parking")}
				/>
			</div>
			<p className="outsideMain-parkingTextBox">Parking</p>

			<div className="outsideMain-security">
				<img
					src={securityHover}
					alt="security_hover"
					width={105}
					height={270}
					className="hover-image"
					onClick={() => navigate("/security")}
				/>
			</div>
			<p className="outsideMain-securityTextBox">Ochrona</p>

			<div className="outsideMain-ranking">
				<img
					src={rankingHover}
					alt="ranking_hover"
					width={198}
					height={237}
					className="hover-image"
					onClick={() => navigate("/ranking")}
				/>
			</div>
			<p className="outsideMain-rankingTextBox">Ranking</p>

			<div className="outsideMain-gang">
				<img
					src={gangHover}
					alt="gang_hover"
					width={508}
					height={415}
					className="hover-image"
					onClick={() => navigate("/gang-list")}
				/>
			</div>
			<p className="outsideMain-gangTextBox">Gang</p>
		</div>
	);
}

export default Outside;

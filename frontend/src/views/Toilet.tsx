import { useNavigate } from "react-router-dom";
import "../css/ToiletView.css";
import premiumHover from "../assets/scenes/hover/premium_hover.png";
import leaveToiletHover from "../assets/scenes/hover/outside_hover.png";
import bossHover from "../assets/scenes/hover/boss_hover.png";
import crystalHover from "../assets/scenes/hover/crystal_ball_hover.png";


function Toilet() {
    const navigate = useNavigate();

    return (
        <div className="toilet">

            <div className="toilet-crystal">
                <img
                    src={crystalHover}
                    alt="crystal_ball_hover"
                    width={454}
                    height={470}
                    className="hover-image"
                    onClick={() => navigate("/crystal-ball")}
                />
            </div>
            <p className="toilet-crystalTextBox">Crystal Ball</p>


            <div className="toilet-premium">
                <img
                    src={premiumHover}
                    alt="premium_hover"
                    width={332}
                    height={501}
                    className="hover-image"
                    onClick={() => navigate("/premium")}
                />
            </div>
            <p className="toilet-premiumTextBox">Souls merchant</p>

            <div className="toilet-leaveToilet">
                <img
                    src={leaveToiletHover}
                    alt="leave_toilet_hover"
                    width={725}
                    height={204}
                    className="hover-image"
                    onClick={() => navigate("/city")}
                />
            </div>
            <p className="toilet-leaveToiletTextBox">City</p>

            <div className="toilet-boss">
                <img
                    src={bossHover}
                    alt="boss_hover"
                    width={592}
                    height={446}
                    className="hover-image"
                    onClick={() => navigate("/boss")}
                />
            </div>
            <p className="toilet-bossTextBox">The Boss</p>
        </div>
    );
}

export default Toilet;
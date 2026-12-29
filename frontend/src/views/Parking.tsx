import { useNavigate } from "react-router-dom";
import "../css/Parking.css";
import CarDealer from "../assets/scenes/hover/car_dealer.png";
import leaveParkingHover from "../assets/scenes/hover/outside_hover.png";

function Parking() {
	const navigate = useNavigate();

	return (
		<div className="parking">
			<div className="parking-carDealer">
				<img
					src={CarDealer}
					alt="carDealer-hover"
					width={266}
					height={504}
					className="hover-image"
					onClick={() => navigate("/mount")}
				/>
			</div>
            <p className="parking-carDealerTextBox">Stableman</p>

            <div className="parking-leaveParking">
                <img
                    src={leaveParkingHover}
                    alt="parking-leave-hover"
                    className="hover-image"
                    onClick={() => navigate("/city")}
                />
            </div>
			<p className="parking-leaveParkingTextBox">City</p>
		</div>
	);
}

export default Parking;

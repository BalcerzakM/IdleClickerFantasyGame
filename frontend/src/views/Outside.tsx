import { useNavigate } from "react-router-dom";
import tavernHover from "../assets/scenes/hover/tavern_hover.png";
import armoryHover from "../assets/scenes/hover/armory_hover.png";
import cityGuardHover from "../assets/scenes/hover/city_guard_hover.png";
import stableHover from "../assets/scenes/hover/stable_hover.png";
import arenaHover from "../assets/scenes/hover/arena_hover.png";
import clanHover from "../assets/scenes/hover/clan_hover.png";
import wickedTavernHover from "../assets/scenes/hover/wicked_hover.png";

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
      <p className="outsideMain-tavernTextBox">Tavern</p>

      <div className="outsideMain-armory">
        <img
          src={armoryHover}
          alt="armory_hover"
          width={426}
          height={290}
          className="hover-image"
          onClick={() => navigate("/armory")}
        />
      </div>
      <p className="outsideMain-armoryTextBox">Armory</p>

      <div className="outsideMain-wickedTavern">
        <img
          src={wickedTavernHover}
          alt="wicked_tavern_hover"
          width={434}
          height={308}
          className="hover-image"
          onClick={() => navigate("/wicked-tavern")}
        />
      </div>
      <p className="outsideMain-wickedTavernTextBox">Wicked Tavern</p>

      <div className="outsideMain-stable">
        <img
          src={stableHover}
          alt="stable_hover"
          width={453}
          height={280}
          className="hover-image"
          onClick={() => navigate("/stable")}
        />
      </div>
      <p className="outsideMain-stableTextBox">Stable</p>

      <div className="outsideMain-cityGuard">
        <img
          src={cityGuardHover}
          alt="city_guard_hover"
          width={388}
          height={264}
          className="hover-image"
          onClick={() => navigate("/city-guard")}
        />
      </div>
      <p className="outsideMain-cityGuardTextBox">City Guard</p>

      <div className="outsideMain-arena">
        <img
          src={arenaHover}
          alt="arena_hover"
          width={615}
          height={375}
          className="hover-image"
          onClick={() => navigate("/ranking")}
        />
      </div>
      <p className="outsideMain-arenaTextBox">Ranking</p>

      <div className="outsideMain-clan">
        <img
          src={clanHover}
          alt="clan_hover"
          width={482}
          height={338}
          className="hover-image"
          onClick={() => navigate("/clans")}
        />
      </div>
      <p className="outsideMain-clanTextBox">Clans</p>
    </div>
  );
}

export default Outside;

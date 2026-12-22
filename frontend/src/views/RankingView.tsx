import { useState, useEffect, useCallback } from "react";
import "../css/RankingView.css";
import { useAlert } from "../context/AlertContext.tsx";
import Arena from "../components/Arena";
import { useCharacter } from "../context/CharacterContext";

// Typy danych
interface CharacterDto {
  name: string;
  characterClass: string;
  gangName?: string | null; // dodane
  auraLvl: number;
}

interface PageResponse<T> {
  content: T[];
  totalPages: number;
  totalElements: number;
  number: number;
  size: number;
}

export interface RankingPlayerDto {
  characterName: string;
  avatarPicture: string;
  eqItemsPicrures: Record<string, string>;
  auraLvl: number;
  totalRizz: number;
  totalStrength: number;
  totalAgility: number;
  totalEndurance: number;
  totalLuck: number;
}

const RankingView = () => {
  const { showError } = useAlert();
  const { refreshCharacter } = useCharacter();

  const [ranking, setRanking] = useState<CharacterDto[]>([]);
  const [loading, setLoading] = useState<boolean>(false);

  const [page, setPage] = useState<number>(0);
  const [pageSize] = useState<number>(10);
  const [totalPages, setTotalPages] = useState<number>(0);
  const [totalElements, setTotalElements] = useState<number>(0);
  const [search, setSearch] = useState("");
  const [debouncedSearch, setDebouncedSearch] = useState("");
  const [searchedPlayer, setSearchedPlayer] = useState("");

  const [expandedPlayer, setExpandedPlayer] = useState<string | null>(null);
  const [playerDetails, setPlayerDetails] = useState<
    Record<string, RankingPlayerDto>
  >({});
  const [combatResult, setCombatResult] = useState<any | null>(null);
  const [startingCombat, setStartingCombat] = useState(false);

  const [hasActiveDuty, setHasActiveDuty] = useState(false);
  const [activeQuest, setActiveQuest] = useState<any | null>(null);

  const checkActiveDuty = useCallback(async () => {
    try {
      const res = await fetch("http://localhost:8080/api/security", {
        credentials: "include",
      });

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
      const res = await fetch("http://localhost:8080/api/quest/active", {
        credentials: "include",
      });

      if (res.status === 404 || res.status === 409) {
        setActiveQuest(null);
        return;
      }

      if (!res.ok) {
        setActiveQuest(null);
        return;
      }

      const data = await res.json();
      setActiveQuest(data);
    } catch (err) {
      console.error(err);
      setActiveQuest(null);
    }
  }, []);

  useEffect(() => {
    checkActiveDuty();
    checkActiveQuest();
  }, [checkActiveDuty, checkActiveQuest]);

  const loadPlayerDetails = async (playerName: string) => {
    if (playerDetails[playerName]) {
      return;
    }

    try {
      const response = await fetch(
        `http://localhost:8080/api/ranking/player/${playerName}`,
        {
          credentials: "include",
        },
      );

      if (!response.ok) {
        throw new Error("Failed to load character data.");
      }

      const data: RankingPlayerDto = await response.json();

      setPlayerDetails((prev) => ({
        ...prev,
        [playerName]: data,
      }));
    } catch (err: any) {
      showError(err.message);
    }
  };

  const handleRowClick = async (playerName: string) => {
    if (expandedPlayer === playerName) {
      setExpandedPlayer(null);
      return;
    }

    await loadPlayerDetails(playerName);
    setExpandedPlayer(playerName);
  };

  const handleStartPvpCombat = async (playerName: string) => {
    if (hasActiveDuty) {
      showError("You cannot fight during active duty.");
      return;
    }

    if (activeQuest) {
      showError("You cannot fight during active quest");
      return;
    }

    try {
      setStartingCombat(true);

      const params = new URLSearchParams({
        playerName,
      });

      const res = await fetch(`http://localhost:8080/api/boss/pvp?${params}`, {
        method: "POST",
        credentials: "include",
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
      showError("No connection to server.");
    } finally {
      setStartingCombat(false);
    }
  };

  const EQUIPMENT_SLOTS = [
    "HEAD",
    "NECK",
    "UPPER_BODY",
    "LOWER_BODY",
    "FEET",
    "WRIST",
    "EMBLEM",
  ];

  const fetchRanking = useCallback(async () => {
    setLoading(true);
    try {
      const params = new URLSearchParams({
        page: page.toString(),
        size: pageSize.toString(),
      });

      const response = await fetch(
        `http://localhost:8080/api/ranking?${params.toString()}`,
        {
          credentials: "include",
        },
      );

      if (!response.ok) {
        const errorData = await response.json();
        throw new Error(errorData.message || " Failed to load ranking.");
      }

      const data: PageResponse<CharacterDto> = await response.json();
      setRanking(data.content);
      setTotalPages(data.totalPages);
      setTotalElements(data.totalElements);
    } catch (err: any) {
      console.error(err);
      showError(err.message || " No connection to server.");
      setRanking([]);
      setTotalPages(0);
      setTotalElements(0);
    } finally {
      setLoading(false);
    }
  }, [page, pageSize, showError]);

  useEffect(() => {
    fetchRanking();
  }, [fetchRanking]);

  useEffect(() => {
    if (!debouncedSearch.trim()) {
      return;
    }

    const findPlayer = async () => {
      try {
        const params = new URLSearchParams({
          name: debouncedSearch,
          pageSize: pageSize.toString(),
        });

        const response = await fetch(
          `http://localhost:8080/api/ranking/search?${params}`,
          {
            credentials: "include",
          },
        );

        if (!response.ok) {
          return;
        }

        const data = await response.json();

        setSearchedPlayer(debouncedSearch);
        setPage(data.page ?? 0);
      } catch (err) {
        console.error(err);
      }
    };

    findPlayer();
  }, [debouncedSearch, pageSize]);

  const goToPreviousPage = () => {
    if (page > 0) setPage(page - 1);
  };

  const goToNextPage = () => {
    if (page + 1 < totalPages) setPage(page + 1);
  };

  const getRankMedal = (rank: number) => {
    if (rank === 1) return "🥇";
    if (rank === 2) return "🥈";
    if (rank === 3) return "🥉";
    return null;
  };

  const getGlobalRank = (index: number) => page * pageSize + index;

  useEffect(() => {
    const timeout = setTimeout(() => {
      setDebouncedSearch(search);
    }, 300);

    return () => clearTimeout(timeout);
  }, [search]);

  if (combatResult) {
    return (
      <Arena
        combatData={combatResult}
        onClose={() => {
          setCombatResult(null);
          refreshCharacter();
          fetchRanking();
          checkActiveDuty();
          checkActiveQuest();
        }}
      />
    );
  }

  return (
    <div className="ranking-container">
      {loading && (
        <div className="ranking-loading-overlay">Updating rankings...</div>
      )}
      <div className="ranking-header-section">
        <h2 className="ranking-title">🏆 HALL OF FAME 🏆</h2>
        <p className="ranking-subtitle">Greatest warriors by Aura level</p>
      </div>
      <div className="ranking-search">
        <span className="search-icon">🔍</span>
        <input
          type="text"
          placeholder="Search character..."
          value={search}
          onChange={(e) => {
            setSearch(e.target.value);
          }}
        />
      </div>

      {ranking.length === 0 ? (
        <div className="ranking-empty">
          <p>No characters in the ranking.</p>
        </div>
      ) : (
        <>
          <div className="ranking-table">
            <div className="ranking-table-header">
              <div className="rank-col">#</div>
              <div className="name-col">NAME</div>
              <div className="class-col">CLASS</div>
              <div className="gang-col">GUILD</div>
              <div className="aura-col">AURA LEVEL ✨</div>
            </div>

            <div className="ranking-table-body">
              {ranking.map((character, idx) => {
                const globalRank = getGlobalRank(idx) + 1;
                const medal = getRankMedal(globalRank);
                const isTop3 = globalRank <= 3;

                const isSearched =
                  character.name.toLowerCase() === searchedPlayer.toLowerCase();

                const details = playerDetails[character.name];
                const expanded = expandedPlayer === character.name;

                return (
                  <div key={`${character.name}-${globalRank}`}>
                    <div
                      className={`ranking-row
												${isTop3 ? "ranking-row--top" : ""}
												${isSearched ? "ranking-row--searched" : ""}`}
                      onClick={() => handleRowClick(character.name)}
                    >
                      <div className="rank-col">
                        {medal ? (
                          <span className="rank-medal">{medal}</span>
                        ) : (
                          <span className="rank-number">{globalRank}</span>
                        )}
                      </div>

                      <div className="name-col">{character.name}</div>

                      <div className="class-col">
                        <span className="character-class-badge">
                          {character.characterClass}
                        </span>
                      </div>

                      {/* NOWA KOMÓRKA GANGU */}
                      <div className="gang-col">
                        {character.gangName || "—"}
                      </div>

                      <div className="aura-col">
                        <span className="aura-value">{character.auraLvl}</span>
                      </div>
                    </div>

                    {expanded && details && (
                      <div className="ranking-player-details">
                        <div className="ranking-player-stats">
                          <span>✨ {details.totalRizz}</span>
                          <span>💪 {details.totalStrength}</span>
                          <span>🏃 {details.totalAgility}</span>
                          <span>🛡️ {details.totalEndurance}</span>
                          <span>🍀 {details.totalLuck}</span>
                        </div>

                        <div className="ranking-equipment">
                          <div className="ranking-portrait">
                            <img
                              src={`/avatars/${details.avatarPicture}`}
                              alt={details.characterName}
                              className="ranking-portrait-img"
                            />
                          </div>

                          {EQUIPMENT_SLOTS.map((slot) => {
                            const image = details.eqItemsPicrures?.[slot];

                            return (
                              <div
                                key={slot}
                                className="ranking-equip-slot"
                                data-slot={slot}
                              >
                                {image ? (
                                  <img
                                    src={`/items/${image}`}
                                    alt={slot}
                                    className="ranking-item-icon"
                                  />
                                ) : (
                                  <span className="slot-placeholder">
                                    {slot}
                                  </span>
                                )}
                              </div>
                            );
                          })}
                        </div>
                        <div className="ranking-player-actions">
                          <button
                            className="ranking-attack-btn"
                            onClick={(e) => {
                              e.stopPropagation();
                              handleStartPvpCombat(character.name);
                            }}
                            disabled={
                              startingCombat || hasActiveDuty || !!activeQuest
                            }
                          >
                            {hasActiveDuty
                              ? "ACTIVE CITY GUARD"
                              : activeQuest
                                ? "ACTIVE QUEST"
                                : startingCombat
                                  ? "Start..."
                                  : "⚔ ATTACK"}
                          </button>
                        </div>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          </div>

          <div className="ranking-pagination">
            <div className="pagination-info">
              Pokazuje {ranking.length} z {totalElements} postaci &nbsp; (strona{" "}
              {page + 1} z {totalPages})
            </div>

            <div className="pagination-controls">
              <button
                className="pagination-btn"
                onClick={goToPreviousPage}
                disabled={page === 0}
              >
                ◀ Poprzednia
              </button>

              <button
                className="pagination-btn"
                onClick={goToNextPage}
                disabled={page + 1 >= totalPages}
              >
                Następna ▶
              </button>
            </div>
          </div>
        </>
      )}
    </div>
  );
};

export default RankingView;

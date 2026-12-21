import { useCallback, useEffect, useState } from "react";
import "../css/PremiumView.css";
import { useAlert } from "../context/AlertContext";
import { useCharacter } from "../context/CharacterContext";

import smallImg from "../assets/premium/cristals_package_small.png";
import basicImg from "../assets/premium/cristals_package_basic.png";
import mediumImg from "../assets/premium/cristals_package_medium.png";
import largeImg from "../assets/premium/cristals_package_large.png";
import hugeImg from "../assets/premium/cristals_package_huge.png";
import enormousImg from "../assets/premium/cristals_package_enormous.png";

interface PremiumOfferDto {
    packageCode: string;
    price: number;
    cristals: number;
}

const packageImages: Record<string, string> = {
    SMALL: smallImg,
    BASIC: basicImg,
    MEDIUM: mediumImg,
    LARGE: largeImg,
    HUGE: hugeImg,
    ENORMOUS: enormousImg,
};

function Premium() {
    const { showError, showInfo } = useAlert();
    const { refreshCharacter } = useCharacter();

    const [offers, setOffers] = useState<PremiumOfferDto[]>([]);
    const [loading, setLoading] = useState(true);
    const [waiting, setWaiting] = useState(false);
    const [buyingCode, setBuyingCode] = useState<string | null>(null);

    const fetchOffers = useCallback(async () => {
        try {
            setLoading(true);

            const res = await fetch("http://localhost:8080/api/premium");

            if (!res.ok) {
                const error = await res.json();
                showError(error.message || " Failed to load premium offers.");
                return;
            }

            const data: PremiumOfferDto[] = await res.json();
            setOffers(data);
        } catch (err) {
            console.error(err);
            showError("No server connection.");
        } finally {
            setLoading(false);
        }
    }, [showError]);

    useEffect(() => {
        fetchOffers();
    }, [fetchOffers]);

    const handleBuy = async (packageCode: string) => {
        try {
            setBuyingCode(packageCode);

            const res = await fetch("http://localhost:8080/api/premium/buy-cristals", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(packageCode),
            });

            if (!res.ok) {
                const error = await res.json();
                showError(error.message || " Failed to purchase crystals.");
                return;
            }

            showInfo("Thank you for your purchase!")
            await refreshCharacter();
        } catch (err) {
            console.error(err);
            showError("No server connection.");
        } finally {
            setBuyingCode(null);
        }
    };

    const handleWatchAdd = async () => {
        setWaiting(true);
        await new Promise(resolve => setTimeout(resolve, 5000));

        try {

            const res = await fetch("http://localhost:8080/api/premium/ad-reward", {
                method: "POST"
            });

            if (!res.ok) {
                showError("Failed to grant reward");
                setWaiting(false);
                return;
            }

            await refreshCharacter();

            showInfo("Reward granted!");
            setWaiting(false);

        } catch (err) {
            console.error(err);
            showError("No server connection.");
            setWaiting(false);
        }
    }

    const formatPrice = (priceInGrosze: number) =>
        `${(priceInGrosze / 100).toFixed(2)} zł`;

    if (loading) {
        return <div className="premium-loading">Loading...</div>;
    }

    return (
        <div className="premium-container">
            <div className="premium-panel">
                <div className="premium-header">
                    <h1>Premium store</h1>
                </div>

                <div className="premium-grid">
                    {offers.map((offer) => (
                        <div key={offer.packageCode} className="premium-card">
                            <img
                                src={packageImages[offer.packageCode]}
                                alt="crystals package"
                                className="premium-package-img"
                            />

                            <div className="premium-crystals">
                                {offer.cristals} crystals
                            </div>

                            <div className="premium-price">
                                {formatPrice(offer.price)}
                            </div>

                            <button
                                className="premium-buy-btn"
                                onClick={() => handleBuy(offer.packageCode)}
                                disabled={buyingCode === offer.packageCode || waiting}
                            >
                                {buyingCode === offer.packageCode ? "Buying..." : "Buy"}
                            </button>
                        </div>
                    ))}
                    <div className="premium-ad-card">
                        <div className="premium-ad-card-text">
                            <p>Watch ad to recieve </p>

                            <div className="premium-ad-crystals">
                                3 crystals
                            </div>
                        </div>

                        <button
                            className="premium-watch-btn"
                            onClick={handleWatchAdd}
                            disabled={waiting}
                        >
                            Watch
                        </button>
                    </div>
                </div>


            </div>
        </div>
    );
}

export default Premium;
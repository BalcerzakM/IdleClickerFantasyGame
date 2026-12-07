import { useState } from "react";
import "../css/ReportForm.css";
import { useAlert } from "../context/AlertContext";

interface ReportFormProps {
	onClose: () => void;
}

const ReportForm = ({ onClose }: ReportFormProps) => {
	const { showError, showInfo } = useAlert();

	const [title, setTitle] = useState("");
	const [description, setDescription] = useState("");
	const [loading, setLoading] = useState(false);

	const handleSubmit = async (e: React.FormEvent) => {
		e.preventDefault();

		// Walidacja po stronie klienta (opcjonalna, backend też waliduje)
		if (!title.trim() || !description.trim()) {
			showError("Fill all the required fields.");
			return;
		}

		setLoading(true);
		try {
			const response = await fetch("http://localhost:8080/api/report", {
				method: "POST",
				headers: { "Content-Type": "application/json" },
				credentials: "include", // jeśli używasz ciasteczek sesyjnych
				body: JSON.stringify({
					title: title.trim(),
					description: description.trim(),
				}),
			});

			if (!response.ok) {
				const errorText = await response.text();
				throw new Error(errorText || "Failed to send report");
			}

			showInfo("Report sent!");
			setTitle("");
			setDescription("");
			onClose();
		} catch (err: any) {
			console.error(err);
			showError(err.message || " No connection to server");
		} finally {
			setLoading(false);
		}
	};

	return (
		<div className="report-form-container">
			<div className="report-form-header">
				<h2 className="report-form-title">📜 REPORT ISSUE</h2>
				<button className="close-button" onClick={onClose} aria-label="Close">
					✖
				</button>
			</div>
			<form onSubmit={handleSubmit} className="report-form">
				<input
					type="text"
					placeholder="Report title"
					value={title}
					onChange={(e) => setTitle(e.target.value)}
					className="report-input"
					required
				/>

				<textarea
					placeholder="Opisz szczegółowo swój problem..."
					value={description}
					onChange={(e) => setDescription(e.target.value)}
					className="report-textarea"
					required
				/>

				<button type="submit" disabled={loading} className="report-submit-btn">
					{loading ? "Sending..." : "Send report"}
				</button>
			</form>
		</div>
	);
};

export default ReportForm;

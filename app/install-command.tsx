"use client";

import { useEffect, useRef, useState } from "react";

export function InstallCommand({ label, command }: { label: string; command: string }) {
  const [feedback, setFeedback] = useState("");
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);

  useEffect(() => () => clearTimeout(timer.current), []);

  async function copy() {
    clearTimeout(timer.current);
    try {
      await navigator.clipboard.writeText(command);
      setFeedback("Copied");
    } catch {
      setFeedback("Copy failed. Select the command to copy it.");
    }
    timer.current = setTimeout(() => setFeedback(""), 2600);
  }

  return (
    <div className="install-option">
      <h3>{label}</h3>
      <div className="command-block">
        <code>{command}</code>
        <button type="button" onClick={copy} aria-label={`Copy command for ${label}`}>Copy</button>
      </div>
      <span className="copy-feedback" role="status">{feedback}</span>
    </div>
  );
}

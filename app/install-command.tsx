"use client";

import { useEffect, useRef, useState } from "react";
import { Icon } from "./icons";

export function InstallCommand({
  label,
  command,
  copyLabel,
  copiedLabel,
  copyFailedLabel,
  copyAriaLabel,
}: {
  label: string;
  command: string;
  copyLabel: string;
  copiedLabel: string;
  copyFailedLabel: string;
  copyAriaLabel: string;
}) {
  const [feedback, setFeedback] = useState("");
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);

  useEffect(() => () => clearTimeout(timer.current), []);

  async function copy() {
    clearTimeout(timer.current);
    try {
      await navigator.clipboard.writeText(command);
      setFeedback(copiedLabel);
    } catch {
      setFeedback(copyFailedLabel);
    }
    timer.current = setTimeout(() => setFeedback(""), 2600);
  }

  return (
    <div className="flex min-w-0 flex-col gap-3 rounded-xl bg-surface-container p-5">
      <h3 className="text-title-m font-medium">{label}</h3>
      <div className="flex items-center gap-2 rounded-lg bg-surface-container-highest py-2 ps-4 pe-2">
        <code className="min-w-0 flex-1 text-body-m wrap-anywhere">
          <span className="text-on-surface-variant select-none" aria-hidden="true">
            ${" "}
          </span>
          {command}
        </code>
        <button
          className="btn btn-filled shrink-0"
          type="button"
          onClick={copy}
          aria-label={copyAriaLabel}
        >
          <Icon name="copy" /> {copyLabel}
        </button>
      </div>
      <span className="min-h-4 text-body-s text-on-surface-variant" role="status">
        {feedback}
      </span>
    </div>
  );
}

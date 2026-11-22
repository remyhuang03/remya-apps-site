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
    <div className="min-w-0">
      <h3 className="mb-[0.45rem] text-[0.85rem] tracking-normal">{label}</h3>
      <div className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-[0.55rem] rounded-[0.6rem] border border-[#3d4237] bg-[#161816] py-[0.35rem] ps-[0.85rem] pe-[0.4rem] text-[#eef2e9]">
        <code className="font-mono text-sm leading-[1.5] wrap-anywhere">{command}</code>
        <button
          className="min-h-10 cursor-pointer rounded-[0.45rem] border border-[#4a5341] bg-[#252b21] px-[0.65rem] font-sans text-[0.78rem] leading-none font-[650] text-accent hover:bg-[#333d2b] focus-visible:outline-accent"
          type="button"
          onClick={copy}
          aria-label={`Copy command for ${label}`}
        >
          Copy
        </button>
      </div>
      <span className="mt-1 block min-h-[1.2em] text-xs text-muted" role="status">{feedback}</span>
    </div>
  );
}

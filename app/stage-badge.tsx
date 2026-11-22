import type { AppStage } from "./apps-data";

const stageColors = {
  Beta: "border-(--badge-beta-border) bg-(--badge-beta-bg) text-(--badge-beta-ink)",
  Dev: "border-line text-muted",
  Preview: "border-(--badge-preview-border) bg-(--badge-preview-bg) text-(--badge-preview-ink)",
  Release: "border-(--badge-release-border) bg-(--badge-release-bg) text-(--badge-release-ink)",
} satisfies Record<AppStage, string>;

export function StageBadge({ stage }: { stage: AppStage }) {
  return (
    <span className={`inline-flex w-fit items-center rounded-full border px-[0.55rem] py-[0.18rem] text-[0.7rem] font-[680] whitespace-nowrap ${stageColors[stage]}`}>
      {stage}
    </span>
  );
}

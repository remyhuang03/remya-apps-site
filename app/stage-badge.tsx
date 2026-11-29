import type { AppStage } from "./apps-data";

const stageColors = {
  Beta: "bg-tertiary-container text-on-tertiary-container",
  Dev: "bg-surface-container-highest text-on-surface-variant",
  Preview: "bg-secondary-container text-on-secondary-container",
  Release: "bg-primary-container text-on-primary-container",
} satisfies Record<AppStage, string>;

export function StageBadge({
  stage,
  label,
}: {
  stage: AppStage;
  label?: string;
}) {
  return (
    <span
      className={`inline-flex h-6 w-fit items-center rounded-sm px-2 text-label-m font-medium whitespace-nowrap ${stageColors[stage]}`}
    >
      {label ?? stage}
    </span>
  );
}

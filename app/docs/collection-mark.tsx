import Image from "next/image";
import { appBySlug } from "../apps-data";
import { Icon } from "./icons";

/** App icon for app/platform collections, a flag glyph for the "Get started" guide. */
export function CollectionMark({ slug, size = 40 }: { slug: string; size?: number }) {
  const app = appBySlug(slug);
  if (app?.icon) {
    return (
      <Image className="block flex-none rounded-md object-contain" src={app.icon} alt="" width={size} height={size} unoptimized />
    );
  }
  return (
    <span
      className="grid flex-none place-items-center rounded-md bg-tertiary-container text-on-tertiary-container"
      style={{ width: size, height: size }}
    >
      <Icon name="flag" className="size-[60%]" />
    </span>
  );
}

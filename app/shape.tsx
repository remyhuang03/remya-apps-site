// M3 Expressive-style shapes drawn as smooth polar curves: r(θ) = 1 + depth·cos(lobes·θ).
// shortcut: approximates the official shape library's silhouettes, swap in exported SVG paths if exact shapes matter.
const shapes = {
  cookie: [9, 0.07],
  sunny: [8, 0.045],
  clover: [4, 0.18],
  flower: [6, 0.11],
  burst: [12, 0.055],
  puffy: [5, 0.09],
} as const;

export type ShapeName = keyof typeof shapes;

function shapePath([lobes, depth]: readonly [number, number]) {
  const steps = 180;
  const points = Array.from({ length: steps }, (_, i) => {
    const angle = (i / steps) * Math.PI * 2;
    const radius = (50 * (1 + depth * Math.cos(lobes * angle))) / (1 + depth);
    return `${(50 + radius * Math.sin(angle)).toFixed(2)} ${(50 - radius * Math.cos(angle)).toFixed(2)}`;
  });
  return `M${points.join("L")}Z`;
}

const paths = Object.fromEntries(
  Object.entries(shapes).map(([name, spec]) => [name, shapePath(spec)]),
) as Record<ShapeName, string>;

export function Shape({ name, className }: { name: ShapeName; className?: string }) {
  return (
    <svg className={className} viewBox="0 0 100 100" aria-hidden="true" focusable="false">
      <path d={paths[name]} fill="currentColor" />
    </svg>
  );
}

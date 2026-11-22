// Material Symbols (Rounded, 24px, viewBox 0 -960 960 960) used across the docs UI.
export const icons = {
  search: "M784-120 532-372q-30 24-69 38t-83 14q-109 0-184.5-75.5T120-580q0-109 75.5-184.5T380-840q109 0 184.5 75.5T640-580q0 44-14 83t-38 69l252 252-56 56ZM380-400q75 0 127.5-52.5T560-580q0-75-52.5-127.5T380-760q-75 0-127.5 52.5T200-580q0 75 52.5 127.5T380-400Z",
  code: "M320-240 80-480l240-240 57 57-184 184 183 183-56 56Zm320 0-57-57 184-184-183-183 56-56 240 240-240 240Z",
  expand: "M480-345 240-585l56-56 184 184 184-184 56 56-240 240Z",
  back: "m313-440 224 224-57 56-320-320 320-320 57 56-224 224h487v80H313Z",
  forward: "M647-440H160v-80h487L423-744l57-56 320 320-320 320-57-56 224-224Z",
  close: "m256-200-56-56 224-224-224-224 56-56 224 224 224-224 56 56-224 224 224 224-56 56-224-224-224 224Z",
  flag: "M200-80v-760h640l-80 200 80 200H280v360h-80Zm80-440h442l-48-120 48-120H280v240Zm0 0v-240 240Z",
  check: "M382-240 154-468l57-57 171 171 367-367 57 57-424 424Z",
};

export function Icon({ name, className = "size-6" }: { name: keyof typeof icons; className?: string }) {
  return (
    <svg className={`shrink-0 fill-current ${className}`} viewBox="0 -960 960 960" aria-hidden="true" focusable="false">
      <path d={icons[name]} />
    </svg>
  );
}

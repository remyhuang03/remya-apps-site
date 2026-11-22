const icons = {
  arrow: "M5 12h14m-6-6 6 6-6 6",
  down: "M12 5v14m-6-6 6 6 6-6",
  external: "M14 4h6v6m0-6-9 9m7 1v6H4V6h6",
  download: "M12 4v11m-5-5 5 5 5-5M5 20h14",
  copy: "M9 9h11v11H9zM5 15H4V4h11v1",
  book: "M5 4.5A1.5 1.5 0 0 1 6.5 3H19v15H6.5A1.5 1.5 0 0 0 5 19.5zm0 15A1.5 1.5 0 0 0 6.5 21H19",
  palette: "M12 3a9 9 0 1 0 0 18c1 0 1.5-.7 1.5-1.4 0-.9-.6-1.2-.6-2 0-.9.7-1.6 1.6-1.6H17a4 4 0 0 0 4-4c0-5-4-9-9-9zM7.5 12h.01M10 7.5h.01M14.5 7.5h.01",
  person: "M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8zm-7 9a7 7 0 0 1 14 0",
  tune: "M4 7h9m4 0h3M4 17h3m4 0h9M15 5v4M9 15v4",
  calendar: "M4 6h16v14H4zm0 4h16M8 3v4m8-4v4",
  code: "m8 8-4 4 4 4m8-8 4 4-4 4m-6 3 4-14",
} as const;

export function Icon({ name, className }: { name: keyof typeof icons; className?: string }) {
  return (
    <svg className={className} width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor"
      strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true" focusable="false">
      <path d={icons[name]} />
    </svg>
  );
}

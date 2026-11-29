import Link from "next/link";
import {
  localizeHref,
  type Locale,
  type PolicyParagraphPart,
  type PolicySection,
} from "../i18n";
import { PolicyArticle } from "../policy-article";

function renderParts(parts: PolicyParagraphPart[], locale: Locale) {
  return parts.map((part, idx) => {
    switch (part.type) {
      case "text":
        return <span key={idx}>{part.value}</span>;
      case "code":
        return <code key={idx}>{part.value}</code>;
      case "strong":
        return <strong key={idx}>{part.value}</strong>;
      case "link":
        if (part.external) {
          return (
            <a key={idx} href={part.href}>
              {part.label}
            </a>
          );
        }
        return (
          <Link key={idx} href={localizeHref(locale, part.href)}>
            {part.label}
          </Link>
        );
    }
  });
}

export function PolicyDocumentView({
  locale,
  title,
  intro,
  sections,
}: {
  locale: Locale;
  title: string;
  intro: PolicyParagraphPart[];
  sections: PolicySection[];
}) {
  return (
    <PolicyArticle>
      <h1>{title}</h1>
      <p>{renderParts(intro, locale)}</p>
      {sections.map((section) => (
        <section key={section.heading}>
          <h2>{section.heading}</h2>
          {section.paragraphs?.map((paragraph, pIdx) => (
            <p key={pIdx}>{renderParts(paragraph, locale)}</p>
          ))}
          {section.items ? (
            <ul>
              {section.items.map((item, iIdx) => (
                <li key={iIdx}>
                  <strong>{item.lead}</strong>
                  {renderParts(item.parts, locale)}
                </li>
              ))}
            </ul>
          ) : null}
        </section>
      ))}
    </PolicyArticle>
  );
}

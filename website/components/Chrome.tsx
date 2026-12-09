// The accessibility bar, header and footer on every page (design canvas, "Website · magana.ng home").
import Link from "next/link";
import LangMenu from "@/components/LangMenu";
import Lockup, { Mark } from "@/components/Lockup";
import { COMPANY, COMPANY_RC, COMPANY_URL, PORTAL_URL, SUPPORT_EMAIL } from "@/lib/site";

// Who builds Magana, in the site's four languages. The website is in English for now, so all four
// are shown, each marked with its language so screen readers switch voice (and the font changes:
// globals.css, :lang). Hausa, Yorùbá and Igbo are DRAFTS, pending review by a native speaker of
// each. Kept in NFC; e2e/site.spec.ts checks the rendered text.
const MAKER: { lang: string; before: string; after: string }[] = [
  { lang: "en", before: "Magana is built by ", after: ", Lagos, Nigeria." },
  { lang: "ha", before: "Kamfanin ", after: " na Legas, Najeriya ne ya gina Magana." },
  { lang: "yo", before: "Ilé-iṣẹ́ ", after: " ní Èkó, Nàìjíríà ló ṣe Magana." },
  { lang: "ig", before: "Ụlọ ọrụ ", after: " dị na Lagos, Naịjirịa, wuru Magana." },
];

function AccessBar() {
  return (
    <div className="access-bar">
      <p>This website works with screen readers, keyboards and zoom.</p>
      <LangMenu />
    </div>
  );
}

const NAV = [
  { href: "/#how", label: "How it works" },
  { href: "/#schools", label: "For schools" },
  { href: "/#safety", label: "Safety" },
  { href: "/#team", label: "Team" },
];

export function Header() {
  return (
    <header className="site-top">
      <AccessBar />
      <div className="site-header">
      <Link href="/" className="home-link" aria-label="Magana home"><Lockup width={190} /></Link>
      <nav aria-label="Main" className="nav-wide">
        {NAV.map((n) => <a key={n.href} href={n.href}>{n.label}</a>)}
        <Link href="/android/" className="btn btn-primary">Get Magana</Link>
      </nav>
      {/* Phones: the same links behind one button, with no JavaScript needed. */}
      <details className="nav-narrow">
        <summary className="btn btn-outline">
          <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.4" strokeLinecap="round" aria-hidden="true" focusable="false">
            <path d="M4 7h16M4 12h16M4 17h16" />
          </svg>
          Menu
        </summary>
        <nav aria-label="Main">
          {NAV.map((n) => <a key={n.href} href={n.href}>{n.label}</a>)}
          <Link href="/android/" className="btn btn-primary">Get Magana</Link>
        </nav>
      </details>
      </div>
    </header>
  );
}

export function Footer() {
  return (
    <footer className="site-footer">
      <div className="footer-brand">
        <span className="footer-name">
          <Mark fill="#FFC94A" dot="#14171A" size={40} />
          <span className="footer-word">Magana</span>
          <span className="footer-braille" role="img" aria-label="magana in Braille">⠍⠁⠛⠁⠝⠁</span>
        </span>
        <span className="footer-tag">Learn. Live. Lead.</span>
      </div>
      <nav aria-label="Footer" className="footer-nav">
        <Link href="/privacy/">Privacy notice</Link>
        <Link href="/accessibility/">Accessibility statement</Link>
        <Link href="/android/">Get the Android app</Link>
        <a href={PORTAL_URL}>Teacher portal</a>
        <a href={`mailto:${SUPPORT_EMAIL}`}>{SUPPORT_EMAIL}</a>
      </nav>
      <div className="footer-maker">
        {MAKER.map((m) => (
          <p key={m.lang} lang={m.lang}>
            {m.before}<a href={COMPANY_URL}>{COMPANY}</a>{m.after}
          </p>
        ))}
      </div>
      <p className="footer-small">
        © 2026 {COMPANY} (RC {COMPANY_RC}). Magana does not give medical or financial advice. In an emergency, call 112.
        This website sets no cookies and uses no analytics or trackers.
      </p>
    </footer>
  );
}

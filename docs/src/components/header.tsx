"use client";

import Link from "next/link";
import { useMobileNav } from "./mobile-nav-context";

export function Header() {
  const { isOpen, toggle } = useMobileNav();

  return (
    <header className="sticky top-0 z-50 bg-black/90 backdrop-blur-sm">
      <div className="flex h-14 items-center justify-between px-4 gap-6">
        <div className="flex items-center gap-2">
          <Link href="/">
            <span className="font-medium tracking-tight text-lg">
              agent-browser
            </span>
          </Link>
        </div>
        <nav className="flex items-center gap-4">
          <a
            href="https://github.com/your-org/agent-browser"
            target="_blank"
            rel="noopener noreferrer"
            className="hidden sm:block text-sm text-[#666] hover:text-[#999] transition-colors"
          >
            GitHub
          </a>
          <a
            href="https://www.npmjs.com/package/agent-browser"
            target="_blank"
            rel="noopener noreferrer"
            className="hidden sm:block text-sm text-[#666] hover:text-[#999] transition-colors"
          >
            npm
          </a>
          <button
            onClick={toggle}
            className="lg:hidden p-2 -mr-2 text-[#888] hover:text-white transition-colors"
            aria-label="Toggle menu"
          >
            {isOpen ? (
              <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M6 18L18 6M6 6l12 12" />
              </svg>
            ) : (
              <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M4 6h16M4 12h16M4 18h16" />
              </svg>
            )}
          </button>
        </nav>
      </div>
    </header>
  );
}

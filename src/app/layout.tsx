import type { Metadata, Viewport } from 'next';
import '@fontsource-variable/inter';
import '@fontsource-variable/manrope';
import './globals.css';

export const metadata: Metadata = { title: { default: 'Studio OS', template: '%s · Studio OS' }, robots: { index: false } };
export const viewport: Viewport = { themeColor: '#101720' };

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className="min-h-dvh font-sans text-[14px] antialiased">{children}</body>
    </html>
  );
}

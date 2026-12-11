import type { ReactNode } from 'react';
import './styles.css';

export const metadata = { title: 'EN-02 · Thử nghiệm AI local' };

export default function Layout({ children }: { children: ReactNode }) {
  return <html lang="vi"><body>{children}</body></html>;
}

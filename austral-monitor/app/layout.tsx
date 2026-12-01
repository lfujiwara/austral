import type { Metadata } from 'next'
import localFont from 'next/font/local'
import type { ReactNode } from 'react'
import './globals.css'

const manrope = localFont({
  src: '../../assets/fonts/manrope.woff2',
  weight: '400 800',
  display: 'swap',
  variable: '--font-manrope'
})

export const metadata: Metadata = {
  title: 'Austral | Monitoramento',
  description: 'Histórico de temperatura, estado da porta e distância por ultrassom.'
}

export default function RootLayout ({ children }: { children: ReactNode }) {
  return (
    <html lang="pt-BR" className={manrope.variable}>
      <body className={manrope.className}>{children}</body>
    </html>
  )
}

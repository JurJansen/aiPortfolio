import type { Metadata } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";
import { Toaster } from "@/components/ui/toaster";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Portfolio | Creative Developer",
  description: "A modern portfolio showcasing creative development projects, skills, and expertise in web development and design.",
  keywords: ["Portfolio", "Developer", "Web Development", "Design", "Frontend", "Full Stack"],
  authors: [{ name: "Creative Developer" }],
  icons: {
    icon: "https://z-cdn.chatglm.cn/z-ai/static/logo.svg",
  },
  openGraph: {
    title: "Portfolio | Creative Developer",
    description: "A modern portfolio showcasing creative development projects and skills",
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
    title: "Portfolio | Creative Developer",
    description: "A modern portfolio showcasing creative development projects and skills",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body
        className={`${geistSans.variable} ${geistMono.variable} antialiased bg-background text-foreground`}
      >
        {children}
        <Toaster />
      </body>
    </html>
  );
}

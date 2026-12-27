import type { Metadata, Viewport } from "next";
import { Be_Vietnam_Pro, Noto_Sans_JP } from "next/font/google";
import { Analytics } from "@vercel/analytics/next";
import "katex/dist/katex.min.css";
import "./globals.css";
import { AuthProvider } from "@/components/AuthProvider";
import { Footer } from "@/components/Footer";
import { Header } from "@/components/Header";
import { SwRegister } from "@/components/SwRegister";

// Font chính: Be Vietnam Pro — đủ dấu tiếng Việt (subset vietnamese)
const ui = Be_Vietnam_Pro({
  variable: "--font-ui",
  subsets: ["latin", "latin-ext", "vietnamese"],
  weight: ["400", "500", "600", "700", "800"],
  display: "swap",
});

// Fallback tiếng Nhật: Noto Sans JP (Google tự chia nhỏ theo unicode-range, chỉ tải ký tự cần dùng)
const jp = Noto_Sans_JP({
  variable: "--font-jp",
  weight: ["400", "500", "700"],
  display: "swap",
  preload: false,
});

export const metadata: Metadata = {
  title: { default: "Dekiru 2kyu — Ôn thi 2級土木施工管理技士", template: "%s · Dekiru 2kyu" },
  description:
    "Ôn thi 2級土木施工管理技士 第一次検定 cho kỹ sư & tokutei người Việt: đề theo năm, chuyên đề, Furigana, dịch và giải thích tiếng Việt.",
  applicationName: "Dekiru 2kyu",
  // Link chia sẻ (Facebook, Zalo, LINE…) hiện tiêu đề + ảnh xem trước. Trên Vercel lấy tên miền production.
  metadataBase: new URL(
    process.env.VERCEL_PROJECT_PRODUCTION_URL
      ? `https://${process.env.VERCEL_PROJECT_PRODUCTION_URL}`
      : "http://localhost:3000",
  ),
  openGraph: {
    type: "website",
    siteName: "Dekiru 2kyu",
    locale: "vi_VN",
    title: "Dekiru 2kyu — Ôn thi 2級土木施工管理技士",
    description: "Đề theo năm, chuyên đề, Furigana, dịch và giải thích tiếng Việt. Miễn phí, dùng ngay trên điện thoại.",
    images: [{ url: "/icons/icon-512.png", width: 512, height: 512, alt: "Dekiru 2kyu" }],
  },
  twitter: { card: "summary" },
  appleWebApp: { capable: true, title: "Dekiru 2kyu", statusBarStyle: "black-translucent" },
  icons: {
    icon: [
      { url: "/icons/favicon-32.png", sizes: "32x32", type: "image/png" },
      { url: "/icons/icon-192.png", sizes: "192x192", type: "image/png" },
      { url: "/icons/icon.svg", type: "image/svg+xml" },
    ],
    apple: [{ url: "/icons/apple-touch-icon.png", sizes: "180x180" }],
  },
  formatDetection: { telephone: false },
};

export const viewport: Viewport = {
  themeColor: "#111827",
  width: "device-width",
  initialScale: 1,
  viewportFit: "cover",
};

// Đặt class dark/light trước khi vẽ trang để không bị nháy màu.
// Đã chọn giao diện điện thoại trên máy tính: đặt lại class phone-view (ViewToggle).
// Đã chọn tiếng Anh: HTML tĩnh là tiếng Việt → ẩn tới khi React vẽ lại (LangToggle bỏ data-lang-wait; quá 2 giây tự hiện).
const themeScript = `(function(){try{var t=localStorage.getItem('theme');var d=t?t==='dark':window.matchMedia('(prefers-color-scheme: dark)').matches;var e=document.documentElement;e.classList.toggle('dark',d);var m=document.querySelector('meta[name="theme-color"]');if(m)m.setAttribute('content',d?'#111827':'#F9FAFB');if(localStorage.getItem('dekiru.view')==='phone')e.classList.add('phone-view');if(localStorage.getItem('dekiru.lang')==='en'){e.lang='en';e.setAttribute('data-lang-wait','');setTimeout(function(){e.removeAttribute('data-lang-wait')},2000);}}catch(_){}})();`;

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="vi" className={`${ui.variable} ${jp.variable} dark h-full antialiased`} suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: themeScript }} />
      </head>
      <body className="flex min-h-full flex-col overflow-x-hidden font-sans">
        <AuthProvider>
          <Header />
          <main className="mx-auto flex w-full max-w-xl min-w-0 pc:max-w-wide pc:px-4 flex-1 flex-col">{children}</main>
          <Footer />
        </AuthProvider>
        <SwRegister />
        <Analytics />
      </body>
    </html>
  );
}

"use client"; // Error boundary phải là Client Component

/*
 * Lỗi ngay trong root layout (Header/AuthProvider…). Trang này thay cả layout nên không có
 * globals.css / font — chỉ dùng style nội tuyến, tối giản.
 */
export default function GlobalError({ error, retry }: { error: unknown; retry: () => void }) {
  const message = error instanceof Error ? error.message : String(error);
  return (
    <html lang="vi">
      <body
        style={{
          margin: 0,
          minHeight: "100dvh",
          display: "grid",
          placeItems: "center",
          background: "#111827",
          color: "#F9FAFB",
          fontFamily: "system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif",
          padding: 24,
          textAlign: "center",
        }}
      >
        <title>Lỗi · Dekiru 2kyu</title>
        <div style={{ maxWidth: 420 }}>
          <p style={{ fontSize: 40, margin: 0 }}>🚧</p>
          <h1 style={{ fontSize: 20, margin: "8px 0" }}>Dekiru 2kyu đang gặp sự cố</h1>
          <p style={{ color: "#9CA3AF", fontSize: 14, margin: 0 }}>Bạn tải lại trang giúp mình nhé.</p>
          {message && (
            <p style={{ color: "#9CA3AF", fontSize: 12, fontFamily: "monospace", wordBreak: "break-all" }}>{message}</p>
          )}
          <button
            type="button"
            onClick={() => retry()}
            style={{
              marginTop: 16,
              minHeight: 48,
              padding: "0 24px",
              border: 0,
              borderRadius: 12,
              background: "#F59E0B",
              color: "#111827",
              fontWeight: 700,
              fontSize: 16,
              cursor: "pointer",
            }}
          >
            Tải lại
          </button>
        </div>
      </body>
    </html>
  );
}

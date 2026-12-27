import type { Metadata } from "next";
import { CopyrightClient } from "./CopyrightClient";

export const metadata: Metadata = {
  title: "Về bản quyền",
  description: "Nguồn đề thi, quyền tác giả, điều kiện sử dụng và cách liên hệ yêu cầu gỡ nội dung.",
};

export default function CopyrightPage() {
  return <CopyrightClient />;
}

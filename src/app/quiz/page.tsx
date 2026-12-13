import { Suspense } from "react";
import { Spinner } from "@/components/ui";
import { QuizClient } from "./QuizClient";

export const metadata = { title: "Làm bài" };

export default function QuizPage() {
  return (
    <Suspense fallback={<Spinner />}>
      <QuizClient />
    </Suspense>
  );
}

/*
  Warnings:

  - Changed the type of `answer` on the `Quiz` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- DropForeignKey
ALTER TABLE "Article" DROP CONSTRAINT "Article_userId_fkey";

-- AlterTable
ALTER TABLE "Article" ALTER COLUMN "clerkId" DROP NOT NULL,
ALTER COLUMN "userId" DROP NOT NULL;

-- AlterTable
ALTER TABLE "Quiz" ALTER COLUMN "clerkId" DROP NOT NULL,
DROP COLUMN "answer",
ADD COLUMN     "answer" INTEGER NOT NULL;

-- AlterTable
ALTER TABLE "Score" ALTER COLUMN "clerkId" DROP NOT NULL;

-- AlterTable
ALTER TABLE "User" ALTER COLUMN "clerkId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "Article" ADD CONSTRAINT "Article_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

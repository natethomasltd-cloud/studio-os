import { Megaphone, Scale, Compass, ClipboardList, FileText, Building2, ShieldCheck, Palette, BadgeDollarSign, Bot, History, BookOpen, MessagesSquare, FileInput } from 'lucide-react';
import type { LucideIcon } from 'lucide-react';

export const CATEGORIES: [string, string, LucideIcon][] = [
  ['founder_directive', 'Founder directives', Megaphone], ['decision', 'Decisions', Scale], ['strategy', 'Strategy', Compass],
  ['operating_procedure', 'Operating procedures', ClipboardList], ['product_spec', 'Product specifications', FileText],
  ['architecture_standard', 'Architecture standards', Building2], ['security_standard', 'Security standards', ShieldCheck],
  ['brand', 'Brand and creative direction', Palette], ['commercial_standard', 'Commercial and pricing', BadgeDollarSign],
  ['agent_instructions', 'AI agent roles', Bot], ['development_history', 'Development history', History],
  ['technical_doc', 'Technical documentation', BookOpen], ['conversation_summary', 'Conversation summaries', MessagesSquare],
  ['imported_document', 'Imported documents', FileInput],
];
export const categoryLabel = (c: string) => CATEGORIES.find(([v]) => v === c)?.[1] ?? c;
export const categoryIcon = (c: string): LucideIcon => CATEGORIES.find(([v]) => v === c)?.[2] ?? FileText;

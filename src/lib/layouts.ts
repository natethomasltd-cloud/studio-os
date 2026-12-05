import type { Span } from '@/components/cells';

// Dashboard layouts are data: an ordered list of cell ids with sizes. Pages render cells by id, so a
// per-user layout (stored later in a user_preferences table) can reorder or resize cells without code changes.
export type LayoutEntry = { id: string; span: Span };

export const COMMAND_CENTER: LayoutEntry[] = [
  { id: 'release', span: { md: 6, xl: 5 } },
  { id: 'time', span: { md: 3, xl: 4 } },
  { id: 'pulse', span: { md: 3, xl: 3 } },
  { id: 'actions', span: { md: 6, xl: 7, rows: 2 } },
  { id: 'roadmap', span: { md: 6, xl: 5 } },
  { id: 'blocked', span: { md: 3, xl: 5 } },
  { id: 'agents', span: { md: 3, xl: 4 } },
  { id: 'milestones', span: { md: 3, xl: 4 } },
  { id: 'activity', span: { md: 6, xl: 4 } },
  { id: 'commercial', span: { md: 6, xl: 12 } },
];

export const PRODUCT_OVERVIEW: LayoutEntry[] = [
  { id: 'identity', span: { md: 6, xl: 8 } },
  { id: 'coverage', span: { md: 6, xl: 4 } },
  { id: 'roadmap', span: { md: 6, xl: 12 } },
  { id: 'modules', span: { md: 6, xl: 8 } },
  { id: 'next', span: { md: 6, xl: 4 } },
  { id: 'review', span: { md: 3, xl: 4 } },
  { id: 'dependencies', span: { md: 3, xl: 4 } },
  { id: 'activity', span: { md: 6, xl: 4 } },
];

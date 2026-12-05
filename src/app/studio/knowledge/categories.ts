export const CATEGORIES: [string, string][] = [
  ['founder_directive', 'Founder directive'], ['decision', 'Decision'], ['strategy', 'Strategy'], ['operating_procedure', 'Operating procedure'],
  ['product_spec', 'Product specification'], ['architecture_standard', 'Architecture standard'], ['security_standard', 'Security standard'],
  ['brand', 'Brand and creative direction'], ['commercial_standard', 'Commercial and pricing standard'], ['agent_instructions', 'AI agent role and instructions'],
  ['development_history', 'Development history'], ['technical_doc', 'Technical documentation'], ['conversation_summary', 'Conversation summary'],
  ['imported_document', 'Imported document'],
];
export const categoryLabel = (c: string) => CATEGORIES.find(([v]) => v === c)?.[1] ?? c;

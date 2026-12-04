export interface ExampleCategory {
  id: string
  title: string
  description: string
  sampleIds: string[]
}

export const exampleCategories: ExampleCategory[] = [
  {
    id: 'engineering',
    title: 'Engineering',
    description:
      'Software, infrastructure, security, quality, and civil, electrical, and mechanical engineering resumes that emphasize technical scope and measurable outcomes.',
    sampleIds: [
      'software-engineer',
      'ai-engineer',
      'cybersecurity-engineer',
      'data-engineer',
      'devops-engineer',
      'civil-engineer',
      'electrical-engineer',
      'mechanical-engineer',
      'qa-engineer',
    ],
  },
  {
    id: 'data',
    title: 'Data',
    description:
      'Analytics, science, and business analysis resumes that connect data methods and tools to decisions and business results.',
    sampleIds: [
      'data-analyst',
      'data-scientist',
      'business-analyst',
      'financial-analyst',
    ],
  },
  {
    id: 'design',
    title: 'Design',
    description:
      'User experience and graphic design resumes that balance research, design craft, collaboration, and evidence of product impact.',
    sampleIds: ['ux-designer', 'graphic-designer'],
  },
  {
    id: 'management',
    title: 'Management',
    description:
      'Product, project, operations, supply chain, and people leadership resumes that show ownership, alignment, and organizational results.',
    sampleIds: [
      'product-manager',
      'project-manager',
      'operations-manager',
      'supply-chain-manager',
      'human-resources-manager',
      'recruiter',
    ],
  },
  {
    id: 'sales-marketing',
    title: 'Sales, Marketing & Customer Success',
    description:
      'Customer-facing resumes that highlight revenue, retention, market growth, and lasting client relationships.',
    sampleIds: [
      'account-executive',
      'sales-manager',
      'marketing-manager',
      'customer-success-manager',
    ],
  },
  {
    id: 'healthcare',
    title: 'Healthcare',
    description:
      'Clinical resumes that present credentials, patient-care expertise, safety, and measurable contributions clearly.',
    sampleIds: ['registered-nurse', 'pharmacist'],
  },
  {
    id: 'finance-legal',
    title: 'Finance & Legal',
    description:
      'Accounting, finance, and legal resumes that emphasize analysis, compliance, advisory work, and measurable business impact.',
    sampleIds: ['accountant', 'lawyer'],
  },
  {
    id: 'writing',
    title: 'Writing & Communications',
    description:
      'Technical writing and communications resumes that show clarity, documentation, and audience-focused delivery.',
    sampleIds: ['technical-writer'],
  },
]

export interface CategorizedExamples<T extends { id: string }> {
  category: ExampleCategory
  items: T[]
}

export function categorizeExamples<T extends { id: string }>(
  items: T[]
): CategorizedExamples<T>[] {
  const groups = exampleCategories.map((category) => ({
    category,
    items: category.sampleIds
      .map((sampleId) => items.find((item) => item.id === sampleId))
      .filter((item): item is T => item !== undefined),
  }))
  const categorizedIds = new Set(
    exampleCategories.flatMap((category) => category.sampleIds)
  )
  const remainingItems = items.filter((item) => !categorizedIds.has(item.id))

  if (remainingItems.length > 0) {
    groups.push({
      category: {
        id: 'more',
        title: 'More Resume Examples',
        description: 'Explore additional roles and career paths.',
        sampleIds: remainingItems.map((item) => item.id),
      },
      items: remainingItems,
    })
  }

  return groups.filter((group) => group.items.length > 0)
}

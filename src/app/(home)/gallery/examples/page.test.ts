import { describe, expect, it } from 'vitest'
import { generateMetadata } from './page'

describe('gallery examples metadata', () => {
  it('uses descriptive search metadata for the canonical hub', async () => {
    const metadata = await generateMetadata({
      searchParams: Promise.resolve({}),
    })

    expect(metadata.title).toBe('Resume Examples by Role and Language')
    expect(metadata.description).toContain(
      'Preview, download, edit, and localize'
    )
    expect(metadata.alternates?.canonical).toBe('/gallery/examples')
  })

  it('keeps filter and search URLs canonical to the unfiltered hub', async () => {
    const metadata = await generateMetadata({
      searchParams: Promise.resolve({
        search: 'engineer',
        language: 'ja',
        page: '2',
      }),
    })

    expect(metadata.alternates?.canonical).toBe('/gallery/examples')
  })

  it('retains a crawlable canonical for unfiltered pagination', async () => {
    const metadata = await generateMetadata({
      searchParams: Promise.resolve({ page: '2' }),
    })

    expect(metadata.alternates?.canonical).toBe('/gallery/examples?page=2')
  })
})

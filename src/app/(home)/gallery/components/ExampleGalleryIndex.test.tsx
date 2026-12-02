import { render, screen, within } from '@testing-library/react'
import { describe, expect, it } from 'vitest'
import { resolveExampleGalleryIndex } from '@/lib/galleryRoutes'
import { ExampleGalleryIndex } from './ExampleGalleryIndex'

describe('ExampleGalleryIndex', () => {
  it('renders a card for every available locale', () => {
    const index = resolveExampleGalleryIndex('software-engineer')
    expect(index).toBeDefined()
    if (!index) {
      throw new Error('Expected the software engineer example to resolve')
    }

    render(<ExampleGalleryIndex index={index} language="en" />)

    expect(
      screen.getByRole('heading', {
        name: 'Software Engineer Resume Examples',
        level: 1,
      })
    ).toBeInTheDocument()
    expect(screen.getAllByRole('link', { name: /View resume/ })).toHaveLength(
      index.items.length
    )

    for (const item of index.items) {
      expect(
        screen.getByRole('heading', { name: item.languageLabel })
      ).toBeInTheDocument()
    }

    expect(screen.getByRole('link', { name: /日本語/ })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/ja'
    )
  })

  it('renders the sample-level breadcrumb hierarchy', () => {
    const index = resolveExampleGalleryIndex('software-engineer')
    if (!index) {
      throw new Error('Expected the software engineer example to resolve')
    }

    render(<ExampleGalleryIndex index={index} language="en" />)

    const breadcrumb = screen.getByRole('navigation', { name: 'Breadcrumb' })
    expect(
      within(breadcrumb).getByRole('link', { name: 'Gallery' })
    ).toHaveAttribute('href', '/gallery')
    expect(
      within(breadcrumb).getByRole('link', { name: 'Examples' })
    ).toHaveAttribute('href', '/gallery/examples')
    expect(within(breadcrumb).getByText('Software Engineer')).toHaveAttribute(
      'aria-current',
      'page'
    )
  })
})

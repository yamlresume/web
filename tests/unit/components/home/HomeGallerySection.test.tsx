import { render, screen } from '@testing-library/react'
import { describe, expect, it } from 'vitest'
import { HomeGallerySection } from '@/app/[language]/(home)/components/HomeGallerySection'

describe('HomeGallerySection', () => {
  it('renders four representative resumes and a gallery CTA', () => {
    render(<HomeGallerySection language="en" />)

    expect(
      screen.getByRole('heading', {
        name: 'Resume examples built with YAMLResume',
      })
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', { name: 'Explore all resumes' })
    ).toHaveAttribute('href', '/gallery')

    const expectedExamples = [
      ['Software Engineer', 'software-engineer'],
      ['Product Manager', 'product-manager'],
      ['Data Scientist', 'data-scientist'],
      ['UX Designer', 'ux-designer'],
    ]

    for (const [title, sampleId] of expectedExamples) {
      expect(
        screen.getByRole('link', { name: new RegExp(title) })
      ).toHaveAttribute('href', `/gallery/examples/${sampleId}`)
    }
  })

  it('uses localized copy and samples with unlocalized gallery links', () => {
    render(<HomeGallerySection language="es" />)

    expect(
      screen.getByRole('heading', {
        name: 'Ejemplos de currículum creados con YAMLResume',
      })
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', {
        name: 'Explorar todos los currículums',
      })
    ).toHaveAttribute('href', '/gallery')
    expect(
      screen.getByRole('link', { name: /Ingeniero de software/ })
    ).toHaveAttribute('href', '/gallery/examples/software-engineer')
  })
})

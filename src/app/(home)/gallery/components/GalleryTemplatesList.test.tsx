import { render, screen } from '@testing-library/react'
import { describe, expect, it } from 'vitest'
import { GalleryTemplatesList } from './GalleryTemplatesList'

describe('GalleryTemplatesList', () => {
  it('renders the page title only once', () => {
    render(<GalleryTemplatesList language="en" />)

    expect(screen.getAllByRole('heading', { name: 'Templates' })).toHaveLength(
      1
    )
    expect(
      screen.getByRole('heading', { name: 'Templates', level: 1 })
    ).toBeInTheDocument()
  })
})

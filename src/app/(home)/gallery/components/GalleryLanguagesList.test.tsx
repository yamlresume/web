import { render, screen } from '@testing-library/react'
import { describe, expect, it } from 'vitest'
import { GalleryLanguagesList } from './GalleryLanguagesList'

describe('GalleryLanguagesList', () => {
  it('renders the page title only once', () => {
    render(<GalleryLanguagesList language="en" />)

    expect(screen.getAllByRole('heading', { name: 'Languages' })).toHaveLength(
      1
    )
    expect(
      screen.getByRole('heading', { name: 'Languages', level: 1 })
    ).toBeInTheDocument()
  })
})

import { render, screen } from '@testing-library/react'
import { describe, expect, it } from 'vitest'
import { ImageCompare } from '@/components'

const before = {
  src: '/static/images/ai-import/raw-resume.webp',
  alt: 'Raw resume image',
  label: 'Raw resume image',
  note: 'Input image',
  width: 552,
  height: 707,
}

const after = {
  src: '/static/images/ai-import/imported-resume.webp',
  alt: 'Imported resume',
  label: 'Imported resume',
  note: 'Built from imported YAML',
  width: 1000,
  height: 1415,
}

describe('ImageCompare', () => {
  it('renders both images with labels and notes', () => {
    render(<ImageCompare before={before} after={after} />)

    expect(screen.getByAltText('Raw resume image')).toHaveAttribute(
      'src',
      before.src
    )
    expect(screen.getByAltText('Imported resume')).toHaveAttribute(
      'src',
      after.src
    )
    expect(screen.getByText('Raw resume image')).toBeInTheDocument()
    expect(screen.getByText('Imported resume')).toBeInTheDocument()
    expect(screen.getByText('Input image')).toBeInTheDocument()
    expect(screen.getByText('Built from imported YAML')).toBeInTheDocument()
  })
})

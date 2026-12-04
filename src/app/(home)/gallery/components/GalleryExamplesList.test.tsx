import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { describe, expect, it } from 'vitest'
import { getGalleryItems } from '@/lib/gallery'
import { makeGalleryItem } from './fixtures'
import { GalleryExamplesList } from './GalleryExamplesList'

describe('GalleryExamplesList', () => {
  it('renders the examples heading and resume cards', () => {
    render(<GalleryExamplesList items={getGalleryItems()} language="en" />)

    expect(
      screen.getByRole('heading', {
        name: 'Resume Examples by Role and Language',
        level: 1,
      })
    ).toBeInTheDocument()
    expect(
      screen.getByText(/Preview, download, edit, and localize/)
    ).toBeVisible()
    const exampleCount = new Set(getGalleryItems().map((item) => item.id)).size
    expect(
      screen.getByText(new RegExp(`^${exampleCount} resumes$`))
    ).toBeInTheDocument()
    expect(
      screen.getAllByRole('link', { name: /Software Engineer/ })
    ).toHaveLength(1)
    expect(
      screen.getByRole('link', { name: /Software Engineer/ })
    ).toHaveAttribute('href', '/gallery/examples/software-engineer')
  })

  it('organizes every role into curated categories', () => {
    render(<GalleryExamplesList items={getGalleryItems()} language="en" />)

    const categoryNames = [
      'Engineering',
      'Data',
      'Design',
      'Management',
      'Sales, Marketing & Customer Success',
      'Healthcare',
      'Finance & Legal',
      'Writing & Communications',
    ]
    const categoryHeadings = screen
      .getAllByRole('heading', { level: 2 })
      .map((heading) => heading.textContent)

    expect(categoryHeadings).toEqual(categoryNames)
    expect(screen.getAllByRole('heading', { level: 3 })).toHaveLength(30)
  })

  it('uses the selected language without duplicating examples', () => {
    render(
      <GalleryExamplesList
        items={getGalleryItems()}
        language="en"
        initialFilters={{
          search: '',
          category: '',
          tag: '',
          language: 'ja',
        }}
      />
    )

    const exampleCount = getGalleryItems().filter(
      (item) => item.language === 'ja'
    ).length
    expect(
      screen.getByText(new RegExp(`^${exampleCount} resumes$`))
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', { name: /ソフトウェアエンジニア/ })
    ).toHaveAttribute('href', '/gallery/examples/software-engineer')
    expect(
      screen.queryByRole('link', { name: /Software Engineer/ })
    ).not.toBeInTheDocument()
  })

  it('paginates unique examples with crawlable links', async () => {
    const user = userEvent.setup()
    const items = Array.from({ length: 31 }, (_, index) =>
      makeGalleryItem({
        id: `example-${index + 1}`,
        title: `Example ${String(index + 1).padStart(2, '0')}`,
      })
    )
    render(<GalleryExamplesList items={items} language="en" />)

    expect(screen.getAllByRole('link', { name: /Example \d+/ })).toHaveLength(
      30
    )
    const nextPage = screen.getByRole('link', { name: 'Next page' })
    expect(nextPage).toHaveAttribute('href', '/gallery/examples?page=2')

    await user.click(nextPage)

    expect(window.location.search).toBe('?page=2')
    expect(screen.getByRole('link', { name: /Example 31/ })).toBeInTheDocument()
  })

  it('loads filters from props and persists them in the URL', () => {
    window.history.replaceState(null, '', '/gallery/examples')
    render(
      <GalleryExamplesList
        items={getGalleryItems()}
        language="en"
        initialFilters={{
          search: 'designer',
          category: '',
          tag: '',
          language: 'en',
        }}
      />
    )

    expect(screen.getByLabelText('Search resumes...')).toHaveValue('designer')
    expect(window.location.search).toBe('?search=designer&language=en')
    expect(
      screen.queryByRole('link', { name: /Software Engineer/ })
    ).not.toBeInTheDocument()
  })

  it('filters examples by search query', async () => {
    const user = userEvent.setup()
    render(<GalleryExamplesList items={getGalleryItems()} language="en" />)

    await user.type(screen.getByLabelText('Search resumes...'), 'designer')

    expect(
      screen.queryByRole('link', { name: /Software Engineer/ })
    ).not.toBeInTheDocument()
    expect(
      screen.getByRole('link', { name: /UX Designer/ })
    ).toBeInTheDocument()
  })

  it('shows an empty state with a working clear button', async () => {
    const user = userEvent.setup()
    render(<GalleryExamplesList items={getGalleryItems()} language="en" />)

    await user.type(screen.getByLabelText('Search resumes...'), 'no-match')

    expect(
      screen.getByText('No resumes match your filters.')
    ).toBeInTheDocument()

    await user.click(screen.getByRole('button', { name: 'Clear filters' }))

    expect(
      screen.queryByText('No resumes match your filters.')
    ).not.toBeInTheDocument()
  })
})

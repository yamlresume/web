import { render, screen, within } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { describe, expect, it } from 'vitest'
import { makeGalleryItem } from './fixtures'
import { GalleryDetail } from './GalleryDetail'

const exampleTarget = {
  type: 'example' as const,
  sampleId: 'software-engineer',
  resumeLanguage: 'en' as const,
}

describe('GalleryDetail', () => {
  const item = makeGalleryItem({ id: 'software-engineer' })

  it('renders a route-aware breadcrumb, title and description', () => {
    render(<GalleryDetail item={item} language="en" target={exampleTarget} />)

    const breadcrumb = screen.getByRole('navigation', { name: 'Breadcrumb' })
    expect(screen.getByRole('link', { name: 'Gallery' })).toHaveAttribute(
      'href',
      '/gallery'
    )
    expect(breadcrumb).toHaveTextContent('Examples')
    expect(breadcrumb).toHaveTextContent('Software Engineer')
    expect(
      screen.getByRole('heading', { name: 'Software Engineer', level: 1 })
    ).toBeInTheDocument()
    expect(
      screen.getByText('A resume for a software engineer')
    ).toBeInTheDocument()
  })

  it('renders category and language badges', () => {
    render(<GalleryDetail item={item} language="en" />)

    expect(screen.getByText('Engineering')).toBeInTheDocument()
    expect(screen.getAllByText('EN').length).toBeGreaterThanOrEqual(1)
  })

  it('renders primary actions and downloads in the sidebar', () => {
    render(<GalleryDetail item={item} language="en" yamlContent="yaml: true" />)

    expect(
      screen.getByRole('button', { name: 'Download YAML' })
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', { name: 'Open in Playground' })
    ).toHaveAttribute('href', '/playground?sample=software-engineer&locale=en')
    expect(screen.getByRole('heading', { name: 'Download' })).toBeVisible()
    expect(screen.getByRole('link', { name: 'PDF' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.pdf'
    )
    expect(screen.getByRole('link', { name: 'TeX' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.tex'
    )
    expect(screen.getByRole('link', { name: 'Typst' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.typ'
    )
    expect(screen.getByRole('link', { name: 'DOCX' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.docx'
    )
    expect(screen.getByRole('link', { name: 'HTML' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.html'
    )
    expect(screen.getByRole('link', { name: 'Markdown' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.md'
    )
    expect(screen.getByRole('link', { name: 'WebP' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/en/resume.webp'
    )
    expect(screen.queryByText('Download rendered:')).not.toBeInTheDocument()
  })

  it('renders the example initializer as the third sidebar card', async () => {
    const user = userEvent.setup()
    const command =
      'yamlresume new --sample software-engineer --language en my-resume.yml'
    const snippet = [
      'yamlresume new \\',
      '  --sample software-engineer \\',
      '  --language en \\',
      '  my-resume.yml',
    ].join('\n')
    const { container } = render(
      <GalleryDetail
        item={item}
        language="en"
        target={exampleTarget}
        initializeCommand={command}
        highlightedCommand={[
          {
            id: 'line-0',
            tokens: [
              {
                id: 'token-0',
                content: snippet,
                color: '#79c0ff',
              },
            ],
          },
        ]}
      />
    )

    const initializer = screen.getByRole('heading', {
      name: 'Use this example',
    })
    const sidebar = initializer.closest('aside')
    const headings = sidebar?.querySelectorAll('h2') ?? []

    expect(headings).toHaveLength(3)
    expect(headings[2]).toBe(initializer)
    expect(
      screen.getByText(
        'Create a local editable resume from this example with the YAMLResume CLI.'
      )
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', {
        name: 'Need the CLI? Installation guide →',
      })
    ).toHaveAttribute('href', '/docs/installation#yamlresume-cli')
    const code = container.querySelector('code')
    const prompt = code?.querySelector('.select-none')
    const highlightedToken = prompt?.nextElementSibling
    expect(code?.textContent).toContain(snippet)
    expect(prompt).toHaveTextContent('$')
    expect(prompt).toHaveClass('text-red-500')
    expect(highlightedToken).toHaveStyle({ color: '#79c0ff' })

    const copyButton = screen.getByRole('button', { name: 'Copy' })
    await user.click(copyButton)
    expect(await navigator.clipboard.readText()).toBe(command)
    expect(await navigator.clipboard.readText()).not.toContain('$')
    expect(copyButton.querySelector('svg')).toHaveClass('text-green-500')
  })

  it('does not render the initializer without an example command', () => {
    render(<GalleryDetail item={item} language="en" />)

    expect(
      screen.queryByRole('heading', { name: 'Use this example' })
    ).not.toBeInTheDocument()
  })

  it('renders the WebP preview image by default', () => {
    render(<GalleryDetail item={item} language="en" />)

    const preview = screen.getByRole('img', {
      name: 'Software Engineer resume preview',
    })
    expect(preview).toHaveAttribute(
      'src',
      '/gallery/examples/software-engineer/en/resume.webp'
    )
  })

  it('shows the highlighted template badge when provided', () => {
    render(
      <GalleryDetail item={item} language="en" highlightedTemplate="jake" />
    )

    expect(screen.getByText('jake')).toBeInTheDocument()
  })

  it('keeps Details and Download visible in both tabs', async () => {
    const user = userEvent.setup()
    render(
      <GalleryDetail
        item={item}
        language="en"
        yamlContent="locale: en\ncontent: {}"
      />
    )

    const tabsCard = screen.getByRole('region', {
      name: 'Resume preview and downloads',
    })

    expect(
      within(tabsCard).getByRole('heading', { name: 'Details' })
    ).toBeVisible()
    expect(
      within(tabsCard).getByRole('heading', { name: 'Download' })
    ).toBeVisible()

    await user.click(
      within(tabsCard).getByRole('tab', {
        name: 'Source',
      })
    )

    expect(within(tabsCard).getByText(/locale: en/)).toBeInTheDocument()
    expect(within(tabsCard).getByText('1')).toBeInTheDocument()
    expect(
      within(tabsCard).getByRole('button', { name: 'Copy' })
    ).toBeInTheDocument()
    expect(
      screen.queryByRole('img', {
        name: 'Software Engineer resume preview',
      })
    ).not.toBeInTheDocument()
    expect(
      within(tabsCard).getByRole('heading', { name: 'Details' })
    ).toBeVisible()
    expect(
      within(tabsCard).getByRole('heading', { name: 'Download' })
    ).toBeVisible()

    await user.click(within(tabsCard).getByRole('tab', { name: 'Preview' }))
    expect(
      screen.getByRole('img', {
        name: 'Software Engineer resume preview',
      })
    ).toBeInTheDocument()
  })

  it('renders server-highlighted YAML tokens', async () => {
    const user = userEvent.setup()
    render(
      <GalleryDetail
        item={item}
        language="en"
        yamlContent="name: Andy"
        highlightedYaml={[
          {
            id: 'line-0',
            tokens: [
              {
                id: 'token-0',
                content: 'name',
                color: '#85E89D',
                fontStyle: 0,
              },
              {
                id: 'token-4',
                content: ': Andy',
                color: '#E1E4E8',
                fontStyle: 0,
              },
            ],
          },
        ]}
      />
    )

    await user.click(screen.getByRole('tab', { name: 'Source' }))

    expect(screen.getByText('name')).toHaveStyle({ color: '#85E89D' })
    expect(screen.getByText(': Andy')).toHaveStyle({ color: '#E1E4E8' })
    expect(screen.getByRole('button', { name: 'Copy' })).toBeEnabled()
  })

  it('connects tabs to panels and supports keyboard navigation', async () => {
    const user = userEvent.setup()
    render(
      <GalleryDetail
        item={item}
        language="en"
        yamlContent="locale: en\ncontent: {}"
      />
    )

    const previewTab = screen.getByRole('tab', { name: 'Preview' })
    const sourceTab = screen.getByRole('tab', { name: 'Source' })
    const previewPanel = screen.getByRole('tabpanel')

    expect(previewTab).toHaveAttribute('aria-controls', previewPanel.id)
    expect(previewPanel).toHaveAttribute('aria-labelledby', previewTab.id)
    expect(previewTab).toHaveAttribute('aria-selected', 'true')
    expect(sourceTab).toHaveAttribute('tabindex', '-1')

    previewTab.focus()
    await user.keyboard('{ArrowRight}')

    expect(sourceTab).toHaveFocus()
    expect(sourceTab).toHaveAttribute('aria-selected', 'true')
    const sourcePanel = screen.getByRole('tabpanel')
    expect(sourceTab).toHaveAttribute('aria-controls', sourcePanel.id)
    expect(sourcePanel).toHaveAttribute('aria-labelledby', sourceTab.id)

    await user.keyboard('{Home}')
    expect(previewTab).toHaveFocus()
    await user.keyboard('{End}')
    expect(sourceTab).toHaveFocus()
    await user.keyboard('{ArrowRight}')
    expect(previewTab).toHaveFocus()
    await user.keyboard('{ArrowLeft}')
    expect(sourceTab).toHaveFocus()
  })

  it('renders localized detail labels', () => {
    render(
      <GalleryDetail
        item={item}
        language="zh-cn"
        target={exampleTarget}
        yamlContent="locale: zh-hans"
      />
    )

    expect(
      screen.getByRole('navigation', { name: '面包屑导航' })
    ).toHaveTextContent('作品集示例Software Engineer')
    expect(
      screen.getByRole('region', {
        name: '简历预览与下载',
      })
    ).toBeInTheDocument()
    expect(screen.getByRole('tab', { name: '预览' })).toBeVisible()
    expect(screen.getByRole('tab', { name: '源代码' })).toBeVisible()
    expect(screen.getByRole('button', { name: '下载 YAML' })).toBeVisible()
    expect(screen.getByRole('link', { name: '在演练场中打开' })).toBeVisible()
    expect(screen.getByRole('heading', { name: '详情' })).toBeVisible()
    expect(screen.getByRole('heading', { name: '下载' })).toBeVisible()
  })

  it('links every detail page back to all gallery catalogs', () => {
    render(<GalleryDetail item={item} language="zh-tw" />)

    expect(screen.getByRole('link', { name: /範本/ })).toHaveAttribute(
      'href',
      '/zh-tw/gallery/templates'
    )
    expect(screen.getByRole('link', { name: /語言/ })).toHaveAttribute(
      'href',
      '/zh-tw/gallery/languages'
    )
    expect(screen.getByRole('link', { name: /範例/ })).toHaveAttribute(
      'href',
      '/zh-tw/gallery/examples'
    )
  })

  it('shows other available languages for resume examples', () => {
    render(<GalleryDetail item={item} language="en" target={exampleTarget} />)

    expect(
      screen.getByRole('heading', { name: 'Available in other languages' })
    ).toBeInTheDocument()
    expect(
      screen.getByRole('link', { name: 'Available in other languages' })
    ).toHaveAttribute('href', '/gallery/examples/software-engineer')
    expect(screen.getByRole('link', { name: '简体中文' })).toHaveAttribute(
      'href',
      '/gallery/examples/software-engineer/zh-hans'
    )
    expect(
      screen.queryByRole('link', { name: 'English' })
    ).not.toBeInTheDocument()
  })

  it('does not show language alternatives for non-example details', () => {
    render(<GalleryDetail item={item} language="en" />)

    expect(
      screen.queryByText('Available in other languages')
    ).not.toBeInTheDocument()
  })
})

import { describe, expect, it } from 'vitest'
import yaml from 'yaml'
import {
  getExampleGalleryIndexParams,
  getExampleGalleryIndexPath,
  getExampleGalleryPath,
  getExampleInitializeCommand,
  getExampleInitializeSnippet,
  getGalleryDetailMetadata,
  getLanguageGalleryPath,
  getTemplateGalleryPath,
  type ResolvedGalleryDetail,
  resolveExampleGalleryDetail,
  resolveExampleGalleryIndex,
  resolveLanguageGalleryDetail,
  resolveTemplateGalleryDetail,
} from './galleryRoutes'

function getYamlContent(detail?: ResolvedGalleryDetail): string {
  expect(detail?.yamlContent).toBeDefined()
  return detail?.yamlContent ?? ''
}

describe('galleryRoutes', () => {
  it('builds category-specific gallery paths', () => {
    expect(getTemplateGalleryPath('html', 'calm')).toBe(
      '/gallery/templates/html/calm'
    )
    expect(getLanguageGalleryPath('zh-hans')).toBe('/gallery/languages/zh-hans')
    expect(getExampleGalleryIndexPath('software-engineer')).toBe(
      '/gallery/examples/software-engineer'
    )
    expect(getExampleGalleryPath('software-engineer', 'ja')).toBe(
      '/gallery/examples/software-engineer/ja'
    )
    expect(getExampleInitializeCommand('software-engineer', 'ja')).toBe(
      'yamlresume new --sample software-engineer --language ja my-resume.yml'
    )
    expect(getExampleInitializeSnippet('software-engineer', 'ja')).toBe(
      [
        'yamlresume new \\',
        '  --sample software-engineer \\',
        '  --language ja \\',
        '  my-resume.yml',
      ].join('\n')
    )
  })

  it('resolves sample indexes with one static route per sample', () => {
    const index = resolveExampleGalleryIndex('software-engineer')

    expect(index?.primaryItem.language).toBe('en')
    expect(index?.items.length).toBeGreaterThan(1)
    expect(index?.items.every((item) => item.id === 'software-engineer')).toBe(
      true
    )
    expect(index?.canonicalPath).toBe('/gallery/examples/software-engineer')
    expect(resolveExampleGalleryIndex('not-an-example')).toBeUndefined()

    const params = getExampleGalleryIndexParams()
    const sampleIds = params.map(({ sampleId }) => sampleId)
    expect(new Set(sampleIds).size).toBe(sampleIds.length)
    expect(sampleIds).toContain('software-engineer')
  })

  it('resolves templates by engine and engine-specific template id', () => {
    const detail = resolveTemplateGalleryDetail('html', 'calm')

    expect(detail?.target).toEqual({
      type: 'template',
      engine: 'html',
      templateId: 'calm',
    })
    expect(detail?.currentTemplate?.name).toBe('Calm')
    expect(detail?.yamlContent).toContain(
      '# yaml-language-server: $schema=https://yamlresume.dev/schema.json'
    )
    const resume = yaml.parse(getYamlContent(detail))
    expect(resume.layouts).toHaveLength(1)
    expect(resume.layouts[0]).toMatchObject({
      engine: 'html',
      template: 'calm',
    })
    expect(detail?.preview).toEqual({
      type: 'image',
      src: '/gallery/templates/html/calm/resume.webp',
    })
    expect(detail?.downloads).toEqual([
      {
        format: 'html',
        href: '/gallery/templates/html/calm/resume.html',
      },
      {
        format: 'webp',
        href: '/gallery/templates/html/calm/resume.webp',
      },
    ])
    expect(detail?.canonicalPath).toBe('/gallery/templates/html/calm')
  })

  it('resolves the DOCX Calm template with its DOCX download', () => {
    const detail = resolveTemplateGalleryDetail('docx', 'calm')

    expect(detail?.target).toEqual({
      type: 'template',
      engine: 'docx',
      templateId: 'calm',
    })
    expect(detail?.preview).toEqual({
      type: 'image',
      src: '/static/images/docs/layouts/docx/templates/calm.png',
    })
    expect(detail?.downloads).toEqual([
      {
        format: 'docx',
        href: '/gallery/templates/docx/calm/resume.docx',
      },
    ])
  })

  it('uses generated PDF and WebP assets for LaTeX templates', () => {
    const detail = resolveTemplateGalleryDetail('latex', 'jake')

    expect(detail?.yamlContent).toContain('template: jake')
    expect(detail?.preview).toEqual({
      type: 'image',
      src: '/gallery/templates/latex/jake/resume.webp',
    })
    expect(detail?.downloads).toEqual([
      {
        format: 'pdf',
        href: '/gallery/templates/latex/jake/resume.pdf',
      },
      {
        format: 'tex',
        href: '/gallery/templates/latex/jake/resume.tex',
      },
      {
        format: 'webp',
        href: '/gallery/templates/latex/jake/resume.webp',
      },
    ])
  })

  it('uses Typst source downloads for the Typst Jake template', () => {
    const detail = resolveTemplateGalleryDetail('typst', 'jake')

    expect(detail?.yamlContent).toContain('engine: typst')
    expect(detail?.yamlContent).toContain('template: jake')
    expect(detail?.downloads).toEqual([
      {
        format: 'pdf',
        href: '/gallery/templates/typst/jake/resume.pdf',
      },
      {
        format: 'typ',
        href: '/gallery/templates/typst/jake/resume.typ',
      },
      {
        format: 'webp',
        href: '/gallery/templates/typst/jake/resume.webp',
      },
    ])
  })

  it('rejects invalid engine and template combinations', () => {
    expect(resolveTemplateGalleryDetail('latex', 'calm')).toBeUndefined()
    expect(resolveTemplateGalleryDetail('unknown', 'calm')).toBeUndefined()
  })

  it('resolves language showcases', () => {
    const detail = resolveLanguageGalleryDetail('ja')

    expect(detail?.target).toEqual({
      type: 'language',
      resumeLanguage: 'ja',
    })
    expect(detail?.item.language).toBe('ja')
    expect(detail?.item.thumbnailUrl).toMatch(
      /^\/gallery\/examples\/[^/]+\/ja\/resume\.webp$/
    )
    expect(detail?.preview).toEqual({
      type: 'image',
      src: detail?.item.thumbnailUrl,
    })
    expect(detail?.yamlContent).toContain(
      '# yaml-language-server: $schema=https://yamlresume.dev/schema.json'
    )
    expect(yaml.parse(getYamlContent(detail)).layouts).toHaveLength(5)
    expect(detail?.downloads).toHaveLength(7)
    expect(detail?.canonicalPath).toBe('/gallery/languages/ja')
  })

  it('resolves only valid example and resume-language combinations', () => {
    const detail = resolveExampleGalleryDetail('software-engineer', 'ja')

    expect(detail?.target).toEqual({
      type: 'example',
      sampleId: 'software-engineer',
      resumeLanguage: 'ja',
    })
    expect(detail?.item.htmlUrl).toBe(
      '/gallery/examples/software-engineer/ja/resume.html'
    )
    expect(detail?.yamlContent).toContain(
      '# yaml-language-server: $schema=https://yamlresume.dev/schema.json'
    )
    expect(yaml.parse(getYamlContent(detail)).layouts).toHaveLength(5)
    expect(detail?.item.thumbnailUrl).toBe(
      '/gallery/examples/software-engineer/ja/resume.webp'
    )
    expect(detail?.canonicalPath).toBe('/gallery/examples/software-engineer/ja')
    expect(resolveExampleGalleryDetail('not-an-example', 'ja')).toBeUndefined()
    expect(
      resolveExampleGalleryDetail('software-engineer', 'not-a-language')
    ).toBeUndefined()
  })

  it('generates unlocalized canonical metadata', () => {
    const detail = resolveTemplateGalleryDetail('html', 'calm')

    expect(detail).toBeDefined()
    if (!detail) {
      throw new Error('Expected the HTML calm template to resolve')
    }

    const metadata = getGalleryDetailMetadata(detail)

    expect(metadata.title).toBe('Calm HTML Resume Template')
    expect(metadata.alternates?.canonical).toBe('/gallery/templates/html/calm')
    expect(metadata.alternates?.languages).toBeUndefined()
  })
})

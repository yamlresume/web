import { IconArrowRight, IconChevronRight } from '@tabler/icons-react'
import clsx from 'clsx'
import Link from 'next/link'
import {
  getGalleryDetailMessages,
  getGalleryMessages,
  getLocalizedUrl,
  type Language,
} from '@/i18n'
import {
  getExampleGalleryPath,
  type ResolvedExampleGalleryIndex,
} from '@/lib/galleryRoutes'
import { GalleryBadge } from './GalleryBadge'
import { GalleryCard } from './GalleryCard'
import { GallerySection } from './GallerySection'
import {
  GalleryBreadcrumbJsonLd,
  GalleryItemListJsonLd,
} from './GalleryStructuredData'

interface ExampleGalleryIndexProps {
  index: ResolvedExampleGalleryIndex
  language: Language
}

export function ExampleGalleryIndex({
  index,
  language,
}: ExampleGalleryIndexProps) {
  const { items, primaryItem, canonicalPath } = index
  const galleryMessages = getGalleryMessages(language)
  const detailMessages = getGalleryDetailMessages(language)
  const title = `${primaryItem.title} Resume Examples`
  const gridClasses = clsx([
    'grid',
    'grid-cols-1',
    'gap-6',
    'sm:grid-cols-2',
    'lg:grid-cols-3',
    'xl:grid-cols-4',
  ])

  return (
    <>
      <GalleryBreadcrumbJsonLd
        language={language}
        category={{
          name: galleryMessages.categories.examples.title,
          path: '/gallery/examples',
        }}
        current={{ name: primaryItem.title, path: canonicalPath }}
      />
      <GalleryItemListJsonLd
        name={title}
        language={language}
        items={items.map((item) => ({
          name: `${item.title} — ${item.languageLabel}`,
          path: getExampleGalleryPath(item.id, item.language),
        }))}
      />
      <main className="min-h-[900px] pb-24">
        <nav
          aria-label={detailMessages.breadcrumb.label}
          className="fd-container border-b border-fd-border px-6 py-4"
        >
          <ol className="flex flex-wrap items-center gap-2 text-sm">
            <li>
              <Link
                href={getLocalizedUrl('/gallery', language)}
                className="text-fd-muted-foreground hover:text-fd-foreground"
              >
                {detailMessages.breadcrumb.gallery}
              </Link>
            </li>
            <li className="flex items-center gap-2">
              <IconChevronRight
                aria-hidden="true"
                size={14}
                className="text-fd-muted-foreground/60"
              />
              <Link
                href={getLocalizedUrl('/gallery/examples', language)}
                className="text-fd-muted-foreground hover:text-fd-foreground"
              >
                {detailMessages.breadcrumb.examples}
              </Link>
            </li>
            <li className="flex items-center gap-2">
              <IconChevronRight
                aria-hidden="true"
                size={14}
                className="text-fd-muted-foreground/60"
              />
              <span
                aria-current="page"
                className="font-medium text-fd-foreground"
              >
                {primaryItem.title}
              </span>
            </li>
          </ol>
        </nav>

        <header className="border-b bg-fd-muted/30">
          <div className="fd-container px-6 py-16 md:py-24">
            <div className="max-w-3xl">
              <h1 className="mb-6 text-4xl font-bold leading-tight md:text-6xl">
                {title}
              </h1>
              <p className="text-lg text-fd-muted-foreground md:text-xl">
                Browse this resume example in {items.length} locale languages.
                Each version includes localized content, source YAML, and
                downloads.
              </p>
            </div>
          </div>
        </header>

        <GallerySection
          title="Available languages"
          description="Choose a language to view the localized resume."
        >
          <div className={gridClasses}>
            {items.map((item) => (
              <GalleryCard
                key={item.language}
                href={getLocalizedUrl(
                  getExampleGalleryPath(item.id, item.language),
                  language
                )}
                title={item.languageLabel}
                description={item.description}
                thumbnailSrc={item.thumbnailUrl}
                thumbnailAlt={`Preview of ${item.title} resume in ${item.languageLabel}`}
                badges={
                  <GalleryBadge variant="primary">{item.category}</GalleryBadge>
                }
                footer={
                  <span className="inline-flex items-center gap-2 text-sm font-semibold text-fd-primary">
                    View resume
                    <IconArrowRight aria-hidden="true" size={16} />
                  </span>
                }
              />
            ))}
          </div>
        </GallerySection>
      </main>
    </>
  )
}

'use client'

import clsx from 'clsx'
import { useEffect, useMemo, useState } from 'react'
import {
  getGalleryMessages,
  getLocalizedUrl,
  type Language,
  useTranslations,
} from '@/i18n'
import { categorizeExamples } from '@/lib/exampleCategories'
import type { GalleryItem } from '@/lib/gallery'
import { getExampleGalleryIndexPath } from '@/lib/galleryRoutes'
import { GalleryEmptyState } from './GalleryEmptyState'
import { GalleryExampleCard } from './GalleryExampleCard'
import { GalleryFilterBar } from './GalleryFilterBar'
import { GalleryIndexBreadcrumb } from './GalleryIndexBreadcrumb'
import { GalleryPagination } from './GalleryPagination'
import {
  GalleryBreadcrumbJsonLd,
  GalleryItemListJsonLd,
} from './GalleryStructuredData'
import {
  countActiveFilters,
  emptyFilters,
  filterItems,
  type GalleryFilters,
  getExampleItems,
  getFacets,
} from './gallery-utils'

interface GalleryExamplesListProps {
  items: GalleryItem[]
  language: Language
  initialFilters?: GalleryFilters
  initialPage?: number
}

const PAGE_SIZE = 24

export function GalleryExamplesList({
  items,
  language,
  initialFilters = emptyFilters,
  initialPage = 1,
}: GalleryExamplesListProps) {
  const t = useTranslations('gallery')
  const copy = getGalleryMessages(language).categories.examples
  const [filters, setFilters] = useState(initialFilters)
  const [page, setPage] = useState(initialPage)
  const facets = useMemo(() => getFacets(items), [items])
  const exampleItems = useMemo(
    () => getExampleItems(items, language, filters.language),
    [items, language, filters.language]
  )
  const filteredExamples = useMemo(
    () => filterItems(exampleItems, filters),
    [exampleItems, filters]
  )
  const activeFiltersCount = countActiveFilters(filters)
  const totalPages = Math.max(1, Math.ceil(filteredExamples.length / PAGE_SIZE))
  const currentPage = Math.min(page, totalPages)
  const visibleExamples = filteredExamples.slice(
    (currentPage - 1) * PAGE_SIZE,
    currentPage * PAGE_SIZE
  )

  useEffect(() => {
    const url = new URL(window.location.href)
    const queryFilters: (keyof GalleryFilters)[] = [
      'search',
      'category',
      'tag',
      'language',
    ]

    for (const key of queryFilters) {
      if (filters[key]) {
        url.searchParams.set(key, filters[key])
      } else {
        url.searchParams.delete(key)
      }
    }

    if (currentPage > 1) {
      url.searchParams.set('page', String(currentPage))
    } else {
      url.searchParams.delete('page')
    }

    window.history.replaceState(null, '', `${url.pathname}${url.search}`)
  }, [filters, currentPage])

  const updateFilters = (patch: Partial<GalleryFilters>) => {
    setFilters((current) => ({ ...current, ...patch }))
    setPage(1)
  }
  const clearFilters = () => {
    setFilters(emptyFilters)
    setPage(1)
  }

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
        category={{ name: copy.title, path: '/gallery/examples' }}
      />
      <GalleryItemListJsonLd
        name={copy.title}
        language={language}
        items={visibleExamples.map((item) => ({
          name: item.title,
          path: getExampleGalleryIndexPath(item.id),
        }))}
      />
      <main className="min-h-[900px] pb-24">
        <GalleryIndexBreadcrumb category="examples" language={language} />
        <header className="border-b bg-fd-muted/30">
          <div className="fd-container px-6 py-16 md:py-24">
            <div className="max-w-3xl">
              <h1 className="mb-6 text-4xl font-bold leading-tight md:text-6xl">
                {getGalleryMessages(language).metadata.examples.title}
              </h1>
              <p className="max-w-4xl text-lg text-fd-muted-foreground md:text-xl">
                {getGalleryMessages(language).metadata.examples.description}
              </p>
            </div>
          </div>
        </header>

        <GalleryFilterBar
          search={filters.search}
          filters={filters}
          facets={facets}
          activeFiltersCount={activeFiltersCount}
          onSearchChange={(search) => updateFilters({ search })}
          onFilterChange={updateFilters}
          onClear={clearFilters}
        />

        <div className="fd-container px-6 py-12">
          {filteredExamples.length === 0 ? (
            <GalleryEmptyState onClear={clearFilters} />
          ) : (
            <>
              <p className="mb-4 text-sm text-fd-muted-foreground">
                {filteredExamples.length} {t('resultsCount')}
              </p>
              <div className="space-y-14">
                {categorizeExamples(visibleExamples).map(
                  ({ category, items: categoryItems }) => (
                    <section
                      key={category.id}
                      aria-labelledby={`example-category-${category.id}`}
                    >
                      <div className="mb-6 max-w-3xl border-b border-fd-border pb-4">
                        <h2
                          id={`example-category-${category.id}`}
                          className="mb-2 text-2xl font-bold"
                        >
                          {category.title}
                        </h2>
                        <p className="text-fd-muted-foreground">
                          {category.description}
                        </p>
                      </div>
                      <div className={gridClasses}>
                        {categoryItems.map((item) => (
                          <GalleryExampleCard
                            key={`${item.language}-${item.id}`}
                            item={item}
                            href={getLocalizedUrl(
                              getExampleGalleryIndexPath(item.id),
                              language
                            )}
                          />
                        ))}
                      </div>
                    </section>
                  )
                )}
              </div>
              <GalleryPagination
                currentPage={currentPage}
                totalPages={totalPages}
                filters={filters}
                language={language}
                onPageChange={setPage}
              />
            </>
          )}
        </div>
      </main>
    </>
  )
}

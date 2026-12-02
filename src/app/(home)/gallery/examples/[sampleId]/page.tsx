import type { Metadata } from 'next'
import { notFound } from 'next/navigation'
import { defaultLanguage } from '@/i18n'
import {
  getExampleGalleryIndexParams,
  resolveExampleGalleryIndex,
} from '@/lib/galleryRoutes'
import { ExampleGalleryIndex } from '../../components/ExampleGalleryIndex'

export const revalidate = false

interface ExampleGalleryIndexPageProps {
  params: Promise<{
    sampleId: string
  }>
}

export function generateStaticParams() {
  return getExampleGalleryIndexParams()
}

export default async function ExampleGalleryIndexPage({
  params,
}: ExampleGalleryIndexPageProps) {
  const { sampleId } = await params
  const index = resolveExampleGalleryIndex(sampleId)

  if (!index) {
    notFound()
  }

  return <ExampleGalleryIndex index={index} language={defaultLanguage} />
}

export async function generateMetadata({
  params,
}: ExampleGalleryIndexPageProps): Promise<Metadata> {
  const { sampleId } = await params
  const index = resolveExampleGalleryIndex(sampleId)

  if (!index) {
    return {}
  }

  return {
    title: `${index.primaryItem.title} Resume Examples`,
    description: `Browse this resume example in ${index.items.length} locale languages. ${index.primaryItem.description}`,
    alternates: {
      canonical: index.canonicalPath,
    },
  }
}

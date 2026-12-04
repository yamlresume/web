'use client'

import { IconSpeakerphone } from '@tabler/icons-react'
import clsx from 'clsx'
import Link from 'next/link'
import { useParams } from 'next/navigation'
import { defaultLanguage, getLocalizedUrl, type Language } from '@/i18n'

export function NewsChannel() {
  const params = useParams()
  const language = (params?.language || defaultLanguage) as Language

  return (
    <div
      className={clsx(
        'bg-fd-secondary',
        'border-b',
        'border-fd-accent',
        'py-1',
        'px-4',
        'flex',
        'items-center',
        'justify-center'
      )}
    >
      <div className="max-w-7xl mx-auto px-4">
        <div className="flex items-center gap-2 py-3">
          <IconSpeakerphone size={20} stroke={1.5} />
          <div className="text-sm text-fd-foreground">
            <Link
              href={getLocalizedUrl('/blog/v0.20', language)}
              prefetch={false}
              className="underline font-semibold"
            >
              YAMLResume v0.20
            </Link>{' '}
            is here with{' '}
            <Link
              href={getLocalizedUrl('/blog/v0.20', language)}
              prefetch={false}
              className="underline"
            >
              AI image import, RenderCV migration, and 30 localized samples
            </Link>
            .
          </div>
        </div>
      </div>
    </div>
  )
}

import clsx from 'clsx'
import Image from 'next/image'

export interface ImageCompareItem {
  src: string
  alt: string
  label: string
  note?: string
  width: number
  height: number
}

export interface ImageCompareProps {
  before: ImageCompareItem
  after: ImageCompareItem
  className?: string
}

export function ImageCompare({ before, after, className }: ImageCompareProps) {
  return (
    <div
      className={clsx(
        'not-prose my-8 grid grid-cols-1 gap-4 sm:grid-cols-2',
        className
      )}
    >
      {[before, after].map((item) => (
        <figure
          key={item.src}
          className={clsx([
            'overflow-hidden',
            'rounded-xl',
            'border',
            'border-fd-border',
            'bg-fd-card',
          ])}
        >
          <figcaption
            className={clsx([
              'flex',
              'items-center',
              'justify-between',
              'gap-2',
              'border-b',
              'border-fd-border',
              'px-4',
              'py-2.5',
            ])}
          >
            <span className="text-xs font-semibold uppercase tracking-wide">
              {item.label}
            </span>
            {item.note && (
              <span className="text-xs text-fd-muted-foreground">
                {item.note}
              </span>
            )}
          </figcaption>
          <Image
            src={item.src}
            alt={item.alt}
            width={item.width}
            height={item.height}
            sizes="(min-width: 640px) 50vw, 100vw"
            className="block h-auto w-full"
          />
        </figure>
      ))}
    </div>
  )
}

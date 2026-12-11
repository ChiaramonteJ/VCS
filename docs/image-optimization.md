# Website Image Optimization Standards

## 1. Purpose

All website images should be optimized to improve:

- Website loading speed
- Search engine optimization (SEO)
- Mobile performance
- Accessibility
- File organization
- Website maintainability
- User experience

## 2. Image File Formats

| Format | Recommended Use |
|---|---|
| WebP (.webp) | Preferred format for photographs, hero images, service images, and promotional graphics |
| SVG (.svg) | Logos, icons, and vector graphics |
| PNG (.png) | Graphics requiring transparency or lossless quality |
| JPEG (.jpg) | Original photographs or legacy images |
| AVIF (.avif) | Highly compressed modern website images |
| ICO (.ico) | Website favicons |
| GIF (.gif) | Legacy animated images; avoid when possible |

### General Rules

- Use WebP as the default format for website photographs.
- Use SVG for logos and icons whenever possible.
- Preserve transparency when required.
- Avoid unnecessarily large PNG and JPEG files.
- Never convert an image by simply changing its file extension.
- Preserve original high-quality images separately when possible.

## 3. File Naming Conventions

All image filenames and folder names should:

- Use lowercase letters.
- Separate words with hyphens.
- Be descriptive and relevant to the image.
- Avoid underscores.
- Avoid spaces.
- Avoid unnecessary numbers.
- Avoid special characters.
- Avoid unnecessarily long filenames.

### Correct Examples

- kitchen-deep-cleaning.webp
- bathroom-cleaning.webp
- notice-one-detail-today.webp
- winter-cleaning-promotion.webp
- home-hero.webp
- plainwell-mi-cleaning.webp
- kitchen-before.webp
- kitchen-after.webp

### Incorrect Examples

- KitchenCleaning.webp
- kitchen_cleaning.webp
- Kitchen Cleaning.jpg
- IMG_20261211.jpg
- image123.png
- promo-final-v2.webp

## 4. Image Folder Organization

Organize images by their purpose and category.

Recommended directory structure:

    images/
    ├── branding/
    ├── heroes/
    ├── general/
    │   ├── cleaning-inspiration/
    │   └── cleaning-tips/
    ├── services/
    ├── service-areas/
    ├── promotions/
    ├── before-after/
    ├── testimonials/
    ├── stories/
    └── icons/

### Folder Rules

- Keep related images together.
- Create subfolders when necessary.
- Avoid unnecessary folder nesting.
- Avoid storing duplicate images in multiple folders.
- Reuse existing images when appropriate.
- Do not store unused original photographs in the published website directory.

## 5. Recommended Image Dimensions

| Image Type | Recommended Width |
|---|---|
| Full-width hero | 1920px |
| Secondary page hero | 1200–1600px |
| General photograph | 800–1200px |
| Service card | 600–800px |
| Blog or story image | 800–1200px |
| Promotional graphic | 800–1200px |
| Before and after photograph | 800–1200px |
| Thumbnail | 300–400px |
| Profile photograph | 300–500px |
| Social sharing image (OG) | 1200 × 630px |

### Dimension Rules

- Maintain the original aspect ratio unless intentionally cropping.
- Do not stretch or distort images.
- Do not upscale small images unnecessarily.
- Resize images based on their intended display size.
- Keep related card images at consistent aspect ratios.
- Use responsive image sizes when appropriate.

## 6. Recommended Aspect Ratios

| Image Type | Aspect Ratio |
|---|---|
| Full-width hero | 21:9 or 16:9 |
| General landscape image | 16:9 or 4:3 |
| Service card | 4:3 |
| Square promotional graphic | 1:1 |
| Portrait photograph | 4:5 |
| Before and after images | Matching ratios |
| Social sharing image | 1.91:1 |

Aspect ratios may be adjusted to match the website layout.

## 7. Recommended File Sizes

| Image Type | Target File Size |
|---|---|
| Full-width hero | 150–300 KB |
| Secondary hero | 100–200 KB |
| General photograph | 50–150 KB |
| Service card | 50–100 KB |
| Promotional graphic | 75–200 KB |
| Before and after photograph | 50–150 KB |
| Thumbnail | 10–50 KB |
| Logo | Under 50 KB |
| Icon | Under 10 KB |

These are optimization targets, not strict limits.

Image quality should not be significantly reduced just to meet a file size target.

## 8. Image Compression

### Recommended WebP Quality Settings

| Image Type | Quality Setting |
|---|---|
| General photograph | 80–85 |
| Hero photograph | 80–90 |
| Service photograph | 80–85 |
| Promotional graphic | 90–95 |
| Graphic containing text | 90–95 |
| Thumbnail | 70–80 |

### Compression Rules

- Compress images before adding them to the website.
- Review image quality after compression.
- Ensure text within graphics remains readable.
- Avoid excessive compression.
- Avoid repeatedly compressing previously compressed images.
- Use lossless compression when necessary.
- Remove unnecessary metadata when appropriate.

### Recommended Conversion Tool

Squoosh: https://squoosh.app/

## 9. Image SEO

- Use descriptive filenames.
- Include meaningful alternative text.
- Use images relevant to the surrounding page content.
- Avoid keyword stuffing.
- Include important images in image sitemaps when appropriate.
- Maintain stable image URLs whenever possible.
- Use accurate business and service descriptions.
- Ensure images are accessible to search engine crawlers.

### Good Alt Text

    Professional kitchen cleaning with sanitized countertops.

    Pink cleaning glove wiping a kitchen countertop.

    Freshly cleaned residential bathroom with a glass shower.

### Poor Alt Text

    image

    picture123

    cleaning cleaning service best cleaning company

## 10. Image Accessibility

- Provide descriptive alt text for meaningful images.
- Use empty alt text (alt="") for purely decorative images.
- Do not begin alt text with "image of" unless necessary.
- Include important information from graphics in accessible page text.
- Do not rely on images alone to communicate important information.
- Ensure text embedded in graphics is readable.
- Maintain appropriate color contrast.

## 11. HTML Image Implementation

### Standard Image Example

    <img
        src="/images/services/kitchen-cleaning.webp"
        alt="Professionally cleaned residential kitchen"
        class="img-fluid"
        width="800"
        height="600"
        loading="lazy"
        decoding="async"
    >

Width and height values must match the image's actual
dimensions or intrinsic aspect ratio.

### Hero Image Example

    <img
        src="/images/heroes/home-hero.webp"
        alt="Professional residential cleaning service"
        class="img-fluid"
        width="1920"
        height="800"
        loading="eager"
        fetchpriority="high"
    >

### HTML Rules

- Use root-relative image paths for websites hosted at the domain root.
- Include appropriate alt text.
- Specify width and height to reduce layout shifts.
- Use Bootstrap's img-fluid class where appropriate.
- Lazy-load images below the visible page area.
- Do not lazy-load the primary hero or LCP image.
- Only use high fetch priority for genuinely important images.
- Use srcset and sizes for responsive images when beneficial.

## 12. Image Performance

- Minimize total image download size.
- Avoid loading full-resolution images for small thumbnails.
- Use responsive images for different screen sizes.
- Lazy-load below-the-fold images.
- Avoid unnecessary image requests.
- Optimize the primary hero image for fast loading.
- Prevent cumulative layout shift (CLS).
- Improve Largest Contentful Paint (LCP).
- Test website performance on desktop and mobile devices.

### Recommended Testing Tools

- Google PageSpeed Insights
- Google Lighthouse
- Chrome Developer Tools
- Google Search Console

## 13. Existing Image Cleanup

When reviewing existing website images:

1. Create a Git commit before making changes.
2. Review all existing image files.
3. Identify inconsistent filenames.
4. Identify oversized images.
5. Identify images suitable for WebP conversion.
6. Identify potentially unused or duplicate images.
7. Convert and rename images as appropriate.
8. Update all affected image references.
9. Test the website locally.
10. Verify that no images are broken.
11. Commit and deploy the changes.

### References to Review

- HTML files
- CSS files
- JavaScript files
- Shared components
- Open Graph metadata
- Social media metadata
- Structured data
- XML sitemaps
- JSON configuration files
- Web application manifests

Do not delete original images until their replacements
and all affected references have been verified.

Consider permanent redirects for important existing
image URLs when supported by the hosting platform.

## 14. New Image Checklist

Before adding a new image to the website:

- [ ] Confirm permission to use the image.
- [ ] Select the appropriate file format.
- [ ] Resize to the appropriate dimensions.
- [ ] Maintain the correct aspect ratio.
- [ ] Compress the image.
- [ ] Verify acceptable image quality.
- [ ] Use a descriptive filename.
- [ ] Use lowercase letters and hyphens.
- [ ] Save in the appropriate folder.
- [ ] Add meaningful alt text.
- [ ] Specify image width and height.
- [ ] Apply lazy loading when appropriate.
- [ ] Verify desktop appearance.
- [ ] Verify mobile appearance.
- [ ] Verify website performance.

## 15. Codex Development Instructions

When adding, modifying, converting, or organizing images:

- Follow all standards in this document.
- Preserve existing website functionality.
- Preserve existing website branding.
- Maintain consistent image dimensions and aspect ratios.
- Prefer WebP for photographs and general website graphics.
- Preserve SVG logos and icons where appropriate.
- Avoid unnecessary duplicate images.
- Update all references when renaming or moving images.
- Do not delete images without verifying their usage.
- Do not change webpage URLs during image optimization.
- Do not significantly reduce image quality.
- Report any broken or missing image references.
- Request approval before performing large-scale image changes.

## 16. General Development Standard

All new images should follow these standards before being
committed to the website repository.

Existing images should be reviewed and optimized gradually
without negatively affecting website functionality,
appearance, accessibility, or SEO.

Image quality, accessibility, and website performance
should always take priority over strict file size targets.

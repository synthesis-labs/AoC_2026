# Advent of Code award badges

Each award has a transparent round PNG in `badges/` for certificates and a matching transparent WebP in `banners/` for the event README.

## Make or revise a badge

Use the built-in image generator. For a new award, enable transparent output and attach an approved round PNG as the style reference, then replace the bracketed fields in this prompt.

> Make one round embroidered merit badge for the North Pole Computing Club. Match the reference patch's midnight-blue felt, thick cream stitched rim and raised lettering. Show [motif that expresses the award], with one gold Advent star worked into the design. Stitch the exact title “[award title]” in cream along the lower inside edge. Give longer titles a wider arc. Photograph the whole patch straight overhead in soft daylight, with a small transparent margin around the rim.

For a revision, attach the current badge as the edit target. Describe the specific change and name the details to preserve. Check the embroidered title letter by letter before choosing the final version.

| 2026 title | Motif |
|---|---|
| The Thing of Beauty | A single gold thread forms a star and passes through a silver needle. |
| The Absolute Pits | Tangled jumper wires held together by a plaster somehow light a star. |
| Eye of the Beholder | A jeweller’s loupe magnifies a gold asterisk. |
| The Rube Goldberg | A marble, seesaw and candy cane trigger a space key. |
| The Ultimate Beast | A yeti paw print in snow has a gold star in its heel. |
| The Shameless Shortcutter | Bootprints cut straight through a hedge maze to the star. |
| The Greenhorn | A sprout breaks through snow and cradles a star in its first leaves. |

Save the badge as `badges/NN-title-in-lowercase.png`, using the award number and hyphens between words. Check the cream rim against a dark background for stray pixels and clipped stitches.

For sharing, export the round badges as transparent WebP thumbnails with a maximum edge of 1024 pixels. Run this from the directory containing this guide.

```sh
mkdir -p badges/thumbnails
magick mogrify -path badges/thumbnails -thumbnail '1024x1024>' -strip -quality 76 -format webp badges/*.png
```

## Make a README banner

Attach `banners/06-the-shameless-shortcutter.webp` as the layout reference and the award's round cutout as the motif reference. Enable transparent output.

> Match the wide navy name tape and its cream stitched rim. Place the award motif on the left with visible felt above and below it. Stitch “[exact award title]” on one straight baseline across the right. Show the entire patch on transparency.

Crop excess transparent canvas around the patch. From the cropped image, export `banners/NN-title-in-lowercase.webp` with ImageMagick, for example `magick input.png -resize 960x -strip -quality 86 banners/01-the-thing-of-beauty.webp`. The README displays it at 480 pixels wide, with the award number and title in the alt text.

For a future event, copy this guide and a matching badge and banner into the new year's workspace as references. Carry over the finished artwork for returning awards.

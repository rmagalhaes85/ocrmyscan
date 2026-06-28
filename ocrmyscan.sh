# use `pdftoppm` instead of ImageMagick `convert` to perform the conversion. This is meant
# to avoid complaints about current ImageMagick's security policy and vulnerabilities
# involving ghostscript
pdftoppm -png input.pdf input.png

# use `convert` to generate a black-and-white, high-contrast version of the scanned
# document. Need to experiment with the available parameters and values
convert input.png-1.png -colorspace Gray -level 50%,70% -sharpen 0x1 -despeckle processed.png

# apply OCR to make the resulting document searchable. `ocrmypdf` performs the conversion
# from png to pdf automatically
ocrmypdf --clean --image-dpi 300 --output-type pdfa processed.png output.pdf




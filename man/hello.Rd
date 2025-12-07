\name{ImageFilter}
\alias{ImageFilter}
\title{ImageFilter}
\usage{
NEEDS PACKAGE *magick* TO FUNCTION
1. manipulate_hex()
2. image_to_hex_matrix()
3. apply_filter()
4. hex_to_raster()
}
\description{
1. Allows the selection of a filter (either "red", "green", "blue" or "grey"), and applies it to any hex value
2. Makes a matrix that stores the hex values of the loaded image
3. Applies the filter on the hex-matrix of the image
4. Converts the matrix containing the new hex values into a raster, allows visualisation of new image
}
\examples{
library(magick)

img <- image_read("/Image_pathway/TestImage.jpg")

hexmat <- image_to_hex_matrix(img)

new_img <- apply_filter(hexmat, mode = ("blue"))

result <- hex_to_raster(new_img)
}

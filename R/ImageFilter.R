
#####SET-UP#####
library(magick)

#####FUNCTION 1: Converts the color of a hex value into the new hexvalue according to the chosen#####
manipulate_hex <- function(hex, mode = c("grey", "red", "green", "blue")) { #function that changes a hex value depending on the filter stored in "mode"

  mode <- match.arg(mode) #store in mode the chosen filter

  #extract from hex value, the RGB code
  R <- strtoi(substr(hex, 2, 3), base = 16) #stores the first two values (after "#" so here second and third) into R (as red shades)
  G <- strtoi(substr(hex, 4, 5), base = 16) #same for G
  B <- strtoi(substr(hex, 6, 7), base = 16)

  if (mode == "grey") {
    grey <- round(0.299*R + 0.587*G + 0.114*B) #converts all three shades into the grey scale
    ghex <- sprintf("%02X", grey) #converts the value stored in "grey" into hexadecimals and adds "0" if needed to always have in total 2 numbers
    return(paste0("#", ghex, ghex, ghex)) #the same shade of each color makes up for a grey shade, so the same value is repeated three times
  }

  if (mode == "red")   return(paste0("#", sprintf("%02X", R), "0000")) #imposes 0 values for shades other then R (after "#"RR"00""00"), so #000000 will appear black
  if (mode == "green") return(paste0("#00", sprintf("%02X", G), "00")) #and adds the shade converted into hexadecimals in the same manner as was used for the grey scale
  if (mode == "blue")  return(paste0("#0000", sprintf("%02X", B))) #returns the hex value for the color
}

#####FUNCTION 2: Extracts hex values of image and stores into matrix of same size as image#####
image_to_hex_matrix <- function(img) {
  arr <- as.array(image_data(img))

  width  <- dim(arr)[2]
  height <- dim(arr)[3]
  hexmat <- matrix("", nrow = height, ncol = width)  #create empty matrix to store the hex values

  #fill pixel-by-pixel
  for (y in 1:height) {
    for (x in 1:width) {
      R <- as.integer(arr[1, x, y])
      G <- as.integer(arr[2, x, y])
      B <- as.integer(arr[3, x, y])
      hexmat[y, x] <- sprintf("#%02X%02X%02X", R, G, B)
    }
  }

  return(hexmat)
}

#####CREATE NEW IMAGE#####
apply_filter <- function(hexmat, mode) { #applies applies the first function into each hex value obtained with the second function
  height <- nrow(hexmat)
  width  <- ncol(hexmat)

  out <- matrix("", nrow = height, ncol = width) #creates empty matrix to store the transformed hex values

  for (y in 1:height) {
    for (x in 1:width) {
      out[y, x] <- manipulate_hex(hexmat[y, x], mode)
    }
  }

  return(out)
}

#####PRINT NEW IMAGE#####
hex_to_raster <- function(hexmat) { #loads matrix into raster to show new image obtained
  ras <- as.raster(hexmat)
  plot(ras, axes = FALSE)
  return(ras)
}

#####TEST#####
library(magick)

img <- image_read("/Users/clemence.deborgies/Library/CloudStorage/OneDrive-KarolinskaInstitutet/Dokument/PhD stuff/Courses/Intermediate R/Week2/Test image-1.jpg")

hexmat <- image_to_hex_matrix(img)

new_img <- apply_filter(hexmat, mode = ("blue"))

result <- hex_to_raster(new_img)




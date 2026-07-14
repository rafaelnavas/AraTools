#' Read and plot subbasins and reaches
#' @param shapes_dir Path to the directory containing the shapefiles. The directory must include rivs1.shp and subs1.shp.


# shapes_dir = "C:/Users/rafae/Documents/R_projects/Arapey54/arapey_20260326/Watershed/Shapes"

plot_basin = function(shapes_dir){
  rivs1 = sf::read_sf(file.path(shapes_dir,"rivs1.shp"))
  subs1 = sf::read_sf(file.path(shapes_dir,"subs1.shp"))
  # hrus2 = sf::read_sf(file.path(shapes_dir,"hrus2.shp"))
  mapview::mapview(subs1, color="black", alpha.region=0) +
    mapview::mapview(rivs1, color="blue", lwd=1.1)
}


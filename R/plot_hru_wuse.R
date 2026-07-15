#' Read and plot hrus
#' @param shapes_dir Path to the directory containing the shapefiles. The directory must include rivs1.shp and subs1.shp.
#' @param swat_dir Path to the TxtInOut
#' @param year Year to compute total irrigation (mm)
#'
#' @return A mapview object.
#'
#' @export

# shapes_dir = "C:/Users/rafae/Documents/R_projects/Arapey54/arapey_20260326/Watershed/Shapes"
# swat_dir = "C:/Users/rafae/Documents/R_projects/Arapey54/arapey_20260326/ArapetCAL_v7/ArapetCAL_v7"

plot_hru_wuse = function(shapes_dir, swat_dir, year){
  rivs1 = sf::read_sf(file.path(shapes_dir,"rivs1.shp"))
  hrus2 = sf::read_sf(file.path(shapes_dir,"hrus2.shp"))
  hru_irr = read.table(file.path(swat_dir,"hru_wb_yr.txt"),
                        skip=3, header = F)
  tt = read.table(file.path(swat_dir,"hru_wb_yr.txt"),
                  skip=1, nrows = 1)
  colnames(hru_irr) = paste0(tt)

  hru_irr = hru_irr[hru_irr$yr == year,c("unit","irr")]

  hrus2$id = suppressWarnings(as.numeric(hrus2$HRUS))
  hrus2$irr <- hru_irr$irr[match(hrus2$id,
                                    hru_irr$unit)]

  hrus2 = hrus2[hrus2$irr!=0,]


  res_con = read.table(file.path(swat_dir,"reservoir.con"),
                       skip = 1, header = T)
  res_con_sf = sf::st_as_sf(res_con,coords = c("lon", "lat"),
                        crs = 4326) # WGS84

  mapview::mapview(
    hrus2,
    zcol = "irr",
    # col.regions = viridisLite::viridis(100),
    alpha.regions = 1,
    color = NA
  ) +
  mapview::mapview(rivs1, color="blue", lwd=1.1) +
    mapview::mapview(res_con_sf,color="red", col.region="red")
}

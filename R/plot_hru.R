#' Read and plot hrus
#' @param shapes_dir Path to the directory containing the shapefiles. The directory must include rivs1.shp and subs1.shp.
#' @param swat_dir Path to the TxtInOut
#'
#' @return A mapview object.
#'
#' @export
#'


# shapes_dir = "C:/Users/rafae/Documents/R_projects/Arapey54/arapey_20260326/Watershed/Shapes"
# swat_dir = "C:/Users/rafae/Documents/R_projects/Arapey54/arapey_20260326/ArapetCAL_v7/ArapetCAL_v7"

plot_hrus = function(shapes_dir, swat_dir){
  rivs1 = sf::read_sf(file.path(shapes_dir,"rivs1.shp"))
  hrus2 = sf::read_sf(file.path(shapes_dir,"hrus2.shp"))
  hru_data = read.table(file.path(swat_dir,"hru-data.hru"),
                        skip=1, header = T)
  hrus2$id = as.numeric(hrus2$HRUS)
  hrus2$mylu <- hru_data$lu_mgt[match(hrus2$id,
                                    hru_data$id)]
  hrus2$mylu[is.na(hrus2$mylu)] = "wetw_lum"
  hrus2$mylu[hrus2$mylu=="null"] = NA
  hrus2 = hrus2[!is.na(hrus2$mylu),]

  lu_cols <- c(
    frst_lum    = "#228B22",
    shrb_lum    = "#6B8E23",
    gras_lum    = "#7FC97F",
    past_mej    = "#B8DE29",
    corn_lum    = "#FFD92F",
    rice_lum_f1 = "#A6CEE3",
    rice_lum_f2 = "#1F78B4",
    rice_lum_f3 = "#08519C",
    wetw_lum    = "#00BFC4",
    wetl_lum    = "#1B9E77",
    sec_lum     = "#A6761D"
  )
  hrus2$mylu <- factor(
    hrus2$mylu,
    levels = names(lu_cols)
  )
  mapview::mapview(
    hrus2,
    zcol = "mylu",
    col.regions = unname(lu_cols),
    color = unname(lu_cols),
    alpha.regions = 0.3
  ) +
  mapview::mapview(rivs1, color="blue", lwd=1.1)
}




# cc significa Casa de Campo (evidentemente)
cc <- sf::st_read("1946885.osm", layer = "multipolygons") |>
  dplyr::filter(name == "Casa de Campo") |>
  dplyr::filter(landuse == "forest")

png("casa_de_campo_contorno.png", width = 1200, height = 800, res = 150)
plot(cc$geometry, col = "darkgreen")
dev.off()

cc <- sf::st_make_valid(cc)
cc <- sf::st_union(cc)

polo <- polylabelr::poi(cc, precision = 1)

lon <- polo[[1]]$x
lat <- polo[[1]]$y

mapa <- leaflet::leaflet() |>
  leaflet::addTiles() |>
  leaflet::addPolygons(data = cc,
                       color = "darkgreen",
                       weight = 2, fillOpacity = 0.25) |>
  leaflet::addCircleMarkers(lng = lon, lat = lat, color = "red",
                            radius = 6, label = "Polo de inacesibilidad")
mapview::mapshot(mapa, file = "polo_inaccesibilidad.png")

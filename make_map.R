################################################################################
# Packages

library(sf)
library(leaflet)
library(sp)
library(quarto)


##### Eol position - ASPIRAVI

eols <- read.csv("data/eol_pos.csv",sep=",")
# center eol

lat_center<-sum(eols$lat)/7
long_center<-sum(eols$long)/7

# ################################################################################
#  make map
#  read shape
# https://www.atlas-belgique.be/index.php/fr/ressources/donnees-cartographiques/
 muns <- st_read(dsn = "data/communes_L08/",layer = "Commune-2025-01-01")
 # project
 muns <- st_transform(muns, CRS("WGS84"))
# select only 3 municipalities
 muns<-muns[muns$libgeo_fr %in% c("Rebecq","Tubize","Pepingen"),]
# ################################################################################


# ##################### CHIRPTERE #####################################
#  make map
#  read shape
# https://www.atlas-belgique.be/index.php/fr/ressources/donnees-cartographiques/
 chiro <- st_read(dsn = "data/PROBA_PRES_CHIROP_SHAPE_3812/",layer = "PROBA_PRES_CHIROP__NYCNOC")
 # project
 chiro <- st_transform(chiro, CRS("WGS84"))
# select only 3 municipalities
 chiro<-chiro[grep("Présence",chiro$DN_DESCRIP),]
# ################################################################################
# compute buffer around the three points
# ##################### PDS #####################################
#  make map
#  read shape
# https://www.atlas-belgique.be/index.php/fr/ressources/donnees-cartographiques/
 pds <- st_read(dsn = "data/PDS_SHAPE_31370 (1)/",layer = "PDS__AFFECT")
 # project
 pds <- st_transform(pds, CRS("WGS84"))
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
inter_pds <- st_intersection(pds,muns)


pds_ecol <- st_read(dsn = "data/PDS_SHAPE_31370 (1)/",layer = "PDS__L_ECOLO")
 # project
 pds_ecol <- st_transform(pds_ecol, CRS("WGS84"))
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
inter_pds_ecol <- st_intersection(pds_ecol,muns)


 pds_pays <- st_read(dsn = "data/PDS_SHAPE_31370 (1)/",layer = "PDS__INT_PAYS")
 # project
 pds_pays <- st_transform(pds_pays, CRS("WGS84"))
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
inter_pds_pays <- st_intersection(pds_pays,muns)


pds_cult <- st_read(dsn = "data/PDS_SHAPE_31370 (1)/",layer = "PDS__INT_CULT")
 # project
pds_cult <- st_transform(pds_cult, CRS("WGS84"))
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
inter_pds_cult <- st_intersection(pds_cult,muns)


pds_mun <- st_read(dsn = "data/PDS_SHAPE_31370 (1)/",layer = "PDS__COMMUNES")
 # project
pds_mun <- st_transform(pds_mun, CRS("WGS84"))
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
inter_pds_mun <- st_intersection(pds_mun,muns)
# ########################### CADASTRE ###############################
################################################################################



paca <- st_read(dsn = "data/PP-FiscSit_20260101_shp_31370_01000_Belgium/",layer = "Bpn_CaPa_WAL")
 # project
paca <- st_transform(paca, CRS("WGS84"))

paca <-st_make_valid(paca)
# select only 3 municipalities
#  pds<-pds[grep("Présence",chiro$DN_DESCRIP),]
paca <- st_intersection(paca,muns)

# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[1], eols$lat[1])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_1 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 500 + (252/2))
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_1 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_1 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))
# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[2], eols$lat[2])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_2 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 500 + (252/2))
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_2 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_2 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))
# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[3], eols$lat[3])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_3 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 500 + (252/2))
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_3 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_3 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))
# ################################################################################

# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[4], eols$lat[4])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_4 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 600)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_4 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_4 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))


# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[5], eols$lat[5])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_5 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 600)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_5 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_5 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))


# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[6], eols$lat[6])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_6 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 600)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_6 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_6 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))


# ################################################################################
################################################################################
# 1. Create a spatial point and set it to a projected CRS (e.g., EPSG: 3857 in meters)
pt <- st_sfc(st_point(c(eols$long[7], eols$lat[7])), crs = "WGS84")
pt_projected <- st_transform(pt, crs = "WGS84")
# 2. Create a 400-meter buffer around the point
buf_4 <- st_buffer(pt_projected, dist = 400)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_4_7 <- st_transform(buf_4, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_6 <- st_buffer(pt_projected, dist = 600)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_6_7 <- st_transform(buf_6, CRS("+proj=longlat +datum=WGS84"))


# 2. Create a 400-meter buffer around the point
buf_8 <- st_buffer(pt_projected, dist = 800)
# buf_4 <- st_transform(map, CRS("EPSG:3812"))
buf_8_7 <- st_transform(buf_8, CRS("+proj=longlat +datum=WGS84"))
# # make map
# # read shape
# map <- st_read(dsn = "data/capa/",layer = "Bpn_CaPa")
# # project
# map <- st_transform(map, CRS("+proj=longlat +datum=WGS84"))



# # # map the leaflet map
# # 
# # leaflet() %>%
# #   addTiles() %>%
# #   addPolygons(data = map,fill =  cols, weight=2,col = '#A9A9A9',
# #               fillColor = cols,fillOpacity = op,
# #                   highlightOptions = highlightOptions(color='white',weight=3,
# #                                     bringToFront = TRUE))
save.image("wd.RData")

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,50],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043434154925,[],[[47384382107700000,4,3,4],[40000000000000000,7,4,5],[20062048792750000000,1,6],[2000000000000000000000,5,5,6],[1526156178923000,13,2,4,5],[62048792750000000,1,0],[62048792750000000,1,1],[62048792750000000,1,2],[62048792750000000,1,3],[62048792750000000,1,4],[62048792750000000,1,5]]⟩
def wire : List Int := (([7,2,-13353336496667,30,0,0,0,2043434154923,0,0,1,1,0,2071725105823,0,1,0,-28290950900,2,1,1,5065925105823,0,1,0,-3022490950900,3,2,1,5094216056723,0,2,2,-56581901800,1,-6044981901800,5,2,1,539364047625,0,1,1,3064722116396,7,3,1,3561854998525] ++ ([0,2,5,-9067472852700,3,4597083174594,9,2,1,1557180575297,0,1,1,1029089061052,11,3,1,4579671526197,0,2,9,-9067472852700,3,1543633591578,13,3,1,24819517099,0,2,9,4597083174594,5,1543633591578,15,4,1,3047310467999,0,3,13,-12089963803600,11,6129444232792,7,2058178122104,18,2] ++ [1,2031024396374,0,1,2,6069801418898,19,3,1,2059315347274,0,2,18,-84872852700,3,9104702128347,23,4,1,526954289076,0,2,19,6129444232792,7,12139602837796,27,4,1,1544770816748,0,2,19,2058178122104,11,12139602837796,31,5,1,12409758550,0,3,27,7661805290990,23,2572722652630,15,15174503547245])) ++ (([34,2,1,5059720226548,0,1,2,12409758550,35,3,1,5088011177448,0,2,34,-84872852700,3,18614637825,39,4,1,3555650119250,0,2,35,6129444232792,7,24819517100,43,4,1,4573466646922,0,2,35,2058178122104,11,24819517100,47,5,1,3041105588724,0,3,43,7661805290990,39,2572722652630] ++ [15,31024396375,50,3,1,2024819517099,0,2,34,9104702128347,18,18614637825,51,4,1,2053110467999,0,3,50,-113163803600,35,12139602837796,19,24819517100,55,5,1,520749409801,0,3,51,7661805290990,39,15174503547245,23,31024396375,59,5,1,1538565937473,0,3,51,2572722652630,43,15174503547245,27,31024396375]) ++ ([63,6,1,6204879275,0,4,59,9194166349188,55,3087267183156,47,18209404256694,31,37229275650,114,4,1,2018614637824,0,1,50,24819517100,115,5,1,2046905588724,0,2,114,-141454754500,51,31024396375,119,6,1,514544530526,0,2,115,9194166349188,55,37229275650,123,6,1,1532361058198,0,2] ++ [115,3087267183156,59,37229275650,127,7,1,0,0,3,123,10726527407386,119,3601811713682,63,43434154925])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127],30,127,-13353336496667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2043434154923,0,7745267931294,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2071725105823,0,7773558882194,[(0, -28290950900)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5065925105823,0,14767758882195,[(0, -3022490950900)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5094216056723,0,17887532444344,[(2, -56581901800),(1, -6044981901800)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,539364047625,0,4708836765798,[(1, 3064722116396)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3561854998525,0,14792988921001,[(5, -9067472852700),(3, 4597083174594)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1557180575297,0,7762286348814,[(1, 1029089061052)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4579671526197,0,19882071559361,[(9, -9067472852700),(3, 1543633591578)],[11,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,24819517099,0,3165203174220,[(9, 4597083174594),(5, 1543633591578)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3047310467999,0,15255166977820,[(13, -12089963803600),(11, 6129444232792),(7, 2058178122104)],[15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,2031024396374,0,8697957463297,[(2, 6069801418898)],[18,19,23,27,31,50,51,55,59,63,114,115,119,123,127]⟩] [⟨11,2059315347274,0,8782830315997,[(18, -84872852700),(3, 9104702128347)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,526954289076,0,2653386083205,[(19, 6129444232792),(7, 12139602837796)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1544770816748,0,7742468721565,[(19, 2058178122104),(11, 12139602837796)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,12409758550,0,80663430575,[(27, 7661805290990),(23, 2572722652630),(15, 15174503547245)],[31,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5059720226548,0,19784044953818,[(2, 12409758550)],[34,35,39,43,47,50,51,55,59,63,114,115,119,123,127]⟩] (HAppend.hAppend [⟨16,5088011177448,0,22932109466867,[(34, -84872852700),(3, 18614637825)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,3555650119250,0,18305204885326,[(35, 6129444232792),(7, 24819517100)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4573466646922,0,24412104051358,[(35, 2058178122104),(11, 24819517100)],[43,47,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3041105588724,0,18252838411619,[(43, 7661805290990),(39, 2572722652630),(15, 31024396375)],[47,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2024819517099,0,10679342825471,[(34, 9104702128347),(18, 18614637825)],[50,51,55,59,63,114,115,119,123,127]⟩] [⟨21,2053110467999,0,10792506629071,[(50, -113163803600),(35, 12139602837796),(19, 24819517100)],[51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,520749409801,0,3130701338081,[(51, 7661805290990),(39, 15174503547245),(23, 31024396375)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1538565937473,0,9237600504113,[(51, 2572722652630),(43, 15174503547245),(27, 31024396375)],[59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,6204879275,0,43434154925,[(59, 9194166349188),(55, 3087267183156),(47, 18209404256694),(31, 37229275650)],[63,127]⟩] (HAppend.hAppend (List.replicate 50 (default : Site)) [⟨25,2018614637824,0,12654523308370,[(50, 24819517100)],[114,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨26,2046905588724,0,12795978062870,[(114, -141454754500),(51, 31024396375)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,514544530526,0,3601811713682,[(115, 9194166349188),(55, 37229275650)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1532361058198,0,10726527407386,[(115, 3087267183156),(59, 37229275650)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 10726527407386),(119, 3601811713682),(63, 43434154925)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,114,115,119,123]⟩
def initial : Sparse.Cells := [(29, 140, 586986064835660),(28, 30, -137130340592950),(27, 30, 5363973281130),(26, 10, -79120983037550),(25, 2, -17496487917314),(24, 80, 285427526121440),(23, 20, -89626614899960),(22, 20, -8201292686200),(21, 8, -61589780782236),(20, 2, -17546126951514),(19, 20, -234800787000040),(18, 6, -100212849801982),(17, 6, -79856519248542),(16, 3, -52270079964801),(15, 1, -16363417689017),(14, 20, 7494879413880),(13, 6, -39638933198502),(12, 6, -19282602645062),(11, 3, -28040513323409),(10, 1, -10306026028669),(9, 8, -116386780782236),(8, 2, -16528726951514),(7, 3, -54191762754793),(6, 1, -12352538386515),(5, 3, -46049230533417),(4, 1, -10316905331171),(3, 2, -35859018698734),(2, 1, -16375827447567),(1, 1, -13381627447567),(0, 1, -13353336496667)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨114,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01853

namespace NOTTKernel.R01853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,50],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01853

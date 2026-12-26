import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,31,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011772997250,[],[[78285524735400000,3,3,4,3],[38407210491200000,4,5,6],[266966863705200000,4,6,7],[30817020053410000,7,7,8],[18145588672210000000,1,9],[1268320437845000000000,5,8,9],[11772997250000000,1,0],[11772997250000000,1,1],[11772997250000000,1,2],[11772997250000000,1,3],[11772997250000000,1,4],[11772997250000000,1,5],[11772997250000000,1,6],[11772997250000000,1,7],[11772997250000000,1,8]]⟩
def wire : List Int := ((([10,2,-18120799703041,35,0,0,0,1825154564741,0,0,1,1,0,1896782803020,0,1,0,-71628238279,2,1,1,1823977265016,0,1,0,1177299725,3,2,1,1923565952533,0,2,2,-199177375034,1,-53566299026,5,2,1,1895605503295,0,1,1,2354599450,7,3,1,1922388652808] ++ [0,2,5,-80349448539,3,3531899175,9,2,1,1039944717938,0,1,1,1713676170164,11,3,1,1066727867451,0,2,9,-80349448539,3,2570514255246,13,3,1,1038767418213,0,2,9,3531899175,5,2570514255246,15,4,1,1065550567726,0,3,13,-107132598052,11,4709198900,7,3427352340328,23,4]) ++ ([1,2926378926452,0,1,7,-4015961094576,31,5,1,4298170189421,0,2,23,-6858956314845,15,-16163098108475,35,3,1,1510356098659,0,1,3,1239629561622,39,4,1,1509178798934,0,2,35,4709198900,7,1652839415496,43,4,1,653518013577,0,2,35,3427352340328,11,1652839415496,47,5,1,652340713852] ++ [0,3,43,5886498625,39,4284190425410,15,2066049269370,55,5,1,2513169072578,0,2,39,-5019951368220,23,2066049269370,63,6,1,3884960335547,0,3,55,-8230747577814,47,-19395717730170,31,2479259123244,87,5,1,417292768573,0,1,23,12545430789395,95,6,1,1789084031542,0,2,87,-8230747577814,31,15054516947274])) ++ (([119,6,1,4082914699,0,2,87,2479259123244,55,15054516947274,127,7,1,1375874177668,0,3,119,-9602538840783,95,2892468977118,63,17563603105153,159,6,1,2924650611203,0,1,31,8241117469308,191,7,1,2511440757329,0,2,159,2892468977118,63,9614637047526,223,7,1,415564453324,0,2,159,17563603105153] ++ [95,9614637047526,255,8,1,2354599450,0,3,223,3305678830992,191,20072689263032,127,10988156625744,287,6,1,4842054019347,0,1,31,-3263302979556,319,7,1,4428844165473,0,2,287,2892468977118,63,-3807186809482,351,7,1,2332967861468,0,2,287,17563603105153,95,-3807186809482,383,8,1,1919758007594,0,3]) ++ ([351,3305678830992,319,20072689263032,127,-4351070639408,415,7,1,3468534441129,0,2,287,9614637047526,159,-3807186809482,447,8,1,3055324587255,0,3,415,3305678830992,319,10988156625744,191,-4351070639408,479,8,1,959448283250,0,3,415,20072689263032,351,10988156625744,223,-4351070639408,511,9,1,546238429376,0,4,479,3718888684866] ++ [447,22581775420911,383,12361676203962,255,-4894954469334,1023,10,1,0,0,1,511,5462384293760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023],35,1023,-18120799703041,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1825154564741,0,12767308251316,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨1,1896782803020,0,12883781578361,[(0, -71628238279)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1823977265016,0,12766130951591,[(0, 1177299725)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨3,1923565952533,0,12965308326625,[(2, -199177375034),(1, -53566299026)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1895605503295,0,12881426978911,[(1, 2354599450)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1922388652808,0,12961776427450,[(5, -80349448539),(3, 3531899175)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1039944717938,0,11301848290735,[(1, 1713676170164)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1066727867451,0,11382197739274,[(9, -80349448539),(3, 2570514255246)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1038767418213,0,11682388496471,[(9, 3531899175),(5, 2570514255246)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1065550567726,0,11789521094523,[(13, -107132598052),(11, 4709198900),(7, 3427352340328)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2926378926452,0,16977737522026,[(7, -4015961094576)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4298170189421,0,28542262650218,[(23, -6858956314845),(15, -16163098108475)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1510356098659,0,11992322387341,[(3, 1239629561622)],[35,39,43,47,55,63,119,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1509178798934,0,11987613188441,[(35, 4709198900),(7, 1652839415496)],[39,47,55,63,119,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,653518013577,0,9729358323778,[(35, 3427352340328),(11, 1652839415496)],[43,47,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,652340713852,0,9723471825153,[(43, 5886498625),(39, 4284190425410),(15, 2066049269370)],[47,63,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2513169072578,0,17007564556661,[(39, -5019951368220),(23, 2066049269370)],[55,63,119,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3884960335547,0,29119189555323,[(55, -8230747577814),(47, -19395717730170),(31, 2479259123244)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,417292768573,0,4432306732631,[(23, 12545430789395)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1789084031542,0,13487745702944,[(87, -8230747577814),(31, 15054516947274)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,4082914699,0,1953047609387,[(87, 2479259123244),(55, 15054516947274)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,1375874177668,0,11555586450170,[(119, -9602538840783),(95, 2892468977118),(63, 17563603105153)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,2924650611203,0,21436711760571,[(31, 8241117469308)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,2511440757329,0,20640119087458,[(159, 2892468977118),(63, 9614637047526)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,415564453324,0,3873108655418,[(159, 17563603105153),(95, 9614637047526)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,2354599450,0,567429824426,[(223, 3305678830992),(191, 20072689263032),(127, 10988156625744)],[255,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,4842054019347,0,37733032709523,[(31, -3263302979556)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,4428844165473,0,37896749760754,[(287, 2892468977118),(63, -3807186809482)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2332967861468,0,20169429604370,[(287, 17563603105153),(95, -3807186809482)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,1919758007594,0,17824060497722,[(351, 3305678830992),(319, 20072689263032),(127, -4351070639408)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3468534441129,0,29253962241658,[(287, 9614637047526),(159, -3807186809482)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,3055324587255,0,28044159714671,[(415, 3305678830992),(319, 10988156625744),(191, -4351070639408)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,959448283250,0,9181272978626,[(415, 20072689263032),(351, 10988156625744),(223, -4351070639408)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,546238429376,0,5462384293760,[(479, 3718888684866),(447, 22581775420911),(383, 12361676203962),(255, -4894954469334)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨34,0,0,0,[(511, 5462384293760)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(34, 460, 612944394909686),(33, 460, -1899752380219914),(32, 72, -577530260290320),(31, 118, -2803213459887678),(30, 22, -564525226759238),(29, 135, -2174033968108193),(28, 25, -467492752955901),(27, 48, -1626574701200596),(26, 11, -377477902157613),(25, 135, -285391611086353),(24, 25, -153038594020285),(23, 48, -1003418593553796),(22, 11, -250929277220109),(21, 62, -856331189708736),(20, 11, -71089227567766),(19, 14, -229913869622223),(18, 3, -29239743926298),(17, 37, -1140048045840447),(16, 8, -169723396589392),(15, 18, -241046030458670),(14, 5, -70255178696207),(13, 5, -83945751261919),(12, 2, -34085534895452),(11, 11, -341581569382497),(10, 3, -66876036294483),(9, 8, -124823879275679),(8, 2, -32094778958605),(7, 3, -47982866727899),(6, 1, -16478751771156),(5, 3, -54828153010755),(4, 1, -18190073341870),(3, 2, -36564794018696),(2, 1, -18119622403316),(1, 1, -18192427941320),(0, 1, -18120799703041)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,71,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩,⟨5,38,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,29,[]⟩,⟨11,14,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,8,[]⟩,⟨31,0,[]⟩,⟨35,17,[]⟩,⟨39,11,[]⟩,⟨43,8,[]⟩,⟨47,5,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,23,[]⟩,⟨95,6,[]⟩]
def batchB018 : List Choice := [⟨119,8,[]⟩,⟨127,2,[]⟩,⟨159,6,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB018)))⟩
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB008 passB018)))
end NOTTKernel.R04829

namespace NOTTKernel.R04829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,31,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04829

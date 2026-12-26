import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049082657526,[],[[20897198121200000,3,6,7,6],[47762632576300000,7,7,8],[50147647611580000000,25,8,100,943],[54536286140000000,1,0],[54536286140000000,1,1],[54536286140000000,1,2],[54536286140000000,1,3],[54536286140000000,1,4],[54536286140000000,1,5],[54536286140000000,1,6],[54536286140000000,1,7],[54536286140000000,1,8]]⟩
def wire : List Int := (([9,4,-43928112005324,30,0,0,0,5063847418682,0,0,1,1,1,5058393790068,0,1,0,5453628614,2,1,1,5058393790068,0,1,0,5453628614,3,2,1,6240080394138,0,2,2,-2363373208140,1,-2363373208140,5,2,1,5052940161454,0,1,1,10907257228,7,3,1,6234626765524] ++ ([0,2,5,-3545059812210,3,16360885842,9,2,1,5052940161454,0,1,1,10907257228,11,3,1,6234626765524,0,2,9,-3545059812210,3,16360885842,13,3,1,5047486532840,0,2,9,16360885842,5,16360885842,15,4,1,6229173136910,0,3,13,-4726746416280,11,21814514456,7,21814514456,23,4] ++ [1,6248607531163,0,1,7,-55923062556,31,5,1,6243153902549,0,2,23,27268143070,15,-69903828195,63,6,1,6237700273935,0,1,31,32721771684,87,5,1,6014747527085,0,1,23,1169300020390,95,6,1,6009293898471,0,2,87,32721771684,31,1403160024468,127,7,1,6003840269857,0,2])) ++ (([95,38175400298,63,1637020028546,191,7,1,477815136220,0,1,63,40319195964005,255,8,1,243955132142,0,2,191,1870880032624,127,46079081101720,259,3,1,5996125261996,0,1,3,731865396426,263,4,1,5990671633382,0,2,259,21814514456,7,975820528568,267,4,1,5990671633382,0,2,259,21814514456] ++ [11,975820528568,271,5,1,5985218004768,0,3,267,27268143070,263,27268143070,15,1219775660710,279,5,1,6004652399021,0,2,263,-69903828195,23,1219775660710,287,6,1,5999198770407,0,3,279,32721771684,271,-83884593834,31,1463730792852,319,7,1,5993745141793,0,2,287,38175400298,63,1707685924994,343,6]) ++ ([1,5770792394943,0,2,279,1403160024468,87,1463730792852,351,7,1,5765338766329,0,3,343,38175400298,287,1637020028546,95,1707685924994,383,8,1,5759885137715,0,3,351,43629028912,319,1870880032624,127,1951641057136,447,8,1,233860004078,0,2,319,46079081101720,191,1951641057136,511,9,1,0,0,3] ++ [447,2104740036702,383,51838966239435,255,2195596189278])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511],30,511,-43928112005324,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5063847418682,0,39644370356736,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5058393790068,0,39638916728122,[(0, 5453628614)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] [⟨2,5058393790068,0,42013197193490,[(0, 5453628614)],[2,3,7,11,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6240080394138,0,44376570401630,[(2, -2363373208140),(1, -2363373208140)],[3,7,11,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5052940161454,0,39628009470894,[(1, 10907257228)],[5,7,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6234626765524,0,44360209515788,[(5, -3545059812210),(3, 16360885842)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5052940161454,0,39628009470894,[(1, 10907257228)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6234626765524,0,44360209515788,[(9, -3545059812210),(3, 16360885842)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5047486532840,0,39611648585052,[(9, 16360885842),(5, 16360885842)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6229173136910,0,44338395001332,[(13, -4726746416280),(11, 21814514456),(7, 21814514456)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6248607531163,0,44435566972597,[(7, -55923062556)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6243153902549,0,44408298829527,[(23, 27268143070),(15, -69903828195)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6237700273935,0,44375577057843,[(31, 32721771684)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6014747527085,0,48345574462980,[(23, 1169300020390)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6009293898471,0,48312852691296,[(87, 32721771684),(31, 1403160024468)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6003840269857,0,48274677290998,[(95, 38175400298),(63, 1637020028546)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,477815136220,0,4056381093838,[(63, 40319195964005)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,243955132142,0,2195596189278,[(191, 1870880032624),(127, 46079081101720)],[255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,5996125261996,0,48187194602412,[(3, 731865396426)],[259,263,267,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5990671633382,0,48165380087956,[(259, 21814514456),(7, 975820528568)],[263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5990671633382,0,48165380087956,[(259, 21814514456),(11, 975820528568)],[267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5985218004768,0,48138111944886,[(267, 27268143070),(263, 27268143070),(15, 1219775660710)],[271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6004652399021,0,48254718310404,[(263, -69903828195),(23, 1219775660710)],[279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5999198770407,0,48221996538720,[(279, 32721771684),(271, -83884593834),(31, 1463730792852)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5993745141793,0,48183821138422,[(287, 38175400298),(63, 1707685924994)],[319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,5770792394943,0,51920770668645,[(279, 1403160024468),(87, 1463730792852)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5765338766329,0,51882595268347,[(343, 38175400298),(287, 1637020028546),(95, 1707685924994)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5759885137715,0,51838966239435,[(351, 43629028912),(319, 1870880032624),(127, 1951641057136)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,233860004078,0,2104740036702,[(319, 46079081101720),(191, 1951641057136)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2104740036702),(383, 51838966239435),(255, 2195596189278)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(29, 230, 1217367693851809),(28, 59, -29025311582968),(27, 135, -5916053768638775),(26, 62, -2731223166187518),(25, 11, -486027056650067),(24, 48, -2188413312600357),(23, 37, -1691223248488595),(22, 8, -364987507768161),(21, 18, -823341592340020),(20, 5, -228133394091940),(19, 5, -228133394091940),(18, 2, -91108332376848),(17, 36, -39034793229599),(16, 11, -73875943493667),(15, 25, -1137715557637796),(14, 14, -638870134458252),(13, 3, -136656021456206),(12, 11, -517387099097722),(11, 11, -517747038586246),(10, 3, -140163921517376),(9, 8, -377105690872520),(8, 2, -87790780467280),(7, 3, -139996152329708),(6, 1, -43911751119482),(5, 3, -139996152329708),(4, 1, -43911751119482),(3, 2, -92572063169700),(2, 1, -43922658376710),(1, 1, -43922658376710),(0, 1, -43928112005324)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01333

namespace NOTTKernel.R01333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01333

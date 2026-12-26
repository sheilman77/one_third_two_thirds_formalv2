import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006207910386,[],[[712208079477500000,0,2,3],[37223681271800000,0,4,5],[55991151784100000,4,1,2],[7174277492170000,7,2,3],[5109153762310000,7,5,6],[35871387460850000000,25,6,20,157],[8868443410000000,1,0],[8868443410000000,1,1],[8868443410000000,1,2],[8868443410000000,1,3],[8868443410000000,1,4],[8868443410000000,1,5],[8868443410000000,1,6]]⟩
def wire : List Int := (([7,4,-7538963925124,20,0,0,0,764397218100,0,0,1,1,1,982588599326,0,1,0,-218191381226,2,1,1,162837297420,0,1,0,601559920680,3,2,1,381028678646,0,2,2,-436382762452,1,1203119841360,5,2,1,605107298043,0,1,1,754962602566,7,3,1,3547377363] ++ [0,2,5,1804679762040,3,1132443903849,9,2,1,1699129504202,0,1,1,5688998985023,11,3,1,1097569583522,0,2,9,1804679762040,3,4972458080147,13,3,1,1321648202919,0,2,9,1132443903849,5,-2149622714628,15,4,1,847076299002,0,3,13,1898287615668,11,1001973138080,7,-3374115686556,19,3]) ++ ([1,380141834305,0,1,3,2660533023,23,4,1,2660533022,0,2,19,1509925205132,7,3547377364,27,4,1,1096682739181,0,2,19,4255917175271,11,3547377364,31,5,1,846189454661,0,3,27,1252466422600,23,-4217644608195,15,4434221705,47,5,1,208286061668,0,1,15,3566187999388,63,6] ++ [1,207399217327,0,2,47,5321066046,31,3832741424004,79,5,1,639677081675,0,1,15,1036996086635,95,6,1,638790237334,0,2,79,5321066046,31,1244395303962,111,6,1,886844341,0,2,79,4204978236722,47,1244395303962,127,7,1,0,0,3,111,6207910387,95,4471531661338,63,1451794521289]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127],20,127,-7538963925124,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,764397218100,0,2368059776539,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨1,982588599326,0,3406002459671,[(0, -218191381226)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,162837297420,0,1766499855859,[(0, 601559920680)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,381028678646,0,2202882618311,[(2, -436382762452),(1, 1203119841360)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,605107298043,0,2875118476502,[(1, 754962602566)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3547377363,0,1070438714462,[(5, 1804679762040),(3, 1132443903849)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1699129504202,0,7623444113857,[(1, 5688998985023)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1097569583522,0,5818764351817,[(9, 1804679762040),(3, 4972458080147)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1321648202919,0,6715078829405,[(9, 1132443903849),(5, -2149622714628)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,847076299002,0,4816791213737,[(13, 1898287615668),(11, 1001973138080),(7, -3374115686556)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,380141834305,0,2576816542230,[(3, 2660533023)],[19,23,27,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2660533022,0,1066891337098,[(19, 1509925205132),(7, 3547377364)],[23,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1096682739181,0,6537002367893,[(19, 4255917175271),(11, 3547377364)],[27,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,846189454661,0,5284535945293,[(27, 1252466422600),(23, -4217644608195),(15, 4434221705)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,208286061668,0,1250603214349,[(15, 3566187999388)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,207399217327,0,1451794521289,[(47, 5321066046),(31, 3832741424004)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,639677081675,0,4211186147109,[(15, 1036996086635)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,638790237334,0,4471531661338,[(79, 5321066046),(31, 1244395303962)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,886844341,0,6207910387,[(79, 4204978236722),(47, 1244395303962)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 6207910387),(95, 4471531661338),(63, 1451794521289)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(19, 68, 51361516780028),(18, 16, 11392040520070),(17, 26, -90480048258658),(16, 8, -26218241553713),(15, 26, -23656282795878),(14, 8, -5984706251689),(13, 18, -86703490704629),(12, 5, -9646407314085),(11, 5, -27752455989416),(10, 2, -13922501165840),(9, 8, -34514210246793),(8, 2, -10087527835890),(7, 3, -4246382630879),(6, 1, -2068156321327),(5, 3, -16860447365932),(4, 1, -7002192703784),(3, 2, -13927822231886),(2, 1, -6937404004444),(1, 1, -7757155306350),(0, 1, -7538963925124)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,64,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,23,[]⟩,⟨7,11,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00718

namespace NOTTKernel.R00718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00718

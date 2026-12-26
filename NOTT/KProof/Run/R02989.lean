import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001880568912,[],[[427441362066900000,0,2,3],[538364090963200000,0,3,4],[3421805408130000000,1,7],[2350711140000000,1,0],[2350711140000000,1,1],[2350711140000000,1,2],[2350711140000000,1,3],[2350711140000000,1,4],[2350711140000000,1,5],[2350711140000000,1,6]]⟩
def wire : List Int := (([8,2,-6434522536971,21,0,0,0,343826038611,0,0,1,1,0,343590967497,0,1,0,235071114,2,1,1,343590967497,0,1,0,235071114,3,2,1,343355896383,0,2,2,470142228,1,470142228,5,2,1,343355896383,0,1,1,470142228,7,3,1,343120825269] ++ [0,2,5,705213342,3,705213342,9,2,1,343355896383,0,1,1,4274883762897,11,3,1,343120825269,0,2,9,705213342,3,4275118834011,13,3,1,343120825269,0,2,9,705213342,5,705213342,15,4,1,342885754155,0,3,13,940284456,11,940284456,7,940284456,19,3]) ++ ([1,343120825269,0,1,3,5384346122974,23,4,1,342885754155,0,2,19,940284456,7,5384581194088,27,4,1,342885754155,0,2,19,4275353905125,11,940284456,31,5,1,342650683041,0,3,27,1175355570,23,1175355570,15,1175355570,39,4,1,342885754155,0,1,7,940284456,47,5] ++ ([1,342650683041,0,2,39,1175355570,15,1175355570,55,5,1,342650683041,0,2,39,5384816265202,23,1175355570,63,6,1,342415611927,0,3,55,1410426684,47,1410426684,31,1410426684,95,6,1,342415611927,0,1,31,1410426684,127,7,1,342180540813,0,2,95,1645497798,63,1645497798] ++ [255,8,1,0,0,1,127,2737444326504])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,255],21,255,-6434522536971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,343826038611,0,2744026317696,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,255]⟩] [⟨1,343590967497,0,2743791246582,[(0, 235071114)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,343590967497,0,2743791246582,[(0, 235071114)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,255]⟩] [⟨3,343355896383,0,2743321104354,[(2, 470142228),(1, 470142228)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,343355896383,0,2743321104354,[(1, 470142228)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,343120825269,0,2742615891012,[(5, 705213342),(3, 705213342)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,343355896383,0,2743321104354,[(1, 4274883762897)],[9,11,13,15,27,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,343120825269,0,2742615891012,[(9, 705213342),(3, 4275118834011)],[11,15,27,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,343120825269,0,2742615891012,[(9, 705213342),(5, 705213342)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,342885754155,0,2741675606556,[(13, 940284456),(11, 940284456),(7, 940284456)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,343120825269,0,2742615891012,[(3, 5384346122974)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,342885754155,0,2741675606556,[(19, 940284456),(7, 5384581194088)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,342885754155,0,2741675606556,[(19, 4275353905125),(11, 940284456)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,342650683041,0,2740500250986,[(27, 1175355570),(23, 1175355570),(15, 1175355570)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,342885754155,0,2741675606556,[(7, 940284456)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,342650683041,0,2740500250986,[(39, 1175355570),(15, 1175355570)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,342650683041,0,2740500250986,[(39, 5384816265202),(23, 1175355570)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,342415611927,0,2739089824302,[(55, 1410426684),(47, 1410426684),(31, 1410426684)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,342415611927,0,2739089824302,[(31, 1410426684)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,342180540813,0,2737444326504,[(95, 1645497798),(63, 1645497798)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 2737444326504)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(20, 55, 9499907606497),(19, 55, -141059530351223),(18, 18, -39577339830941),(17, 37, -101572692899172),(16, 8, -8378844485032),(15, 11, -53643306690195),(14, 3, -19296515477493),(13, 18, -39602727511253),(12, 5, -21509206546),(11, 5, -5242654580995),(10, 2, -2098942401310),(9, 8, -34359720123972),(8, 2, -8591810599905),(7, 3, -6476095468854),(6, 1, -2159403702960),(5, 3, -19299336330861),(4, 1, -6433817323629),(3, 2, -12867634647258),(2, 1, -6434287465857),(1, 1, -6434287465857),(0, 1, -6434522536971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,34,[]⟩,⟨5,56,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R02989

namespace NOTTKernel.R02989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02989

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004010289435,[],[[223002517156900000,0,7,8],[58549255693700000,4,5,6],[23350781016960000,7,6,7],[217662015445200000,4,7,8],[13363920076730000000,32,8,200,1849,9245,3],[4455877150000000,1,0],[4455877150000000,1,1],[4455877150000000,1,2],[4455877150000000,1,3],[4455877150000000,1,4],[4455877150000000,1,5],[4455877150000000,1,6],[4455877150000000,1,7],[4455877150000000,1,8]]⟩
def wire : List Int := (([9,7,-23141039400815,22,0,0,0,2676794304777,0,0,1,1,0,2676348717062,0,1,0,445587715,2,1,0,2676348717062,0,1,0,445587715,3,2,1,2675903129347,0,2,2,891175430,1,891175430,5,2,1,2675903129347,0,1,1,891175430,7,3,1,2675457541632] ++ [0,2,5,1336763145,3,1336763145,15,4,1,3456477421484,0,1,7,-3124079519408,31,5,1,3498655691915,0,1,15,-210891352155,47,5,1,2827915418687,0,1,15,3142810013985,63,6,1,3028551636363,0,2,47,-1203817306056,31,2820624333312,95,6,1,1125617039120,0,1,31,14238231916770]) ++ ([127,7,1,655512983568,0,2,95,3290728388864,63,16611270569565,143,5,1,3456031833769,0,1,15,2227938575,159,6,1,3498210104200,0,2,143,-253069622586,31,2673526290,175,6,1,2827469830972,0,2,143,3771372016782,47,2673526290,191,7,1,3028106048648,0,3,175,-1404453523732,159,3290728388864] ++ ([63,3119114005,223,7,1,1125171451405,0,2,159,16611270569565,95,3119114005,255,8,1,655067395853,0,3,223,3760832444416,191,18984309222360,127,3564701720,319,7,1,2373484240510,0,1,63,6815496942540,383,8,1,445587715,0,2,319,18984309222360,127,7470564338393,447,8,1,2373038652795,0,2] ++ [319,3564701720,191,5240539166824,511,9,1,0,0,3,447,21357347875155,383,4010289435,255,5895606562677])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511],22,511,-23141039400815,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2676794304777,0,20095834224758,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩] [⟨1,2676348717062,0,20095388637043,[(0, 445587715)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2676348717062,0,20095388637043,[(0, 445587715)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,2675903129347,0,20094497461613,[(2, 891175430),(1, 891175430)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2675903129347,0,20094497461613,[(1, 891175430)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2675457541632,0,20093160698468,[(5, 1336763145),(3, 1336763145)],[7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3456477421484,0,23217240217876,[(7, -3124079519408)],[15,31,47,63,95,127,143,159,175,191,223,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3498655691915,0,23428131570031,[(15, -210891352155)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2827915418687,0,21306624527906,[(15, 3142810013985)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3028551636363,0,22510441833962,[(47, -1203817306056),(31, 2820624333312)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,1125617039120,0,9189899653261,[(31, 14238231916770)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,655512983568,0,5899171264397,[(95, 3290728388864),(63, 16611270569565)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3456031833769,0,26014639954072,[(15, 2227938575)],[143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,3498210104200,0,26267709576658,[(143, -253069622586),(31, 2673526290)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2827469830972,0,23475462261305,[(143, 3771372016782),(47, 2673526290)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3028106048648,0,24879915785037,[(175, -1404453523732),(159, 3290728388864),(63, 3119114005)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1125171451405,0,9656439007093,[(159, 16611270569565),(95, 3119114005)],[223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,655067395853,0,5895606562677,[(223, 3760832444416),(191, 18984309222360),(127, 3564701720)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,2373484240510,0,18988319511795,[(63, 6815496942540)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,445587715,0,4010289435,[(319, 18984309222360),(127, 7470564338393)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,2373038652795,0,21357347875155,[(319, 3564701720),(191, 5240539166824)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 21357347875155),(383, 4010289435),(255, 5895606562677)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(21, 75, 75005484824679),(20, 24, -437045824619394),(19, 15, 7011419538285),(18, 6, -103035513641100),(17, 36, -219838449695829),(16, 9, -95980184621775),(15, 18, -428361404191446),(14, 6, -136817421876702),(13, 6, -158951850893226),(12, 3, -78780652366074),(11, 9, -71094001200312),(10, 3, -36705314487954),(9, 6, -143928495296340),(8, 3, -69358906139844),(7, 3, -79420010238264),(6, 3, -78787336181799),(5, 3, -69415097623575),(4, 1, -23139702637670),(3, 2, -46279405275340),(2, 1, -23140593813100),(1, 1, -23140593813100),(0, 1, -23141039400815)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,3,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10612

namespace NOTTKernel.R10612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10612

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008331696163,[],[[87947816211700000,3,6,7,6],[43012082522690000,7,7,8],[240965679280750000000,26,8,20,177],[9257440180000000,1,0],[9257440180000000,1,1],[9257440180000000,1,2],[9257440180000000,1,3],[9257440180000000,1,4],[9257440180000000,1,5],[9257440180000000,1,6],[9257440180000000,1,7],[9257440180000000,1,8]]⟩
def wire : List Int := (([9,1,-40882589744658,24,0,0,0,4827645281775,0,0,1,1,1,4826719537757,0,1,0,925744018,2,1,1,4826719537757,0,1,0,925744018,3,2,1,4825793793739,0,2,2,1851488036,1,1851488036,5,2,1,4825793793739,0,1,1,1851488036,7,3,1,4824868049721] ++ [0,2,5,2777232054,3,2777232054,15,4,1,4905733774780,0,1,7,-323462900236,23,4,1,5893007616805,0,1,7,-4272558268336,31,5,1,5973873341864,0,2,23,-404328625295,15,-5340697835420,47,5,1,4904808030762,0,1,15,4628720090,63,6,1,5972947597846,0,2,47,-6408837402504]) ++ ([31,5554464108,79,5,1,3943538399569,0,1,15,4810976876055,95,6,1,5011677966653,0,2,79,-6408837402504,31,5773172251266,111,6,1,3942612655551,0,2,79,5554464108,47,5773172251266,127,7,1,5010752222635,0,3,111,-7476976969588,95,6480208126,63,6735367626477,191,7,1,1481226452575,0,1] ++ ([63,31442048016897,255,8,1,519031077364,0,2,191,7697563001688,127,35933769162168,279,5,1,5373976539441,0,1,23,2595155386820,287,6,1,5454842264500,0,2,279,-485194350354,31,3114186464184,319,7,1,5453916520482,0,2,287,6480208126,63,3633217541548,351,7,1,4492646889289,0,2,287,6735367626477] ++ [95,3633217541548,383,8,1,4491721145271,0,3,351,7405952144,319,7697563001688,127,4152248618912,447,8,1,962195375211,0,2,319,35933769162168,191,4152248618912,511,9,1,0,0,3,447,8659758376899,383,40425490307439,255,4671279696276])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511],24,511,-40882589744658,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4827645281775,0,37088773596319,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] [⟨1,4826719537757,0,37087847852301,[(0, 925744018)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4826719537757,0,37087847852301,[(0, 925744018)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4825793793739,0,37085996364265,[(2, 1851488036),(1, 1851488036)],[3,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4825793793739,0,37085996364265,[(1, 1851488036)],[5,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4824868049721,0,37083219132211,[(5, 2777232054),(3, 2777232054)],[7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4905733774780,0,37406682032447,[(7, -323462900236)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5893007616805,0,43412116553674,[(7, -4272558268336)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5973873341864,0,43816445178969,[(23, -404328625295),(15, -5340697835420)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4904808030762,0,37402053312357,[(15, 4628720090)],[47,63,111,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5972947597846,0,43810890714861,[(47, -6408837402504),(31, 5554464108)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,3943538399569,0,33133626352964,[(15, 4810976876055)],[79,95,111,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5011677966653,0,40611529066570,[(79, -6408837402504),(31, 5773172251266)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3942612655551,0,33128071888856,[(79, 5554464108),(47, 5773172251266)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5010752222635,0,40605048858444,[(111, -7476976969588),(95, 6480208126),(63, 6735367626477)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1481226452575,0,12368842697964,[(63, 31442048016897)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,519031077364,0,4671279696276,[(191, 7697563001688),(127, 35933769162168)],[255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,5373976539441,0,44114813396839,[(23, 2595155386820)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5454842264500,0,44600007747193,[(279, -485194350354),(31, 3114186464184)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5453916520482,0,44593527539067,[(287, 6480208126),(63, 3633217541548)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4492646889289,0,40432896259583,[(287, 6735367626477),(95, 3633217541548)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,4491721145271,0,40425490307439,[(351, 7405952144),(319, 7697563001688),(127, 4152248618912)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,962195375211,0,8659758376899,[(319, 35933769162168),(191, 4152248618912)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 8659758376899),(383, 40425490307439),(255, 4671279696276)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 120, 208604903634585),(22, 27, -224937635687172),(21, 60, -2186840626943505),(20, 18, -663443263996362),(19, 18, -773028001952364),(18, 9, -386719133323317),(17, 3, -127663314486198),(16, 33, -193111958334459),(15, 9, -136087716224040),(14, 24, -988712769017643),(13, 6, -215419992150159),(12, 9, -370041397185270),(11, 3, -109168563914193),(10, 9, -419066148376113),(9, 3, -123587608382088),(8, 6, -276285354571161),(7, 3, -135448780646658),(6, 3, -123601494542358),(5, 3, -122631105841650),(4, 1, -40879812512604),(3, 2, -81759625025208),(2, 1, -40881664000640),(1, 1, -40881664000640),(0, 1, -40882589744658)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[2]⟩,⟨255,2,[1]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07764

namespace NOTTKernel.R07764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07764

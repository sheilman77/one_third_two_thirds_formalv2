import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034556016231,[],[[43747923717340000,7,6,7],[251377884410100000,32,7,20000,171607,9245,3],[2988249700320000000,32,8,200,1849,9245,3],[38395573590000000,1,0],[38395573590000000,1,1],[38395573590000000,1,2],[38395573590000000,1,3],[38395573590000000,1,4],[38395573590000000,1,5],[38395573590000000,1,6],[38395573590000000,1,7],[38395573590000000,1,8]]⟩
def wire : List Int := (([9,7,-46514523249445,23,0,0,0,5659763644496,0,0,1,1,0,5655924087137,0,1,0,3839557359,2,1,0,5655924087137,0,1,0,3839557359,3,2,1,5652084529778,0,2,2,7679114718,1,7679114718,5,2,1,5652084529778,0,1,1,7679114718,7,3,1,5648244972419] ++ [0,2,5,11518672077,3,11518672077,15,4,1,6731760059055,0,1,7,-4334060346544,23,4,1,5644405415060,0,1,7,15358229436,31,5,1,6727920501696,0,2,23,-5417575433180,15,19197786795,47,5,1,6727920501696,0,1,15,19197786795,63,6,1,6724080944337,0,2,47,23037344154]) ++ ([31,23037344154,127,7,1,1258094371250,0,1,63,38261906011609,143,5,1,6075155185228,0,1,15,3283024369135,159,6,1,6071315627869,0,2,143,23037344154,31,3939629242962,175,6,1,6071315627869,0,2,143,23037344154,47,3939629242962,191,7,1,6067476070510,0,3,175,26876901513,159,26876901513] ++ ([63,4596234116789,255,8,1,601489497423,0,2,191,43727892584696,127,5252838990616,287,6,1,6126431004273,0,1,31,3608936984538,319,7,1,6122591446914,0,2,287,26876901513,63,4210426481961,383,8,1,656604873827,0,2,319,43727892584696,127,4811915979384,415,7,1,5469826130446,0,2,287,4596234116789] ++ [159,4210426481961,447,8,1,5465986573087,0,3,415,30716458872,319,5252838990616,191,4811915979384,511,9,1,0,0,3,447,49193879157783,383,5909443864443,255,5413405476807])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511],23,511,-46514523249445,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5659763644496,0,43572007963596,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] [⟨1,5655924087137,0,43568168406237,[(0, 3839557359)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,5655924087137,0,43568168406237,[(0, 3839557359)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,5652084529778,0,43560489291519,[(2, 7679114718),(1, 7679114718)],[3,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5652084529778,0,43560489291519,[(1, 7679114718)],[5,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5648244972419,0,43548970619442,[(5, 11518672077),(3, 11518672077)],[7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6731760059055,0,48970385609981,[(7, -4334060346544)],[15,31,47,63,127,143,159,175,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5644405415060,0,43533612390006,[(7, 15358229436)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6727920501696,0,48951187823186,[(23, -5417575433180),(15, 19197786795)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6727920501696,0,48951187823186,[(15, 19197786795)],[47,63,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6724080944337,0,48928150479032,[(47, 23037344154),(31, 23037344154)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,1258094371250,0,10666244467423,[(63, 38261906011609)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6075155185228,0,49191212307170,[(15, 3283024369135)],[143,159,175,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6071315627869,0,49168174963016,[(143, 23037344154),(31, 3939629242962)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6071315627869,0,49168174963016,[(143, 23037344154),(47, 3939629242962)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6067476070510,0,49141298061503,[(175, 26876901513),(159, 26876901513),(63, 4596234116789)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,601489497423,0,5413405476807,[(191, 43727892584696),(127, 5252838990616)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6126431004273,0,49664213350652,[(31, 3608936984538)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6122591446914,0,49637336449139,[(287, 26876901513),(63, 4210426481961)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,656604873827,0,5909443864443,[(319, 43727892584696),(127, 4811915979384)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5469826130446,0,49224595616655,[(287, 4596234116789),(159, 4210426481961)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,5465986573087,0,49193879157783,[(415, 30716458872),(319, 5252838990616),(191, 4811915979384)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 49193879157783),(383, 5909443864443),(255, 5413405476807)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(22, 111, 412892196901854),(21, 54, -2290682152105524),(20, 15, -647996122656705),(19, 24, -125432374418811),(18, 15, -708703297088229),(17, 6, -286446532814997),(16, 33, -147931784575356),(15, 24, -1128722047608126),(14, 6, -283158611281872),(13, 9, -427020832880091),(12, 3, -142627565648100),(11, 9, -115954709915478),(10, 9, -460311864019959),(9, 3, -152419045395120),(8, 6, -308100154722225),(7, 3, -139428383027565),(6, 3, -152476638755505),(5, 3, -139474457715873),(4, 1, -46503004577368),(3, 2, -93006009154736),(2, 1, -46510683692086),(1, 1, -46510683692086),(0, 1, -46514523249445)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10447

namespace NOTTKernel.R10447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10447

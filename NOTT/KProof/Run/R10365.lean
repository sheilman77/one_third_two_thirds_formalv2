import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008042286537,[],[[158336090565000000,0,7,8],[23102820716740000,7,3,4],[32632750470500000,4,5,6],[19455101948850000,7,6,7],[181348825026500000,4,7,8],[10105155364105000000,32,8,200,1849,9245,3],[8935873930000000,1,0],[8935873930000000,1,1],[8935873930000000,1,2],[8935873930000000,1,3],[8935873930000000,1,4],[8935873930000000,1,5],[8935873930000000,1,6],[8935873930000000,1,7],[8935873930000000,1,8]]⟩
def wire : List Int := (([9,7,-17013957214117,28,0,0,0,2029073359354,0,0,1,1,0,2028179771961,0,1,0,893587393,2,1,0,2028179771961,0,1,0,893587393,3,2,1,2027286184568,0,2,2,1787174786,1,1787174786,5,2,1,2027286184568,0,1,1,1787174786,7,3,1,2600613206090] ++ ([0,2,5,-1719981064566,3,-1719981064566,15,4,1,354552084010,0,1,7,8984244488320,23,4,1,5042023634991,0,1,7,-9765641715604,31,5,1,2819719155254,0,2,23,11111522398685,15,-12325835356220,47,5,1,3574349570,0,1,15,1754888672200,63,6,1,2468741420814,0,2,47,-14791002427464] ++ [31,2105866406640,95,6,1,692329676400,0,1,31,12764336873124,127,7,1,341351941960,0,2,95,2456844141080,63,14891726351978,143,5,1,353658496618,0,1,15,4467936960,159,6,1,2818825567862,0,2,143,-14791002427464,31,5361524352,175,6,1,2680762178,0,2,143,2105866406640,47,5361524352])) ++ ([191,7,1,2467847833422,0,3,175,-17256169498708,159,2456844141080,63,6255111744,223,7,1,691436089008,0,2,159,14891726351978,95,6255111744,255,8,1,340458354568,0,3,223,2807821875520,191,17019115830832,127,7148699136,279,5,1,4701565280423,0,1,23,3285652678490,287,6,1,2479260800686,0,2] ++ ([279,13333826878422,31,3626111033058,319,7,1,2128283066246,0,2,287,2456844141080,63,3966569387626,351,7,1,351871321832,0,2,287,14891726351978,95,3966569387626,383,8,1,893587392,0,3,351,2807821875520,319,17019115830832,127,4307027742194,415,7,1,2478367213294,0,2,287,6255111744,159,2383208481976,447,8] ++ [1,2127389478854,0,3,415,2807821875520,319,7148699136,191,2723666836544,479,8,1,350977734440,0,3,415,17019115830832,351,7148699136,223,2723666836544,511,9,1,0,0,4,479,3158799609960,447,19146505309686,383,8042286528,255,3064125191112])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511],28,511,-17013957214117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2029073359354,0,11854265905721,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2028179771961,0,11853372318328,[(0, 893587393)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩] [⟨2,2028179771961,0,11853372318328,[(0, 893587393)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2027286184568,0,11851585143542,[(2, 1787174786),(1, 1787174786)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2027286184568,0,11851585143542,[(1, 1787174786)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2600613206090,0,13571566208108,[(5, -1719981064566),(3, -1719981064566)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,354552084010,0,4587321719788,[(7, 8984244488320)],[15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5042023634991,0,29403977303137,[(7, -9765641715604)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2819719155254,0,18292454904452,[(23, 11111522398685),(15, -12325835356220)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3574349570,0,2832433047588,[(15, 1754888672200)],[47,63,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,2468741420814,0,17963000242226,[(47, -14791002427464),(31, 2105866406640)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,692329676400,0,5528118031328,[(31, 12764336873124)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,341351941960,0,3071273890248,[(95, 2456844141080),(63, 14891726351978)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,353658496618,0,4932937929876,[(15, 4467936960)],[143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2818825567862,0,20763673418610,[(143, -14791002427464),(31, 5361524352)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,2680762178,0,2827071523236,[(143, 2105866406640),(47, 5361524352)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,2467847833422,0,20083241021944,[(175, -17256169498708),(159, 2456844141080),(63, 6255111744)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,691436089008,0,5871947066632,[(159, 14891726351978),(95, 6255111744)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,340458354568,0,3064125191112,[(223, 2807821875520),(191, 17019115830832),(127, 7148699136)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4701565280423,0,31041417392448,[(23, 3285652678490)],[279,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2479260800686,0,17707590514026,[(279, 13333826878422),(31, 3626111033058)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2128283066246,0,17027158117360,[(287, 2456844141080),(63, 3966569387626)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,351871321832,0,2815864162048,[(287, 14891726351978),(95, 3966569387626)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,893587392,0,8042286528,[(351, 2807821875520),(319, 17019115830832),(127, 4307027742194)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2478367213294,0,20177915440792,[(287, 6255111744),(159, 2383208481976)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2127389478854,0,19146505309686,[(415, 2807821875520),(319, 7148699136),(191, 2723666836544)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,350977734440,0,3158799609960,[(415, 17019115830832),(351, 7148699136),(223, 2723666836544)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 3158799609960),(447, 19146505309686),(383, 8042286528),(255, 3064125191112)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,279,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 336392011351830),(26, 48, -71264632252302),(25, 60, -929450629959060),(24, 18, -302688245200674),(23, 48, 81213545567994),(22, 15, -16213969401900),(21, 18, -248528404286352),(20, 9, -132250268480721),(19, 3, -75633739660854),(18, 54, -210367761937434),(17, 15, -99668735639904),(16, 24, -494271454892898),(15, 6, -46870324548648),(14, 9, -191943149063433),(13, 3, -29227635273672),(12, 15, -67110909964440),(11, 6, -41788654414737),(10, 9, -174088857563985),(9, 3, -23976373067952),(8, 6, -118374675653481),(7, 3, -85490697696324),(6, 3, -29241039084552),(5, 3, -56193772549512),(4, 1, -17011276451938),(3, 2, -34022552903876),(2, 1, -17013063626724),(1, 1, -17013063626724),(0, 1, -17013957214117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,59,[]⟩]
def batchB001 : List Choice := [⟨5,65,[]⟩]
def batchB002 : List Choice := [⟨7,39,[]⟩,⟨15,24,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,5,[4]⟩,⟨127,3,[2]⟩,⟨143,4,[]⟩,⟨159,0,[]⟩]
def batchB012 : List Choice := [⟨175,3,[]⟩,⟨191,0,[]⟩,⟨223,3,[2]⟩,⟨255,2,[1]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB012))⟩
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB012))
end NOTTKernel.R10365

namespace NOTTKernel.R10365
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10365

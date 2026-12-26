import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015501964280,[],[[57027228615150000,2,5,6],[41473303621360000,7,6,7],[235606253278050000000,25,7,20,173],[19377455350000000,1,0],[19377455350000000,1,1],[19377455350000000,1,2],[19377455350000000,1,3],[19377455350000000,1,4],[19377455350000000,1,5],[19377455350000000,1,6],[19377455350000000,1,7]]⟩
def wire : List Int := (([8,1,-36983199448807,20,0,0,0,4727627029840,0,0,1,1,1,4725689284305,0,1,0,1937745535,2,1,1,4725689284305,0,1,0,1937745535,3,2,1,5754570500279,0,2,2,-2057762431948,1,-2057762431948,5,2,1,4723751538770,0,1,1,3875491070,7,3,1,5752632754744] ++ [0,2,5,-3086643647922,3,5813236605,15,4,1,5750695009209,0,1,7,7750982140,31,5,1,5748757263674,0,1,15,9688727675,47,5,1,4608212691371,0,1,15,5712411589190,63,6,1,4606274945836,0,2,47,11626473210,31,6854893907028,95,6,1,1709214766798,0,1,31,24237254981256]) ++ ([127,7,1,566732448960,0,2,95,7997376224866,63,28276797478132,131,3,1,5187838051319,0,1,3,1700197346880,135,4,1,5185900305784,0,2,131,7750982140,7,2266929795840,143,5,1,5183962560249,0,2,135,9688727675,15,2833662244800,159,6,1,5182024814714,0,2,143,11626473210,31,3400394693760] ++ [175,6,1,4041480242411,0,2,143,6854893907028,47,3400394693760,191,7,1,4039542496876,0,3,175,13564218745,159,7997376224866,63,3967127142720,223,7,1,1142482317838,0,2,159,28276797478132,95,3967127142720,255,8,1,0,0,3,223,9139858542704,191,32316339975008,127,4533859591680]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255],20,255,-36983199448807,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4727627029840,0,33705100096300,[],[0,1,2,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] [⟨1,4725689284305,0,33703162350765,[(0, 1937745535)],[1,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4725689284305,0,34733981312274,[(0, 1937745535)],[2,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] [⟨3,5754570500279,0,36791743744222,[(2, -2057762431948),(1, -2057762431948)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4723751538770,0,33699286859695,[(1, 3875491070)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5752632754744,0,36785930507617,[(5, -3086643647922),(3, 5813236605)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5750695009209,0,36778179525477,[(7, 7750982140)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5748757263674,0,36768490797802,[(15, 9688727675)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4608212691371,0,32822283543022,[(15, 5712411589190)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4606274945836,0,32810657069812,[(47, 11626473210),(31, 6854893907028)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1709214766798,0,12531235816546,[(31, 24237254981256)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,566732448960,0,4533859591680,[(95, 7997376224866),(63, 28276797478132)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5187838051319,0,37445722203861,[(3, 1700197346880)],[131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5185900305784,0,37437971221721,[(131, 7750982140),(7, 2266929795840)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5183962560249,0,37428282494046,[(135, 9688727675),(15, 2833662244800)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5182024814714,0,37416656020836,[(143, 11626473210),(31, 3400394693760)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,4041480242411,0,32329904193753,[(143, 6854893907028),(47, 3400394693760)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4039542496876,0,32316339975008,[(175, 13564218745),(159, 7997376224866),(63, 3967127142720)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1142482317838,0,9139858542704,[(159, 28276797478132),(95, 3967127142720)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 9139858542704),(191, 32316339975008),(127, 4533859591680)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 51, 76366395771906),(18, 14, -125753732777871),(17, 28, -821338157302113),(16, 11, -331479210826253),(15, 11, -403333518881342),(14, 8, -295549582220393),(13, 5, -185991813882234),(12, 2, -74677653576680),(11, 9, -50161989371310),(10, 3, -45366367584141),(9, 6, -198448535330559),(8, 3, -100969963943364),(7, 3, -118078132527909),(6, 3, -118107198710934),(5, 3, -118130451657354),(4, 1, -36977386212202),(3, 2, -78078048270440),(2, 1, -36981261703272),(1, 1, -36981261703272),(0, 1, -36983199448807)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[2]⟩,⟨127,1,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07920

namespace NOTTKernel.R07920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07920

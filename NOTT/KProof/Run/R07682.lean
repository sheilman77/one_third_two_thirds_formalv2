import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040129452423,[],[[127503034777700000,4,4,5],[32076900738610000,7,5,6],[26820306026640000,7,6,7],[141762448784850000000,25,7,20,173],[50161815530000000,1,0],[50161815530000000,1,1],[50161815530000000,1,2],[50161815530000000,1,3],[50161815530000000,1,4],[50161815530000000,1,5],[50161815530000000,1,6],[50161815530000000,1,7]]⟩
def wire : List Int := (([8,1,-21633880653004,31,0,0,0,2875378428117,0,0,1,1,1,2870362246564,0,1,0,5016181553,2,1,1,3536980952857,0,1,0,-661602524740,3,2,1,3531964771304,0,2,2,10032363106,1,-1323205049480,5,2,1,2865346065011,0,1,1,10032363106,7,3,1,4417042166929] ++ ([0,2,5,-4655088305754,3,-2655232186875,15,4,1,4504848194695,0,1,7,-351224111064,23,4,1,3044173428281,0,1,7,5491474954592,31,5,1,3131979456047,0,2,23,-439030138830,15,6864343693240,47,5,1,1677078709882,0,1,15,14138847424065,63,6,1,304209971234,0,2,47,8237212431888] ++ [31,16966616908878,71,4,1,4271066750281,0,1,7,583901666592,79,5,1,4358872778047,0,2,71,-439030138830,15,729877083240,87,5,1,2898198011633,0,2,71,6864343693240,23,729877083240,95,6,1,2986004039399,0,3,87,-526836166596,79,8237212431888,31,875852499888,111,6,1,1531103293234,0,2])) ++ (([79,16966616908878,47,875852499888,127,7,1,158234554586,0,3,111,9610081170536,95,19794386393691,63,1021827916536,130,2,1,3378746398271,0,1,2,316469109172,131,3,1,3373730216718,0,2,130,15048544659,3,474703663758,135,4,1,4258807612343,0,2,131,-3540309582500,7,632938218344,143,5,1,4346613640109] ++ [0,2,135,-439030138830,15,791172772930,151,5,1,2885938873695,0,2,135,6864343693240,23,791172772930,159,6,1,2973744901461,0,3,151,-526836166596,143,8237212431888,31,949407327516,175,6,1,1518844155296,0,2,143,16966616908878,47,949407327516,191,7,1,145975416648,0,3,175,9610081170536,159,19794386393691]) ++ ([63,1107641882102,199,5,1,4112832195695,0,2,135,729877083240,71,791172772930,207,6,1,4200638223461,0,3,199,-526836166596,143,875852499888,79,949407327516,215,6,1,2739963457047,0,3,199,8237212431888,151,875852499888,87,949407327516,223,7,1,2827769484813,0,4,215,-614642194362,207,9610081170536,159,1021827916536] ++ [95,1107641882102,239,7,1,1372868738648,0,3,207,19794386393691,175,1021827916536,111,1107641882102,255,8,1,0,0,4,239,10982949909184,223,22622155878504,191,1167803333184,127,1265876436688])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,130,131,135,143,151,159,175,191,199,207,215,223,239,255],31,255,-21633880653004,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2875378428117,0,19654467178831,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,130,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2870362246564,0,19649450997278,[(0, 5016181553)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨2,3536980952857,0,21649307116157,[(0, -661602524740)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,130,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3531964771304,0,21639274753051,[(2, 10032363106),(1, -1323205049480)],[3,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2865346065011,0,19639418634172,[(1, 10032363106)],[5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4417042166929,0,24294506939926,[(5, -4655088305754),(3, -2655232186875)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4504848194695,0,24651505071239,[(7, -351224111064)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3044173428281,0,18803031985334,[(7, 5491474954592)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3131979456047,0,19242062124164,[(23, -439030138830),(15, 6864343693240)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1677078709882,0,10512657647174,[(15, 14138847424065)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,304209971234,0,2275445215286,[(47, 8237212431888),(31, 16966616908878)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4271066750281,0,27397770357023,[(7, 583901666592)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4358872778047,0,27842574516102,[(71, -439030138830),(15, 729877083240)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2898198011633,0,20533426663783,[(71, 6864343693240),(23, 729877083240)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2986004039399,0,21060262830379,[(87, -526836166596),(79, 8237212431888),(31, 875852499888)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1531103293234,0,10875957607224,[(79, 16966616908878),(47, 875852499888)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,158234554586,0,1265876436688,[(111, 9610081170536),(95, 19794386393691),(63, 1021827916536)],[127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3378746398271,0,23774436215678,[(2, 316469109172)],[130,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨18,3373730216718,0,23759387671019,[(130, 15048544659),(3, 474703663758)],[131,135,143,151,159,175,191,199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4258807612343,0,27299697253519,[(131, -3540309582500),(7, 632938218344)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4346613640109,0,27744501412598,[(135, -439030138830),(15, 791172772930)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2885938873695,0,20435353560279,[(135, 6864343693240),(23, 791172772930)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,2973744901461,0,20962189726875,[(151, -526836166596),(143, 8237212431888),(31, 949407327516)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1518844155296,0,10777884503720,[(143, 16966616908878),(47, 949407327516)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,145975416648,0,1167803333184,[(175, 9610081170536),(159, 19794386393691),(63, 1107641882102)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4112832195695,0,30244726116030,[(135, 729877083240),(71, 791172772930)],[199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4200638223461,0,30777336302875,[(199, -526836166596),(143, 875852499888),(79, 949407327516)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2739963457047,0,22007513684142,[(199, 8237212431888),(151, 875852499888),(87, 949407327516)],[215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,2827769484813,0,22622155878504,[(215, -614642194362),(207, 9610081170536),(159, 1021827916536),(95, 1107641882102)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1372868738648,0,10982949909184,[(207, 19794386393691),(175, 1021827916536),(111, 1107641882102)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 10982949909184),(223, 22622155878504),(191, 1167803333184),(127, 1265876436688)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,130,131,135,143,151,159,175,191,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(30, 216, 847446984454500),(29, 45, -288934126887402),(28, 90, -1521059666747652),(27, 24, -413618504285292),(26, 24, -593281500554214),(25, 9, -220113517053264),(24, 45, 20242990256598),(23, 12, -109843598740617),(22, 24, -442373621948214),(21, 9, -168583997529264),(20, 9, -229932337718652),(19, 6, -151796097747852),(18, 3, -66252078531966),(17, 1, -21979014068572),(16, 36, 8848311140268),(15, 9, -83105012978505),(14, 18, -332137999262808),(13, 6, -112635018053844),(12, 6, -152073236747022),(11, 3, -75070200123642),(10, 9, -27894813488505),(9, 3, -35459035184415),(8, 6, -118947117053022),(7, 3, -60347480259642),(6, 3, -77875577456610),(5, 3, -76821905123418),(4, 1, -21618832108345),(3, 2, -45237520335569),(2, 1, -22295483177744),(1, 1, -21628864471451),(0, 1, -21633880653004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07682

namespace NOTTKernel.R07682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07682

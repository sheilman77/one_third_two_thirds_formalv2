import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014844471880,[],[[34638484628340000,7,2,3],[63159905871800000,4,4,5],[1192931993991000000000,5,3,5],[23221981979050000,7,5,6],[119471114327600000000,25,6,20,157],[21206388400000000,1,0],[21206388400000000,1,1],[21206388400000000,1,2],[21206388400000000,1,3],[21206388400000000,1,4],[21206388400000000,1,5],[21206388400000000,1,6]]⟩
def wire : List Int := (([7,4,-16663281009765,27,0,0,0,2404266758428,0,0,1,1,1,4456017649017,0,1,0,-2051750890589,2,1,1,2448126531063,0,1,0,-43859772635,3,2,1,5077059783742,0,2,2,-5257866505358,1,-1242084269450,5,2,1,129109011906,0,1,1,8653817274222,7,3,1,750151146631] ++ ([0,2,5,-1863126404175,3,12980725911333,9,2,1,5531881485029,0,1,1,-2151727672024,11,3,1,6152923619754,0,2,9,-1863126404175,3,-3227591508036,13,3,1,1204972847918,0,2,9,12980725911333,5,-3227591508036,15,4,1,1871995394118,0,3,13,-2668090184800,11,17123712902544,7,-4487376989948,18,2] ++ [1,1768426422031,0,1,2,1359400218064,19,3,1,4397359674710,0,2,18,-7886799758037,3,2039100327096,23,4,1,70451037599,0,2,19,17307634548444,7,2718800436128,27,4,1,5473223510722,0,2,19,-4303455344048,11,2718800436128,31,5,1,1192295285086,0,3,27,21404641128180,23,-5609221237435,15,3398500545160])) ++ ([47,5,1,749044836519,0,1,15,5614752787995,63,6,1,69344727487,0,2,47,4078200654192,31,6737703345594,67,3,1,5007715056255,0,1,3,208034182461,71,4,1,680806419144,0,2,67,17307634548444,7,277378909948,75,4,1,6083578892267,0,2,67,-4303455344048,11,277378909948,79,5] ++ ([1,1802650666631,0,3,75,21404641128180,71,-5609221237435,15,346723637435,83,4,1,4328014947223,0,2,67,2718800436128,19,277378909948,87,5,1,1106310112,0,3,83,21634543185555,71,3398500545160,23,346723637435,91,5,1,5403878783235,0,3,83,-5379319180060,75,3398500545160,27,346723637435,95,6,1,1122950557599] ++ [0,4,91,25685569353816,87,-6731065484922,79,4078200654192,31,416068364922,111,6,1,679700109032,0,2,79,6737703345594,47,416068364922,127,7,1,0,0,3,111,4757900763224,95,7860653903193,63,485413092409])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127],27,127,-16663281009765,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2404266758428,0,8934052471292,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4456017649017,0,10985803361881,[(0, -2051750890589)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨2,2448126531063,0,11917971897809,[(0, -43859772635)],[2,3,7,11,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,5077059783742,0,17175838403167,[(2, -5257866505358),(1, -1242084269450)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,129109011906,0,2331986087659,[(1, 8653817274222)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,750151146631,0,4195112491834,[(5, -1863126404175),(3, 12980725911333)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5531881485029,0,20491002261129,[(1, -2151727672024)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6152923619754,0,27302079437140,[(9, -1863126404175),(3, -3227591508036)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1204972847918,0,7510276349796,[(9, 12980725911333),(5, -3227591508036)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1871995394118,0,10178366534596,[(13, -2668090184800),(11, 17123712902544),(7, -4487376989948)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1768426422031,0,10897146846113,[(2, 1359400218064)],[18,19,23,27,31,63,83,87,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,4397359674710,0,18783946604150,[(18, -7886799758037),(3, 2039100327096)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,70451037599,0,1476312055706,[(19, 17307634548444),(7, 2718800436128)],[23,31,63,87,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5473223510722,0,28627757566183,[(19, -4303455344048),(11, 2718800436128)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1192295285086,0,7223116438003,[(27, 21404641128180),(23, -5609221237435),(15, 3398500545160)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,749044836519,0,4563613746601,[(15, 5614752787995)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,69344727487,0,485413092409,[(47, 4078200654192),(31, 6737703345594)],[63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5007715056255,0,21835723511875,[(3, 208034182461)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,680806419144,0,4528088963431,[(67, 17307634548444),(7, 277378909948)],[71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6083578892267,0,32900245236998,[(67, -4303455344048),(11, 277378909948)],[75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1802650666631,0,11495604108818,[(75, 21404641128180),(71, -5609221237435),(15, 346723637435)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4328014947223,0,22764131603826,[(67, 2718800436128),(19, 277378909948)],[83,87,91,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,1106310112,0,1129588418271,[(83, 21634543185555),(71, 3398500545160),(23, 346723637435)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5403878783235,0,33546223257009,[(83, -5379319180060),(75, 3398500545160),(27, 346723637435)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1122950557599,0,7860653903193,[(91, 25685569353816),(87, -6731065484922),(79, 4078200654192),(31, 416068364922)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,679700109032,0,4757900763224,[(79, 6737703345594),(47, 416068364922)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 4757900763224),(95, 7860653903193),(63, 485413092409)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(26, 124, 302550067976209),(25, 26, -78244000519787),(24, 70, -299994683092166),(23, 16, -361466173766942),(22, 16, -31897052906439),(21, 5, -96314780616283),(20, 18, -160175012421400),(19, 5, -120388021501079),(18, 5, -33943661931111),(17, 2, -41506055092640),(16, 28, -6754008066624),(15, 8, -42676195238455),(14, 20, -131457484973585),(13, 6, -136939620299690),(12, 6, -28884170837230),(11, 3, -61078463125743),(10, 1, -15347740564336),(9, 8, -87594217542415),(8, 2, -21174839795213),(7, 3, -71107192450187),(6, 1, -20866759572378),(5, 3, -27885012665203),(4, 1, -10061214626132),(3, 2, -41922123457562),(2, 1, -16707140782400),(1, 1, -18715031900354),(0, 1, -16663281009765)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,14,[]⟩,⟨3,12,[]⟩]
def batchB003 : List Choice := [⟨5,80,[1,46,47,48,74,75]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00552

namespace NOTTKernel.R00552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00552

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044500664033,[],[[167494755879700000,4,6,7],[41625262206010000,7,7,8],[208126311030050000000,26,8,20,177],[49445182260000000,1,0],[49445182260000000,1,1],[49445182260000000,1,2],[49445182260000000,1,3],[49445182260000000,1,4],[49445182260000000,1,5],[49445182260000000,1,6],[49445182260000000,1,7],[49445182260000000,1,8]]⟩
def wire : List Int := (([9,1,-34216194357860,32,0,0,0,4207026884632,0,0,1,1,1,4202082366406,0,1,0,4944518226,2,1,1,4202082366406,0,1,0,4944518226,3,2,1,4197137848180,0,2,2,9889036452,1,9889036452,5,2,1,4197137848180,0,1,1,9889036452,7,3,1,5226789222085] ++ ([0,2,5,-3088954121715,3,-3088954121715,11,3,1,4192193329954,0,1,3,14833554678,15,4,1,5221844703859,0,2,11,-4118605495620,7,19778072904,21,3,1,4314129512235,0,1,5,-350974992165,23,4,1,5343780886140,0,2,21,-4118605495620,7,-467966656220,31,5,1,5338836367914,0,2] ++ [23,24722591130,15,-584958320275,47,5,1,5338836367914,0,1,15,-584958320275,63,6,1,5455828031969,0,2,47,-701949984330,31,-701949984330,85,4,1,2512301252932,0,1,21,7207313037212,87,5,1,3541952626837,0,2,85,-5148256869525,23,9009141296515,95,6,1,3537008108611,0,2,87,29667109356])) ++ (([31,10810969555818,127,7,1,3653999772666,0,2,95,-818941648385,63,12612797815121,175,6,1,1689781113474,0,1,47,21894331526640,191,7,1,1806772777529,0,2,175,-818941648385,63,25543386781080,255,8,1,4944518226,0,2,191,14414626074424,127,29192442035520,263,4,1,5221844703859,0,1,7,19778072904] ++ [271,5,1,5216900185633,0,2,263,24722591130,15,24722591130,279,5,1,5338836367914,0,2,263,-584958320275,23,24722591130,287,6,1,5333891849688,0,3,279,29667109356,271,-701949984330,31,29667109356,303,6,1,5333891849688,0,2,271,-701949984330,47,29667109356,319,7,1,5450883513743,0,3]) ++ ([303,-818941648385,287,-818941648385,63,34611627582,343,6,1,3537008108611,0,2,279,10810969555818,87,29667109356,351,7,1,3532063590385,0,3,343,34611627582,287,12612797815121,95,34611627582,383,8,1,3649055254440,0,3,351,-935933312440,319,14414626074424,127,39556145808,431,7,1,1684836595248,0,2,303,25543386781080] ++ [175,34611627582,447,8,1,1801828259303,0,3,431,-935933312440,319,29192442035520,191,39556145808,511,9,1,0,0,3,447,16216454333727,383,32841497289960,255,44500664034])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511],32,511,-34216194357860,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4207026884632,0,30170582890725,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4202082366406,0,30165638372499,[(0, 4944518226)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨2,4202082366406,0,30855675391948,[(0, 4944518226)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4197137848180,0,30845786355496,[(2, 9889036452),(1, 9889036452)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4197137848180,0,30155749336047,[(1, 9889036452)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5226789222085,0,34969336369342,[(5, -3088954121715),(3, -3088954121715)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4192193329954,0,30830952800818,[(3, 14833554678)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5221844703859,0,34949558296438,[(11, -4118605495620),(7, 19778072904)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4314129512235,0,30506724328212,[(5, -350974992165)],[21,23,31,63,85,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5343780886140,0,37456809457040,[(21, -4118605495620),(7, -467966656220)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5338836367914,0,39228970606987,[(23, 24722591130),(15, -584958320275)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5338836367914,0,35534516616713,[(15, -584958320275)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5455828031969,0,40002513519538,[(47, -701949984330),(31, -701949984330)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,2512301252932,0,23299411291000,[(21, 7207313037212)],[85,87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3541952626837,0,28447668160525,[(85, -5148256869525),(23, 9009141296515)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3537008108611,0,28418001051169,[(87, 29667109356),(31, 10810969555818)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3653999772666,0,29236942699554,[(95, -818941648385),(63, 12612797815121)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,1689781113474,0,13640185090073,[(47, 21894331526640)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1806772777529,0,14459126738458,[(175, -818941648385),(63, 25543386781080)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,4944518226,0,44500664034,[(191, 14414626074424),(127, 29192442035520)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5221844703859,0,40146680409167,[(7, 19778072904)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,5216900185633,0,40121957818037,[(263, 24722591130),(15, 24722591130)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5338836367914,0,42751145160920,[(263, -584958320275),(23, 24722591130)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5333891849688,0,44518361792641,[(279, 29667109356),(271, -701949984330),(31, 29667109356)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5333891849688,0,40823907802367,[(271, -701949984330),(47, 29667109356)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5450883513743,0,45408896369247,[(303, -818941648385),(287, -818941648385),(63, 34611627582)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,3537008108611,0,31940175605102,[(279, 10810969555818),(87, 29667109356)],[343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3532063590385,0,31905563977520,[(343, 34611627582),(287, 12612797815121),(95, 34611627582)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3649055254440,0,32841497289960,[(351, -935933312440),(319, 14414626074424),(127, 39556145808)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,1684836595248,0,15280521021287,[(303, 25543386781080),(175, 34611627582)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1801828259303,0,16216454333727,[(431, -935933312440),(319, 29192442035520),(191, 39556145808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 16216454333727),(383, 32841497289960),(255, 44500664034)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(31, 264, 1268432424957320),(30, 88, -1031315107956416),(29, 18, -246487561565080),(28, 129, -3411079021766971),(27, 50, -1342316288085266),(26, 12, -337990759225014),(25, 51, -1984817023288459),(24, 13, -496849637844628),(23, 24, -913783576498112),(22, 7, -265413381186602),(21, 8, -300035705871166),(20, 3, -111811610555979),(19, 47, 45133891698293),(18, 19, -272729834060829),(17, 5, -81875010012402),(16, 28, -773402546649494),(15, 14, -394149002242176),(14, 5, -148402500475918),(13, 1, -27345022758135),(12, 14, -544367530741622),(11, 5, -191346667645602),(10, 9, -343193563315400),(9, 4, -151945786034318),(8, 1, -34552335795347),(7, 5, -188421876044227),(6, 2, -68373054497008),(5, 3, -111870944774691),(4, 1, -34201360803182),(3, 2, -68402721606364),(2, 1, -34211249839634),(1, 1, -34211249839634),(0, 1, -34216194357860)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07185

namespace NOTTKernel.R07185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07185

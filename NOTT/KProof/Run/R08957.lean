import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,127,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013986813258,[],[[49224376253920000,7,7,8],[507756237460800000,6,8],[15540903620000000,1,0],[15540903620000000,1,1],[15540903620000000,1,2],[15540903620000000,1,3],[15540903620000000,1,4],[15540903620000000,1,5],[15540903620000000,1,6],[15540903620000000,1,7],[15540903620000000,1,8]]⟩
def wire : List Int := (([9,7,-51837215563618,28,0,0,0,5091549187865,0,0,1,1,0,5089995097503,0,1,0,1554090362,2,1,0,5089995097503,0,1,0,1554090362,3,2,1,5088441007141,0,2,2,3108180724,1,3108180724,5,2,1,6784126179771,0,1,1,-3388262164536,7,3,1,6782572089409] ++ ([0,2,5,4662271086,3,-5082393246804,11,3,1,5086886916779,0,1,3,4662271086,15,4,1,6781017999047,0,2,11,-6776524329072,7,6216361448,21,3,1,6782572089409,0,1,5,4662271086,23,4,1,6781017999047,0,2,21,6216361448,7,6216361448,31,5,1,6779463908685,0,2] ++ [23,7770451810,15,7770451810,43,4,1,5085332826417,0,1,11,6216361448,47,5,1,6779463908685,0,2,43,-8470655411340,15,7770451810,63,6,1,6777909818323,0,2,47,9324542172,31,9324542172,95,6,1,6777909818323,0,1,31,9324542172,127,7,1,6776355727961,0,2,95,10878632534])) ++ ([63,10878632534,255,8,1,628892140416,0,1,127,49179708700360,261,3,1,6155234039355,0,1,5,1886676421248,263,4,1,6153679948993,0,2,261,6216361448,7,2515568561664,271,5,1,6152125858631,0,2,263,7770451810,15,3144460702080,277,4,1,6153679948993,0,2,261,6216361448,21,2515568561664] ++ ([279,5,1,6152125858631,0,3,277,7770451810,263,7770451810,23,3144460702080,287,6,1,6150571768269,0,3,279,9324542172,271,9324542172,31,3773352842496,303,6,1,6150571768269,0,2,271,9324542172,47,3773352842496,319,7,1,6149017677907,0,3,303,10878632534,287,10878632534,63,4402244982912,351,7] ++ [1,6149017677907,0,2,287,10878632534,95,4402244982912,383,8,1,6147463587545,0,3,351,12432722896,319,12432722896,127,5031137123328,511,9,1,0,0,2,383,55327172287905,255,5660029263744])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511],28,511,-51837215563618,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5091549187865,0,46404826631090,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5089995097503,0,46403272540728,[(0, 1554090362)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩] [⟨2,5089995097503,0,46403272540728,[(0, 1554090362)],[2,3,7,11,15,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,5088441007141,0,46400164360004,[(2, 3108180724),(1, 3108180724)],[3,7,11,15,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6784126179771,0,54878590223154,[(1, -3388262164536)],[5,7,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6782572089409,0,54873927952068,[(5, 4662271086),(3, -5082393246804)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5086886916779,0,46395502088918,[(3, 4662271086)],[11,15,31,43,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6781017999047,0,54867711590620,[(11, -6776524329072),(7, 6216361448)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6782572089409,0,54873927952068,[(5, 4662271086)],[21,23,31,63,95,127,255,277,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6781017999047,0,54867711590620,[(21, 6216361448),(7, 6216361448)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6779463908685,0,54859941138810,[(23, 7770451810),(15, 7770451810)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5085332826417,0,46389285727470,[(11, 6216361448)],[43,47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6779463908685,0,54859941138810,[(43, -8470655411340),(15, 7770451810)],[47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6777909818323,0,54850616596638,[(47, 9324542172),(31, 9324542172)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6777909818323,0,54850616596638,[(31, 9324542172)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,6776355727961,0,54839737964104,[(95, 10878632534),(63, 10878632534)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨16,628892140416,0,5660029263744,[(127, 49179708700360)],[255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,6155234039355,0,55373794998765,[(5, 1886676421248)],[261,263,271,277,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,6153679948993,0,55367578637317,[(261, 6216361448),(7, 2515568561664)],[263,271,279,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6152125858631,0,55359808185507,[(263, 7770451810),(15, 3144460702080)],[271,287,303,319,351,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨20,6153679948993,0,55367578637317,[(261, 6216361448),(21, 2515568561664)],[277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6152125858631,0,55359808185507,[(277, 7770451810),(263, 7770451810),(23, 3144460702080)],[279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6150571768269,0,55350483643335,[(279, 9324542172),(271, 9324542172),(31, 3773352842496)],[287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6150571768269,0,55350483643335,[(271, 9324542172),(47, 3773352842496)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6149017677907,0,55339605010801,[(303, 10878632534),(287, 10878632534),(63, 4402244982912)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6149017677907,0,55339605010801,[(287, 10878632534),(95, 4402244982912)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,6147463587545,0,55327172287905,[(351, 12432722896),(319, 12432722896),(127, 5031137123328)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(383, 55327172287905),(255, 5660029263744)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(27, 147, 223370541375894),(26, 122, -6470431957548926),(25, 37, -1964486553886348),(24, 60, -3205823836564500),(23, 16, -865607183528588),(22, 28, -1494082328960984),(21, 10, -532487288122732),(20, 2, -106034723660138),(19, 9, -485319430359912),(18, 4, -214833479615482),(17, 1, -53337247216544),(16, 25, -197613251793190),(15, 25, -1427105969302190),(14, 9, -510329031482524),(13, 16, -917048903633016),(12, 7, -406785143945696),(11, 2, -103643349319996),(10, 9, -510412952362072),(9, 4, -224243550366292),(8, 1, -55219261366706),(7, 5, -286239336062070),(6, 2, -103655782042892),(5, 3, -169049154445378),(4, 1, -55223923637792),(3, 2, -103665106585064),(2, 1, -51835661473256),(1, 1, -51835661473256),(0, 1, -51837215563618)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,3,[1,2]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08957

namespace NOTTKernel.R08957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,127,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08957

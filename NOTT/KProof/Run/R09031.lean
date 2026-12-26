import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[13399157893000000,3,2,3,2],[49330042105350000,7,5,6],[33983328237650000000,1,8],[1544772396871000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-33977662383836,31,0,0,0,3479140904571,0,0,1,1,0,3481501111311,0,1,0,-2360206740,2,1,0,3469039894470,0,1,0,10101010101,3,2,1,3471400101210,0,2,2,-4720413480,1,20202020202,5,2,1,6095817898840,0,1,1,-5228633575058,7,3,1,6085716888739] ++ ([0,2,5,30303030303,3,-7842950362587,11,3,1,3595290670039,0,1,3,-371671706487,15,4,1,6209607457568,0,2,11,-10457267150116,7,-495562275316,21,3,1,6085716888739,0,1,5,30303030303,23,4,1,6075615878638,0,2,21,40404040404,7,40404040404,31,5,1,6199506447467,0,2] ++ [23,-619452844145,15,50505050505,47,5,1,40404040404,0,1,15,30846017085820,63,6,1,30303030303,0,2,47,60606060606,31,37015220502984,69,3,1,7929176305532,0,1,5,-5500075220076,71,4,1,7919075295431,0,2,69,40404040404,7,-7333433626768,79,5,1,8042965864260,0,2,71,-619452844145])) ++ (([15,-9166792033460,85,4,1,7919075295431,0,2,69,40404040404,21,-7333433626768,87,5,1,7908974285330,0,3,85,50505050505,71,50505050505,23,-9166792033460,95,6,1,8032864854159,0,3,87,-743343412974,79,60606060606,31,-11000150440152,111,6,1,1873762447096,0,2,79,37015220502984,47,-11000150440152,127,7] ++ [1,1863661436995,0,3,111,70707070707,95,43184423920148,63,-12833508846844,151,5,1,6065514868537,0,1,23,50505050505,159,6,1,6189405437366,0,2,151,-743343412974,31,60606060606,191,7,1,20202020202,0,2,159,43184423920148,63,70707070707,215,6,1,7898873275229,0,2,151,-11000150440152,87,60606060606]) ++ ([223,7,1,8022763844058,0,3,215,-867233981803,159,-12833508846844,95,70707070707,255,8,1,1853560426894,0,3,223,49353627337312,191,-14666867253536,127,80808080808,351,7,1,6179304427265,0,1,95,12974922988258,383,8,1,10101010101,0,2,351,49353627337312,127,14828483415152,479,8,1,6169203417164,0,2] ++ [351,80808080808,223,14828483415152,511,9,1,0,0,3,479,55522830754476,383,90909090909,255,16682043842046])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,351,383,479,511],31,511,-33977662383836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3479140904571,0,22168948545661,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3481501111311,0,22183769969242,[(0, -2360206740)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] [⟨2,3469039894470,0,22158847535560,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3471400101210,0,22163567949040,[(2, -4720413480),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6095817898840,0,32527247560630,[(1, -5228633575058)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6085716888739,0,32496944530327,[(5, 30303030303),(3, -7842950362587)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3595290670039,0,22535239655527,[(3, -371671706487)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6209607457568,0,32992506805643,[(11, -10457267150116),(7, -495562275316)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6085716888739,0,38522055358460,[(5, 30303030303)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6075615878638,0,38481651318056,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6199506447467,0,39101104162201,[(23, -619452844145),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,2146489719823,[(15, 30846017085820)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,2085883659217,[(47, 60606060606),(31, 37015220502984)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7929176305532,0,51426271276011,[(5, -5500075220076)],[69,71,79,85,87,95,111,127,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7919075295431,0,51385867235607,[(69, 40404040404),(7, -7333433626768)],[71,79,87,95,111,127,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,8042965864260,0,52005320079752,[(71, -619452844145),(15, -9166792033460)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7919075295431,0,57410978063740,[(69, 40404040404),(21, -7333433626768)],[85,87,95,127,215,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7908974285330,0,57360473013235,[(85, 50505050505),(71, 50505050505),(23, -9166792033460)],[87,95,127,215,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8032864854159,0,58103816426209,[(87, -743343412974),(79, 60606060606),(31, -11000150440152)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1873762447096,0,14990099576768,[(79, 37015220502984),(47, -11000150440152)],[111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1863661436995,0,14919392506061,[(111, 70707070707),(95, 43184423920148),(63, -12833508846844)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6065514868537,0,44456257095684,[(23, 50505050505)],[151,159,191,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,6189405437366,0,45199600508658,[(151, -743343412974),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,20202020202,0,2015176588510,[(159, 43184423920148),(63, 70707070707)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,7898873275229,0,65168437197555,[(151, -11000150440152),(87, 60606060606)],[215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,8022763844058,0,66035671179358,[(215, -867233981803),(159, -12833508846844),(95, 70707070707)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1853560426894,0,16682043842046,[(223, 49353627337312),(191, -14666867253536),(127, 80808080808)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,6179304427265,0,49444536428221,[(95, 12974922988258)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,10101010101,0,90909090909,[(351, 49353627337312),(127, 14828483415152)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,6169203417164,0,55522830754476,[(351, 80808080808),(223, 14828483415152)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 55522830754476),(383, 90909090909),(255, 16682043842046)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(30, 305, 3009406675307536),(29, 83, -3050194062557215),(28, 84, 440262626209076),(27, 28, -1050975000981280),(26, 138, -1298815254804537),(25, 55, -2817048275671919),(24, 14, -683827943718065),(23, 27, -83677309861662),(22, 13, -541950394526932),(21, 4, -161611072989789),(20, 56, -721059009502892),(19, 14, -233156484462062),(18, 28, -1414272844652504),(17, 10, -478822329573728),(16, 2, -91180114107405),(15, 9, -451649779102421),(14, 4, -189464984443704),(13, 1, -44708731385710),(12, 14, -104114325286552),(11, 5, -59642937685737),(10, 9, -377911402430701),(9, 4, -161813093191809),(8, 1, -39178353135331),(7, 5, -213873023114837),(6, 2, -68675445770563),(5, 3, -122796356218094),(4, 1, -39208656165634),(3, 2, -67932102357589),(2, 1, -33967561373735),(1, 1, -33980022590576),(0, 1, -33977662383836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩]
def batchB005 : List Choice := [⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09031

namespace NOTTKernel.R09031
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09031

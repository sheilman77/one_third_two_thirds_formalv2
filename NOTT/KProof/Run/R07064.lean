import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025001609481,[],[[124444087975300000,4,6,7],[41716646196300000,7,7,8],[229194725030850000000,26,8,20,177],[27779566090000000,1,0],[27779566090000000,1,1],[27779566090000000,1,2],[27779566090000000,1,3],[27779566090000000,1,4],[27779566090000000,1,5],[27779566090000000,1,6],[27779566090000000,1,7],[27779566090000000,1,8]]⟩
def wire : List Int := (([9,1,-38852723450619,26,0,0,0,4608896110095,0,0,1,1,1,4606118153486,0,1,0,2777956609,2,1,1,4606118153486,0,1,0,2777956609,3,2,1,4603340196877,0,2,2,5555913218,1,5555913218,5,2,1,4603340196877,0,1,1,5555913218,7,3,1,4600562240268] ++ ([0,2,5,8333869827,3,8333869827,11,3,1,4600562240268,0,1,3,8333869827,15,4,1,5634651524869,0,2,11,-4136357138404,7,-4136357138404,21,3,1,4600562240268,0,1,5,8333869827,23,4,1,4597784283659,0,2,21,11111826436,7,11111826436,31,5,1,5722468864307,0,2] ++ [23,-5623422903240,15,-439086697190,43,4,1,4597784283659,0,1,11,11111826436,47,5,1,5631873568260,0,2,43,-5170446423005,15,13889783045,63,6,1,5810286203745,0,2,47,-1070475812910,31,-526904036628,95,6,1,4384654731899,0,1,31,8026884794448,127,7,1,4472472071337,0,2,95,-614721376066])) ++ ([63,9364698926856,191,7,1,1752821970004,0,1,63,28402249636187,255,8,1,415007837596,0,2,191,10702513059264,127,32459713869928,271,5,1,5219643687273,0,1,15,2075039187980,287,6,1,5307461026711,0,2,271,-526904036628,31,2490047025576,303,6,1,5216865730664,0,2,271,16667739654,47,2490047025576] ++ ([319,7,1,5395278366149,0,3,303,-1248888448395,287,-614721376066,63,2905054863172,351,7,1,3969646894303,0,2,287,9364698926856,95,2905054863172,383,8,1,4057464233741,0,3,351,-702538715504,319,10702513059264,127,3320062700768,447,8,1,1337814132408,0,2,319,32459713869928,191,3320062700768,511,9,1,0] ++ [0,3,447,12040327191672,383,36517178103669,255,3735070538364])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511],26,511,-38852723450619,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4608896110095,0,36626690563990,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4606118153486,0,36623912607381,[(0, 2777956609)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨2,4606118153486,0,36623912607381,[(0, 2777956609)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4603340196877,0,36618356694163,[(2, 5555913218),(1, 5555913218)],[3,7,11,15,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4603340196877,0,36708951990210,[(1, 5555913218)],[5,7,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4600562240268,0,36700618120383,[(5, 8333869827),(3, 8333869827)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4600562240268,0,36610022824336,[(3, 8333869827)],[11,15,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5634651524869,0,41783247203950,[(11, -4136357138404),(7, -4136357138404)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4600562240268,0,36700618120383,[(5, 8333869827)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4597784283659,0,36689506293947,[(21, 11111826436),(7, 11111826436)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5722468864307,0,42312929197187,[(23, -5623422903240),(15, -439086697190)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,4597784283659,0,36598910997900,[(11, 11111826436)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,5631873568260,0,41769357420905,[(43, -5170446423005),(15, 13889783045)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5810286203745,0,42839833233815,[(47, -1070475812910),(31, -526904036628)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4384654731899,0,35580063032226,[(31, 8026884794448)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,4472472071337,0,36194784408292,[(95, -614721376066),(63, 9364698926856)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1752821970004,0,14437583597628,[(63, 28402249636187)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,415007837596,0,3735070538364,[(191, 10702513059264),(127, 32459713869928)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,5219643687273,0,43267820352859,[(15, 2075039187980)],[271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5307461026711,0,43885319685534,[(271, -526904036628),(31, 2490047025576)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5216865730664,0,43251152613205,[(271, 16667739654),(47, 2490047025576)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5395278366149,0,44500041061600,[(303, -1248888448395),(287, -614721376066),(63, 2905054863172)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3969646894303,0,35814639388165,[(287, 9364698926856),(95, 2905054863172)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4057464233741,0,36517178103669,[(351, -702538715504),(319, 10702513059264),(127, 3320062700768)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1337814132408,0,12040327191672,[(319, 32459713869928),(191, 3320062700768)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 12040327191672),(383, 36517178103669),(255, 3735070538364)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 189, 508793592351409),(24, 58, -595305085127921),(23, 90, -2873047303926297),(22, 23, -744919653133079),(21, 42, -1756300237205596),(20, 12, -489756596376331),(19, 14, -579561930143772),(18, 5, -204486868306945),(17, 41, -160876917114483),(16, 16, -255433833671589),(15, 25, -888176139139318),(14, 9, -322609001733839),(13, 16, -709869827850581),(12, 7, -302783395946688),(11, 2, -77649887769058),(10, 9, -394850964883871),(9, 4, -155299775538116),(8, 1, -38836055710965),(7, 5, -214862064246845),(6, 2, -77672111421930),(5, 3, -116508167132895),(4, 1, -38844389580792),(3, 2, -77688779161584),(2, 1, -38849945494010),(1, 1, -38849945494010),(0, 1, -38852723450619)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07064

namespace NOTTKernel.R07064
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07064

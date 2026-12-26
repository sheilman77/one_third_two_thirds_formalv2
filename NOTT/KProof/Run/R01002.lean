import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013425066936,[],[[260896097680600000,4,1,2],[19175863179500000,3,3,4,3],[34240905435260000,7,4,5],[1166228871067000000000,5,5,7],[17554965217350000,25,6,20000,159707],[112893083622950000000,25,7,20,173],[16781333670000000,1,0],[16781333670000000,1,1],[16781333670000000,1,2],[16781333670000000,1,3],[16781333670000000,1,4],[16781333670000000,1,5],[16781333670000000,1,6],[16781333670000000,1,7]]⟩
def wire : List Int := (([8,4,-20172783898740,23,0,0,0,2812318402850,0,0,1,1,1,3018406181352,0,1,0,-206087778502,2,1,1,11746933566,0,1,0,2800571469284,3,2,1,217834712068,0,2,2,-412175557004,1,5601142938568,5,2,1,7453043241341,0,1,1,-8869274119978,7,3,1,4652471772057] ++ [0,2,5,8401714407852,3,-13303911179967,9,2,1,2807135863434,0,1,1,422540635836,11,3,1,6564394150,0,2,9,8401714407852,3,633810953754,13,3,1,7241772923423,0,2,9,-13303911179967,5,633810953754,15,4,1,4441201454139,0,3,13,11202285877136,11,-17738548239956,7,845081271672,23,4]) ++ ([1,567404022366,0,1,7,16340270998764,31,5,1,356133704448,0,2,23,1056351589590,15,20425338748455,37,3,1,8542997909366,0,1,5,-3269864004075,39,4,1,5742426440082,0,2,37,11202285877136,7,-4359818672100,45,4,1,8331727591448,0,2,37,845081271672,13,-4359818672100,47,5,1,5531156122164] ++ ([0,3,45,14002857346420,39,1056351589590,15,-5449773340125,55,5,1,1657358690391,0,2,39,20425338748455,23,-5449773340125,63,6,1,1446088372473,0,3,55,1267621907508,47,24510406498146,31,-6539728008150,95,6,1,3356266734,0,1,31,2116664626284,127,7,1,1093310934759,0,2,95,-7629682676175,63,2469442063998] ++ [183,6,1,564047755632,0,1,55,6559865608554,191,7,1,352777437714,0,2,183,1478892225426,63,7653176543313,255,8,1,0,0,2,191,2822219501712,127,8746487478072])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255],23,255,-20172783898740,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2812318402850,0,8942466802714,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩] [⟨1,3018406181352,0,12155213829002,[(0, -206087778502)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,11746933566,0,6141895333430,[(0, 2800571469284)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,217834712068,0,6554070890434,[(2, -412175557004),(1, 5601142938568)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7453043241341,0,29031806424387,[(1, -8869274119978)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4652471772057,0,20630092016535,[(5, 8401714407852),(3, -13303911179967)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2807135863434,0,14321974344532,[(1, 422540635836)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6564394150,0,5920259936680,[(9, 8401714407852),(3, 633810953754)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7241772923423,0,34861094053772,[(9, -13303911179967),(5, 633810953754)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4441201454139,0,23658808176636,[(13, 11202285877136),(11, -17738548239956),(7, 845081271672)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,567404022366,0,4289821017771,[(7, 16340270998764)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,356133704448,0,3233469428181,[(23, 1056351589590),(15, 20425338748455)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8542997909366,0,42488601961283,[(5, -3269864004075)],[37,39,45,47,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,5742426440082,0,31286316084147,[(37, 11202285877136),(7, -4359818672100)],[39,47,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,8331727591448,0,48988659889591,[(37, 845081271672),(13, -4359818672100)],[45,47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5531156122164,0,34985802543171,[(45, 14002857346420),(39, 1056351589590),(15, -5449773340125)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1657358690391,0,10860977335692,[(39, 20425338748455),(23, -5449773340125)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1446088372473,0,10475396045025,[(55, 1267621907508),(47, 24510406498146),(31, -6539728008150)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,3356266734,0,1116804801897,[(31, 2116664626284)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1093310934759,0,8746487478072,[(95, -7629682676175),(63, 2469442063998)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,564047755632,0,4301111727138,[(55, 6559865608554)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,352777437714,0,2822219501712,[(183, 1478892225426),(63, 7653176543313)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2822219501712),(127, 8746487478072)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(22, 84, 109991793921129),(21, 40, -51190043017644),(20, 7, -34136013659716),(19, 44, -336552392164875),(18, 11, -54156369973645),(17, 33, -279961100865239),(16, 7, -80055072919594),(15, 15, -427058789817972),(14, 3, -102267142938662),(13, 4, -114411550414895),(12, 1, -32518009801295),(11, 11, -77439680862769),(10, 3, -30995557478144),(9, 8, -213015888141035),(8, 2, -61874577064839),(7, 3, -42849111451180),(6, 1, -19956331041406),(5, 3, -80016370474436),(4, 1, -29248145797220),(3, 2, -32562116725134),(2, 1, -17372212429456),(1, 1, -20378871677242),(0, 1, -20172783898740)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩]
def batchB001 : List Choice := [⟨2,98,[]⟩]
def batchB002 : List Choice := [⟨3,41,[]⟩,⟨5,7,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,13,[]⟩,⟨13,4,[]⟩]
def batchB008 : List Choice := [⟨15,5,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 605652631935844945421841533438745697802311700598723042898276989022368994504135412845605518121480783678839148119905226747300552697507897665899184900544082194212898337950829791585135024662880220643878759292714263695650072108533812633103493186716419842594153962543822680347562416007795684561611494573392907902664769022234314701742987161276731025715697957781307296797307493833726772697697966254938786853282172910526146376634841330987235871683329869189184039440344345262357360798183341585141409964654844015927512021964331118714370764590859428099593697607702)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 32496777569556269050410274975779720047909571560752089818017123622299087585792072643808742570697869321097650764285958938480148467863786418541078191717992021261336894678775295833934952711032559764566722555926)] 1 95),(Sparse.frame 127 [(4503599627370496, 16, 605652631935844945421841533438745697802311700598723042898276989022368994504135412845605518121480783678839148119905226747300552697507897665899184900544082194212898337950829791585135024662880220643878759292714263695650072108533812633103493186716419842594153962543822680347562416007795684561611494573392907902664769022234314701742987161276731025715697957781307296797307493833726772697697966254938786853282172910526146376634841330987235871683329869189184039440344345262357360798183341585141409964654844015927512021964331118714370764590859428099593697607702)] 1 95)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R01002

namespace NOTTKernel.R01002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01002

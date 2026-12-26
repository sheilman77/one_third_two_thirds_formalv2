import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,13,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002757627752,[],[[686971911597700000,0,2,3],[148867950072000000,0,4,5],[125075910480900000,0,5,6],[3911869819630000000,1,7],[3447034690000000,1,0],[3447034690000000,1,1],[3447034690000000,1,2],[3447034690000000,1,3],[3447034690000000,1,4],[3447034690000000,1,5],[3447034690000000,1,6]]⟩
def wire : List Int := (([8,2,-6881019367000,25,0,0,0,393599906246,0,0,1,1,0,393255202777,0,1,0,344703469,2,1,1,393255202777,0,1,0,344703469,3,2,1,392910499308,0,2,2,689406938,1,689406938,5,2,1,392910499308,0,1,1,689406938,7,3,1,392565795839] ++ ([0,2,5,1034110407,3,1034110407,9,2,1,392910499308,0,1,1,6870408522915,11,3,1,392565795839,0,2,9,1034110407,3,6870753226384,13,3,1,392565795839,0,2,9,1034110407,5,1034110407,15,4,1,392221092370,0,3,13,1378813876,11,1378813876,7,1378813876,19,3] ++ [1,392565795839,0,1,3,1034110407,23,4,1,392221092370,0,2,19,1378813876,7,1378813876,27,4,1,392221092370,0,2,19,6871097929853,11,1378813876,31,5,1,391876388901,0,3,27,1723517345,23,1723517345,15,1723517345,39,4,1,392221092370,0,1,7,1490058314596,47,5])) ++ ([1,391876388901,0,2,39,1723517345,15,1490403018065,55,5,1,391876388901,0,2,39,1723517345,23,1723517345,63,6,1,391531685432,0,3,55,2068220814,47,2068220814,31,2068220814,77,4,1,392221092370,0,1,13,1252137918685,79,5,1,391876388901,0,2,77,1723517345,15,1252482622154] ++ ([95,6,1,391531685432,0,2,79,2068220814,31,1252827325623,111,6,1,391531685432,0,2,79,1490747721534,47,2068220814,127,7,1,391186981963,0,3,111,2412924283,95,2412924283,63,2412924283,223,7,1,344703469,0,1,95,2738308873741,255,8,1,0,0,2,223,2757627752] ++ [127,3129495855704])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,223,255],25,255,-6881019367000,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,393599906246,0,3139147552836,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,223,255]⟩] [⟨1,393255202777,0,3138802849367,[(0, 344703469)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,393255202777,0,3138802849367,[(0, 344703469)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,392910499308,0,3138113442429,[(2, 689406938),(1, 689406938)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,392910499308,0,3138113442429,[(1, 689406938)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,392565795839,0,3137079332022,[(5, 1034110407),(3, 1034110407)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,392910499308,0,3138113442429,[(1, 6870408522915)],[9,11,13,15,27,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,392565795839,0,3137079332022,[(9, 1034110407),(3, 6870753226384)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,392565795839,0,3137079332022,[(9, 1034110407),(5, 1034110407)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,392221092370,0,3135700518146,[(13, 1378813876),(11, 1378813876),(7, 1378813876)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,392565795839,0,3137079332022,[(3, 1034110407)],[19,23,27,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,392221092370,0,3135700518146,[(19, 1378813876),(7, 1378813876)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,392221092370,0,3135700518146,[(19, 6871097929853),(11, 1378813876)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,391876388901,0,3133977000801,[(27, 1723517345),(23, 1723517345),(15, 1723517345)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,392221092370,0,3135700518146,[(7, 1490058314596)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,391876388901,0,3133977000801,[(39, 1723517345),(15, 1490403018065)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,391876388901,0,3133977000801,[(39, 1723517345),(23, 1723517345)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,391531685432,0,3131908779987,[(55, 2068220814),(47, 2068220814),(31, 2068220814)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,392221092370,0,2744858239652,[(13, 1252137918685)],[77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,391876388901,0,2743134722307,[(77, 1723517345),(15, 1252482622154)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,391531685432,0,2741066501493,[(79, 2068220814),(31, 1252827325623)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,391531685432,0,3131908779987,[(79, 1490747721534),(47, 2068220814)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,391186981963,0,3129495855704,[(111, 2412924283),(95, 2412924283),(63, 2412924283)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,344703469,0,2757627752,[(95, 2738308873741)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 2757627752),(127, 3129495855704)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 114, 40622868628916),(23, 28, 15404114386850),(22, 86, -243995102925534),(21, 21, -38752059870168),(20, 28, -61268534077898),(19, 10, -21902301521675),(18, 2, -4383907339025),(17, 37, -144182020465806),(16, 8, -50540752017560),(15, 11, -31779985992787),(14, 3, -16166678494770),(13, 18, -61937806625577),(12, 5, -39266081665),(11, 5, -34387861661550),(10, 2, -13757902292372),(9, 8, -27541702194572),(8, 2, -6888183176395),(7, 3, -27696090627),(6, 1, -10266140616),(5, 3, -20636853438558),(4, 1, -6879985256593),(3, 2, -13759970513186),(2, 1, -6880674663531),(1, 1, -6880674663531),(0, 1, -6881019367000)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,64,[]⟩,⟨7,26,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨19,18,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,8,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R02755

namespace NOTTKernel.R02755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,13,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02755

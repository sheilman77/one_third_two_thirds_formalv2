import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003985440384,[],[[213946367547500000,0,3,4],[316471878391900000,0,4,5],[442671553630800000,0,5,6],[2696001843460000000,1,7],[4981800480000000,1,0],[4981800480000000,1,1],[4981800480000000,1,2],[4981800480000000,1,3],[4981800480000000,1,4],[4981800480000000,1,5],[4981800480000000,1,6]]⟩
def wire : List Int := (([8,7,-5789350112050,22,0,0,0,273087444682,0,0,1,1,0,272589264634,0,1,0,498180048,2,1,0,272589264634,0,1,0,498180048,3,2,1,272091084586,0,2,2,996360096,1,996360096,5,2,1,272091084586,0,1,1,996360096,7,3,1,271592904538] ++ [0,2,5,1494540144,3,1494540144,11,3,1,271592904538,0,1,3,1494540144,15,4,1,271094724490,0,2,11,1992720192,7,1992720192,21,3,1,271592904538,0,1,5,2140958215619,23,4,1,271094724490,0,2,21,1992720192,7,2141456395667,31,5,1,270596544442,0,2]) ++ ([23,2490900240,15,2490900240,39,4,1,271094724490,0,1,7,3166711504111,47,5,1,270596544442,0,2,39,2490900240,15,3167209684159,55,5,1,270596544442,0,2,39,2141954575715,23,2490900240,63,6,1,270098364394,0,3,55,2989080288,47,2989080288,31,2989080288,75,4,1,271094724490] ++ ([0,1,11,4428708256500,79,5,1,270596544442,0,2,75,2490900240,15,4429206436548,95,6,1,270098364394,0,2,79,2989080288,31,4429704616596,111,6,1,270098364394,0,2,79,3167707864207,47,2989080288,127,7,1,269600184346,0,3,111,3487260336,95,3487260336,63,3487260336,223,7] ++ [1,498180048,0,1,95,1887201290422,255,8,1,0,0,2,223,3985440384,127,2156801474768])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255],22,255,-5789350112050,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,273087444682,0,2170750516112,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] [⟨1,272589264634,0,2170252336064,[(0, 498180048)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,272589264634,0,2170252336064,[(0, 498180048)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,272091084586,0,2169255975968,[(2, 996360096),(1, 996360096)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,272091084586,0,2169255975968,[(1, 996360096)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,271592904538,0,2167761435824,[(5, 1494540144),(3, 1494540144)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,271592904538,0,2167761435824,[(3, 1494540144)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,271094724490,0,2165768715632,[(11, 1992720192),(7, 1992720192)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,271592904538,0,2167761435824,[(5, 2140958215619)],[21,23,31,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,271094724490,0,2165768715632,[(21, 1992720192),(7, 2141456395667)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,270596544442,0,2163277815392,[(23, 2490900240),(15, 2490900240)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,271094724490,0,2165768715632,[(7, 3166711504111)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,270596544442,0,2163277815392,[(39, 2490900240),(15, 3167209684159)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,270596544442,0,2163277815392,[(39, 2141954575715),(23, 2490900240)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,270098364394,0,2160288735104,[(55, 2989080288),(47, 2989080288),(31, 2989080288)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,271094724490,0,1896666711334,[(11, 4428708256500)],[75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,270596544442,0,1894175811094,[(75, 2490900240),(15, 4429206436548)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,270098364394,0,1891186730806,[(79, 2989080288),(31, 4429704616596)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,270098364394,0,2160288735104,[(79, 3167707864207),(47, 2989080288)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,269600184346,0,2156801474768,[(111, 3487260336),(95, 3487260336),(63, 3487260336)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,498180048,0,3985440384,[(95, 1887201290422)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 3985440384),(127, 2156801474768)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 71, 34348200751565),(20, 16, 17118310632908),(19, 55, -101457958039727),(18, 15, -8225534452689),(17, 16, -13076910013844),(16, 7, -9486133125154),(15, 2, -2715305550524),(14, 24, -80347312891674),(13, 7, -16002739799228),(12, 8, -20937269019288),(11, 3, -7858948582953),(10, 9, -43479042000070),(9, 4, -14579618544380),(8, 1, -3646897356287),(7, 5, -28921841557850),(6, 2, -11572722063524),(5, 3, -17359083095286),(4, 1, -5787855571906),(3, 2, -11575711143812),(2, 1, -5788851932002),(1, 1, -5788851932002),(0, 1, -5789350112050)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,81,[]⟩]
def batchB001 : List Choice := [⟨5,57,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,12,[]⟩,⟨21,21,[]⟩,⟨23,15,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩]
def batchB010 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R08473

namespace NOTTKernel.R08473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08473

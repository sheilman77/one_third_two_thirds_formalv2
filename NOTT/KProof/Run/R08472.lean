import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004149146793,[],[[210837382965300000,0,3,4],[356892695448000000,0,4,5],[404859217915600000,0,5,6],[1030347395100000,4,5,6],[2643222061100000000,1,7],[5186433490000000,1,0],[5186433490000000,1,1],[5186433490000000,1,2],[5186433490000000,1,3],[5186433490000000,1,4],[5186433490000000,1,5],[5186433490000000,1,6]]⟩
def wire : List Int := (([8,7,-5735038818479,24,0,0,0,267952709551,0,0,1,1,0,267434066202,0,1,0,518643349,2,1,0,267434066202,0,1,0,518643349,3,2,1,266915422853,0,2,2,1037286698,1,1037286698,5,2,1,266915422853,0,1,1,1037286698,7,3,1,267146872408] ++ [0,2,5,-694348665,3,-694348665,11,3,1,267146872408,0,1,3,-694348665,15,4,1,267378321963,0,2,11,-925798220,7,-925798220,21,3,1,266396779504,0,1,5,2109929759700,23,4,1,266628229059,0,2,21,-925798220,7,2110448403049,31,5,1,266859678614,0,2]) ++ ([23,-1157247775,15,2593216745,39,4,1,255574662205,0,1,7,3615215795292,47,5,1,255806111760,0,2,39,-1157247775,15,3626788005495,55,5,1,255056018856,0,2,39,2110967046398,23,57861051015,63,6,1,255287468411,0,3,55,-1388697330,47,3111860094,31,69433261218,75,4,1,276181610107] ++ ([0,1,11,4012453228360,79,5,1,276413059662,0,2,75,-1157247775,15,4003418490661,95,6,1,275894416313,0,2,79,3111860094,31,3994383752962,111,6,1,264840849459,0,2,79,3638360215698,47,-54208426194,127,7,1,264322206110,0,3,111,3630503443,95,81005471421,63,-63243163893,207,6] ++ [1,12090853552,0,1,79,1585933236660,223,7,1,11572210203,0,2,207,3630503443,95,1850255442770,239,7,1,518643349,0,2,207,3649932425901,111,1850255442770,255,8,1,0,0,3,239,4149146792,223,92577681624,127,2114577648880])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255],24,255,-5735038818479,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,267952709551,0,2123296746112,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,267434066202,0,2122778102763,[(0, 518643349)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,267434066202,0,2122778102763,[(0, 518643349)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,266915422853,0,2121740816065,[(2, 1037286698),(1, 1037286698)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,266915422853,0,2121740816065,[(1, 1037286698)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,267146872408,0,2122435164730,[(5, -694348665),(3, -694348665)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,267146872408,0,2122435164730,[(3, -694348665)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,267378321963,0,2123360962950,[(11, -925798220),(7, -925798220)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,266396779504,0,2106881040452,[(5, 2109929759700)],[21,23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,266628229059,0,2107806838672,[(21, -925798220),(7, 2110448403049)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,266859678614,0,2120767746205,[(23, -1157247775),(15, 2593216745)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,255574662205,0,1799038915593,[(7, 3615215795292)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,255806111760,0,1800196163368,[(39, -1157247775),(15, 3626788005495)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,255056018856,0,2049945787657,[(39, 2110967046398),(23, 57861051015)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,255287468411,0,2051334484987,[(55, -1388697330),(47, 3111860094),(31, 69433261218)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,276181610107,0,1680984173952,[(11, 4012453228360)],[75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,276413059662,0,1682141421727,[(75, -1157247775),(15, 4003418490661)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,275894416313,0,1942833124394,[(79, 3111860094),(31, 3994383752962)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,264840849459,0,1854404589562,[(79, 3638360215698),(47, -54208426194)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,264322206110,0,2114577648880,[(111, 3630503443),(95, 81005471421),(63, -63243163893)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,12090853552,0,96208185067,[(79, 1585933236660)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,11572210203,0,92577681624,[(207, 3630503443),(95, 1850255442770)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,518643349,0,4149146792,[(207, 3649932425901),(111, 1850255442770)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 4149146792),(223, 92577681624),(127, 2114577648880)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 100, 79035587424548),(22, 22, 48329443689353),(21, 23, 9331056076693),(20, 7, -1002652579684),(19, 55, -97147250936674),(18, 15, -3971262353820),(17, 16, -19295791952044),(16, 7, -12104185236304),(15, 2, -3443448017474),(14, 24, -73712905791759),(13, 7, -14288204411257),(12, 8, -16901931217850),(11, 3, -6356884325415),(10, 9, -43162843513056),(9, 4, -14495665429096),(8, 1, -3623553128732),(7, 5, -28675515176585),(6, 2, -11468354474194),(5, 3, -17202531711291),(4, 1, -5733482888432),(3, 2, -11466965776864),(2, 1, -5734520175130),(1, 1, -5734520175130),(0, 1, -5735038818479)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,77,[]⟩]
def batchB001 : List Choice := [⟨5,61,[]⟩,⟨7,30,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,12,[]⟩,⟨21,21,[]⟩,⟨23,15,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩]
def batchB011 : List Choice := [⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,1,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB011))
end NOTTKernel.R08472

namespace NOTTKernel.R08472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08472

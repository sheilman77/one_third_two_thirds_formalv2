import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025165424248,[],[[14845072838500000,4,5,6],[4851549271615000,12,4,6],[250000000000000000000,25,7,20,173],[31456780310000000,1,0],[31456780310000000,1,1],[31456780310000000,1,2],[31456780310000000,1,3],[31456780310000000,1,4],[31456780310000000,1,5],[31456780310000000,1,6],[31456780310000000,1,7]]⟩
def wire : List Int := (([8,4,-36719312771804,22,0,0,0,5025165424246,0,0,1,1,1,5022019746215,0,1,0,3145678031,2,1,1,5022019746215,0,1,0,3145678031,3,2,1,5018874068184,0,2,2,6291356062,1,6291356062,5,2,1,5018874068184,0,1,1,6291356062,7,3,1,5026535603180] ++ [0,2,5,-22984604988,3,-22984604988,9,2,1,5018874068184,0,1,1,6291356062,11,3,1,5026535603180,0,2,9,-22984604988,3,-22984604988,13,3,1,5015728390153,0,2,9,9437034093,5,9437034093,15,4,1,5034197138176,0,3,13,-73874992092,11,-30646139984,7,-30646139984,23,4]) ++ ([1,171840653534,0,1,7,19418779798584,31,5,1,179502188530,0,2,23,-38307674980,15,24273474748230,39,4,1,4864131983738,0,1,7,649614477768,47,5,1,4871793518734,0,2,39,-38307674980,15,812018097210,55,5,1,9437034092,0,2,39,24273474748230,23,812018097210,63,6,1,17098569088] ++ ([0,3,55,-45969209976,47,29128169697876,31,974421716652,75,4,1,10012582712123,0,1,11,-19944188435772,79,5,1,10020244247119,0,2,75,-38307674980,15,-24930235544715,95,6,1,5165549297473,0,2,79,29128169697876,31,-29916282653658,111,6,1,9857840627677,0,2,79,974421716652,47,-29916282653658,127,7] ++ [1,5003145678031,0,3,111,33982864647522,95,1136825336094,63,-34902329762601,255,8,1,0,0,1,127,40025165424248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255],22,255,-36719312771804,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5025165424246,0,25294116776570,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨1,5022019746215,0,25290971098539,[(0, 3145678031)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,5022019746215,0,25290971098539,[(0, 3145678031)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,5018874068184,0,25284679742477,[(2, 6291356062),(1, 6291356062)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5018874068184,0,25284679742477,[(1, 6291356062)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5026535603180,0,25307664347465,[(5, -22984604988),(3, -22984604988)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5018874068184,0,30306294168530,[(1, 6291356062)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5026535603180,0,30340085986545,[(9, -22984604988),(3, -22984604988)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5015728390153,0,30296857134437,[(9, 9437034093),(5, 9437034093)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5034197138176,0,30370732126529,[(13, -73874992092),(11, -30646139984),(7, -30646139984)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,171840653534,0,5888884548881,[(7, 19418779798584)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,179502188530,0,6097257378299,[(23, -38307674980),(15, 24273474748230)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4864131983738,0,29350341199901,[(7, 649614477768)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,4871793518734,0,34251005359523,[(39, -38307674980),(15, 812018097210)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9437034092,0,5076866451671,[(39, 24273474748230),(23, 812018097210)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,17098569088,0,5122835661647,[(55, -45969209976),(47, 29128169697876),(31, 974421716652)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,10012582712123,0,70251852783238,[(11, -19944188435772)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,10020244247119,0,70290160458218,[(75, -38307674980),(15, -24930235544715)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5165549297473,0,41161990760342,[(79, 29128169697876),(31, -29916282653658)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9857840627677,0,74008030071770,[(79, 974421716652),(47, -29916282653658)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5003145678031,0,40025165424248,[(111, 33982864647522),(95, 1136825336094),(63, -34902329762601)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 40025165424248)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 72, 172637663432796),(20, 72, -2709174247113060),(19, 22, -1378076272442228),(18, 22, -824385895478156),(17, 11, -663717620005591),(16, 3, -170031146335413),(15, 28, -302080025479400),(14, 6, -84935500690818),(13, 11, -395998182129571),(12, 3, -108249737594793),(11, 11, -151999032958963),(10, 3, -51942241632345),(9, 8, -294129666287518),(8, 2, -73400877407236),(7, 3, -110198581028097),(6, 1, -36709875737711),(5, 3, -110198581028097),(4, 1, -36709875737711),(3, 2, -73419751475422),(2, 1, -36716167093773),(1, 1, -36716167093773),(0, 1, -36719312771804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def batchB001 : List Choice := [⟨2,70,[]⟩]
def batchB002 : List Choice := [⟨3,49,[]⟩]
def batchB003 : List Choice := [⟨5,49,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R01058

namespace NOTTKernel.R01058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01058

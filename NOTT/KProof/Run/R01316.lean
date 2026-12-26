import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008795787518,[],[[789090301499500000,0,2,3],[52752606548400000,4,1,2],[5831005391420000,7,2,3],[4153698412370000,7,5,6],[29155026957100000000,25,6,20,157],[12565410740000000,1,0],[12565410740000000,1,1],[12565410740000000,1,2],[12565410740000000,1,3],[12565410740000000,1,4],[12565410740000000,1,5],[12565410740000000,1,6]]⟩
def wire : List Int := (([7,4,-6719883705384,19,0,0,0,630300224224,0,0,1,1,1,812377219722,0,1,0,-182076995498,2,1,1,63113720099,0,1,0,567186504125,3,2,1,245190715597,0,2,2,-364153990996,1,1134373008250,5,2,1,572212668420,0,1,1,480329102604,7,3,1,5026164295] ++ [0,2,5,1701559512375,3,720493653906,9,2,1,1497461391830,0,1,1,6520734670779,11,3,1,930274887705,0,2,9,1701559512375,3,5835650498671,13,3,1,1257296840528,0,2,9,720493653906,5,-2055252516324,15,4,1,690110336403,0,3,13,2268746016500,11,960658205208,7,-2740336688432,23,4]) ++ ([1,3769623221,0,1,7,5026164296,31,5,1,688853795329,0,2,23,-3425420860540,15,6282705370,63,6,1,168987238979,0,1,31,3119199338100,73,3,1,1328474152851,0,1,9,506961716937,75,4,1,761287648726,0,2,73,2268746016500,11,675948955916,77,4,1,1088309601549,0,2] ++ [73,960658205208,13,675948955916,79,5,1,521123097424,0,3,77,2835932520625,75,1200822756510,15,844936194895,95,6,1,519866556350,0,2,79,7539246444,31,1013923433874,127,7,1,0,0,2,95,3639065894450,63,1182910672853]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,73,75,77,79,95,127],19,127,-6719883705384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,630300224224,0,1805241481744,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,73,75,77,79,95,127]⟩] [⟨1,812377219722,0,2736581976865,[(0, -182076995498)],[1,3,5,7,9,11,13,15,23,31,63,73,75,77,79,95,127]⟩]) (HAppend.hAppend [⟨2,63113720099,0,1238054977619,[(0, 567186504125)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩] [⟨3,245190715597,0,1602208968615,[(2, -364153990996),(1, 1134373008250)],[3,7,11,15,23,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,572212668420,0,2583274827084,[(1, 480329102604)],[5,7,13,15,23,31,63,77,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5026164295,0,881715314709,[(5, 1701559512375),(3, 720493653906)],[7,15,23,31,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1497461391830,0,6970610433906,[(1, 6520734670779)],[9,11,13,15,31,63,73,75,77,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,930274887705,0,5269050921531,[(9, 1701559512375),(3, 5835650498671)],[11,15,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1257296840528,0,6577138732823,[(9, 720493653906),(5, -2055252516324)],[13,15,31,63,77,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,690110336403,0,4308392716323,[(13, 2268746016500),(11, 960658205208),(7, -2740336688432)],[15,31,63,79,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3769623221,0,876689150413,[(7, 5026164296)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,688853795329,0,4302110010953,[(23, -3425420860540),(15, 6282705370)],[31,63,95,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,168987238979,0,1182910672853,[(31, 3119199338100)],[63,127]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨13,1328474152851,0,7116173913904,[(9, 506961716937)],[73,75,77,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,761287648726,0,4847427897404,[(73, 2268746016500),(11, 675948955916)],[75,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,1088309601549,0,6482537661519,[(73, 960658205208),(13, 675948955916)],[77,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,521123097424,0,3646605140894,[(77, 2835932520625),(75, 1200822756510),(15, 844936194895)],[79,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,519866556350,0,3639065894450,[(79, 7539246444),(31, 1013923433874)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 3639065894450),(63, 1182910672853)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,73,75,77,79,95]⟩
def initial : Sparse.Cells := [(18, 37, 49770591326750),(17, 26, -42598397964961),(16, 15, -4294710349763),(15, 3, -5699324686925),(14, 4, 5129524165809),(13, 1, 125735686834),(12, 11, -15258741365372),(11, 11, -49569934084472),(10, 3, -15548445170090),(9, 8, -23795487975722),(8, 2, -8137616490799),(7, 3, 707195594727),(6, 1, -381226030103),(5, 3, -15563523662978),(4, 1, -6421631598278),(3, 2, -12284438884887),(2, 1, -6152697201259),(1, 1, -6901960700882),(0, 1, -6719883705384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[]⟩]
def batchB001 : List Choice := [⟨2,67,[43,59]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,71,[1,28,30,31,44,47,50,53,54,58,59,62,65,66,69,70]⟩]
def batchB004 : List Choice := [⟨7,54,[1,2,3,10,11,19,20,23,29,30,33,34,37,38,44,45,48,49,52,53]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,16,[1,2,8,11,12,15]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R01316

namespace NOTTKernel.R01316
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01316

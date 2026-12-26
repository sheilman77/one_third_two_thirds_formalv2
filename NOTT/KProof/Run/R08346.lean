import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003704452496,[],[[430915156694400000,0,3,4],[523908446341400000,0,4,5],[648577924280000000,1,6],[3878322903380000000,1,7],[4630565620000000,1,0],[4630565620000000,1,1],[4630565620000000,1,2],[4630565620000000,1,3],[4630565620000000,1,4],[4630565620000000,1,5]]⟩
def wire : List Int := (([8,7,-7372070484944,23,0,0,0,455468422138,0,0,1,1,0,455005365576,0,1,0,463056562,2,1,0,455005365576,0,1,0,463056562,3,2,1,454542309014,0,2,2,926113124,1,926113124,5,2,1,454542309014,0,1,1,926113124,7,3,1,454079252452] ++ [0,2,5,1389169686,3,1389169686,11,3,1,454079252452,0,1,3,1389169686,15,4,1,453616195890,0,2,11,1852226248,7,1852226248,21,3,1,454079252452,0,1,5,4310540736630,23,4,1,453616195890,0,2,21,1852226248,7,4311003793192,31,5,1,453153139328,0,2]) ++ ([23,2315282810,15,2315282810,37,3,1,454079252452,0,1,5,5240473633100,39,4,1,453616195890,0,2,37,1852226248,7,5240936689662,47,5,1,453153139328,0,2,39,2315282810,15,5241399746224,53,4,1,453616195890,0,2,37,4311003793192,21,1852226248,55,5,1,453153139328,0,3] ++ ([53,2315282810,39,4311466849754,23,2315282810,63,6,1,452690082766,0,3,55,2778339372,47,2778339372,31,2778339372,87,5,1,388758403462,0,1,23,324288962140,95,6,1,388295346900,0,2,87,2778339372,31,389146754568,119,6,1,388295346900,0,2,87,2778339372,55,389146754568,127,7] ++ [1,387832290338,0,3,119,3241395934,95,3241395934,63,454004546996,191,7,1,64857792428,0,1,63,2714826032366,255,8,1,0,0,2,191,518862339424,127,3102658322704])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,191,255],23,255,-7372070484944,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,455468422138,0,3243412559592,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,191,255]⟩] [⟨1,455005365576,0,3242949503030,[(0, 463056562)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,455005365576,0,3242949503030,[(0, 463056562)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,454542309014,0,3242023389906,[(2, 926113124),(1, 926113124)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,454542309014,0,3242023389906,[(1, 926113124)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,454079252452,0,3240634220220,[(5, 1389169686),(3, 1389169686)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,454079252452,0,3240634220220,[(3, 1389169686)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,453616195890,0,3238781993972,[(11, 1852226248),(7, 1852226248)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,454079252452,0,3240634220220,[(5, 4310540736630)],[21,23,31,53,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,453616195890,0,3238781993972,[(21, 1852226248),(7, 4311003793192)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,453153139328,0,3236466711162,[(23, 2315282810),(15, 2315282810)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,454079252452,0,3240634220220,[(5, 5240473633100)],[37,39,47,53,55,63,119,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,453616195890,0,3238781993972,[(37, 1852226248),(7, 5240936689662)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,453153139328,0,3236466711162,[(39, 2315282810),(15, 5241399746224)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,453616195890,0,3238781993972,[(37, 4311003793192),(21, 1852226248)],[53,55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,453153139328,0,3236466711162,[(53, 2315282810),(39, 4311466849754),(23, 2315282810)],[55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,452690082766,0,3233688371790,[(55, 2778339372),(47, 2778339372),(31, 2778339372)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,388758403462,0,3108678058010,[(23, 324288962140)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,388295346900,0,3105899718638,[(87, 2778339372),(31, 389146754568)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,388295346900,0,3105899718638,[(87, 2778339372),(55, 389146754568)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,387832290338,0,3102658322704,[(119, 3241395934),(95, 3241395934),(63, 454004546996)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,64857792428,0,518862339424,[(63, 2714826032366)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 518862339424),(127, 3102658322704)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(22, 83, 61178539465386),(21, 28, 3544737011284),(20, 55, -127540550798490),(19, 14, -11397725036422),(18, 13, -56472078873210),(17, 4, -10935997560960),(16, 28, -72470391894964),(15, 10, -4364308378630),(14, 2, -877492241346),(13, 9, -19134361557900),(12, 4, -8513421823640),(11, 1, -2130207682158),(10, 9, -49049515460850),(9, 4, -12233153409520),(8, 1, -3060140578628),(7, 5, -36837199596620),(6, 2, -14738584291144),(5, 3, -22107876436716),(4, 1, -7370681315258),(3, 2, -14741362630516),(2, 1, -7371607428382),(1, 1, -7371607428382),(0, 1, -7372070484944)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,23,[]⟩,⟨7,15,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,9,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08346

namespace NOTTKernel.R08346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08346

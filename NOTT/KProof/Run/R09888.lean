import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015620570416,[],[[366476376451600000,4,1,2],[1697701813912000000000,5,2,3],[23187672107860000,7,5,6],[16996543852140000000,1,7],[621065396874000000000,5,6,7],[19525713020000000,1,0],[19525713020000000,1,1],[19525713020000000,1,2],[19525713020000000,1,3],[19525713020000000,1,4],[19525713020000000,1,5],[19525713020000000,1,6]]⟩
def wire : List Int := (([8,7,-13784301606577,19,0,0,0,1980117186382,0,0,1,1,0,3942661231049,0,1,0,-1962544044667,2,1,0,-1953393951492,0,1,0,3933511137874,3,2,1,9150093175,0,2,2,-3925088089334,1,7867022275748,5,2,1,3943273994383,0,1,1,-1225526668,7,3,1,9762856509] ++ [0,2,5,11800533413622,3,-1838290002,13,3,1,6836418224108,0,1,5,-8679432689175,15,4,1,2902907086234,0,2,13,15734044551496,7,-11572576918900,19,3,1,7197521873,0,1,3,5857713906,23,4,1,7810285207,0,2,19,-2451053336,7,7810285208,31,5,1,2900954514932,0,2]) ++ ([23,-14465721148625,15,9762856510,47,5,1,5857713906,0,1,15,14485246861640,63,6,1,3905142604,0,2,47,11715427812,31,17382296233968,77,4,1,7911102069844,0,1,13,-4298735382944,79,5,1,3977590931970,0,2,77,19667555689370,15,-5373419228680,95,6,1,3975638360668,0,2,79,11715427812] ++ [31,-6448103074416,111,6,1,1080541559642,0,2,79,17382296233968,47,-6448103074416,127,7,1,1078588988340,0,3,111,13667999114,95,20279345606296,63,-7522786920152,255,8,1,0,0,1,127,8628711906720]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,255],19,255,-13784301606577,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1980117186382,0,4034329781021,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,255]⟩] [⟨1,3942661231049,0,11892929008229,[(0, -1962544044667)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,-1953393951492,0,100818643147,[(0, 3933511137874)],[2,3,7,15,19,23,31,47,63,79,95,111,127,255]⟩] [⟨3,9150093175,0,4025906732481,[(2, -3925088089334),(1, 7867022275748)],[3,7,15,19,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3943273994383,0,15830843770741,[(1, -1225526668)],[5,7,13,15,23,31,47,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,9762856509,0,4030310357119,[(5, 11800533413622),(3, -1838290002)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,6836418224108,0,31336931827516,[(5, -8679432689175)],[13,15,31,47,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2902907086234,0,15602887276020,[(13, 15734044551496),(7, -11572576918900)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,7197521873,0,4020049018575,[(3, 5857713906)],[19,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,7810285207,0,4022500071911,[(19, -2451053336),(7, 7810285208)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2900954514932,0,18488221220536,[(23, -14465721148625),(15, 9762856510)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5857713906,0,1117640414380,[(15, 14485246861640)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3905142604,0,1105924986568,[(47, 11715427812),(31, 17382296233968)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨13,7911102069844,0,45692231829172,[(13, -4298735382944)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3977590931970,0,26024676139802,[(77, 19667555689370),(15, -5373419228680)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3975638360668,0,28908057513016,[(79, 11715427812),(31, -6448103074416)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1080541559642,0,8642379905834,[(79, 17382296233968),(47, -6448103074416)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1078588988340,0,8628711906720,[(111, 13667999114),(95, 20279345606296),(63, -7522786920152)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 8628711906720)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(18, 36, 58128254456854),(17, 36, -252505374185066),(16, 9, -49528516856881),(15, 14, -346084852057982),(14, 5, -99570466825499),(13, 1, -28726239250031),(12, 13, -43129625788397),(11, 4, -11077118903558),(10, 9, -188540034701799),(9, 5, -47232374034596),(8, 2, -21643986505721),(7, 4, -69018106350118),(6, 1, -24427503867087),(5, 3, -25606916277827),(4, 1, -15748071177912),(3, 2, -21655701933533),(2, 1, -9850790468703),(1, 1, -15746845651244),(0, 1, -13784301606577)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,60,[]⟩,⟨5,8,[]⟩,⟨7,14,[]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨19,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09888

namespace NOTTKernel.R09888
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09888

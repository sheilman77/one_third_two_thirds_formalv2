import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[270397416650000000,0,5,6],[48602034088300000,4,4,5],[34050027463090000,7,5,6],[1702501373154000000000,5,6,7],[85125068657700000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-14182301019685,20,0,0,0,1802501373151,0,0,1,1,1,1790001373151,0,1,0,12500000000,2,1,1,1790001373151,0,1,0,12500000000,3,2,1,1777501373151,0,2,2,25000000000,1,25000000000,5,2,1,1777501373151,0,1,1,25000000000,7,3,1,4349198459718] ++ [0,2,5,-7715091259701,3,-7715091259701,15,4,1,4372080740535,0,1,7,-91529123268,23,4,1,3815295838019,0,1,7,2135610486796,31,5,1,3838178118836,0,2,23,-114411404085,15,2669513108495,47,5,1,558902621698,0,1,15,19065890594185,63,6,1,24999999999,0,2,47,3203415730194]) ++ ([31,22879068713022,71,4,1,4336698459719,0,1,7,2753974166496,79,5,1,4359580740536,0,2,71,-114411404085,15,2766474166495,87,5,1,3802795838020,0,2,71,2669513108495,23,2766474166495,95,6,1,3825678118837,0,3,87,-137293684902,79,3203415730194,31,2778974166494,111,6,1,546402621699,0,2] ++ [79,22879068713022,47,74999999994,127,7,1,12500000000,0,3,111,3737318351893,95,26692246831859,63,87499999993,215,6,1,3790295838020,0,1,87,75000000000,223,7,1,3813178118837,0,2,215,-160175965719,95,87500000000,255,8,1,0,0,2,223,30505424950696,127,100000000000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255],20,255,-14182301019685,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1802501373151,0,14687685941403,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨1,1790001373151,0,14675185941403,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,1790001373151,0,14675185941403,[(0, 12500000000)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨3,1777501373151,0,14650185941403,[(2, 25000000000),(1, 25000000000)],[3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1777501373151,0,14650185941403,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4349198459718,0,22365277201104,[(5, -7715091259701),(3, -7715091259701)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4372080740535,0,22456806324372,[(7, -91529123268)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3815295838019,0,22952157308930,[(7, 2135610486796)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3838178118836,0,23066568713015,[(23, -114411404085),(15, 2669513108495)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,558902621698,0,3390915730187,[(15, 19065890594185)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,24999999999,0,187499999993,[(47, 3203415730194),(31, 22879068713022)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4336698459719,0,26601975660830,[(7, 2753974166496)],[71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4359580740536,0,26716387064915,[(71, -114411404085),(15, 2766474166495)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3802795838020,0,26654953146957,[(71, 2669513108495),(23, 2766474166495)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3825678118837,0,26792246831859,[(87, -137293684902),(79, 3203415730194),(31, 2778974166494)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,546402621699,0,3837318351893,[(79, 22879068713022),(47, 74999999994)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,12500000000,0,100000000000,[(111, 3737318351893),(95, 26692246831859),(63, 87499999993)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3790295838020,0,30345248984977,[(87, 75000000000)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,3813178118837,0,30505424950696,[(215, -160175965719),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 30505424950696),(127, 100000000000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(19, 60, 590609174730150),(18, 24, -396808389038442),(17, 6, -99732637891470),(16, 36, 251687364951888),(15, 9, 13626989593305),(14, 18, -297689695352658),(13, 6, -100182637891470),(12, 6, -115215830259402),(11, 3, -57317754338670),(10, 9, 20866262570805),(9, 3, -8656592425407),(8, 6, -117361804472502),(7, 3, -59172845377770),(6, 3, -65854264207962),(5, 3, -65579676838158),(4, 1, -14144801019685),(3, 2, -28289602039370),(2, 1, -14169801019685),(1, 1, -14169801019685),(0, 1, -14182301019685)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07693

namespace NOTTKernel.R07693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07693

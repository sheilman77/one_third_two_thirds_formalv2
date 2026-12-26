import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015617674767,[],[[198511166253100000,0,5,6],[200372208436700000,2,5,6],[4007444168734000000,27,8688],[19522093460000000,1,0],[19522093460000000,1,1],[19522093460000000,1,2],[19522093460000000,1,3],[19522093460000000,1,4],[19522093460000000,1,5],[19522093460000000,1,6],[19522093460000000,1,7]]⟩
def wire : List Int := (([8,6,-32907078517155,18,0,0,0,4023061843502,-24044665012404,0,1,1,0,4021109634156,-24044665012404,1,0,1952209346,2,1,1,4021109634156,0,1,0,1952209346,3,2,1,4019157424810,0,2,2,3904418692,1,3904418692,5,2,1,4019157424810,-24044665012404,1,1,3904418692,7,3,1,4017205215464] ++ [0,2,5,5856628038,3,5856628038,9,2,1,4019157424810,-24044665012404,1,1,3904418692,11,3,1,4017205215464,0,2,9,5856628038,3,5856628038,13,3,1,4017205215464,-24044665012404,2,9,5856628038,5,5856628038,15,4,1,4015253006118,0,3,13,7808837384,11,7808837384,7,7808837384,23,4]) ++ ([1,4015253006118,0,1,7,7808837384,31,5,1,4013300796772,0,2,23,9761046730,15,9761046730,55,5,1,5856628038,0,1,23,20046981890400,63,6,1,3904418692,0,2,55,11713256076,31,24056378268480,79,5,1,8020744965506,0,1,15,-18042348134409,95,6,1,8018792756160,0,2] ++ [79,11713256076,31,-22047840093797,127,7,1,4009396378080,0,2,95,28065774646560,63,-28038443715716,255,8,1,0,0,1,127,32075171024640]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255],18,255,-32907078517155,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4023061843502,-24044665012404,24114944548860,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255]⟩] [⟨1,4021109634156,-24044665012404,24112992339514,[(0, 1952209346)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,4021109634156,0,24112992339514,[(0, 1952209346)],[2,3,7,11,15,23,31,55,63,79,95,127,255]⟩] [⟨3,4019157424810,0,24109087920822,[(2, 3904418692),(1, 3904418692)],[3,7,11,15,23,31,55,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4019157424810,-24044665012404,24109087920822,[(1, 3904418692)],[5,7,13,15,23,31,55,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4017205215464,0,24103231292784,[(5, 5856628038),(3, 5856628038)],[7,15,23,31,55,63,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4019157424810,-24044665012404,28116532089556,[(1, 3904418692)],[9,11,13,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4017205215464,0,28110675461518,[(9, 5856628038),(3, 5856628038)],[11,15,31,63,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4017205215464,-24044665012404,28110675461518,[(9, 5856628038),(5, 5856628038)],[13,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4015253006118,0,28102866624134,[(13, 7808837384),(11, 7808837384),(7, 7808837384)],[15,31,63,79,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4015253006118,0,24095422455400,[(7, 7808837384)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4013300796772,0,28093105577404,[(23, 9761046730),(15, 9761046730)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,5856628038,0,4048440565000,[(23, 20046981890400)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3904418692,0,4036727308924,[(55, 11713256076),(31, 24056378268480)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,8020744965506,0,60152658927276,[(15, -18042348134409)],[79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,8018792756160,0,60140945671200,[(79, 11713256076),(31, -22047840093797)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4009396378080,0,32075171024640,[(95, 28065774646560),(63, -28038443715716)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 32075171024640)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127]⟩
def initial : Sparse.Cells := [(17, 33, 52142457458138),(16, 33, -1006338186354982),(15, 19, -1011527520594606),(14, 8, -407439236464832),(13, 14, -135522172024992),(12, 3, -38521723599885),(11, 11, -361655749146615),(10, 3, -98662669271085),(9, 8, -263100451389560),(8, 2, -113880060546966),(7, 3, -98686095783237),(6, 1, -56945886901521),(5, 3, -98686095783237),(4, 1, -56945886901521),(3, 2, -65802443778234),(2, 1, -32905126307809),(1, 1, -56949791320213),(0, 1, -56951743529559)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,65,[]⟩,⟨7,17,[]⟩]
def batchB004 : List Choice := [⟨9,25,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,3,[]⟩,⟨23,10,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R06437

namespace NOTTKernel.R06437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06437

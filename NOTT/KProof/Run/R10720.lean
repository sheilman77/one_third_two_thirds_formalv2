import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022896528660,[],[[48069525407120000,7,5,6],[902096748553000000000,5,6,8],[19304745928750000,32,7,20000,171607,9245,3],[19524278960800000000,32,8,200,1849,9245,3],[25440587400000000,1,0],[25440587400000000,1,1],[25440587400000000,1,2],[25440587400000000,1,3],[25440587400000000,1,4],[25440587400000000,1,5],[25440587400000000,1,6],[25440587400000000,1,7],[25440587400000000,1,8]]⟩
def wire : List Int := (([9,7,-37957407026477,20,0,0,0,4313847239394,0,0,1,1,0,4311303180654,0,1,0,2544058740,2,1,0,4311303180654,0,1,0,2544058740,3,2,1,4308759121914,0,2,2,5088117480,1,5088117480,5,2,1,4308759121914,0,1,1,5088117480,7,3,1,4306215063174] ++ [0,2,5,7632176220,3,7632176220,15,4,1,4303671004434,0,1,7,10176234960,31,5,1,6397991748241,0,1,15,-10471603719035,63,6,1,393727094796,0,1,31,36025587920670,95,6,1,9398206733107,0,1,31,-18001289909196,127,7,1,3393942079662,0,2,95,42029852574115,63,-21001504894062]) ++ ([143,5,1,3915032027119,0,1,15,1943194886575,159,6,1,6009352770926,0,2,143,-12565924462842,31,2331833863890,191,7,1,5088117481,0,2,159,42029852574115,63,2720472841205,223,7,1,9009567755792,0,2,159,-21001504894062,95,2720472841205,255,8,1,3005303102347,0,3,223,48034117227560,191,-24001719878928] ++ [127,3109111818520,351,7,1,6392903630760,0,1,95,21037121716429,383,8,1,388638977315,0,2,351,48034117227560,127,24042424818776,479,8,1,6004264653445,0,2,351,3109111818520,223,24042424818776,511,9,1,0,0,3,479,54038381881005,383,3497750795835,255,27047727921123]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511],20,511,-37957407026477,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4313847239394,0,31345905672435,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩] [⟨1,4311303180654,0,31343361613695,[(0, 2544058740)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,4311303180654,0,31343361613695,[(0, 2544058740)],[2,3,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩] [⟨3,4308759121914,0,31338273496215,[(2, 5088117480),(1, 5088117480)],[3,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4308759121914,0,31338273496215,[(1, 5088117480)],[5,7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4306215063174,0,31330641319995,[(5, 7632176220),(3, 7632176220)],[7,15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4303671004434,0,31320465085035,[(7, 10176234960)],[15,31,63,95,127,143,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6397991748241,0,41792068804070,[(15, -10471603719035)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,393727094796,0,5766480883400,[(31, 36025587920670)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,9398206733107,0,69570028188726,[(31, -18001289909196)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3393942079662,0,27540175614611,[(95, 42029852574115),(63, -21001504894062)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3915032027119,0,32509936153468,[(15, 1943194886575)],[143,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6009352770926,0,45075860616310,[(143, -12565924462842),(31, 2331833863890)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5088117481,0,3046008042195,[(159, 42029852574115),(63, 2720472841205)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,9009567755792,0,75081845148683,[(159, -21001504894062),(95, 2720472841205)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3005303102347,0,27047727921123,[(223, 48034117227560),(191, -24001719878928),(127, 3109111818520)],[255,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨16,6392903630760,0,51531868023395,[(95, 21037121716429)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,388638977315,0,3497750795835,[(351, 48034117227560),(127, 24042424818776)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,6004264653445,0,54038381881005,[(351, 3109111818520),(223, 24042424818776)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 54038381881005),(383, 3497750795835),(255, 27047727921123)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(19, 45, 196809032841282),(18, 12, -511335544199472),(17, 9, -21009798331392),(16, 3, -136103215052637),(15, 24, -599931434469381),(14, 9, -600941487971379),(13, 9, -60672709672719),(12, 6, -283879296928698),(11, 3, -107966314657506),(10, 6, -173263483874091),(9, 3, -199214580201924),(8, 3, -37133946712326),(7, 3, -145210710474336),(6, 3, -113795899317231),(5, 3, -113826428022111),(4, 1, -37949774850257),(3, 2, -75899549700514),(2, 1, -37954862967737),(1, 1, -37954862967737),(0, 1, -37957407026477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,9,[]⟩,⟨15,8,[]⟩,⟨31,6,[]⟩,⟨63,5,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10720

namespace NOTTKernel.R10720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10720

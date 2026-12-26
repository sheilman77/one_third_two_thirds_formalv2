import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064811908224,[],[[50000000000000000,7,5,6],[1856025265062000000000,5,6,7],[157198736746900000000,25,7,20,173],[81014885280000000,1,0],[81014885280000000,1,1],[81014885280000000,1,2],[81014885280000000,1,3],[81014885280000000,1,4],[81014885280000000,1,5],[81014885280000000,1,6],[81014885280000000,1,7]]⟩
def wire : List Int := (([8,1,-25909429249472,20,0,0,0,3208786643162,0,0,1,1,1,3200685154634,0,1,0,8101488528,2,1,1,3200685154634,0,1,0,8101488528,3,2,1,3192583666106,0,2,2,16202977056,1,16202977056,5,2,1,3192583666106,0,1,1,16202977056,7,3,1,6283257442640] ++ [0,2,5,-9272021329602,3,-9272021329602,11,3,1,3184482177578,0,1,3,24304465584,15,4,1,6275155954112,0,2,11,-12362695106136,7,32405954112,21,3,1,3184482177578,0,1,5,24304465584,23,4,1,6275155954112,0,2,21,-12362695106136,7,32405954112,31,5,1,6267054465584,0,2]) ++ ([23,40507442640,15,40507442640,47,5,1,24304465584,0,1,15,31254257442640,63,6,1,16202977056,0,2,47,48608931168,31,37505108931168,71,4,1,7563105423988,0,1,7,-5119391925392,79,5,1,7555003935460,0,2,71,40507442640,15,-6399239906740,87,5,1,7555003935460,0,2,71,40507442640] ++ [23,-6399239906740,95,6,1,7546902446932,0,3,87,48608931168,79,48608931168,31,-7679087888088,111,6,1,1304152446932,0,2,79,37505108931168,47,-7679087888088,127,7,1,1296050958404,0,3,111,56710419696,95,43755960419696,63,-8958935869436,255,8,1,0,0,1,127,10368407667232]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255],20,255,-25909429249472,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3208786643162,0,20398251996636,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨1,3200685154634,0,20390150508108,[(0, 8101488528)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,3200685154634,0,20390150508108,[(0, 8101488528)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨3,3192583666106,0,20373947531052,[(2, 16202977056),(1, 16202977056)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3192583666106,0,23472722796114,[(1, 16202977056)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6283257442640,0,32744744125716,[(5, -9272021329602),(3, -9272021329602)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3184482177578,0,20349643065468,[(3, 24304465584)],[11,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6275155954112,0,32712338171604,[(11, -12362695106136),(7, 32405954112)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3184482177578,0,26592393065468,[(5, 24304465584)],[21,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,6275155954112,0,38955088171604,[(21, -12362695106136),(7, 32405954112)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6267054465584,0,38914580728964,[(23, 40507442640),(15, 40507442640)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,24304465584,0,1458080728964,[(15, 31254257442640)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,16202977056,0,1409471797796,[(47, 48608931168),(31, 37505108931168)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,7563105423988,0,47970734460736,[(7, -5119391925392)],[71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,7555003935460,0,47930227018096,[(71, 40507442640),(15, -6399239906740)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7555003935460,0,54172977018096,[(71, 40507442640),(23, -6399239906740)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,7546902446932,0,54124368086928,[(87, 48608931168),(79, 48608931168),(31, -7679087888088)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1304152446932,0,10425118086928,[(79, 37505108931168),(47, -7679087888088)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1296050958404,0,10368407667232,[(111, 56710419696),(95, 43755960419696),(63, -8958935869436)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(127, 10368407667232)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(19, 51, 325133133069040),(18, 51, -203655657959792),(17, 13, -98430074754350),(16, 24, -1017865407238800),(15, 7, -289902787318260),(14, 8, -334525542649440),(13, 3, -120829614116646),(12, 14, -12815359323290),(11, 5, -25549964113814),(10, 9, -325054420245828),(9, 4, -143597735902574),(8, 1, -25860820318304),(7, 5, -181821251327014),(6, 2, -51721640636608),(5, 3, -105471438340470),(4, 1, -25885124783888),(3, 2, -51770249567776),(2, 1, -25901327760944),(1, 1, -25901327760944),(0, 1, -25909429249472)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,8,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07120

namespace NOTTKernel.R07120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07120

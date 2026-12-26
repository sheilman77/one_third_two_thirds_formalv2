import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036379457010,[],[[47751606690110000,7,5,6],[52248393309890000000,32,8,100,953,9530,5],[40421618900000000,1,0],[40421618900000000,1,1],[40421618900000000,1,2],[40421618900000000,1,3],[40421618900000000,1,4],[40421618900000000,1,5],[40421618900000000,1,6],[40421618900000000,1,7],[40421618900000000,1,8]]⟩
def wire : List Int := (([9,7,-48433247404065,23,0,0,0,5261218787998,0,0,1,1,0,5257176626108,0,1,0,4042161890,2,1,0,5257176626108,0,1,0,4042161890,3,2,1,5253134464218,0,2,2,8084323780,1,8084323780,5,2,1,5253134464218,0,1,1,8084323780,7,3,1,5249092302328] ++ [0,2,5,12126485670,3,12126485670,11,3,1,5249092302328,0,1,3,12126485670,15,4,1,6431916324721,0,2,11,-4731296089572,7,-4731296089572,21,3,1,5249092302328,0,1,5,12126485670,23,4,1,5245050140438,0,2,21,16168647560,7,16168647560,31,5,1,6427874162831,0,2]) ++ ([23,-5914120111965,15,20210809450,47,5,1,465847309538,0,1,15,29830345075915,63,6,1,461805147648,0,2,47,24252971340,31,35796414091098,79,5,1,11203034831842,0,1,15,-23855592535605,95,6,1,11198992669952,0,2,79,24252971340,31,-28626711042726,111,6,1,5236965816659,0,2,79,35796414091098] ++ ([47,-28626711042726,127,7,1,5232923654769,0,3,111,28295133230,95,41762483106281,63,-33397829549847,159,6,1,6423832000941,0,1,31,24252971340,191,7,1,457762985758,0,2,159,41762483106281,63,28295133230,223,7,1,11194950508062,0,2,159,-33397829549847,95,28295133230,255,8,1,5228881492879,0,3] ++ [223,47728552121464,191,-38168948056968,127,32337295120,479,8,1,5966069015183,0,1,223,41831051943032,511,9,1,0,0,2,479,53694621136647,255,47059933435911])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511],23,511,-48433247404065,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5261218787998,0,34066835441196,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨1,5257176626108,0,34062793279306,[(0, 4042161890)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5257176626108,0,34062793279306,[(0, 4042161890)],[2,3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,5253134464218,0,34054708955526,[(2, 8084323780),(1, 8084323780)],[3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5253134464218,0,34054708955526,[(1, 8084323780)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5249092302328,0,34042582469856,[(5, 12126485670),(3, 12126485670)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5249092302328,0,34042582469856,[(3, 12126485670)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6431916324721,0,38773878559428,[(11, -4731296089572),(7, -4731296089572)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5249092302328,0,38817743138866,[(5, 12126485670)],[21,23,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5245050140438,0,38801574491306,[(21, 16168647560),(7, 16168647560)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6427874162831,0,44715694603271,[(23, -5914120111965),(15, 20210809450)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,465847309538,0,8943533483513,[(15, 29830345075915)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,461805147648,0,8919280512173,[(47, 24252971340),(31, 35796414091098)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,11203034831842,0,82916979955359,[(15, -23855592535605)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,11198992669952,0,88854753837312,[(79, 24252971340),(31, -28626711042726)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5236965816659,0,47120565864261,[(79, 35796414091098),(47, -28626711042726)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5232923654769,0,47092270731031,[(111, 28295133230),(95, 41762483106281),(63, -33397829549847)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6423832000941,0,50653468485224,[(31, 24252971340)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,457762985758,0,8890985378943,[(159, 41762483106281),(63, 28295133230)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,11194950508062,0,94788485557375,[(159, -33397829549847),(95, 28295133230)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5228881492879,0,47059933435911,[(223, 47728552121464),(191, -38168948056968),(127, 32337295120)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨21,5966069015183,0,53694621136647,[(223, 41831051943032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 53694621136647),(255, 47059933435911)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(22, 107, 420834138086320),(21, 23, -946006776774461),(20, 84, -3821169779898624),(19, 23, -1908120971464197),(18, 23, -383440343297029),(17, 9, -482609905410695),(16, 38, -1750708175835366),(15, 10, -465680627279560),(14, 14, -1125326731970099),(13, 5, -384979415289510),(12, 14, -277088917708083),(11, 5, -116549727231910),(10, 9, -482828182152755),(9, 4, -193571303140660),(8, 1, -48408994432725),(7, 5, -265701452611485),(6, 2, -96817988865450),(5, 3, -145226983298175),(4, 1, -48421120918395),(3, 2, -96842241836790),(2, 1, -48429205242175),(1, 1, -48429205242175),(0, 1, -48433247404065)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,45,[]⟩,⟨5,31,[]⟩]
def batchB002 : List Choice := [⟨7,28,[]⟩,⟨11,26,[]⟩,⟨15,20,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09299

namespace NOTTKernel.R09299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09299

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003249145760,[],[[704894317078300000,0,1,2],[22909065305000000,0,4,5],[213656630242800000,0,6,7],[585399873739000000,27,8688],[4061432200000000,1,0],[4061432200000000,1,1],[4061432200000000,1,2],[4061432200000000,1,3],[4061432200000000,1,4],[4061432200000000,1,5],[4061432200000000,1,6],[4061432200000000,1,7]]⟩
def wire : List Int := (([8,6,-8246646169335,22,0,0,0,588649019499,-3512399242434,0,1,1,0,588242876279,-3512399242434,1,0,406143220,2,1,1,588242876279,0,1,0,406143220,3,2,1,587836733059,0,2,2,812286440,1,812286440,5,2,1,587836733059,-3512399242434,1,1,7049755457223,7,3,1,587430589839] ++ [0,2,5,1218429660,3,1218429660,9,2,1,587836733059,-3512399242434,1,1,812286440,11,3,1,587430589839,0,2,9,1218429660,3,1218429660,13,3,1,587430589839,-3512399242434,2,9,7050161600443,5,1218429660,15,4,1,587024446619,0,3,13,1624572880,11,1624572880,7,1624572880,21,3]) ++ ([1,587430589839,-3512399242434,1,5,1218429660,23,4,1,587024446619,0,2,21,1624572880,7,1624572880,29,4,1,587024446619,-3512399242434,2,21,1624572880,13,1624572880,31,5,1,586618303399,0,3,29,2030716100,23,2030716100,15,2030716100,39,4,1,587024446619,0,1,7,230715225930,47,5] ++ ([1,586618303399,0,2,39,2030716100,15,231121369150,55,5,1,586618303399,0,2,39,2030716100,23,2030716100,63,6,1,586212160179,0,3,55,2436859320,47,2436859320,31,2436859320,95,6,1,586212160179,0,1,31,2436859320,127,7,1,585806016959,0,2,95,2843002540,63,2843002540] ++ [191,7,1,406143220,0,1,63,6237208421141,255,8,1,0,0,2,191,3249145760,127,4686448135672])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,191,255],22,255,-8246646169335,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,588649019499,-3512399242434,4697820145832,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,191,255]⟩] [⟨1,588242876279,-3512399242434,4697414002612,[(0, 406143220)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,588242876279,0,4697414002612,[(0, 406143220)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,587836733059,0,4696601716172,[(2, 812286440),(1, 812286440)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,587836733059,-3512399242434,4696601716172,[(1, 7049755457223)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,587430589839,0,4695383286512,[(5, 1218429660),(3, 1218429660)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,587836733059,-3512399242434,4696601716172,[(1, 812286440)],[9,11,13,15,29,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,587430589839,0,4695383286512,[(9, 1218429660),(3, 1218429660)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,587430589839,-3512399242434,4695383286512,[(9, 7050161600443),(5, 1218429660)],[13,15,29,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,587024446619,0,4693758713632,[(13, 1624572880),(11, 1624572880),(7, 1624572880)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,587430589839,-3512399242434,4695383286512,[(5, 1218429660)],[21,23,29,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,587024446619,0,4693758713632,[(21, 1624572880),(7, 1624572880)],[23,31,55,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,587024446619,-3512399242434,4693758713632,[(21, 1624572880),(13, 1624572880)],[29,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,586618303399,0,4691727997532,[(29, 2030716100),(23, 2030716100),(15, 2030716100)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,587024446619,0,4693758713632,[(7, 230715225930)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,586618303399,0,4691727997532,[(39, 2030716100),(15, 231121369150)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,586618303399,0,4691727997532,[(39, 2030716100),(23, 2030716100)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,586212160179,0,4689291138212,[(55, 2436859320),(47, 2436859320),(31, 2436859320)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,586212160179,0,4689291138212,[(31, 2436859320)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,585806016959,0,4686448135672,[(95, 2843002540),(63, 2843002540)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,406143220,0,3249145760,[(63, 6237208421141)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 3249145760),(127, 4686448135672)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 81, 38007963018148),(20, 33, 42911428265503),(19, 48, -229960197569691),(18, 15, -67180212059461),(17, 33, -162916449632150),(16, 7, -35849776675746),(15, 11, -59930324364703),(14, 3, -16991539081472),(13, 15, -67216764949261),(12, 3, -14118122426358),(11, 4, -18872452606974),(10, 1, -4707665381666),(9, 8, -44793848384731),(8, 2, -9415330763332),(7, 3, -24732627930045),(6, 1, -11757826982109),(5, 3, -17683684759262),(4, 1, -4708883811326),(3, 2, -16490855479350),(2, 1, -8246240026115),(1, 1, -11758639268549),(0, 1, -11759045411769)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,26,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,16,[]⟩,⟨11,5,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03550

namespace NOTTKernel.R03550
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03550

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003980207112,[],[[422303116985800000,0,5,6],[474515419945100000,0,6,7],[2136756024950000,8,5,6],[6196093535490000000,1,7],[19902720053600000,4,6,7],[4975258890000000,1,0],[4975258890000000,1,1],[4975258890000000,1,2],[4975258890000000,1,3],[4975258890000000,1,4],[4975258890000000,1,5],[4975258890000000,1,6]]⟩
def wire : List Int := (([8,7,-8378502547823,19,0,0,0,623092034770,0,0,1,1,0,622594508881,0,1,0,497525889,2,1,0,622594508881,0,1,0,497525889,3,2,1,622096982992,0,2,2,995051778,1,995051778,5,2,1,622096982992,0,1,1,995051778,7,3,1,636088637303] ++ [0,2,5,-41974962933,3,-41974962933,15,4,1,650080291614,0,1,7,-55966617244,31,5,1,649582765725,0,1,15,2487629445,63,6,1,435409637341,0,1,31,1285038770304,71,4,1,635750333174,0,1,7,4224384386374,79,5,1,649741987485,0,2,71,-69958271555,15,4224722690503]) ++ ([95,6,1,649244461596,0,2,79,2985155334,31,4225060994632,127,7,1,435071333212,0,2,95,1499211898688,63,2368128903,143,5,1,215008958402,0,1,15,6920510865511,159,6,1,214511432513,0,2,143,2985155334,31,7355582198723,191,7,1,338304129,0,2,159,1499211898688,63,7790653531935] ++ [207,6,1,214670654273,0,2,143,4225060994632,79,2610427999272,223,7,1,214173128384,0,3,207,3482681223,159,4225399298761,95,3045499332484,255,8,1,0,0,3,223,1713385027072,191,2706433032,127,3480570665696]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,143,159,191,207,223,255],19,255,-8378502547823,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,623092034770,0,4674016191838,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩] [⟨1,622594508881,0,4673518665949,[(0, 497525889)],[1,3,5,7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,622594508881,0,4673518665949,[(0, 497525889)],[2,3,7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩] [⟨3,622096982992,0,4672523614171,[(2, 995051778),(1, 995051778)],[3,7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,622096982992,0,4672523614171,[(1, 995051778)],[5,7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,636088637303,0,4714498577104,[(5, -41974962933),(3, -41974962933)],[7,15,31,63,71,79,95,127,143,159,191,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,650080291614,0,4770465194348,[(7, -55966617244)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,649582765725,0,4767977564903,[(15, 2487629445)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,435409637341,0,3482938794599,[(31, 1285038770304)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,635750333174,0,4257337436012,[(7, 4224384386374)],[71,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,649741987485,0,4327295707567,[(71, -69958271555),(15, 4224722690503)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,649244461596,0,4758884359556,[(79, 2985155334),(31, 4225060994632)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,435071333212,0,3480570665696,[(95, 1499211898688),(63, 2368128903)],[127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,215008958402,0,1504903487054,[(15, 6920510865511)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,214511432513,0,1501918331720,[(143, 2985155334),(31, 7355582198723)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,338304129,0,2706433032,[(159, 1499211898688),(63, 7790653531935)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,214670654273,0,1716867708295,[(143, 4225060994632),(79, 2610427999272)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,214173128384,0,1713385027072,[(207, 3482681223),(159, 4225399298761),(95, 3045499332484)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 1713385027072),(191, 2706433032),(127, 3480570665696)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,71,79,95,127,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(18, 45, 44031093629343),(17, 24, 4649627170668),(16, 9, -1869934109238),(15, 9, 2799944781222),(14, 6, -8005011754959),(13, 3, -4663322054466),(12, 12, -46330924857915),(11, 9, -38268660881064),(10, 6, -25544363034300),(9, 3, -12583801640145),(8, 3, -21562275451752),(7, 3, -25417391762664),(6, 3, -25424854650999),(5, 3, -25256954799267),(4, 1, -8377009970156),(3, 2, -16754019940312),(2, 1, -8378005021934),(1, 1, -8378005021934),(0, 1, -8378502547823)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[42]⟩,⟨5,43,[42]⟩]
def batchB002 : List Choice := [⟨7,23,[22]⟩,⟨15,9,[8]⟩,⟨31,8,[4]⟩,⟨63,6,[1,3,5]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10685

namespace NOTTKernel.R10685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10685

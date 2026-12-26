import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073022144343,[],[[38459644912150000,7,5,6],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[91277680430000000,1,0],[91277680430000000,1,1],[91277680430000000,1,2],[91277680430000000,1,3],[91277680430000000,1,4],[91277680430000000,1,5],[91277680430000000,1,6],[91277680430000000,1,7]]⟩
def wire : List Int := (([8,1,-23295664614536,21,0,0,0,3150039898734,0,0,1,1,1,3140912130691,0,1,0,9127768043,2,1,1,3905704893546,0,1,0,-755664994812,3,2,1,3896577125503,0,2,2,18255536086,1,-1511329989624,5,2,1,3131784362648,0,1,1,18255536086,7,3,1,3887449357460] ++ [0,2,5,-2266994984436,3,27383304129,15,4,1,4834236063709,0,1,7,-3787146824996,31,5,1,4825108295666,0,1,15,45638840215,63,6,1,14101562117,0,1,31,28866040401294,79,5,1,4829262269635,0,1,15,24868970370,95,6,1,4820134501592,0,2,79,54766608258,31,29842764444]) ++ ([127,7,1,9127768043,0,2,95,33677047134843,63,34816558518,130,2,1,3896577125503,0,1,2,18255536086,131,3,1,3887449357460,0,2,130,27383304129,3,27383304129,135,4,1,3878321589417,0,2,131,36511072172,7,36511072172,143,5,1,4825108295666,0,2,135,-4733933531245,15,45638840215] ++ ([159,6,1,4815980527623,0,2,143,54766608258,31,54766608258,191,7,1,4973794074,0,2,159,33677047134843,63,63894376301,207,6,1,4820134501592,0,2,143,29842764444,79,54766608258,223,7,1,4811006733549,0,3,207,63894376301,159,34816558518,95,63894376301,255,8,1,0,0,3] ++ [223,38488053868392,191,39790352592,127,73022144344])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,130,131,135,143,159,191,207,223,255],21,255,-23295664614536,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3150039898734,0,22988605465099,[],[0,1,2,3,5,7,15,31,63,79,95,127,130,131,135,143,159,191,207,223,255]⟩] [⟨1,3140912130691,0,22979477697056,[(0, 9127768043)],[1,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3905704893546,0,25273855985621,[(0, -755664994812)],[2,3,7,15,31,63,79,95,127,130,131,135,143,159,191,207,223,255]⟩] [⟨3,3896577125503,0,25255600449535,[(2, 18255536086),(1, -1511329989624)],[3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3131784362648,0,22961222160970,[(1, 18255536086)],[5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3887449357460,0,25228217145406,[(5, -2266994984436),(3, 27383304129)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4834236063709,0,29015363970402,[(7, -3787146824996)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4825108295666,0,28969725130187,[(15, 45638840215)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,14101562117,0,103684728893,[(31, 28866040401294)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4829262269635,0,33804835887445,[(15, 24868970370)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4820134501592,0,33750069279187,[(79, 54766608258),(31, 29842764444)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,9127768043,0,73022144344,[(95, 33677047134843),(63, 34816558518)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,3896577125503,0,29101564940749,[(2, 18255536086)],[130,131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,3887449357460,0,29074181636620,[(130, 27383304129),(3, 27383304129)],[131,135,143,159,191,207,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3878321589417,0,29037670564448,[(131, 36511072172),(7, 36511072172)],[135,143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4825108295666,0,33771604095693,[(135, -4733933531245),(15, 45638840215)],[143,159,191,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4815980527623,0,33716837487435,[(143, 54766608258),(31, 54766608258)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,4973794074,0,39790352592,[(159, 33677047134843),(63, 63894376301)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4820134501592,0,38551948244693,[(143, 29842764444),(79, 54766608258)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4811006733549,0,38488053868392,[(207, 63894376301),(159, 34816558518),(95, 63894376301)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 38488053868392),(191, 39790352592),(127, 73022144344)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,130,131,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(20, 54, 386945556599682),(19, 30, -860984357764618),(18, 12, -345979224426035),(17, 15, 59685795178420),(16, 12, -345692600222174),(15, 9, -260813824970963),(14, 6, -146874249233186),(13, 3, -72781865070254),(12, 1, -24033074073262),(11, 9, 32348448546144),(10, 6, -170880430592043),(9, 3, -85598284159842),(8, 3, 1062146653575),(7, 3, -85535974550307),(6, 3, -85672891070952),(5, 3, -74311450595964),(4, 1, -23268281310407),(3, 2, -48830940909379),(2, 1, -24051329609348),(1, 1, -23286536846493),(0, 1, -23295664614536)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07974

namespace NOTTKernel.R07974
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07974

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219662808832258082278920,[],[[6579146247980480420365900000,4,5,6],[5377117604615915690730470000,7,6,7],[503171667338200000,24,7,1214711769170000,9492800247880647],[6188799577822602848650000000,1,0],[6188799577822602848650000000,1,1],[6188799577822602848650000000,1,2],[6188799577822602848650000000,1,3],[6188799577822602848650000000,1,4],[6188799577822602848650000000,1,5],[6188799577822602848650000000,1,6],[6188799577822602848650000000,1,7]]⟩
def wire : List Int := (([8,0,-36953547364425,19,0,0,1,5072475640140,0,0,1,1,1,5067380769295,0,1,0,5094870845,3,2,1,5062285898450,0,1,1,10189741690,5,2,1,5062285898450,0,1,1,10189741690,7,3,1,6157437698913,0,2,5,-3285455401389,3,-3285455401389,11,3,1,5057191027605] ++ [0,1,3,15284612535,15,4,1,6191772910085,0,2,11,-4538327529920,7,-137340844688,31,5,1,6226108121257,0,1,15,-171676055860,47,5,1,5605625951497,0,1,15,2930734792940,63,6,1,5639961162669,0,2,47,-206011267032,31,3516881751528,95,6,1,1196297181924,0,1,31,30178865635998]) ++ ([127,7,1,610150223336,0,2,95,4103028710116,63,35208676575331,135,4,1,5547287475577,0,1,7,2440600893344,143,5,1,5581622686749,0,2,135,-171676055860,15,3050751116680,159,6,1,5615957897921,0,2,143,-206011267032,31,3660901340016,175,6,1,4995475728161,0,2,143,3516881751528,47,3660901340016] ++ [191,7,1,5029810939333,0,3,175,-240346478204,159,4103028710116,63,4271051563352,223,7,1,586146958588,0,2,159,35208676575331,95,4271051563352,255,8,1,0,0,3,223,4689175668704,191,40238487514664,127,4881201786688]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,135,143,159,175,191,223,255],19,255,-36953547364425,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5072475640140,0,34459658507344,[],[0,1,3,5,7,11,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨1,5067380769295,0,34454563636499,[(0, 5094870845)],[1,3,5,7,11,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,5062285898450,0,34444373894809,[(1, 10189741690)],[3,7,11,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,5062285898450,0,35544620566117,[(1, 10189741690)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,6157437698913,0,38830075967506,[(5, -3285455401389),(3, -3285455401389)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5057191027605,0,34429089282274,[(3, 15284612535)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6191772910085,0,38967416812194,[(11, -4538327529920),(7, -137340844688)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6226108121257,0,39139092868054,[(15, -171676055860)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,5605625951497,0,39883867094987,[(15, 2930734792940)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5639961162669,0,40089878362019,[(47, -206011267032),(31, 3516881751528)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1196297181924,0,8960227232056,[(31, 30178865635998)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,610150223336,0,4881201786688,[(95, 4103028710116),(63, 35208676575331)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5547287475577,0,39520164921143,[(7, 2440600893344)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,5581622686749,0,39691840977003,[(135, -171676055860),(15, 3050751116680)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5615957897921,0,39897852244035,[(143, -206011267032),(31, 3660901340016)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4995475728161,0,39998141036460,[(143, 3516881751528),(47, 3660901340016)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5029810939333,0,40238487514664,[(175, -240346478204),(159, 4103028710116),(63, 4271051563352)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,586146958588,0,4689175668704,[(159, 35208676575331),(95, 4271051563352)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 4689175668704),(191, 40238487514664),(127, 4881201786688)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(18, 42, 161554139043240),(17, 11, -39365848726751),(16, 22, -745080716980402),(15, 8, -273764863455460),(14, 8, -301686561094660),(13, 5, -188940756946759),(12, 2, -75566234519870),(11, 9, -34757769008151),(10, 3, -32161854924795),(9, 6, -226157059665690),(8, 3, -113391219286389),(7, 3, -122698451832789),(6, 3, -122183423665209),(5, 1, -36922978139355),(4, 2, -80447436306558),(3, 1, -36938262751890),(2, 1, -36938262751890),(1, 1, -36948452493580),(0, 1, -36953547364425)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10962

namespace NOTTKernel.R10962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10962

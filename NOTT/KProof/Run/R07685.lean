import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032142925393,[],[[138267752689300000,4,4,5],[31767560384330000,7,5,6],[26515654245080000,7,6,7],[139450050508350000000,25,7,20,173],[40178656740000000,1,0],[40178656740000000,1,1],[40178656740000000,1,2],[40178656740000000,1,3],[40178656740000000,1,4],[40178656740000000,1,5],[40178656740000000,1,6],[40178656740000000,1,7]]⟩
def wire : List Int := (([8,1,-21172069422381,29,0,0,0,2821143935556,0,0,1,1,1,2817126069882,0,1,0,4017865674,2,1,1,2817126069882,0,1,0,4017865674,3,2,1,2813108204208,0,2,2,8035731348,1,8035731348,5,2,1,2813108204208,0,1,1,8035731348,7,3,1,4358378562107] ++ ([0,2,5,-4635811073697,3,-4635811073697,15,4,1,4455019620391,0,1,7,-386564233136,23,4,1,2871024245583,0,1,7,5949417266096,31,5,1,2967665303867,0,2,23,-483205291420,15,7436771582620,47,5,1,1766681605867,0,1,15,13441690072620,63,6,1,279327289343,0,2,47,8924125899144] ++ [31,16130028087144,71,4,1,4220504724097,0,1,7,551495352040,79,5,1,4317145782381,0,2,71,-483205291420,15,689369190050,87,5,1,2733150407573,0,2,71,7436771582620,23,689369190050,95,6,1,2829791465857,0,3,87,-579846349704,79,8924125899144,31,827243028060,111,6,1,1628807767857,0,2])) ++ (([79,16130028087144,47,827243028060,127,7,1,141453451333,0,3,111,10411480215668,95,18818366101668,63,965116866070,135,4,1,4216925110774,0,1,7,565813805332,143,5,1,4313566169058,0,2,135,-483205291420,15,707267256665,151,5,1,2729570794250,0,2,135,7436771582620,23,707267256665,159,6,1,2826211852534] ++ [0,3,151,-579846349704,143,8924125899144,31,848720707998,175,6,1,1625228154534,0,2,143,16130028087144,47,848720707998,191,7,1,137873838010,0,3,175,10411480215668,159,18818366101668,63,990174159331,199,5,1,4079051272764,0,2,135,689369190050,71,707267256665,207,6,1,4175692331048,0,3,199,-579846349704]) ++ ([143,827243028060,79,848720707998,215,6,1,2591696956240,0,3,199,8924125899144,151,827243028060,87,848720707998,223,7,1,2688338014524,0,4,215,-676487407988,207,10411480215668,159,965116866070,95,990174159331,239,7,1,1487354316524,0,3,207,18818366101668,175,965116866070,111,990174159331,255,8,1,0,0,4] ++ [239,11898834532192,223,21506704116192,191,1102990704080,127,1131627610664])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255],29,255,-21172069422381,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2821143935556,0,19065647448556,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2817126069882,0,19061629582882,[(0, 4017865674)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨2,2817126069882,0,19061629582882,[(0, 4017865674)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,2813108204208,0,19053593851534,[(2, 8035731348),(1, 8035731348)],[3,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2813108204208,0,19053593851534,[(1, 8035731348)],[5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4358378562107,0,23689404925231,[(5, -4635811073697),(3, -4635811073697)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4455019620391,0,24458980835175,[(7, -386564233136)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2871024245583,0,17739987659135,[(7, 5949417266096)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2967665303867,0,18223192950555,[(23, -483205291420),(15, 7436771582620)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1766681605867,0,11017290762555,[(15, 13441690072620)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,279327289343,0,2093164863411,[(47, 8924125899144),(31, 16130028087144)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4220504724097,0,26806918945248,[(7, 551495352040)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4317145782381,0,27673135913476,[(71, -483205291420),(15, 689369190050)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2733150407573,0,19370147362628,[(71, 7436771582620),(23, 689369190050)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2829791465857,0,19949993712332,[(87, -579846349704),(79, 8924125899144),(31, 827243028060)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1628807767857,0,11543107826332,[(79, 16130028087144),(47, 827243028060)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,141453451333,0,1131627610664,[(111, 10411480215668),(95, 18818366101668),(63, 965116866070)],[127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4216925110774,0,26778282038664,[(7, 565813805332)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4313566169058,0,27644499006892,[(135, -483205291420),(15, 707267256665)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2729570794250,0,19341510456044,[(135, 7436771582620),(23, 707267256665)],[151,159,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2826211852534,0,19921356805748,[(151, -579846349704),(143, 8924125899144),(31, 848720707998)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1625228154534,0,11514470919748,[(143, 16130028087144),(47, 848720707998)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,137873838010,0,1102990704080,[(175, 10411480215668),(159, 18818366101668),(63, 990174159331)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4079051272764,0,29754342607348,[(135, 689369190050),(71, 707267256665)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4175692331048,0,30717200633860,[(199, -579846349704),(143, 827243028060),(79, 848720707998)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2591696956240,0,20830216708204,[(199, 8924125899144),(151, 827243028060),(87, 848720707998)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2688338014524,0,21506704116192,[(215, -676487407988),(207, 10411480215668),(159, 965116866070),(95, 990174159331)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1487354316524,0,11898834532192,[(207, 18818366101668),(175, 965116866070),(111, 990174159331)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 11898834532192),(223, 21506704116192),(191, 1102990704080),(127, 1131627610664)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(28, 180, 565096238350920),(27, 36, -276637595556342),(26, 72, -1195963479889164),(25, 18, -305323539654978),(24, 18, -447883123387698),(23, 6, -147233124582075),(22, 36, -9440460810570),(21, 9, -92460799313871),(20, 18, -326429880321438),(19, 6, -110797151662197),(18, 6, -153565026782013),(17, 3, -75690039281172),(16, 36, -10149224248524),(15, 9, -92621881913406),(14, 18, -326752045520508),(13, 6, -110893801221918),(12, 6, -153661676341734),(11, 3, -75732994641048),(10, 9, -31895260380276),(9, 3, -38222103178716),(8, 6, -117225703421856),(7, 3, -59539228898880),(6, 3, -78547173396576),(5, 3, -77387480697168),(4, 1, -21160015825359),(3, 2, -42320031650718),(2, 1, -21168051556707),(1, 1, -21168051556707),(0, 1, -21172069422381)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07685

namespace NOTTKernel.R07685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07685

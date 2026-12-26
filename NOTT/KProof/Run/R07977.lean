import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055729355888,[],[[37535796994730000,7,5,6],[30031040078990000,7,6,7],[162165814631400000000,25,7,20,173],[69661694860000000,1,0],[69661694860000000,1,1],[69661694860000000,1,2],[69661694860000000,1,3],[69661694860000000,1,4],[69661694860000000,1,5],[69661694860000000,1,6],[69661694860000000,1,7]]⟩
def wire : List Int := (([8,1,-24722853573436,19,0,0,0,3299045648514,0,0,1,1,1,3292079479028,0,1,0,6966169486,2,1,1,3292079479028,0,1,0,6966169486,3,2,1,3285113309542,0,2,2,13932338972,1,13932338972,5,2,1,3285113309542,0,1,1,13932338972,7,3,1,4024568641220] ++ [0,2,5,-2218365995034,3,-2218365995034,15,4,1,4950554706039,0,1,7,-3703944259276,31,5,1,4943588536553,0,1,15,34830847430,63,6,1,250090433290,0,1,31,28160988619578,79,5,1,4947642726964,0,1,15,14559895375,95,6,1,4940676557478,0,2,79,41797016916,31,17471874450]) ++ ([127,7,1,247178454215,0,2,95,32854486722841,63,20383853525,135,4,1,3777390187005,0,1,7,988713816860,143,5,1,4703376251824,0,2,135,-4629930324095,15,1235892271075,159,6,1,4696410082338,0,2,143,41797016916,31,1483070725290,191,7,1,2911979075,0,2,159,32854486722841,63,1730249179505] ++ [207,6,1,4700464272749,0,2,143,17471874450,79,1483070725290,223,7,1,4693498103263,0,3,207,48763186402,159,20383853525,95,1730249179505,255,8,1,0,0,3,223,37547984826104,191,23295832600,127,1977427633720]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255],19,255,-24722853573436,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3299045648514,0,24047952733261,[],[0,1,2,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨1,3292079479028,0,24040986563775,[(0, 6966169486)],[1,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3292079479028,0,24040986563775,[(0, 6966169486)],[2,3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨3,3285113309542,0,24027054224803,[(2, 13932338972),(1, 13932338972)],[3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3285113309542,0,24027054224803,[(1, 13932338972)],[5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4024568641220,0,26245420219837,[(5, -2218365995034),(3, -2218365995034)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4950554706039,0,29949364479113,[(7, -3703944259276)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4943588536553,0,29914533631683,[(15, 34830847430)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,250090433290,0,1753545012105,[(31, 28160988619578)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4947642726964,0,34873711373477,[(15, 14559895375)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4940676557478,0,34831914356561,[(79, 41797016916),(31, 17471874450)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,247178454215,0,1977427633720,[(95, 32854486722841),(63, 20383853525)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3777390187005,0,28289649248262,[(7, 988713816860)],[135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4703376251824,0,32919579572357,[(135, -4629930324095),(15, 1235892271075)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4696410082338,0,32877782555441,[(143, 41797016916),(31, 1483070725290)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,2911979075,0,23295832600,[(159, 32854486722841),(63, 1730249179505)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4700464272749,0,37596748012506,[(143, 17471874450),(79, 1483070725290)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,4693498103263,0,37547984826104,[(207, 48763186402),(159, 20383853525),(95, 1730249179505)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 37547984826104),(191, 23295832600),(127, 1977427633720)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(18, 45, 245930265094419),(17, 24, -706458640256979),(16, 9, -267124804695549),(15, 12, 26677749502656),(14, 9, -266918040984588),(13, 6, -179849731846380),(12, 3, -77794821729456),(11, 9, 6483121327566),(10, 6, -183419613013215),(9, 3, -91829116271739),(8, 3, -7285337556840),(7, 3, -91768303415574),(6, 3, -91872795957864),(5, 3, -80760963180036),(4, 1, -24701955064978),(3, 2, -49403910129956),(2, 1, -24715887403950),(1, 1, -24715887403950),(0, 1, -24722853573436)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07977

namespace NOTTKernel.R07977
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07977

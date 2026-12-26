import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066827466575,[],[[38459644912150000,7,5,6],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[83534333220000000,1,0],[83534333220000000,1,1],[83534333220000000,1,2],[83534333220000000,1,3],[83534333220000000,1,4],[83534333220000000,1,5],[83534333220000000,1,6],[83534333220000000,1,7]]⟩
def wire : List Int := (([8,1,-23259363802810,20,0,0,0,3143845220966,0,0,1,1,1,3135491787644,0,1,0,8353433322,2,1,1,3135491787644,0,1,0,8353433322,3,2,1,3127138354322,0,2,2,16706866644,1,16706866644,5,2,1,3891931117177,0,1,1,-1512878659066,7,3,1,3883577683855] ++ [0,2,5,25060299966,3,-2269317988599,15,4,1,4831138724825,0,1,7,-3790244163880,31,5,1,4822785291503,0,1,15,41767166610,63,6,1,12552892675,0,1,31,28861394392968,79,5,1,4826939265472,0,1,15,20997296765,95,6,1,4818585832150,0,2,79,50120599932,31,25196756118]) ++ ([127,7,1,8353433322,0,2,95,33671626791796,63,29396215471,133,3,1,3883577683855,0,1,5,25060299966,135,4,1,3875224250533,0,2,133,33413733288,7,33413733288,143,5,1,4822785291503,0,2,135,-4737805204850,15,41767166610,159,6,1,4814431858181,0,2,143,50120599932,31,50120599932] ++ [191,7,1,4199459353,0,2,159,33671626791796,63,58474033254,207,6,1,4818585832150,0,2,143,25196756118,79,50120599932,223,7,1,4810232398828,0,3,207,58474033254,159,29396215471,95,58474033254,255,8,1,0,0,3,223,38481859190624,191,33595674824,127,66827466576]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255],20,255,-23259363802810,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3143845220966,0,22960729415143,[],[0,1,2,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩] [⟨1,3135491787644,0,22952375981821,[(0, 8353433322)],[1,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3135491787644,0,22952375981821,[(0, 8353433322)],[2,3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨3,3127138354322,0,22935669115177,[(2, 16706866644),(1, 16706866644)],[3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3891931117177,0,25230047403742,[(1, -1512878659066)],[5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3883577683855,0,25204987103776,[(5, 25060299966),(3, -2269317988599)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4831138724825,0,28995231267656,[(7, -3790244163880)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4822785291503,0,28953464101046,[(15, 41767166610)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,12552892675,0,92069708078,[(31, 28861394392968)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4826939265472,0,33788574858304,[(15, 20997296765)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4818585832150,0,33738454258372,[(79, 50120599932),(31, 25196756118)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8353433322,0,66827466576,[(95, 33671626791796),(63, 29396215471)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3883577683855,0,29050951594990,[(5, 25060299966)],[133,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3875224250533,0,29017537861702,[(133, 33413733288),(7, 33413733288)],[135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4822785291503,0,33755343066552,[(135, -4737805204850),(15, 41767166610)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4814431858181,0,33705222466620,[(143, 50120599932),(31, 50120599932)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,4199459353,0,33595674824,[(159, 33671626791796),(63, 58474033254)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4818585832150,0,38540333223878,[(143, 25196756118),(79, 50120599932)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4810232398828,0,38481859190624,[(207, 58474033254),(159, 29396215471),(95, 58474033254)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 38481859190624),(191, 33595674824),(127, 66827466576)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(19, 48, 314762777368232),(18, 26, -758395124244528),(17, 10, -293021042249791),(16, 13, 43700104759784),(15, 10, -292784265733558),(14, 7, -206293969029594),(13, 4, -100351245506910),(12, 1, -24738828728588),(11, 9, 27891266924856),(10, 6, -173819362947953),(9, 3, -87053812312819),(8, 3, -407319524380),(7, 3, -86991502703284),(6, 3, -87116804203114),(5, 3, -75746071711474),(4, 1, -24763889028554),(3, 2, -46468607005688),(2, 1, -23251010369488),(1, 1, -23251010369488),(0, 1, -23259363802810)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07976

namespace NOTTKernel.R07976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07976

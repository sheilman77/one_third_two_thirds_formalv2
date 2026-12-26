import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029339904392,[],[[162990000256200000,4,1,2],[29947250057110000,7,5,6],[27040948334310000000,1,7],[1484622653337000000000,5,6,7],[1190324993008000,28,4,6,3],[36674880490000000,1,0],[36674880490000000,1,1],[36674880490000000,1,2],[36674880490000000,1,3],[36674880490000000,1,4],[36674880490000000,1,5],[36674880490000000,1,6]]⟩
def wire : List Int := (([8,7,-22192053570435,22,0,0,0,2848423969958,0,0,1,1,0,2963413202096,0,1,0,-114989232138,2,1,0,1096199759161,0,1,0,1752224210797,3,2,1,1211188991299,0,2,2,-229978464276,1,3504448421594,5,2,1,4470988996423,0,1,1,-3015151588654,7,3,1,2718764785626] ++ [0,2,5,5256672632391,3,-4522727382981,13,3,1,6696283061881,0,1,5,-6675882196374,15,4,1,4944058851084,0,2,13,7008896843188,7,-8901176261832,19,3,1,17196510242,0,1,3,3581977443171,23,4,1,1524772304569,0,2,19,-6030303177308,7,4775969924228,31,5,1,3750066370027,0,2]) ++ ([23,-11126470327290,15,5969962405285,47,5,1,1201327457155,0,1,15,18713656969645,63,6,1,7334976098,0,2,47,7163954886342,31,22456388363574,77,4,1,7908420265877,0,1,13,-4848548815984,79,5,1,6156196055080,0,2,77,8761121053985,15,-6060686019980,95,6,1,4962203574023,0,2,79,7163954886342] ++ ([31,-7272823223976,111,6,1,2413464661151,0,2,79,22456388363574,47,-7272823223976,127,7,1,1219472180094,0,3,111,8357947367399,95,26199119757503,63,-8484960427972,207,6,1,4936723874986,0,1,79,7316833080564,223,7,1,3742731393929,0,2,207,8357947367399,95,8536305260658,239,7,1,1193992481057,0,2] ++ [207,26199119757503,111,8536305260658,255,8,1,0,0,3,239,9551939848456,223,29941851151432,127,9755777440752])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,207,223,239,255],22,255,-22192053570435,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2848423969958,0,11674655061448,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,207,223,239,255]⟩] [⟨1,2963413202096,0,13656857736521,[(0, -114989232138)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1096199759161,0,9922430850651,[(0, 1752224210797)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1211188991299,0,10152409314927,[(2, -229978464276),(1, 3504448421594)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4470988996423,0,22633377605683,[(1, -3015151588654)],[5,7,13,15,23,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2718764785626,0,17376704973292,[(5, 5256672632391),(3, -4522727382981)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,6696283061881,0,34157325711955,[(5, -6675882196374)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4944058851084,0,27148428868767,[(13, 7008896843188),(7, -8901176261832)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,17196510242,0,6570431871756,[(3, 3581977443171)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1524772304569,0,12600735049064,[(19, -6030303177308),(7, 4775969924228)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3750066370027,0,23727205376354,[(23, -11126470327290),(15, 5969962405285)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1201327457155,0,8434771899122,[(15, 18713656969645)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7334976098,0,1270817012780,[(47, 7163954886342),(31, 22456388363574)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨13,7908420265877,0,49305754526673,[(13, -4848548815984)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6156196055080,0,40544633472688,[(77, 8761121053985),(15, -6060686019980)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4962203574023,0,35954897198255,[(79, 7163954886342),(31, -7272823223976)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2413464661151,0,18088245109114,[(79, 22456388363574),(47, -7272823223976)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1219472180094,0,9755777440752,[(111, 8357947367399),(95, 26199119757503),(63, -8484960427972)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,4936723874986,0,35751059605959,[(79, 7316833080564)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3742731393929,0,29941851151432,[(207, 8357947367399),(95, 8536305260658)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1193992481057,0,9551939848456,[(207, 26199119757503),(111, 8536305260658)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 9551939848456),(223, 29941851151432),(127, 9755777440752)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 69, 241847337896231),(20, 14, -63032970301037),(19, 19, -427615241978371),(18, 5, -136020170286300),(17, 36, -321334767447025),(16, 9, -134835146148174),(15, 14, -452893082178278),(14, 5, -172604335689120),(13, 1, -36846625403585),(12, 13, -65311256468570),(11, 4, -45421459381020),(10, 9, -250653111905084),(9, 5, -98624522630174),(8, 2, -32308447318551),(7, 4, -120276087259600),(6, 1, -31998076587601),(5, 3, -68583378729691),(4, 1, -25322194391227),(3, 2, -39472402204893),(2, 1, -20439829359638),(1, 1, -22307042802573),(0, 1, -22192053570435)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,11,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09885

namespace NOTTKernel.R09885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09885

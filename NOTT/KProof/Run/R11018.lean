import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861578528823083,[],[[34351635937421572770786100000,0,6,7],[4355977048978314005576110000,8,6,7],[358601699558300000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-20022094168389,27,0,0,1,3686016995583,0,0,1,1,1,3673516995583,0,1,0,12500000000,3,2,1,3661016995583,0,1,1,25000000000,7,3,1,3648516995583,0,1,3,37500000000,11,3,1,3648516995583,0,1,3,37500000000,15,4,1,3636016995583,0,2] ++ ([11,50000000000,7,50000000000,23,4,1,3636016995583,0,1,7,50000000000,31,5,1,3623516995583,0,2,23,62500000000,15,62500000000,39,4,1,3636016995583,0,1,7,50000000000,47,5,1,3623516995583,0,2,39,62500000000,15,62500000000,55,5,1,3623516995583,0,2,39,62500000000] ++ [23,62500000000,63,6,1,3611016995583,0,3,55,75000000000,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,21591101973498,127,7,1,12500000000,0,2,95,87500000000,63,25189618969081,129,2,1,3661016995583,0,1,1,2852966008833,131,3,1,3648516995583,0,2,129,37500000000])) ++ ([3,2865466008833,135,4,1,3636016995583,0,2,131,50000000000,7,2877966008833,139,4,1,3636016995583,0,2,131,50000000000,11,2877966008833,143,5,1,3623516995583,0,3,139,62500000000,135,62500000000,15,2890466008833,151,5,1,3623516995583,0,2,135,62500000000,23,2890466008833,159,6,1,3611016995583] ++ ([0,3,151,75000000000,143,75000000000,31,2902966008833,167,5,1,3623516995583,0,2,135,62500000000,39,2890466008833,175,6,1,3611016995583,0,3,167,75000000000,143,75000000000,47,2902966008833,183,6,1,3611016995583,0,3,167,75000000000,151,75000000000,55,2902966008833,191,7,1,3598516995583,0,4] ++ [183,87500000000,175,87500000000,159,87500000000,63,2915466008833,223,7,1,12500000000,0,2,159,25189618969081,95,87500000000,255,8,1,0,0,3,223,100000000000,191,28788135964664,127,100000000000])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223,255],27,255,-20022094168389,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3686016995583,0,21966101973498,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3673516995583,0,21953601973498,[(0, 12500000000)],[1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,3661016995583,0,21928601973498,[(1, 25000000000)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,3648516995583,0,21891101973498,[(3, 37500000000)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,3648516995583,0,21891101973498,[(3, 37500000000)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,3636016995583,0,21841101973498,[(11, 50000000000),(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3636016995583,0,21841101973498,[(7, 50000000000)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3623516995583,0,21778601973498,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3636016995583,0,25427118969081,[(7, 50000000000)],[39,47,55,63,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,3623516995583,0,25364618969081,[(39, 62500000000),(15, 62500000000)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3623516995583,0,25364618969081,[(39, 62500000000),(23, 62500000000)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3611016995583,0,25289618969081,[(55, 75000000000),(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,25000000000,0,187500000000,[(31, 21591101973498)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,12500000000,0,100000000000,[(95, 87500000000),(63, 25189618969081)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3661016995583,0,25514618969081,[(1, 2852966008833)],[129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3648516995583,0,25477118969081,[(129, 37500000000),(3, 2865466008833)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3636016995583,0,25427118969081,[(131, 50000000000),(7, 2877966008833)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3636016995583,0,25427118969081,[(131, 50000000000),(11, 2877966008833)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3623516995583,0,25364618969081,[(139, 62500000000),(135, 62500000000),(15, 2890466008833)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3623516995583,0,25364618969081,[(135, 62500000000),(23, 2890466008833)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3611016995583,0,25289618969081,[(151, 75000000000),(143, 75000000000),(31, 2902966008833)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3623516995583,0,28950635964664,[(135, 62500000000),(39, 2890466008833)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3611016995583,0,28875635964664,[(167, 75000000000),(143, 75000000000),(47, 2902966008833)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3611016995583,0,28875635964664,[(167, 75000000000),(151, 75000000000),(55, 2902966008833)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3598516995583,0,28788135964664,[(183, 87500000000),(175, 87500000000),(159, 87500000000),(63, 2915466008833)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,12500000000,0,100000000000,[(159, 25189618969081),(95, 87500000000)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 100000000000),(191, 28788135964664),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(26, 77, 754586482024249),(25, 18, 129401885558202),(24, 48, -808518151658688),(23, 10, -169316281595560),(22, 15, -253974422393340),(21, 4, -68026512638224),(20, 15, -253974422393340),(19, 4, -68026512638224),(18, 8, -136053025276448),(17, 3, -51207384478668),(16, 3, -51207384478668),(15, 2, -34238256319112),(14, 1, -17156628159556),(13, 11, 48972221820863),(12, 3, 5269523415327),(11, 8, -158076753347112),(10, 2, -39669188336778),(9, 3, -59503782505167),(8, 1, -19897094168389),(7, 3, -59503782505167),(6, 1, -19897094168389),(5, 2, -39794188336778),(4, 1, -19947094168389),(3, 1, -19947094168389),(2, 1, -19984594168389),(1, 1, -20009594168389),(0, 1, -20022094168389)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11018

namespace NOTTKernel.R11018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11018

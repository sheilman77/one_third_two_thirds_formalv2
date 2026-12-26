import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224630924688088421475224,[],[[5305694531795132040869180000,7,6,7],[632137049746000000,24,5,242942353834000,1567040913534253],[436786295025400000,24,7,1214711769170000,9492800247880647],[12398944397610526844030000000,1,0],[12398944397610526844030000000,1,1],[12398944397610526844030000000,1,2],[12398944397610526844030000000,1,3],[12398944397610526844030000000,1,4],[12398944397610526844030000000,1,5],[12398944397610526844030000000,1,6],[12398944397610526844030000000,1,7]]⟩
def wire : List Int := (([8,0,-39492837695300,21,0,0,1,5713795561417,0,0,1,1,1,5703588247458,0,1,0,10207313959,2,1,1,6789220583744,0,1,0,-1075425022327,3,2,1,6779013269785,0,2,2,20414627918,1,-2150850044654,5,2,1,5693380933499,0,1,1,20414627918,7,3,1,6768805955826] ++ [0,2,5,-3226275066981,3,30621941877,15,4,1,6758598641867,0,1,7,40829255836,31,5,1,6748391327908,0,1,15,51036569795,47,5,1,5484117228416,0,1,15,6372407067255,63,6,1,5473909914457,0,2,47,61243883754,31,7646888480706,95,6,1,1284688727410,0,1,31,32782215602988]) ++ ([127,7,1,10207313959,0,2,95,8921369894157,63,38245918203486,130,2,1,6779013269785,0,1,2,20414627918,131,3,1,6768805955826,0,2,130,30621941877,3,30621941877,135,4,1,6758598641867,0,2,131,40829255836,7,40829255836,143,5,1,6748391327908,0,2,135,51036569795,15,51036569795] ++ ([159,6,1,6738184013949,0,2,143,61243883754,31,61243883754,175,6,1,5473909914457,0,2,143,7646888480706,47,61243883754,191,7,1,5463702600498,0,3,175,71451197713,159,8921369894157,63,71451197713,223,7,1,1274481413451,0,2,159,38245918203486,95,71451197713,255,8,1,0,0,3] ++ [223,10195851307608,191,43709620803984,127,81658511672])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255],21,255,-39492837695300,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5713795561417,0,38681456709344,[],[0,1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255]⟩] [⟨1,5703588247458,0,38671249395385,[(0, 10207313959)],[1,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,6789220583744,0,41928146404243,[(0, -1075425022327)],[2,3,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255]⟩] [⟨3,6779013269785,0,41907731776325,[(2, 20414627918),(1, -2150850044654)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5693380933499,0,38650834767467,[(1, 20414627918)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6768805955826,0,41877109834448,[(5, -3226275066981),(3, 30621941877)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6758598641867,0,41836280578612,[(7, 40829255836)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6748391327908,0,41785244008817,[(15, 51036569795)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5484117228416,0,38388820598912,[(15, 6372407067255)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5473909914457,0,38327576715158,[(47, 61243883754),(31, 7646888480706)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1284688727410,0,9003028405829,[(31, 32782215602988)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,10207313959,0,81658511672,[(95, 8921369894157),(63, 38245918203486)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6779013269785,0,48625501162356,[(2, 20414627918)],[130,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6768805955826,0,48594879220479,[(130, 30621941877),(3, 30621941877)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6758598641867,0,48554049964643,[(131, 40829255836),(7, 40829255836)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6748391327908,0,48503013394848,[(135, 51036569795),(15, 51036569795)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6738184013949,0,48441769511094,[(143, 61243883754),(31, 61243883754)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5473909914457,0,43781072001697,[(143, 7646888480706),(47, 61243883754)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5463702600498,0,43709620803984,[(175, 71451197713),(159, 8921369894157),(63, 71451197713)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1274481413451,0,10195851307608,[(159, 38245918203486),(95, 71451197713)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 10195851307608),(191, 43709620803984),(127, 81658511672)],[255]⟩]))))))).toArray,[0,1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(20, 54, 423939065494722),(19, 15, -62246679755750),(18, 30, -1001851415459944),(17, 12, -407990807759276),(16, 12, -495225720624224),(15, 9, -371427669253811),(14, 6, -247200910697120),(13, 3, -122637310779782),(12, 1, -40547848089709),(11, 9, 23075840371728),(10, 3, -26186331166497),(9, 6, -206977447365162),(8, 3, -105568866483081),(7, 3, -124532977975461),(6, 3, -124686087684846),(5, 3, -124808575452354),(4, 1, -39462215753423),(3, 2, -82181328515704),(2, 1, -40568262717627),(1, 1, -39482630381341),(0, 1, -39492837695300)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00364

namespace NOTTKernel.R00364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00364

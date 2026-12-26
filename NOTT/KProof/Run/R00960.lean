import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066610773558,[],[[50000000000000000,7,6,7],[2179084060138000000000,5,7,8],[141045796993100000000,26,8,20,177],[74011970620000000,1,0],[74011970620000000,1,1],[74011970620000000,1,2],[74011970620000000,1,3],[74011970620000000,1,4],[74011970620000000,1,5],[74011970620000000,1,6],[74011970620000000,1,7],[74011970620000000,1,8]]⟩
def wire : List Int := (([9,4,-23723000597675,26,0,0,0,2887526713420,0,0,1,1,1,2880125516358,0,1,0,7401197062,2,1,1,2880125516358,0,1,0,7401197062,3,2,1,2872724319296,0,2,2,14802394124,1,14802394124,5,2,1,2872724319296,0,1,1,14802394124,7,3,1,2865323122234] ++ ([0,2,5,22203591186,3,22203591186,9,2,1,2872724319296,0,1,1,14802394124,11,3,1,2865323122234,0,2,9,22203591186,3,22203591186,13,3,1,2865323122234,0,2,9,22203591186,5,22203591186,15,4,1,2857921925172,0,3,13,29604788248,11,29604788248,7,29604788248,23,4] ++ [1,2857921925172,0,1,7,29604788248,31,5,1,6272354788248,0,2,23,-17072164315380,15,-17072164315380,35,3,1,2865323122234,0,1,3,22203591186,39,4,1,2857921925172,0,2,35,29604788248,7,29604788248,43,4,1,2857921925172,0,2,35,29604788248,11,29604788248,47,5,1,2850520728110])) ++ ([0,3,43,37005985310,39,37005985310,15,37005985310,55,5,1,2850520728110,0,2,39,37005985310,23,37005985310,63,6,1,6264953591186,0,3,55,-20486597178456,47,-20486597178456,31,44407182372,95,6,1,22203591186,0,1,31,37500907182372,127,7,1,14802394124,0,2,95,51808379434,63,43751058379434] ++ ([159,6,1,6906785470910,0,1,31,-3806584095972,191,7,1,6899384273848,0,2,159,51808379434,63,-4441014778634,223,7,1,656634273848,0,2,159,43751058379434,95,-4441014778634,255,8,1,649233076786,0,3,223,59209576496,191,50001209576496,127,-5075445461296,447,8,1,6250151197062,0,1,191,5193864614288] ++ [511,9,1,0,0,2,447,56251360773558,255,5843097691074])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447,511],26,511,-23723000597675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2887526713420,0,21322215446824,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2880125516358,0,21314814249762,[(0, 7401197062)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447,511]⟩] [⟨2,2880125516358,0,21314814249762,[(0, 7401197062)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2872724319296,0,21300011855638,[(2, 14802394124),(1, 14802394124)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2872724319296,0,21300011855638,[(1, 14802394124)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2865323122234,0,21277808264452,[(5, 22203591186),(3, 22203591186)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2872724319296,0,21300011855638,[(1, 14802394124)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2865323122234,0,21277808264452,[(9, 22203591186),(3, 22203591186)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2865323122234,0,21277808264452,[(9, 22203591186),(5, 22203591186)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2857921925172,0,21248203476204,[(13, 29604788248),(11, 29604788248),(7, 29604788248)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2857921925172,0,21248203476204,[(7, 29604788248)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6272354788248,0,38320367791584,[(23, -17072164315380),(15, -17072164315380)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2865323122234,0,24098724204314,[(3, 22203591186)],[35,39,43,47,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2857921925172,0,24069119416066,[(35, 29604788248),(7, 29604788248)],[39,47,55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2857921925172,0,24069119416066,[(35, 29604788248),(11, 29604788248)],[43,47,63,127,191,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2850520728110,0,24032113430756,[(43, 37005985310),(39, 37005985310),(15, 37005985310)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2850520728110,0,24032113430756,[(39, 37005985310),(23, 37005985310)],[55,63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6264953591186,0,44518710609212,[(55, -20486597178456),(47, -20486597178456),(31, 44407182372)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,22203591186,0,819460609212,[(31, 37500907182372)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,14802394124,0,767652229778,[(95, 51808379434),(63, 43751058379434)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6906785470910,0,49653365647004,[(31, -3806584095972)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,6899384273848,0,55844307267570,[(159, 51808379434),(63, -4441014778634)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,656634273848,0,5902307267570,[(159, 43751058379434),(95, -4441014778634)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,649233076786,0,5843097691074,[(223, 59209576496),(191, 50001209576496),(127, -5075445461296)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,6250151197062,0,56251360773558,[(191, 5193864614288)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 56251360773558),(255, 5843097691074)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 166, 1198587291879542),(24, 48, -1998254539258256),(23, 118, -192709013539718),(22, 22, -92817331174370),(21, 48, -2247560040744080),(20, 11, -489805107422477),(19, 48, -10070929833780),(18, 11, -35422703360693),(17, 37, -1594007278685919),(16, 8, -188895861133960),(15, 18, -425015687551410),(14, 5, -118244943135275),(13, 5, -118244943135275),(12, 2, -47357186830606),(11, 11, -447932682366785),(10, 3, -70946965881165),(9, 8, -189191909016440),(8, 2, -47357186830606),(7, 3, -71035780245909),(6, 1, -23700797006489),(5, 3, -71035780245909),(4, 1, -23700797006489),(3, 2, -47401594012978),(2, 1, -23715599400613),(1, 1, -23715599400613),(0, 1, -23723000597675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00960

namespace NOTTKernel.R00960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00960

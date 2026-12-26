import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006816561321,[],[[248018543135400000,0,5,6],[19394482430550000,7,4,5],[177442657187100000,3,5,6,5],[18252033027500000,7,6,7],[99036822548550000000,25,7,20,173],[8520701650000000,1,0],[8520701650000000,1,1],[8520701650000000,1,2],[8520701650000000,1,3],[8520701650000000,1,4],[8520701650000000,1,5],[8520701650000000,1,6],[8520701650000000,1,7]]⟩
def wire : List Int := ((([8,4,-15582982954099,35,0,0,0,1987553012289,0,0,1,1,1,1986700942124,0,1,0,852070165,2,1,1,2633772474120,0,1,0,-646219461831,3,2,1,3086574684854,0,2,2,-905604421468,1,-2199747485460,5,2,1,1985848871959,0,1,1,1704140330,7,3,1,3085722614689] ++ [0,2,5,-3299621228190,3,2556210495,9,2,1,1985848871959,0,1,1,1704140330,11,3,1,3085722614689,0,2,9,-3299621228190,3,2556210495,13,3,1,1984996801794,0,2,9,2556210495,5,2556210495,15,4,1,3084870544524,0,3,13,-4399494970920,11,3408280660,7,3408280660,23,4]) ++ ([1,663372440658,0,1,7,9689400696124,31,5,1,662520370493,0,2,23,4260350825,15,12111750870155,34,2,1,2632920403955,0,1,2,1704140330,35,3,1,3085722614689,0,2,34,-1358406632202,3,2556210495,39,4,1,3084870544524,0,2,35,3408280660,7,3408280660,43,4,1,3084870544524] ++ [0,2,35,3408280660,11,3408280660,47,5,1,3084018474359,0,3,43,4260350825,39,4260350825,15,4260350825,55,5,1,662520370493,0,2,39,12111750870155,23,4260350825,63,6,1,661668300328,0,3,55,5112420990,47,14534101044186,31,5112420990,95,6,1,157237288551,0,1,31,5511883923006])) ++ (([127,7,1,156385218386,0,2,95,5964491155,63,3536981573594,131,3,1,2930189466468,0,1,3,469155655158,135,4,1,2929337396303,0,2,131,3408280660,7,625540873544,139,4,1,2929337396303,0,2,131,3408280660,11,625540873544,143,5,1,2928485326138,0,3,139,4260350825,135,4260350825] ++ [15,781926091930,151,5,1,506987222272,0,2,135,12111750870155,23,781926091930,159,6,1,506135152107,0,3,151,5112420990,143,14534101044186,31,938311310316,163,4,1,2929337396303,0,2,131,3408280660,35,625540873544,167,5,1,2928485326138,0,3,163,4260350825,135,4260350825,39,781926091930,171,5]) ++ ([1,2928485326138,0,3,163,4260350825,139,4260350825,43,781926091930,175,6,1,2927633255973,0,4,171,5112420990,167,5112420990,143,5112420990,47,938311310316,183,6,1,506135152107,0,3,167,14534101044186,151,5112420990,55,938311310316,191,7,1,505283081942,0,4,183,5964491155,175,16956451218217,159,5964491155] ++ [63,1094696528702,223,7,1,852070165,0,2,159,6017167004948,95,1094696528702,255,8,1,0,0,3,223,6816561320,191,4042264655536,127,1251081747088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255],35,255,-15582982954099,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1987553012289,0,11189771770926,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩] [⟨1,1986700942124,0,11188919700761,[(0, 852070165)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,2633772474120,0,13583788577648,[(0, -646219461831)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩] [⟨3,3086574684854,0,14489392999116,[(2, -905604421468),(1, -2199747485460)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1985848871959,0,11187215560431,[(1, 1704140330)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3085722614689,0,14486836788621,[(5, -3299621228190),(3, 2556210495)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1985848871959,0,12507987851402,[(1, 1704140330)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3085722614689,0,16908334892487,[(9, -3299621228190),(3, 2556210495)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1984996801794,0,12505431640907,[(9, 2556210495),(5, 2556210495)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3084870544524,0,16904926611827,[(13, -4399494970920),(11, 3408280660),(7, 3408280660)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,663372440658,0,4797436092497,[(7, 9689400696124)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,662520370493,0,4793175741672,[(23, 4260350825),(15, 12111750870155)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2632920403955,0,15549928260285,[(2, 1704140330)],[34,35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩]) (HAppend.hAppend [⟨13,3085722614689,0,16908334892487,[(34, -1358406632202),(3, 2556210495)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3084870544524,0,16904926611827,[(35, 3408280660),(7, 3408280660)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,3084870544524,0,19326424715693,[(35, 3408280660),(11, 3408280660)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3084018474359,0,19322164364868,[(43, 4260350825),(39, 4260350825),(15, 4260350825)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,662520370493,0,4793175741672,[(39, 12111750870155),(23, 4260350825)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,661668300328,0,4788063320682,[(55, 5112420990),(47, 14534101044186),(31, 5112420990)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,157237288551,0,1101513090022,[(31, 5511883923006)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,156385218386,0,1251081747088,[(95, 5964491155),(63, 3536981573594)],[127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,2930189466468,0,16168500718496,[(3, 469155655158)],[131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,2929337396303,0,16165092437836,[(131, 3408280660),(7, 625540873544)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,2929337396303,0,18586590541702,[(131, 3408280660),(11, 625540873544)],[139,143,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2928485326138,0,18582330190877,[(139, 4260350825),(135, 4260350825),(15, 781926091930)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,506987222272,0,4053341567681,[(135, 12111750870155),(23, 781926091930)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,506135152107,0,4048229146691,[(151, 5112420990),(143, 14534101044186),(31, 938311310316)],[159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨27,2929337396303,0,18586590541702,[(131, 3408280660),(35, 625540873544)],[163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2928485326138,0,18582330190877,[(163, 4260350825),(135, 4260350825),(39, 781926091930)],[167,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨29,2928485326138,0,21003828294743,[(163, 4260350825),(139, 4260350825),(43, 781926091930)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,2927633255973,0,20998715873753,[(171, 5112420990),(167, 5112420990),(143, 5112420990),(47, 938311310316)],[175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,506135152107,0,4048229146691,[(167, 14534101044186),(151, 5112420990),(55, 938311310316)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,505283081942,0,4042264655536,[(183, 5964491155),(175, 16956451218217),(159, 5964491155),(63, 1094696528702)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,852070165,0,6816561320,[(159, 6017167004948),(95, 1094696528702)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(223, 6816561320),(191, 4042264655536),(127, 1251081747088)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223]⟩
def initial : Sparse.Cells := [(34, 279, 300979447924319),(33, 48, 55917336684391),(32, 180, -470691054094524),(31, 33, -136996361397756),(30, 70, -1197967300816606),(29, 16, -272013456587658),(28, 16, -272013456587658),(27, 5, -84592412408128),(26, 37, -164056073972674),(25, 8, -47705441514779),(24, 18, -312992621539840),(23, 5, -85886555472120),(22, 5, -85886555472120),(21, 2, -33978373896476),(20, 51, -75986836706876),(19, 11, -14703430341733),(18, 40, -202828278711608),(17, 9, -58308781163059),(16, 20, -359969613357270),(15, 6, -106268648767240),(14, 6, -106268648767240),(13, 3, -52497477693604),(12, 1, -16227498275600),(11, 11, -75334153494799),(10, 3, -24723418669224),(9, 8, -147517522839290),(8, 2, -31155741066218),(7, 3, -53791620757596),(6, 1, -15580426743604),(5, 3, -53791620757596),(4, 1, -15580426743604),(3, 2, -34916685206792),(2, 1, -16229202415930),(1, 1, -15582130883934),(0, 1, -15582982954099)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,16,[12]⟩,⟨31,3,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨131,0,[]⟩,⟨135,2,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def batchB032 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB032)⟩
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB032 : batchB032.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB032)
end NOTTKernel.R00875

namespace NOTTKernel.R00875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00875

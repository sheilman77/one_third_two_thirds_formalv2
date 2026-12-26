import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059102006697,[],[[50000000000000000,7,6,7],[601121153846000000000,5,7,8],[21994394230770000000,32,8,200,1849,9245,3],[65668896330000000,1,0],[65668896330000000,1,1],[65668896330000000,1,2],[65668896330000000,1,3],[65668896330000000,1,4],[65668896330000000,1,5],[65668896330000000,1,6],[65668896330000000,1,7],[65668896330000000,1,8]]⟩
def wire : List Int := (([9,7,-39377773705346,18,0,0,0,4457980852851,0,0,1,1,0,4451413963218,0,1,0,6566889633,2,1,0,4451413963218,0,1,0,6566889633,3,2,1,4444847073585,0,2,2,13133779266,1,13133779266,5,2,1,4444847073585,0,1,1,13133779266,7,3,1,4438280183952] ++ [0,2,5,19700668899,3,19700668899,15,4,1,4431713294319,0,1,7,26267558532,23,4,1,4431713294319,0,1,7,26267558532,31,5,1,4425146404686,0,2,23,32834448165,15,32834448165,47,5,1,6269017558532,0,1,15,-9186521321065,63,6,1,6262450668899,0,2,47,39401337798]) ++ ([31,-11023825585278,127,7,1,13133779266,0,1,63,43745218227431,175,6,1,10060208361207,0,1,47,-22747144816050,191,7,1,10053641471574,0,2,175,45968227431,63,-26538335618725,255,8,1,3804324581941,0,2,191,49994535117064,127,-30329526421400,431,7,1,6255883779266,0,1,175,26630272073587,447,8] ++ [1,6249316889633,0,2,431,52535117064,191,30434596655528,511,9,1,0,0,2,447,56243852006697,255,34238921237469]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,431,447,511],18,511,-39377773705346,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4457980852851,0,36729290802717,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,431,447,511]⟩] [⟨1,4451413963218,0,36722723913084,[(0, 6566889633)],[1,3,5,7,15,23,31,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,4451413963218,0,36722723913084,[(0, 6566889633)],[2,3,7,15,23,31,47,63,127,175,191,255,431,447,511]⟩] [⟨3,4444847073585,0,36709590133818,[(2, 13133779266),(1, 13133779266)],[3,7,15,23,31,47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4444847073585,0,36709590133818,[(1, 13133779266)],[5,7,15,23,31,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4438280183952,0,36689889464919,[(5, 19700668899),(3, 19700668899)],[7,15,23,31,47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4431713294319,0,36663621906387,[(7, 26267558532)],[15,31,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4431713294319,0,36663621906387,[(7, 26267558532)],[23,31,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4425146404686,0,36630787458222,[(23, 32834448165),(15, 32834448165)],[31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6269017558532,0,47694014381298,[(15, -9186521321065)],[47,63,127,175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6262450668899,0,47654613043500,[(47, 39401337798),(31, -11023825585278)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,13133779266,0,3909394816069,[(63, 43745218227431)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,10060208361207,0,82926659197348,[(47, -22747144816050)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10053641471574,0,84233456354533,[(175, 45968227431),(63, -26538335618725)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,3804324581941,0,34238921237469,[(191, 49994535117064),(127, -30329526421400)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨15,6255883779266,0,56296387123761,[(175, 26630272073587)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6249316889633,0,56243852006697,[(431, 52535117064),(191, 30434596655528)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 56243852006697),(255, 34238921237469)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(17, 36, 268399434736128),(16, 15, -668114410178352),(15, 3, -133846496617632),(14, 21, -626161281172824),(13, 12, -899640678778248),(12, 3, -213737312838393),(11, 9, -53489286006744),(10, 9, -447196250053623),(9, 3, -145495878390243),(8, 6, -235675622165106),(7, 3, -117936314427048),(6, 3, -117936314427048),(5, 3, -118015117102644),(4, 1, -39358073036447),(3, 2, -78716146072894),(2, 1, -39371206815713),(1, 1, -39371206815713),(0, 1, -39377773705346)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10478

namespace NOTTKernel.R10478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10478

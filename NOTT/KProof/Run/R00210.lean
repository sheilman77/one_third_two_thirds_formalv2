import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007060331382,[],[[263404806191300000,4,1,2],[77201795909000000,4,3,4],[32968626270300000,7,4,5],[329707135196700000,6,5],[11767218970000000,1,0],[11767218970000000,1,1],[11767218970000000,1,2],[11767218970000000,1,3],[11767218970000000,1,4],[11767218970000000,1,5]]⟩
def wire : List Int := (([6,3,-22345401183756,28,0,0,0,4621953223934,0,0,1,1,1,4868738108367,0,1,0,-246784884433,2,1,1,1794969741217,0,1,0,2826983482717,3,2,1,2041754625650,0,2,2,-493569768866,1,5653966965434,5,2,1,7366053656898,0,1,1,-4994631097062,7,3,1,4539070174181] ++ ([0,2,5,8480950448151,3,-7491946645593,9,2,1,4039340519959,0,1,1,1658795176816,11,3,1,1212357037242,0,2,9,8480950448151,3,2488192765224,13,3,1,6536656068490,0,2,9,-7491946645593,5,2488192765224,15,4,1,3709672585773,0,3,13,11307933930868,11,-9989262194124,7,3317590353632,21,3] ++ [1,3964394153691,0,1,5,10204978509621,23,4,1,1137410670974,0,2,21,11307933930868,7,13606638012828,29,4,1,3134996565283,0,2,21,3317590353632,13,13606638012828,31,5,1,308013082566,0,3,29,14134917413585,23,4146987942040,15,17008297516035,32,1,1,4313940141368,0,1,0,308013082566,33,2])) ++ (([1,4560725025801,0,2,32,-493569768866,1,616026165132,34,2,1,1486956658651,0,2,32,5653966965434,2,616026165132,35,3,1,1733741543084,0,3,34,-740354653299,33,8480950448151,3,924039247698,37,3,1,7058040574332,0,2,33,-7491946645593,5,924039247698,39,4,1,4231057091615,0,3,37,11307933930868] ++ [35,-9989262194124,7,1232052330264,41,3,1,3731327437393,0,2,33,2488192765224,9,924039247698,43,4,1,904343954676,0,3,41,11307933930868,35,3317590353632,11,1232052330264,45,4,1,6228642985924,0,3,41,-9989262194124,37,3317590353632,13,1232052330264,47,5,1,3401659503207,0,4,45,14134917413585,43,-12486577742655]) ++ ([39,4146987942040,15,1540065412830,53,4,1,3656381071125,0,2,37,13606638012828,21,1232052330264,55,5,1,829397588408,0,3,53,14134917413585,39,17008297516035,23,1540065412830,61,5,1,2826983482717,0,3,53,4146987942040,45,17008297516035,29,1540065412830,63,6,1,0,0,4,61,16961900896302,55,4976385530448] ++ [47,20409957019242,31,1848078495396])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61,63],28,63,-22345401183756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4621953223934,0,13688720296382,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,4868738108367,0,17009273547965,[(0, -246784884433)],[1,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61,63]⟩] [⟨2,1794969741217,0,10861736813665,[(0, 2826983482717)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63]⟩])) (HAppend.hAppend [⟨3,2041754625650,0,11355306582531,[(2, -493569768866),(1, 5653966965434)],[3,7,11,15,23,31,35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7366053656898,0,27507978877925,[(1, -4994631097062)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4539070174181,0,19601704450264,[(5, 8480950448151),(3, -7491946645593)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4039340519959,0,17348064265458,[(1, 1658795176816)],[9,11,13,15,29,31,41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1212357037242,0,8867113817307,[(9, 8480950448151),(3, 2488192765224)],[11,15,31,43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6536656068490,0,29589633921809,[(9, -7491946645593),(5, 2488192765224)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3709672585773,0,18856376011431,[(13, 11307933930868),(11, -9989262194124),(7, 3317590353632)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3964394153691,0,17303000368304,[(5, 10204978509621)],[21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1137410670974,0,5995066437436,[(21, 11307933930868),(7, 13606638012828)],[23,31,55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,3134996565283,0,15982995908981,[(21, 3317590353632),(13, 13606638012828)],[29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,308013082566,0,1848078495396,[(29, 14134917413585),(23, 4146987942040),(15, 17008297516035)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4313940141368,0,16154581942354,[(0, 308013082566)],[32,33,34,35,37,39,41,43,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨15,4560725025801,0,19721920078370,[(32, -493569768866),(1, 616026165132)],[33,35,37,39,41,43,45,47,53,55,61,63]⟩] [⟨16,1486956658651,0,10500614976920,[(32, 5653966965434),(2, 616026165132)],[34,35,39,43,47,55,63]⟩])) (HAppend.hAppend [⟨17,1733741543084,0,11240969630219,[(34, -740354653299),(33, 8480950448151),(3, 924039247698)],[35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,7058040574332,0,32717940956861,[(33, -7491946645593),(5, 924039247698)],[37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4231057091615,0,21984683046483,[(37, 11307933930868),(35, -9989262194124),(7, 1232052330264)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,3731327437393,0,19231313207455,[(33, 2488192765224),(9, 924039247698)],[41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,904343954676,0,7923379276587,[(41, 11307933930868),(35, 3317590353632),(11, 1232052330264)],[43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,6228642985924,0,33970198412337,[(41, -9989262194124),(37, 3317590353632),(13, 1232052330264)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,3401659503207,0,20409957019242,[(45, 14134917413585),(43, -12486577742655),(39, 4146987942040),(15, 1540065412830)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,3656381071125,0,19111302944033,[(37, 13606638012828),(21, 1232052330264)],[53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,829397588408,0,4976385530448,[(53, 14134917413585),(39, 17008297516035),(23, 1540065412830)],[55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨26,2826983482717,0,16961900896302,[(53, 4146987942040),(45, 17008297516035),(29, 1540065412830)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 16961900896302),(55, 4976385530448),(47, 20409957019242),(31, 1848078495396)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(27, 90, 96211123719291),(26, 15, -161352813013272),(25, 20, -109901353914360),(24, 4, -61483661268734),(23, 40, -782611246600710),(22, 8, -216768745666133),(21, 12, -145854711398922),(20, 3, -59540083886340),(19, 12, -278923236876482),(18, 3, -86153788981852),(17, 6, -99413866932336),(16, 2, -35285812671663),(15, 2, -44507117773113),(14, 1, -22037388101190),(13, 15, -47999145006477),(12, 3, -40374934213335),(11, 4, -36293957267224),(10, 1, -17381838655630),(9, 8, -166389337663113),(8, 2, -53523961936993),(7, 3, -44426261485434),(6, 1, -20933390891373),(5, 3, -71039966580946),(4, 1, -27586817165251),(3, 2, -36950206572660),(2, 1, -19518417701039),(1, 1, -22592186068189),(0, 1, -22345401183756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,34,[16,18,19,21,22,23]⟩,⟨3,14,[10,11]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,4,[]⟩,⟨11,5,[3]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,2,[]⟩,⟨23,10,[1,3,4,6,7,8,9]⟩,⟨29,0,[]⟩]
def batchB012 : List Choice := [⟨31,4,[1,2,3]⟩,⟨32,6,[]⟩,⟨33,4,[]⟩,⟨34,8,[]⟩,⟨35,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,2,[]⟩,⟨43,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R00210

namespace NOTTKernel.R00210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00210

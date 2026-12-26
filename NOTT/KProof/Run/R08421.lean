import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005353745095,[],[[308765758546800000,0,3,4],[642788294192400000,0,4,5],[1603592530400000,4,3,4],[155265029310000000,1,6],[4542354806460000000,1,7],[6692181370000000,1,0],[6692181370000000,1,1],[6692181370000000,1,2],[6692181370000000,1,3],[6692181370000000,1,4],[6692181370000000,1,5]]⟩
def wire : List Int := (([8,7,-7570059576870,26,0,0,0,473777292397,0,0,1,1,0,473108074260,0,1,0,669218137,2,1,0,473108074260,0,1,0,669218137,3,2,1,473606271486,0,2,2,-996394452,1,-996394452,5,2,1,473606271486,0,1,1,-996394452,7,3,1,474104468712] ++ ([0,2,5,-1494591678,3,-1494591678,11,3,1,455733712683,0,1,3,53617676409,15,4,1,456231909909,0,2,11,-1992788904,7,71490235212,21,3,1,487805563291,0,1,5,3045059710053,23,4,1,488303760517,0,2,21,-1992788904,7,3030860418248,31,5,1,470431201714,0,2] ++ [23,89362794015,15,-70996459025,37,3,1,472937053349,0,1,5,6429890596335,39,4,1,473435250575,0,2,37,-1992788904,7,6430559814472,47,5,1,455562691772,0,2,39,89362794015,15,6431229032609,53,4,1,487136345154,0,2,37,3030860418248,21,2676872548,55,5,1,487634542380,0,3])) ++ ([53,-2490986130,39,3016661126443,23,3346090685,63,6,1,469761983577,0,3,55,107235352818,47,-85195750830,31,4015308822,95,6,1,454904698783,0,1,31,93159017586,127,7,1,454235480646,0,2,95,4684526959,63,108685520517,165,4,1,18701572703,0,1,37,1816941922584,167,5,1,19199769929] ++ ([0,2,165,-2490986130,39,2271177403230,175,6,1,1327211126,0,2,167,107235352818,47,2725412883876,181,5,1,32900864508,0,2,165,3016661126443,53,2271177403230,183,6,1,33399061734,0,3,181,-2989183356,167,3002461834638,55,2725412883876,191,7,1,15526502931,0,3,183,125107911621,175,-99395042635] ++ [63,3179648364522,255,8,1,0,0,2,191,124212023448,127,3633883845168])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255],26,255,-7570059576870,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,473777292397,0,3288176948957,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩] (HAppend.hAppend [⟨1,473108074260,0,3287507730820,[(0, 669218137)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩] [⟨2,473108074260,0,3287507730820,[(0, 669218137)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,473606271486,0,3288504125272,[(2, -996394452),(1, -996394452)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,473606271486,0,3306874881301,[(1, -996394452)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,474104468712,0,3308369472979,[(5, -1494591678),(3, -1494591678)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,455733712683,0,3234886448863,[(3, 53617676409)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,456231909909,0,3236879237767,[(11, -1992788904),(7, 71490235212)],[15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,487805563291,0,2520185027491,[(5, 3045059710053)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,488303760517,0,2978078909630,[(21, -1992788904),(7, 3030860418248)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,470431201714,0,3307875696792,[(23, 89362794015),(15, -70996459025)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,472937053349,0,1946503270085,[(5, 6429890596335)],[37,39,47,53,55,63,127,165,167,175,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,473435250575,0,2403229736861,[(37, -1992788904),(7, 6430559814472)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,455562691772,0,2750229864689,[(39, 89362794015),(15, 6431229032609)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,487136345154,0,2517508154943,[(37, 3030860418248),(21, 2676872548)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,487634542380,0,2974732818945,[(53, -2490986130),(39, 3016661126443),(23, 3346090685)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,469761983577,0,3303860387970,[(55, 107235352818),(47, -85195750830),(31, 4015308822)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,454904698783,0,3638568372127,[(31, 93159017586)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,454235480646,0,3633883845168,[(95, 4684526959),(63, 108685520517)],[127,255]⟩] (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨19,18701572703,0,129561347501,[(37, 1816941922584)],[165,167,175,181,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,19199769929,0,132052333631,[(165, -2490986130),(39, 2271177403230)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1327211126,0,24816980813,[(167, 107235352818),(47, 2725412883876)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,32900864508,0,246330751713,[(165, 3016661126443),(53, 2271177403230)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,33399061734,0,249319935069,[(181, -2989183356),(167, 3002461834638),(55, 2725412883876)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,15526502931,0,124212023448,[(183, 125107911621),(175, -99395042635),(63, 3179648364522)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 124212023448),(127, 3633883845168)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,165,167,175,181,183,191]⟩
def initial : Sparse.Cells := [(25, 97, 84057475320690),(24, 60, 72124386619500),(23, 18, 39778781945188),(22, 3, 5603175789451),(21, 14, 20665549316436),(20, 5, 5192210855597),(19, 1, 676445765734),(18, 37, -129973334976906),(17, 9, -54848179632985),(16, 28, -78210510661028),(15, 10, -13274075161742),(14, 2, -2632285909186),(13, 9, -9591554258135),(12, 4, -4566453536927),(11, 1, -1140496156850),(10, 9, -55686610791259),(9, 4, -18150382611881),(8, 1, -4525327043132),(7, 5, -37538697060313),(6, 2, -15033538153552),(5, 3, -22715644034589),(4, 1, -7570386753185),(3, 2, -15140773506370),(2, 1, -7569390358733),(1, 1, -7569390358733),(0, 1, -7570059576870)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,62,[]⟩,⟨5,31,[]⟩]
def batchB002 : List Choice := [⟨7,18,[]⟩,⟨11,24,[19]⟩,⟨15,11,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩]
def batchB018 : List Choice := [⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB018))⟩
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB018))
end NOTTKernel.R08421

namespace NOTTKernel.R08421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08421

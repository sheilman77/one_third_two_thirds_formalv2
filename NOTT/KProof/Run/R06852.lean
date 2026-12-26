import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,53],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015749547313,[],[[231904882045900000,4,3,4],[38404755897710000,7,4,5],[1521426769312000000000,5,5,7],[115952441022950000000,25,7,20,173],[19686934140000000,1,0],[19686934140000000,1,1],[19686934140000000,1,2],[19686934140000000,1,3],[19686934140000000,1,4],[19686934140000000,1,5],[19686934140000000,1,6],[19686934140000000,1,7]]⟩
def wire : List Int := (([8,1,-17970732125226,26,0,0,0,2334798367768,0,0,1,1,1,2332829674354,0,1,0,1968693414,2,1,1,2332829674354,0,1,0,1968693414,3,2,1,2499687735070,0,2,2,-333716121432,1,-333716121432,5,2,1,4975664712220,0,1,1,-5285670075732,7,3,1,5142522772936] ++ ([0,2,5,-500574182148,3,-7928505113598,11,3,1,9843467068,0,1,3,7469532804006,15,4,1,2652678504934,0,2,11,-10571340151464,7,9959377072008,21,3,1,2328892287528,0,1,5,7940317274076,23,4,1,2495750348244,0,2,21,-667432242864,7,10587089698768,31,5,1,5906080242,0,2] ++ [23,12449221340010,15,13233862123460,37,3,1,5771318069953,0,1,5,-2386960073199,39,4,1,5938176130669,0,2,37,-667432242864,7,-3182613430932,47,5,1,3448331862667,0,2,39,12449221340010,15,-3978266788665,53,4,1,3124545645261,0,2,37,10587089698768,21,-3182613430932,55,5,1,3291403705977,0,3])) ++ ([53,-834290303580,39,13233862123460,23,-3978266788665,63,6,1,801559437975,0,3,55,14939065608012,47,15880634548152,31,-4773920146398,75,4,1,7874773654,0,1,11,7874773656,79,5,1,2650709811520,0,2,75,-13214175189330,15,9843467070,95,6,1,3937386828,0,2,79,15880634548152,31,11812160484,111,6] ++ ([1,3446363169253,0,2,79,-4773920146398,47,11812160484,127,7,1,799590744561,0,3,111,18527406972844,95,-5569573504131,63,13780853898,181,5,1,2324954900700,0,1,53,3997953722805,183,6,1,2491812961416,0,2,181,-1001148364296,55,4797544467366,191,7,1,1968693414,0,2,183,17428909876014,63,5597135211927] ++ [255,8,1,0,0,2,191,15749547312,127,6396725956488])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255],26,255,-17970732125226,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2334798367768,0,10639271960823,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255]⟩] (HAppend.hAppend [⟨1,2332829674354,0,10637303267409,[(0, 1968693414)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255]⟩] [⟨2,2332829674354,0,10637303267409,[(0, 1968693414)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,2499687735070,0,10971019388841,[(2, -333716121432),(1, -333716121432)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4975664712220,0,20561070984063,[(1, -5285670075732)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5142522772936,0,23875275651619,[(5, -500574182148),(3, -7928505113598)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,9843467068,0,3501486584835,[(3, 7469532804006)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2652678504934,0,14072826736301,[(11, -10571340151464),(7, 9959377072008)],[15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2328892287528,0,12620753709987,[(5, 7940317274076)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2495750348244,0,13288185952851,[(21, -667432242864),(7, 10587089698768)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5906080242,0,838964612841,[(23, 12449221340010),(15, 13233862123460)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,5771318069953,0,30304749762439,[(5, -2386960073199)],[37,39,47,53,55,63,111,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,5938176130669,0,33785812490711,[(37, -667432242864),(7, -3182613430932)],[39,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3448331862667,0,21493519307391,[(39, 12449221340010),(15, -3978266788665)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3124545645261,0,19717660063671,[(37, 10587089698768),(21, -3182613430932)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3291403705977,0,20551950367251,[(53, -834290303580),(39, 13233862123460),(23, -3978266788665)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,801559437975,0,5612884759239,[(55, 14939065608012),(47, 15880634548152),(31, -4773920146398)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,7874773654,0,3493611811179,[(11, 7874773656)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2650709811520,0,16707787000509,[(75, -13214175189330),(15, 9843467070)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3937386828,0,827152452357,[(79, 15880634548152),(31, 11812160484)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3446363169253,0,24924132929332,[(79, -4773920146398),(47, 11812160484)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,799590744561,0,6396725956488,[(111, 18527406972844),(95, -5569573504131),(63, 13780853898)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨22,2324954900700,0,16443511059030,[(53, 3997953722805)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,2491812961416,0,17444659423326,[(181, -1001148364296),(55, 4797544467366)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,1968693414,0,15749547312,[(183, 17428909876014),(63, 5597135211927)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 15749547312),(127, 6396725956488)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191]⟩
def initial : Sparse.Cells := [(25, 100, 153811491694547),(24, 40, 89285555904617),(23, 12, -150290110513235),(22, 2, -25555126100765),(21, 60, -319907603491830),(20, 16, -341803339515480),(19, 16, -59524425356630),(18, 7, -137176696603230),(17, 2, -21650143951164),(16, 28, -126291038028272),(15, 10, -170708132357538),(14, 2, -33551033546375),(13, 9, -171315511331820),(12, 4, -112073643139779),(11, 1, -25641393580743),(10, 9, -33618480034820),(9, 4, -60437256403404),(8, 1, -15314116233468),(7, 5, -89147419608756),(6, 2, -21665893498476),(5, 3, -76216977023376),(4, 1, -23254433507544),(3, 2, -36604959106488),(2, 1, -17968763431812),(1, 1, -17968763431812),(0, 1, -17970732125226)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,34,[]⟩,⟨2,38,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,8,[]⟩,⟨7,8,[]⟩,⟨11,25,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩]
def batchB008 : List Choice := [⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,6,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R06852

namespace NOTTKernel.R06852
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,53],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06852

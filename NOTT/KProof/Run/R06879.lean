import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016988601624,[],[[183213393940400000,4,3,4],[40839330302980000,7,4,5],[1368789424873000000000,5,5,7],[135757180271250000000,25,7,20,173],[21235752030000000,1,0],[21235752030000000,1,1],[21235752030000000,1,2],[21235752030000000,1,3],[21235752030000000,1,4],[21235752030000000,1,5],[21235752030000000,1,6],[21235752030000000,1,7]]⟩
def wire : List Int := (([8,1,-21512466224382,22,0,0,0,2732132207047,0,0,1,1,1,2730008631844,0,1,0,2123575203,2,1,1,2730008631844,0,1,0,2123575203,3,2,1,2861264407430,0,2,2,-262511551172,1,-262511551172,5,2,1,5245115386984,0,1,1,-5030213510280,7,3,1,5376371162570] ++ [0,2,5,-393767326758,3,-7545320265420,11,3,1,893627542035,0,1,3,5902910596185,15,4,1,3408734297175,0,2,11,-10060427020560,7,7870547461580,21,3,1,1842751815418,0,1,5,10207090714698,23,4,1,1974007591004,0,2,21,-525023102344,7,13609454286264,31,5,1,6370725609,0,2]) ++ ([23,9838184326975,15,17011817857830,37,3,1,6589345992333,0,1,5,-4032691816047,39,4,1,6720601767919,0,2,37,-525023102344,7,-5376922421396,47,5,1,4752964902524,0,2,39,9838184326975,15,-6721153026745,53,4,1,3186982420767,0,2,37,13609454286264,21,-5376922421396,55,5,1,3318238196353,0,3] ++ ([53,-656278877930,39,17011817857830,23,-6721153026745,63,6,1,1350601330958,0,3,55,11805821192370,47,20414181429396,31,-8065383632094,79,5,1,3406610721972,0,1,15,10617876015,95,6,1,4247150406,0,2,79,20414181429396,31,12741451218,111,6,1,4750841327321,0,2,79,-8065383632094,47,12741451218,127,7] ++ [1,1348477755755,0,3,111,23816545000962,95,-9409614237443,63,14865026421,255,8,1,0,0,1,127,10787822046040])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255],22,255,-21512466224382,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2732132207047,0,13984862717301,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] [⟨1,2730008631844,0,13982739142098,[(0, 2123575203)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2730008631844,0,13982739142098,[(0, 2123575203)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,2861264407430,0,14245250693270,[(2, -262511551172),(1, -262511551172)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5245115386984,0,20911201199144,[(1, -5030213510280)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5376371162570,0,24838587873054,[(5, -393767326758),(3, -7545320265420)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,893627542035,0,8342340097085,[(3, 5902910596185)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3408734297175,0,18402767117645,[(11, -10060427020560),(7, 7870547461580)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1842751815418,0,10704110484446,[(5, 10207090714698)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1974007591004,0,11229133586790,[(21, -525023102344),(7, 13609454286264)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6370725609,0,1390949259815,[(23, 9838184326975),(15, 17011817857830)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,6589345992333,0,35561683673165,[(5, -4032691816047)],[37,39,47,53,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6720601767919,0,39620326122661,[(37, -525023102344),(7, -5376922421396)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,4752964902524,0,31216868501857,[(39, 9838184326975),(15, -6721153026745)],[47,63,111,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3186982420767,0,21952229386901,[(37, 13609454286264),(21, -5376922421396)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,3318238196353,0,22608508264831,[(53, -656278877930),(39, 17011817857830),(23, -6721153026745)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1350601330958,0,10802687072461,[(55, 11805821192370),(47, 20414181429396),(31, -8065383632094)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,3406610721972,0,21792389237993,[(15, 10617876015)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4247150406,0,1378207808597,[(79, 20414181429396),(31, 12741451218)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4750841327321,0,34604367047002,[(79, -8065383632094),(47, 12741451218)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1348477755755,0,10787822046040,[(111, 23816545000962),(95, -9409614237443),(63, 14865026421)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 10787822046040)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 56, 92881555238394),(20, 56, -511236479339846),(19, 14, -394851436869997),(18, 14, -62589844485947),(17, 5, -113766681902396),(16, 28, -255908449412956),(15, 10, -193224588852788),(14, 2, -38674181555399),(13, 9, -240872509868093),(12, 4, -132799710759797),(11, 1, -30573247975506),(10, 9, -51008742791493),(9, 4, -61600798106072),(8, 1, -16333465444761),(7, 5, -113819771282471),(6, 2, -31739887208332),(5, 3, -85570672417759),(4, 1, -26540556159459),(3, 2, -43545708400702),(2, 1, -21510342649179),(1, 1, -21510342649179),(0, 1, -21512466224382)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,15,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩]
def batchB005 : List Choice := [⟨11,12,[]⟩,⟨15,6,[]⟩,⟨21,17,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06879

namespace NOTTKernel.R06879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06879

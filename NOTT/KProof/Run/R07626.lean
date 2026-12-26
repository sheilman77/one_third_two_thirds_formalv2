import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005290668328,[],[[146313172505700000,0,4,5],[262115022399500000,0,5,6],[64462697934600000,2,1,2],[11674669147260000,7,3,4],[11229740086700000,7,4,5],[12900097684530000000,1,6],[104676921016900000,4,5,6],[7558097610000000,1,0],[7558097610000000,1,1],[7558097610000000,1,2],[7558097610000000,1,3],[7558097610000000,1,4],[7558097610000000,1,5]]⟩
def wire : List Int := (([7,3,-9908478904188,26,0,0,0,1294544627015,0,0,1,1,1,1649108805610,0,1,0,-354564178595,2,1,1,4534858562,0,1,0,1290009768453,3,2,1,359099037157,0,2,2,-709128357190,1,2580019536906,5,2,1,3013811753042,0,1,1,-2729405894864,7,3,1,2013975886245] ++ ([0,2,5,2999507600391,3,-4964630547264,15,4,1,555579260103,0,1,7,5833586504568,23,4,1,1778597792686,0,1,7,941512374236,31,5,1,320201166544,0,2,23,7291983130710,15,1176890467795,33,2,1,1648352995850,0,1,1,1464643344577,35,3,1,358343227397,0,2,33,3870029305359] ++ [3,1465399154337,37,3,1,3013055943282,0,2,33,-4094108842296,5,1465399154337,39,4,1,2013220076485,0,3,37,3999343467188,35,-6619507396352,7,1466154964097,47,5,1,554823450343,0,2,39,7291983130710,15,1466910773857,55,5,1,1777841982926,0,2,39,1176890467795,23,3779048800,63,6,1,319445356784])) ++ ([0,3,55,8750379756852,47,1412268561354,31,4534858560,69,3,1,2694366396258,0,1,5,3579486294347,71,4,1,1694530529461,0,2,69,3999343467188,7,3898931651131,79,5,1,236133903319,0,2,71,7291983130710,15,4218377007915,87,5,1,1459152435902,0,2,71,1176890467795,23,4218377007915,95,6] ++ ([1,755809760,0,3,87,8750379756852,79,1412268561354,31,4537822364699,101,4,1,2693610586498,0,2,69,1466154964097,37,1277781427136,103,5,1,1693774719701,0,3,101,4999179333985,71,1466910773857,39,1597226783920,111,6,1,235378093559,0,3,103,8750379756852,79,1467666583617,47,1916672140704,119,6,1,1458396626142] ++ [0,3,103,1412268561354,87,4534858560,55,1916672140704,127,7,1,0,0,4,119,10208776382994,111,1647646654913,95,5290668320,63,2236117497488])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127],26,127,-9908478904188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1294544627015,0,4867380192410,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] (HAppend.hAppend [⟨1,1649108805610,0,6866518318053,[(0, -354564178595)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] [⟨2,4534858562,0,3577370423957,[(0, 1290009768453)],[2,3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,359099037157,0,4286498781147,[(2, -709128357190),(1, 2580019536906)],[3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3013811753042,0,12250636928802,[(1, -2729405894864)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2013975886245,0,9251129328411,[(5, 2999507600391),(3, -4964630547264)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,555579260103,0,3417542823843,[(7, 5833586504568)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1778597792686,0,9532635486758,[(7, 941512374236)],[23,31,55,63,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,320201166544,0,2240652356048,[(23, 7291983130710),(15, 1176890467795)],[31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1648352995850,0,8106823835334,[(1, 1464643344577)],[33,35,37,39,47,55,63,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,358343227397,0,4236794529975,[(33, 3870029305359),(3, 1465399154337)],[35,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3013055943282,0,14855645393515,[(33, -4094108842296),(5, 1465399154337)],[37,39,47,55,63,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,2013220076485,0,10856301926327,[(37, 3999343467188),(35, -6619507396352),(7, 1466154964097)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,554823450343,0,3564318795617,[(39, 7291983130710),(15, 1466910773857)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1777841982926,0,10986497254340,[(39, 1176890467795),(23, 3779048800)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,319445356784,0,2236117497488,[(55, 8750379756852),(47, 1412268561354),(31, 4534858560)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2694366396258,0,12708885827572,[(5, 3579486294347)],[69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1694530529461,0,8709542360384,[(69, 3999343467188),(7, 3898931651131)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,236133903319,0,1417559229674,[(71, 7291983130710),(15, 4218377007915)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1459152435902,0,8755670425172,[(71, 1176890467795),(23, 4218377007915)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,755809760,0,5290668320,[(87, 8750379756852),(79, 1412268561354),(31, 4537822364699)],[95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨21,2693610586498,0,15397205745750,[(69, 1466154964097),(37, 1277781427136)],[101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,1693774719701,0,10398026411765,[(101, 4999179333985),(71, 1466910773857),(39, 1597226783920)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,235378093559,0,1647646654913,[(103, 8750379756852),(79, 1467666583617),(47, 1916672140704)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,1458396626142,0,10208776382994,[(103, 1412268561354),(87, 4534858560),(55, 1916672140704)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 10208776382994),(111, 1647646654913),(95, 5290668320),(63, 2236117497488)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,69,71,79,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(25, 114, 158176392177184),(24, 33, -232239247340231),(23, 33, -4802705420219),(22, 15, -114639401113067),(21, 3, -29810803268743),(20, 20, 14577853336531),(19, 7, -47395241266258),(18, 7, -8258648223602),(17, 4, -30649647773305),(16, 1, -9412962683300),(15, 28, -73338571945892),(14, 11, -112503770938880),(13, 11, -44517412069393),(12, 8, -87821945439762),(11, 2, -24419558403812),(10, 3, -19008193162975),(9, 1, -8798399738206),(8, 6, -28133729589245),(7, 3, -34108286387878),(6, 3, -19432063996882),(5, 3, -36932823510586),(4, 1, -12992448977647),(3, 2, -17010621038802),(2, 1, -8618469135735),(1, 1, -10263043082783),(0, 1, -9908478904188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,33,[]⟩,⟨3,14,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨15,12,[6,8,11]⟩,⟨23,2,[]⟩,⟨31,3,[2]⟩]
def batchB008 : List Choice := [⟨33,2,[]⟩,⟨35,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07626

namespace NOTTKernel.R07626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07626

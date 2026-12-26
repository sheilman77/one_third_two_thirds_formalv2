import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030062462576,[],[[19964112812240000,7,4,5],[1996411281224000000000,5,5,7],[3003588718776000,12,3,5],[150179435938800000000,25,7,20,173],[37578078220000000,1,0],[37578078220000000,1,1],[37578078220000000,1,2],[37578078220000000,1,3],[37578078220000000,1,4],[37578078220000000,1,5],[37578078220000000,1,6],[37578078220000000,1,7]]⟩
def wire : List Int := (([8,1,-21393406874157,30,0,0,0,3033651181351,0,0,1,1,1,3029893373529,0,1,0,3757807822,2,1,1,3029893373529,0,1,0,3757807822,3,2,1,3026135565707,0,2,2,7515615644,1,7515615644,5,2,1,5518754870880,0,1,1,-4977722994702,7,3,1,5514997063058] ++ ([0,2,5,11273423466,3,-7466584492053,11,3,1,18789039109,0,1,3,9022039579794,15,4,1,2507650536460,0,2,11,-9955445989404,7,12029386106392,21,3,1,3022377757886,0,1,5,7489131338982,23,4,1,3018619950064,0,2,21,15031231288,7,9985508451976,31,5,1,11273423466,0,2] ++ [23,15036732632990,15,12481885564970,37,3,1,6522174500610,0,1,5,-3010258889190,39,4,1,6518416692788,0,2,37,15031231288,7,-4013678518920,47,5,1,3511070166190,0,2,39,15036732632990,15,-5017098148650,53,4,1,4025797387616,0,2,37,9985508451976,21,-4013678518920,55,5,1,4022039579794,0,3])) ++ (([53,18789039110,39,12481885564970,23,-5017098148650,63,6,1,1014693053196,0,3,55,18044079159588,47,14978262677964,31,-6020517778380,75,4,1,15031231287,0,1,11,15031231288,79,5,1,2503892728638,0,2,75,-12444307486755,15,18789039110,95,6,1,7515615644,0,2,79,14978262677964,31,22546846932,111,6] ++ [1,3507312358368,0,2,79,-6020517778380,47,22546846932,127,7,1,1010935245374,0,3,111,17474639790958,95,-7023937408110,63,26304654754,165,4,1,5511239255236,0,1,37,4043740981496,167,5,1,5507481447414,0,2,165,18789039110,39,5054676226870,175,6,1,2500134920816,0,2,167,18044079159588,47,6065611472244]) ++ ([181,5,1,3014862142242,0,2,165,12481885564970,53,5054676226870,183,6,1,3011104334420,0,3,181,22546846932,167,14978262677964,55,6065611472244,191,7,1,3757807822,0,3,183,21051425686186,175,17474639790958,63,7076546717618,239,7,1,2496377112994,0,2,175,26304654754,111,7076546717618,255,8,1,0] ++ [0,3,239,19971016903952,191,30062462576,127,8087481962992])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,165,167,175,181,183,191,239,255],30,255,-21393406874157,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3033651181351,0,12645843980639,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,165,167,175,181,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3029893373529,0,12642086172817,[(0, 3757807822)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,165,167,175,181,183,191,239,255]⟩] [⟨2,3029893373529,0,12642086172817,[(0, 3757807822)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3026135565707,0,12634570557173,[(2, 7515615644),(1, 7515615644)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5518754870880,0,23626986605074,[(1, -4977722994702)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5514997063058,0,25597363073176,[(5, 11273423466),(3, -7466584492053)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,18789039109,0,3612530977379,[(3, 9022039579794)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2507650536460,0,13567976966784,[(11, -9955445989404),(7, 12029386106392)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3022377757886,0,16137855266092,[(5, 7489131338982)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3018619950064,0,16122824034804,[(21, 15031231288),(7, 9985508451976)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,11273423466,0,1086091401814,[(23, 15036732632990),(15, 12481885564970)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,6522174500610,0,35154985830868,[(5, -3010258889190)],[37,39,47,53,55,63,111,127,165,167,175,181,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6518416692788,0,37121604491148,[(37, 15031231288),(7, -4013678518920)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3511070166190,0,22084871858158,[(39, 15036732632990),(15, -5017098148650)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,4025797387616,0,25169477378892,[(37, 9985508451976),(21, -4013678518920)],[53,55,63,127,181,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4022039579794,0,25150688339782,[(53, 18789039110),(39, 12481885564970),(23, -5017098148650)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1014693053196,0,7106609180194,[(55, 18044079159588),(47, 14978262677964),(31, -6020517778380)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,15031231287,0,3597499746091,[(11, 15031231288)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,2503892728638,0,16041807232846,[(75, -12444307486755),(15, 18789039110)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7515615644,0,1063544554882,[(79, 14978262677964),(31, 22546846932)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3507312358368,0,25562121753950,[(79, -6020517778380),(47, 22546846932)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1010935245374,0,8087481962992,[(111, 17474639790958),(95, -7023937408110),(63, 26304654754)],[127,255]⟩]) (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨22,5511239255236,0,33585920560664,[(37, 4043740981496)],[165,167,175,181,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5507481447414,0,35548781413122,[(165, 18789039110),(39, 5054676226870)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2500134920816,0,17504702253534,[(167, 18044079159588),(47, 6065611472244)],[175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨25,3014862142242,0,21104034995694,[(165, 12481885564970),(53, 5054676226870)],[181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3011104334420,0,21081488148762,[(181, 22546846932),(167, 14978262677964),(55, 6065611472244)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3757807822,0,30062462576,[(183, 21051425686186),(175, 17474639790958),(63, 7076546717618)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,2496377112994,0,19971016903952,[(175, 26304654754),(111, 7076546717618)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 19971016903952),(191, 30062462576),(127, 8087481962992)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,165,167,175,181,183,191,239]⟩
def initial : Sparse.Cells := [(29, 150, 435665778389024),(28, 30, -422155979801320),(27, 60, 226472472580944),(26, 18, -250769893309472),(25, 3, -45026693689247),(24, 14, -168734852707296),(23, 5, -130553565820899),(22, 1, -25333889968731),(21, 60, -454833887043240),(20, 16, -367014139742468),(19, 16, -80030806839100),(18, 7, -142081250981663),(17, 2, -24690125279218),(16, 28, -175736708920352),(15, 10, -210804702452382),(14, 2, -42284041739226),(13, 9, -182992185934533),(12, 4, -125457169798758),(11, 1, -29377630950227),(10, 9, -43000316225573),(9, 4, -72960218657898),(8, 1, -18878240722055),(7, 5, -92596455924485),(6, 2, -24720187741794),(5, 3, -84053534523059),(4, 1, -26367372061037),(3, 2, -42764266901382),(2, 1, -21389649066335),(1, 1, -21389649066335),(0, 1, -21393406874157)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,39,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,34,[]⟩]
def batchB006 : List Choice := [⟨15,10,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R06849

namespace NOTTKernel.R06849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06849

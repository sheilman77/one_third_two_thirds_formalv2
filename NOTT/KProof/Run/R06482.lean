import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000611636723,[],[[288676416169200000,0,1,2],[292247105145000000,0,2,3],[340948906482400000,0,3,4],[4354542690900000,0,5,6],[58761053726200000,0,7,8],[150119757862000000,27,9418],[679596360000000,1,0],[679596360000000,1,1],[679596360000000,1,2],[679596360000000,1,3],[679596360000000,1,4],[679596360000000,1,5],[679596360000000,1,6],[679596360000000,1,7],[679596360000000,1,8]]⟩
def wire : List Int := (([9,6,-4704622935911,20,0,0,0,150731394586,-900718547172,0,1,1,0,150663434950,-900718547172,1,0,67959636,2,1,1,150663434950,0,1,0,67959636,3,2,1,150595475314,0,2,2,135919272,1,135919272,5,2,1,150595475314,-900718547172,1,1,2886900080964,7,3,1,150527515678] ++ [0,2,5,203878908,3,203878908,9,2,1,150595475314,-900718547172,1,1,2922606970722,11,3,1,150527515678,0,2,9,203878908,3,2922674930358,13,3,1,150527515678,-900718547172,2,9,2886968040600,5,203878908,15,4,1,150459556042,0,3,13,271838544,11,271838544,7,271838544,23,4]) ++ ([1,150459556042,0,1,7,3409760903368,31,5,1,150391596406,0,2,23,339798180,15,339798180,55,5,1,150391596406,0,1,23,339798180,63,6,1,150323636770,0,2,55,407757816,31,407757816,95,6,1,150323636770,0,1,31,43953184725,127,7,1,150255677134,0,2] ++ [95,475717452,63,475717452,191,7,1,150255677134,0,1,63,475717452,255,8,1,150187717498,0,2,191,543677088,127,543677088,383,8,1,67959636,0,1,127,1789112277246,511,9,1,0,0,2,383,611636724,255,1351689457482]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,383,511],20,511,-4704622935911,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,150731394586,-900718547172,1354136004378,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,383,511]⟩] [⟨1,150663434950,-900718547172,1354068044742,[(0, 67959636)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,150663434950,0,1354068044742,[(0, 67959636)],[2,3,7,11,15,23,31,55,63,95,127,191,255,383,511]⟩] [⟨3,150595475314,0,1353932125470,[(2, 135919272),(1, 135919272)],[3,7,11,15,23,31,55,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,150595475314,-900718547172,1353932125470,[(1, 2886900080964)],[5,7,13,15,23,31,55,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,150527515678,0,1353728246562,[(5, 203878908),(3, 203878908)],[7,15,23,31,55,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,150595475314,-900718547172,1353932125470,[(1, 2922606970722)],[9,11,13,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,150527515678,0,1353728246562,[(9, 203878908),(3, 2922674930358)],[11,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,150527515678,-900718547172,1353728246562,[(9, 2886968040600),(5, 203878908)],[13,15,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,150459556042,0,1353456408018,[(13, 271838544),(11, 271838544),(7, 271838544)],[15,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,150459556042,0,1353456408018,[(7, 3409760903368)],[23,31,55,63,95,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,150391596406,0,1353116609838,[(23, 339798180),(15, 339798180)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,150391596406,0,1353116609838,[(23, 339798180)],[55,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,150323636770,0,1352708852022,[(55, 407757816),(31, 407757816)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,150323636770,0,1352708852022,[(31, 43953184725)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,150255677134,0,1352233134570,[(95, 475717452),(63, 475717452)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,150255677134,0,1352233134570,[(63, 475717452)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,150187717498,0,1351689457482,[(191, 543677088),(127, 543677088)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,67959636,0,611636724,[(127, 1789112277246)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 611636724),(255, 1351689457482)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(19, 64, 4136839562578),(18, 25, 7684852424818),(17, 39, -56279192622138),(16, 14, -19257441522238),(15, 25, -37042954506332),(14, 11, -17790745876066),(13, 14, -19264101566566),(12, 3, -995579267949),(11, 11, -18274230908041),(10, 3, -996598662489),(9, 8, -17281370025532),(8, 2, -2513868075700),(7, 3, -5345232379935),(6, 1, -2682666552725),(5, 3, -11225881372593),(4, 1, -2718373442483),(3, 2, -9408838114006),(2, 1, -4704554976275),(1, 1, -5605273523447),(0, 1, -5605341483083)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,157,[]⟩]
def batchB001 : List Choice := [⟨3,68,[]⟩]
def batchB002 : List Choice := [⟨5,27,[]⟩,⟨7,18,[]⟩,⟨9,16,[]⟩,⟨11,21,[]⟩]
def batchB006 : List Choice := [⟨13,16,[]⟩,⟨15,13,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 13269534133576377578513245560467284071681557002983965091133365285600240245823731667470532293270011906006051155825951772339042983370046709531765694164987729871754699669795397958953135455071934352288851936782495068746801649233441787848044406324588890630558453734654206534665607139593577357442933213917724020905497122738012099983337536267767518566627123688140586647051631907810227288009666774407985876631990808988239824152162803482685617599079853685888323178777531059810508055796819426012040076550127635)] 13 1388859987047476936654907734814347216558082)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 9, 1126099675887456759175048856489740542154023610266316167528838852042198282234096751798916083775378449339448737633380200348977375539019230643548118393635661156538992750315674220488540000170086162696875640845816058790560694099667765078434412660030083176094205323608939667749736953826876323856472136766328851)] 4 816308090895),(Sparse.frame 126 [(2251799813685248, 12, 1261657522841711567037546807854951962785032738820340851443675239129120821842910264702956519522831136963275662703354357245564996929939205155207775799100278570555340238306743773047703100689824115375713874744450891554255087362935723266911654899715325025455924790555642676901846338295556493541971922366373622882554731225133178337663255802604656333928893086931227428155266853817847818749468401731178233365438483)] 6 4577329020479272983),(Sparse.frame 127 [(1125899906842624, 15, 13269534133576377578513245560467284071681557002983965091133365285600240245823731667470532293270011906006051155825951772339042983370046709531765694164987729871754699669795397958953135455071934352288851936782495068746801649233441787848044406324588890630558453734654206534665607139593577357442933213917724020905497122738012099983337536267767518566627123688140586647051631907810227288009666774407985876631990808988239824152162803482685617599079853685888323178777531059810508055796819426012040076550127635)] 10 161684582364684545511252681586699)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 157 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 61 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R06482

namespace NOTTKernel.R06482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06482

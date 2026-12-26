import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070296967170,[],[[49110911055740000,7,5,6],[2352411235254000000000,5,6,8],[8890889442550000,32,7,20000,171607,9245,3],[12793399351605000000,32,8,200,1849,9245,3],[78107741300000000,1,0],[78107741300000000,1,1],[78107741300000000,1,2],[78107741300000000,1,3],[78107741300000000,1,4],[78107741300000000,1,5],[78107741300000000,1,6],[78107741300000000,1,7],[78107741300000000,1,8]]⟩
def wire : List Int := (([9,7,-22968712707844,24,0,0,0,2806794626341,0,0,1,1,0,2798983852211,0,1,0,7810774130,2,1,0,2798983852211,0,1,0,7810774130,3,2,1,2791173078081,0,2,2,15621548260,1,15621548260,5,2,1,2791173078081,0,1,1,15621548260,7,3,1,6356425233496] ++ [0,2,5,-10695756466245,3,-10695756466245,15,4,1,6348614459366,0,1,7,31243096520,23,4,1,6348614459366,0,1,7,31243096520,31,5,1,6340803685236,0,2,23,39053870650,15,39053870650,47,5,1,209060885372,0,1,15,30697767869970,63,6,1,201250111242,0,2,47,46864644780]) ++ ([31,36837321443964,71,4,1,6554883094432,0,1,7,-793831443744,79,5,1,6547072320302,0,2,71,39053870650,15,-992289304680,87,5,1,6547072320302,0,2,71,39053870650,23,-992289304680,95,6,1,6539261546172,0,3,87,46864644780,79,46864644780,31,-1190747165616,111,6,1,407518746308,0,2] ++ ([79,36837321443964,47,-1190747165616,127,7,1,399707972178,0,3,111,54675418910,95,42976875017958,63,-1389205026552,191,7,1,15621548261,0,1,63,1299399940867,255,8,1,214079409197,0,2,191,-1587662887488,127,1485028503848,335,6,1,6332992911105,0,1,79,1284476455182,351,7,1,6325182136975,0,2] ++ [335,54675418910,95,1498555864379,367,7,1,193439337111,0,2,335,42976875017958,111,1498555864379,383,8,1,185628562981,0,3,367,62486193040,351,49116428591952,127,1712635273576,511,9,1,0,0,2,383,1670657066829,255,1926714682773])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511],24,511,-22968712707844,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2806794626341,0,21742003203567,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] [⟨1,2798983852211,0,21734192429437,[(0, 7810774130)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend [⟨2,2798983852211,0,21734192429437,[(0, 7810774130)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend [⟨3,2791173078081,0,21718570881177,[(2, 15621548260),(1, 15621548260)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2791173078081,0,21718570881177,[(1, 15621548260)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6356425233496,0,32414327347422,[(5, -10695756466245),(3, -10695756466245)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6348614459366,0,32383084250902,[(7, 31243096520)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6348614459366,0,38514827050766,[(7, 31243096520)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6340803685236,0,38475773180116,[(23, 39053870650),(15, 39053870650)],[31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,209060885372,0,1685316380932,[(15, 30697767869970)],[47,63,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,201250111242,0,1638451736152,[(47, 46864644780),(31, 36837321443964)],[63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,6554883094432,0,40108074438862,[(7, -793831443744)],[71,79,87,95,111,127,255,335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6547072320302,0,40069020568212,[(71, 39053870650),(15, -992289304680)],[79,95,111,127,255,335,351,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6547072320302,0,46407032003143,[(71, 39053870650),(23, -992289304680)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6539261546172,0,46360167358363,[(87, 46864644780),(79, 46864644780),(31, -1190747165616)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,407518746308,0,3231699124248,[(79, 36837321443964),(47, -1190747165616)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,399707972178,0,3383292340405,[(111, 54675418910),(95, 42976875017958),(63, -1389205026552)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,15621548261,0,339051795285,[(63, 1299399940867)],[191,255,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,214079409197,0,1926714682773,[(191, -1587662887488),(127, 1485028503848)],[255,511]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨19,6332992911105,0,44710018277827,[(79, 1284476455182)],[335,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6325182136975,0,50787085658781,[(335, 54675418910),(95, 1498555864379)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,193439337111,0,1733143259869,[(335, 42976875017958),(111, 1498555864379)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,185628562981,0,1670657066829,[(367, 62486193040),(351, 49116428591952),(127, 1712635273576)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(383, 1670657066829),(255, 1926714682773)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,335,351,367,383]⟩
def initial : Sparse.Cells := [(23, 120, 1099673134193490),(22, 75, 673496053126548),(21, 15, 73783336221648),(20, 24, -793978707122004),(19, 6, -199286833722864),(18, 45, 214175640329982),(17, 9, 22698605103126),(16, 36, 152304975075720),(15, 9, 1721917057353),(14, 18, -621993931471422),(13, 6, -206993692453956),(12, 6, -206993692453956),(11, 3, -103304604886329),(10, 9, 11004005635323),(9, 3, -8736077655627),(8, 6, -201424439307174),(7, 3, -100829381265537),(6, 3, -100829381265537),(5, 3, -100923110555097),(4, 1, -22945280385454),(3, 2, -45890560770908),(2, 1, -22960901933714),(1, 1, -22960901933714),(0, 1, -22968712707844)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10231

namespace NOTTKernel.R10231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10231

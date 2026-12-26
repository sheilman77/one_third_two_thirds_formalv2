import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005718234969,[],[[294694601941400000,0,6,7],[23887025776740000,7,5,6],[222660568388700000,4,6,7],[24383810784660000000,1,8],[6353594410000000,1,0],[6353594410000000,1,1],[6353594410000000,1,2],[6353594410000000,1,3],[6353594410000000,1,4],[6353594410000000,1,5],[6353594410000000,1,6],[6353594410000000,1,7]]⟩
def wire : List Int := (([9,7,-24613086305971,29,0,0,0,2443463953991,0,0,1,1,0,2442828594550,0,1,0,635359441,2,1,0,2442828594550,0,1,0,635359441,3,2,1,2442193235109,0,2,2,1270718882,1,1270718882,5,2,1,3198002154577,0,1,1,-1510347120054,7,3,1,3197366795136] ++ ([0,2,5,1906078323,3,-2265520680081,11,3,1,2441557875668,0,1,3,1906078323,15,4,1,3196731435695,0,2,11,-3020694240108,7,2541437764,21,3,1,3197366795136,0,1,5,1906078323,23,4,1,3196731435695,0,2,21,2541437764,7,2541437764,31,5,1,3358192970041,0,2] ++ [23,-807307671730,15,-807307671730,47,5,1,213681472900,0,1,15,14915249813975,63,6,1,375143007246,0,2,47,-968769206076,31,17898299776770,69,3,1,3197366795137,0,1,5,1906078320,71,4,1,3196731435696,0,2,69,2541437764,7,2541437760,79,5,1,3196096076255,0,2,71,3176797205])) ++ ([15,3176797200,85,4,1,3196731435696,0,2,69,2541437764,21,2541437760,87,5,1,3196096076255,0,3,85,3176797205,71,3176797205,23,3176797200,95,6,1,3357557610601,0,3,87,-968769206076,79,-968769206076,31,3812156640,111,6,1,213046113460,0,2,79,17898299776770,47,3812156640,127,7] ++ ([1,374507647806,0,3,111,-1130230740422,95,20881349739565,63,4447516080,159,6,1,5422066400701,0,1,31,-9436294564546,191,7,1,2439016437906,0,2,159,20881349739565,63,-11500167995206,223,7,1,5421431041261,0,2,159,4447516080,95,-14447114014620,255,8,1,2438381078466,0,3,223,23864399702360,191,5082875520] ++ [127,-16510987445280,415,7,1,2983685322235,0,1,159,17068667549262,447,8,1,635359440,0,2,415,23864399702360,191,19507048627728,479,8,1,2983049962795,0,2,415,5082875520,223,19507048627728,511,9,1,0,0,3,479,26847449665155,447,5718234960,255,21945429706194])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,415,447,479,511],29,511,-24613086305971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2443463953991,0,16206391407645,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2442828594550,0,16205756048204,[(0, 635359441)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨2,2442828594550,0,16205756048204,[(0, 635359441)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2442193235109,0,16204485329322,[(2, 1270718882),(1, 1270718882)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3198002154577,0,19227721007194,[(1, -1510347120054)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3197366795136,0,19225814928871,[(5, 1906078323),(3, -2265520680081)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2441557875668,0,16202579250999,[(3, 1906078323)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3196731435695,0,19223273491107,[(11, -3020694240108),(7, 2541437764)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3197366795136,0,22532423319798,[(5, 1906078323)],[21,23,31,63,85,87,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3196731435695,0,22529881882034,[(21, 2541437764),(7, 2541437764)],[23,31,63,87,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3358192970041,0,23337189553764,[(23, -807307671730),(15, -807307671730)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,213681472900,0,4308023677132,[(15, 14915249813975)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,375143007246,0,5438889776994,[(47, -968769206076),(31, 17898299776770)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3197366795137,0,22208229532231,[(5, 1906078320)],[69,71,79,85,87,95,111,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,3196731435696,0,22205688094467,[(69, 2541437764),(7, 2541437760)],[71,79,87,95,111,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3196096076255,0,22202511297262,[(71, 3176797205),(15, 3176797200)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3196731435696,0,25350199591608,[(69, 2541437764),(21, 2541437760)],[85,87,95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3196096076255,0,25347022794403,[(85, 3176797205),(71, 3176797205),(23, 3176797200)],[87,95,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3357557610601,0,26315792000479,[(87, -968769206076),(79, -968769206076),(31, 3812156640)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,213046113460,0,4304211520492,[(79, 17898299776770),(47, 3812156640)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,374507647806,0,5434442260914,[(111, -1130230740422),(95, 20881349739565),(63, 4447516080)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5422066400701,0,40394116602253,[(31, -9436294564546)],[159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2439016437906,0,19512766862688,[(159, 20881349739565),(63, -11500167995206)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5421431041261,0,45809829408554,[(159, 4447516080),(95, -14447114014620)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,2438381078466,0,21945429706194,[(223, 23864399702360),(191, 5082875520),(127, -16510987445280)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2983685322235,0,23870117937320,[(159, 17068667549262)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,635359440,0,5718234960,[(415, 23864399702360),(191, 19507048627728)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,2983049962795,0,26847449665155,[(415, 5082875520),(223, 19507048627728)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 26847449665155),(447, 5718234960),(255, 21945429706194)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(28, 194, 331184536870402),(27, 46, -967670413796785),(26, 32, 24694525957486),(25, 9, -179686038493343),(24, 116, -2506675089324653),(23, 37, -1509790920409058),(22, 23, -459061151308155),(21, 9, -333304046436701),(20, 56, -496307415796040),(19, 14, -140529633560700),(18, 28, -772007709207717),(17, 10, -264174973210834),(16, 2, -52236701101001),(15, 9, -241083035135412),(14, 4, -105985020040939),(13, 1, -26120891988264),(12, 14, -152686900594655),(11, 5, -60550357199418),(10, 9, -248377395355787),(9, 4, -105985020040924),(8, 1, -26120891988261),(7, 5, -135126606269293),(6, 2, -49218548298650),(5, 3, -79874293803719),(4, 1, -26122798066584),(3, 2, -49222360455296),(2, 1, -24612450946530),(1, 1, -24612450946530),(0, 1, -24613086305971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[]⟩]
def batchB001 : List Choice := [⟨5,41,[]⟩,⟨7,33,[]⟩]
def batchB003 : List Choice := [⟨11,40,[]⟩,⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,21,[]⟩,⟨63,4,[]⟩,⟨69,10,[]⟩,⟨71,8,[]⟩,⟨79,6,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R09058

namespace NOTTKernel.R09058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09058

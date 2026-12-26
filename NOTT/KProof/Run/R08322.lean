import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006539688504,[],[[118579372437100000,0,3,4],[618154988162000000,0,4,5],[99061842318200000,4,3,4],[6514195476450000,7,4,5],[1044161375400000000,1,6],[8878372077680000000,1,7],[8174610630000000,1,0],[8174610630000000,1,1],[8174610630000000,1,2],[8174610630000000,1,3],[8174610630000000,1,4],[8174610630000000,1,5]]⟩
def wire : List Int := (([8,7,-11063122983393,29,0,0,0,997158111683,0,0,1,1,0,996340650620,0,1,0,817461063,2,1,0,996340650620,0,1,0,817461063,3,2,1,1067640210765,0,2,2,-142599120290,1,-142599120290,5,2,1,1229550539333,0,1,1,-466419777426,7,3,1,1300850099478] ++ ([0,2,5,-213898680435,3,-699629666139,11,3,1,4087305313,0,1,3,3190658716356,15,4,1,237297194026,0,2,11,-932839554852,7,4254211621808,21,3,1,1333904604033,0,1,5,872731530271,23,4,1,1405204164178,0,2,21,-285198240580,7,768377465571,31,5,1,341651258726,0,2] ++ [23,5317764527260,15,-521770323500,37,3,1,1880152625915,0,1,5,4229743621874,39,4,1,1951452186060,0,2,37,-285198240580,7,3579141535292,47,5,1,887899280608,0,2,39,5317764527260,15,2928539448710,53,4,1,1984506690615,0,2,37,768377465571,21,-2602408346328,55,5,1,2055806250760,0,3])) ++ ([53,-356497800725,39,664023400871,23,-3253010432910,63,6,1,992253345308,0,3,55,6381317432712,47,-626124388200,31,-3903612519492,85,4,1,1229488466493,0,1,21,417664550160,87,5,1,1300788026638,0,2,85,-356497800725,23,522080687700,95,6,1,237235121186,0,2,87,6381317432712,31,626496825240,117,5] ++ ([1,1880090553075,0,2,85,-3253010432910,53,522080687700,119,6,1,1951390113220,0,3,117,-427797360870,87,-3903612519492,55,626496825240,127,7,1,887837207768,0,3,119,7444870338164,95,-4554214606074,63,730912962780,167,5,1,1063614978292,0,1,39,4439186038840,175,6,1,62072840,0,2,167,6381317432712] ++ [47,5327023246608,183,6,1,1167969042992,0,2,167,559669336171,55,5327023246608,191,7,1,104416137540,0,3,183,7444870338164,175,-730478452900,63,6214860454376,247,7,1,1063552905452,0,2,183,730912962780,119,6214860454376,255,8,1,0,0,3,247,8508423243616,191,835329100320,127,7102697662144])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,167,175,183,191,247,255],29,255,-11063122983393,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,997158111683,0,4740844213981,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,996340650620,0,4740026752918,[(0, 817461063)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,167,175,183,191,247,255]⟩] [⟨2,996340650620,0,4740026752918,[(0, 817461063)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,1067640210765,0,4882625873208,[(2, -142599120290),(1, -142599120290)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1229550539333,0,6665119653077,[(1, -466419777426)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1300850099478,0,6879018333512,[(5, -213898680435),(3, -699629666139)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4087305313,0,1691967156852,[(3, 3190658716356)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,237297194026,0,2624806711704,[(11, -932839554852),(7, 4254211621808)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1333904604033,0,8179143321884,[(5, 872731530271)],[21,23,31,53,55,63,85,87,95,117,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1405204164178,0,8464341562464,[(21, -285198240580),(7, 768377465571)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,341651258726,0,3146577035204,[(23, 5317764527260),(15, -521770323500)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1880152625915,0,10464440180708,[(5, 4229743621874)],[37,39,47,53,55,63,117,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,1951452186060,0,10749638421288,[(37, -285198240580),(7, 3579141535292)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,887899280608,0,5431873894028,[(39, 5317764527260),(15, 2928539448710)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1984506690615,0,13075009186683,[(37, 768377465571),(21, -2602408346328)],[53,55,63,117,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2055806250760,0,13431506987408,[(53, -356497800725),(39, 664023400871),(23, -3253010432910)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,992253345308,0,7050189554696,[(55, 6381317432712),(47, -626124388200),(31, -3903612519492)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,1229488466493,0,8573302688057,[(21, 417664550160)],[85,87,95,117,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1300788026638,0,8929800488782,[(85, -356497800725),(23, 522080687700)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,237235121186,0,2548483056070,[(87, 6381317432712),(31, 626496825240)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨20,1880090553075,0,14119770639438,[(85, -3253010432910),(53, 522080687700)],[117,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1951390113220,0,14547568000308,[(117, -427797360870),(87, -3903612519492),(55, 626496825240)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,887837207768,0,7102697662144,[(119, 7444870338164),(95, -4554214606074),(63, 730912962780)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1063614978292,0,6486168080132,[(39, 4439186038840)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,62072840,0,104850647420,[(167, 6381317432712),(47, 5327023246608)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1167969042992,0,8280199438484,[(167, 559669336171),(55, 5327023246608)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,104416137540,0,835329100320,[(183, 7444870338164),(175, -730478452900),(63, 6214860454376)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,1063552905452,0,8508423243616,[(183, 730912962780),(119, 6214860454376)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 8508423243616),(191, 835329100320),(127, 7102697662144)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(28, 147, 243711286462580),(27, 32, -151387752157595),(26, 55, 36054663701576),(25, 14, -66576944123257),(24, 13, 21658853943163),(23, 4, -14641703754935),(22, 60, -385330129123353),(21, 18, -206911077692026),(20, 3, -32236184604959),(19, 14, -81357972303629),(18, 5, -52694256480311),(17, 1, -10238329219325),(16, 28, -187775303687454),(15, 10, -107444150179086),(14, 2, -19789006328124),(13, 9, -37167921252222),(12, 4, -32398447910295),(11, 1, -7298981677882),(10, 9, -66208774414038),(9, 4, -44187752211061),(8, 1, -10655993769485),(7, 5, -40683228694517),(6, 2, -16028491852528),(5, 3, -35551692597709),(4, 1, -11528725299756),(3, 2, -22409809285240),(2, 1, -11062305522330),(1, 1, -11062305522330),(0, 1, -11063122983393)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[]⟩]
def batchB001 : List Choice := [⟨5,54,[]⟩,⟨7,31,[]⟩]
def batchB003 : List Choice := [⟨11,45,[]⟩,⟨15,14,[]⟩,⟨21,18,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R08322

namespace NOTTKernel.R08322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08322

import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034481131011,[],[[50000000000000000,7,4,5],[2099060213227000000000,5,5,8],[145046989338650000000,26,8,20,177],[38312367790000000,1,0],[38312367790000000,1,1],[38312367790000000,1,2],[38312367790000000,1,3],[38312367790000000,1,4],[38312367790000000,1,5],[38312367790000000,1,6],[38312367790000000,1,7],[38312367790000000,1,8]]⟩
def wire : List Int := (([9,4,-24226867116206,30,0,0,0,2935420917784,0,0,1,1,1,2931589681005,0,1,0,3831236779,2,1,1,2931589681005,0,1,0,3831236779,3,2,1,6269568657453,0,2,2,-6675957952896,1,-6675957952896,5,2,1,2927758444226,0,1,1,7662473558,7,3,1,6265737420674] ++ ([0,2,5,-10013936929344,3,11493710337,9,2,1,2927758444226,0,1,1,7662473558,11,3,1,6265737420674,0,2,9,-10013936929344,3,11493710337,13,3,1,2923927207447,0,2,9,11493710337,5,11493710337,15,4,1,6261906183895,0,3,13,-13351915905792,11,15324947116,7,15324947116,23,4] ++ [1,19156183895,0,1,7,24986324947116,31,5,1,15324947116,0,2,23,19156183895,15,31232906183895,35,3,1,7067616994220,0,1,3,-2394145010301,39,4,1,7063785757441,0,2,35,15324947116,7,-3192193347068,43,4,1,7063785757441,0,2,35,15324947116,11,-3192193347068,47,5,1,7059954520662])) ++ (([0,3,43,19156183895,39,19156183895,15,-3990241683835,55,5,1,817204520662,0,2,39,31232906183895,23,-3990241683835,63,6,1,813373283883,0,3,55,22987420674,47,37479487420674,31,-4788290020602,95,6,1,11493710337,0,1,31,22987420674,127,7,1,809542047104,0,2,95,-5586338357369,63,26818657453] ++ [159,6,1,11493710337,0,1,31,22987420674,191,7,1,809542047104,0,2,159,-5586338357369,63,26818657453,223,7,1,7662473558,0,2,159,26818657453,95,26818657453,255,8,1,805710810325,0,3,223,-6384386694136,191,30649894232,127,30649894232,299,5,1,6258074947116,0,1,43,4028554051625]) ++ ([303,6,1,6254243710337,0,2,299,22987420674,47,4834264861950,319,7,1,7662473558,0,2,303,43726068657453,63,5639975672275,383,8,1,3831236779,0,2,319,30649894232,127,6445686482600,447,8,1,3831236779,0,2,319,30649894232,191,6445686482600,511,9,1,0,0,3,447,34481131011] ++ [383,34481131011,255,7251397292925])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447,511],30,511,-24226867116206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2935420917784,0,15919854588920,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,2931589681005,0,15916023352141,[(0, 3831236779)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩] [⟨2,2931589681005,0,19257833565368,[(0, 3831236779)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6269568657453,0,25933791518264,[(2, -6675957952896),(1, -6675957952896)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2927758444226,0,15908360878583,[(1, 7662473558)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6265737420674,0,25922297807927,[(5, -10013936929344),(3, 11493710337)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2927758444226,0,18809300665356,[(1, 7662473558)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6265737420674,0,32165047807927,[(9, -10013936929344),(3, 11493710337)],[11,15,31,43,47,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2923927207447,0,18797806955019,[(9, 11493710337),(5, 11493710337)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6261906183895,0,32149722860811,[(13, -13351915905792),(11, 15324947116),(7, 15324947116)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,19156183895,0,935972860811,[(7, 24986324947116)],[23,31,55,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,15324947116,0,916816676916,[(23, 19156183895),(15, 31232906183895)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7067616994220,0,36976325249203,[(3, -2394145010301)],[35,39,43,47,55,63,127,191,255,299,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7063785757441,0,36961000302087,[(35, 15324947116),(7, -3192193347068)],[39,47,55,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7063785757441,0,43203750302087,[(35, 15324947116),(11, -3192193347068)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7059954520662,0,43184594118192,[(43, 19156183895),(39, 19156183895),(15, -3990241683835)],[47,63,127,191,255,303,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,817204520662,0,5728094118192,[(39, 31232906183895),(23, -3990241683835)],[55,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,813373283883,0,5705106697518,[(55, 22987420674),(47, 37479487420674),(31, -4788290020602)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,11493710337,0,893829256242,[(31, 22987420674)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,809542047104,0,6480167613611,[(95, -5586338357369),(63, 26818657453)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,11493710337,0,893829256242,[(31, 22987420674)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,809542047104,0,6480167613611,[(159, -5586338357369),(63, 26818657453)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,7662473558,0,867010598789,[(159, 26818657453),(95, 26818657453)],[223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,805710810325,0,7251397292925,[(223, -6384386694136),(191, 30649894232),(127, 30649894232)],[255,511]⟩] (List.replicate 43 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6258074947116,0,43814187103370,[(43, 4028554051625)],[299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,6254243710337,0,43791199682696,[(299, 22987420674),(47, 4834264861950)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,7662473558,0,65131025243,[(303, 43726068657453),(63, 5639975672275)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,3831236779,0,34481131011,[(319, 30649894232),(127, 6445686482600)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,3831236779,0,34481131011,[(319, 30649894232),(191, 6445686482600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 34481131011),(383, 34481131011),(255, 7251397292925)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,299,303,319,383,447]⟩
def initial : Sparse.Cells := [(29, 334, 1244217974600188),(28, 108, 503301224582352),(27, 108, 503301224582352),(26, 60, 398455847231376),(25, 23, -707893714667672),(24, 5, -151993748153280),(23, 118, -625497279428042),(22, 22, -75210027067834),(21, 48, -206386567467744),(20, 11, -37900018765900),(19, 48, -206386567467744),(18, 11, -37900018765900),(17, 37, -108029117096546),(16, 8, -48988048281272),(15, 18, -643031671132862),(14, 5, -172136518411405),(13, 5, -172136518411405),(12, 2, -66586277685248),(11, 11, -38152880393314),(10, 3, -21045335737837),(9, 8, -267028262678322),(8, 2, -48407759391064),(7, 3, -96004310579185),(6, 1, -24215373405869),(5, 3, -96004310579185),(4, 1, -24215373405869),(3, 2, -61797987664646),(2, 1, -24223035879427),(1, 1, -24223035879427),(0, 1, -24226867116206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,34,[]⟩]
def batchB002 : List Choice := [⟨3,33,[]⟩,⟨5,56,[]⟩]
def batchB004 : List Choice := [⟨7,50,[]⟩,⟨9,12,[]⟩,⟨11,6,[]⟩,⟨13,14,[]⟩]
def batchB008 : List Choice := [⟨15,13,[]⟩]
def hB009P00000_1 : List Nat := [1,2]
def batchB009 : List Choice := [⟨23,110,(HAppend.hAppend hB009P00000_1 [])⟩]
def batchB010 : List Choice := [⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004)) (HAppend.hAppend batchB008 (HAppend.hAppend batchB009 batchB010)))⟩
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB009P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 14, 56956255602820060779586821195598676687422847407732241659445138659159140265926603048149013165910882923097989651035009248241934974546977200972311688065736620514422816421266210996951679457090608222678050529923838849516079774879095729293754900504877103432712139668576658336419930683059229953153330248032119677084222189604332271516580228956132415018351686763720317785355663822345786975589417209056761729574951235807248400670388832871966568991453835164829376744681240667549548052450060829884104733)] 6 8037219709084563479)]
theorem rootB009 : Sparse.beginGate view 23 = some sB009P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB009P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 751770821060587984518955139581361896289414541217644652241230904856464143827287979873311828006024027365449753868103777631867101883820383674102280736951678262912631906387216625560770998428137894563355108737053)] 2 456799),(Sparse.frame 126 [(18014398509481984, 12, 176917607702053173428293604167698198961633413469113363253989590980525382793268483716887649471749942407449813330834108507502349257342086916169186212458077893487781681354522293680148459400233823355334617533639310148113832731017720620858563759882646679623511707755659660713111604393387675109709800376121937622662002845686410801724610460657676760009521049726022670348817660186440283204538340209211934060529986725988064957070770205)] 2 456863),(Sparse.frame 127 [(9007199254740992, 14, 56956255602820060779586821195598676687422847407732241659445138659159140265926603048149013165910882923097989651035009248241934974546977200972311688065736620514422816421266210996951679457090608222678050529923838849516079774879095729293754900504877103432712139668576658336419930683059229953153330248032119677084222189604332271516580228956132415018351686763720317785355663822345786975589417209056761729574951235807248400670388832871966568991453835164829376744681240667549548052450060829884104733)] 4 1916222502967)]
theorem passB009P00000_1 : Sparse.Segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 :=
  FilterStep.segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB009P00000_2 : Sparse.Segment view sB009P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB009P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB002 passB004)) (Sparse.both passB008 (Sparse.both passB009 passB010)))
end NOTTKernel.R00953

namespace NOTTKernel.R00953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00953

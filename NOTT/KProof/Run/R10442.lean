import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051740974971,[],[[37006427074610000,7,6,7],[31538772543580000,7,7,8],[314548003818100000,6,8],[57489972190000000,1,0],[57489972190000000,1,1],[57489972190000000,1,2],[57489972190000000,1,3],[57489972190000000,1,4],[57489972190000000,1,5],[57489972190000000,1,6],[57489972190000000,1,7],[57489972190000000,1,8]]⟩
def wire : List Int := (([9,7,-30961302026416,30,0,0,0,3197221013149,0,0,1,1,0,3191472015930,0,1,0,5748997219,2,1,0,3191472015930,0,1,0,5748997219,3,2,1,4262148853833,0,2,2,-2141353675806,1,-2141353675806,5,2,1,3185723018711,0,1,1,11497994438,7,3,1,4256399856614] ++ ([0,2,5,-3212030513709,3,17246991657,15,4,1,5170445604335,0,1,7,-3656182990884,23,4,1,4250650859395,0,1,7,22995988876,31,5,1,5164696607116,0,2,23,-4570228738605,15,28744986095,47,5,1,5164696607116,0,1,15,28744986095,63,6,1,5158947609897,0,2,47,34493983314] ++ [31,34493983314,127,7,1,532761160278,0,1,63,32383305147333,143,5,1,4927565868649,0,1,15,1214398678430,159,6,1,4921816871430,0,2,143,34493983314,31,1457278414116,175,6,1,4921816871430,0,2,143,34493983314,47,1457278414116,191,7,1,4916067874211,0,3,175,40242980533,159,40242980533])) ++ (([63,1700158149802,255,8,1,289881424592,0,2,191,37009491596952,127,1943037885488,259,3,1,3972267429241,0,1,3,869644273776,263,4,1,3966518432022,0,2,259,22995988876,7,1159525698368,271,5,1,4880564179743,0,2,263,-4570228738605,15,1449407122960,279,5,1,3960769434803,0,2,263,28744986095] ++ [23,1449407122960,287,6,1,4874815182524,0,3,279,-5484274486326,271,34493983314,31,1739288547552,303,6,1,4874815182524,0,2,271,34493983314,47,1739288547552,319,7,1,4869066185305,0,3,303,40242980533,287,40242980533,63,2029169972144,383,8,1,242879735686,0,2,319,37009491596952,127,2319051396736,399,6]) ++ ([1,4637684444057,0,2,271,1457278414116,143,1739288547552,415,7,1,4631935446838,0,3,399,40242980533,287,1700158149802,159,2029169972144,431,7,1,4631935446838,0,3,399,40242980533,303,1700158149802,175,2029169972144,447,8,1,4626186449619,0,4,431,45991977752,415,45991977752,319,1943037885488,191,2319051396736,511,9] ++ [1,0,0,3,447,41635678046571,383,2185917621174,255,2608932821328])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447,511],30,511,-30961302026416,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3197221013149,0,29180751876776,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend [⟨1,3191472015930,0,29175002879557,[(0, 5748997219)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447,511]⟩] [⟨2,3191472015930,0,30251428714679,[(0, 5748997219)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4262148853833,0,32392782390485,[(2, -2141353675806),(1, -2141353675806)],[3,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3185723018711,0,29163504885119,[(1, 11497994438)],[5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4256399856614,0,32375535398828,[(5, -3212030513709),(3, 17246991657)],[7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5170445604335,0,36951513134652,[(7, -3656182990884)],[15,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4250650859395,0,32352539409952,[(7, 22995988876)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5164696607116,0,36922768148557,[(23, -4570228738605),(15, 28744986095)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5164696607116,0,36922768148557,[(15, 28744986095)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5158947609897,0,36888274165243,[(47, 34493983314),(31, 34493983314)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,532761160278,0,4504969017910,[(63, 32383305147333)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4927565868649,0,39693161382127,[(15, 1214398678430)],[143,159,175,191,255,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4921816871430,0,39658667398813,[(143, 34493983314),(31, 1457278414116)],[159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4921816871430,0,39658667398813,[(143, 34493983314),(47, 1457278414116)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4916067874211,0,39618424418280,[(175, 40242980533),(159, 40242980533),(63, 1700158149802)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,289881424592,0,2608932821328,[(191, 37009491596952),(127, 1943037885488)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3972267429241,0,33803118687304,[(3, 869644273776)],[259,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,3966518432022,0,33780122698428,[(259, 22995988876),(7, 1159525698368)],[263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4880564179743,0,39270146181973,[(263, -4570228738605),(15, 1449407122960)],[271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3960769434803,0,33751377712333,[(263, 28744986095),(23, 1449407122960)],[279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4874815182524,0,39235652198659,[(279, -5484274486326),(271, 34493983314),(31, 1739288547552)],[287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4874815182524,0,39235652198659,[(271, 34493983314),(47, 1739288547552)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4869066185305,0,39195409218126,[(303, 40242980533),(287, 40242980533),(63, 2029169972144)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,242879735686,0,2185917621174,[(319, 37009491596952),(127, 2319051396736)],[383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,4637684444057,0,41721913004856,[(271, 1457278414116),(143, 1739288547552)],[399,415,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4631935446838,0,41681670024323,[(399, 40242980533),(287, 1700158149802),(159, 2029169972144)],[415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4631935446838,0,41681670024323,[(399, 40242980533),(303, 1700158149802),(175, 2029169972144)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4626186449619,0,41635678046571,[(431, 45991977752),(415, 45991977752),(319, 1943037885488),(191, 2319051396736)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 41635678046571),(383, 2185917621174),(255, 2608932821328)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,259,263,271,279,287,303,319,383,399,415,431,447]⟩
def initial : Sparse.Cells := [(29, 220, 1218779383032091),(28, 136, -4655064260043004),(27, 28, -961576767953937),(26, 42, -1455986051317916),(25, 11, -381796901993653),(24, 51, 11140671387958),(23, 42, -1519537089227072),(22, 11, -396736138517074),(21, 22, -806349403463308),(20, 8, -256999831473935),(19, 8, -291032237036715),(18, 5, -161245360764758),(17, 2, -64454524862454),(16, 33, 2674175569783),(15, 24, -858448614698879),(14, 6, -214363159709759),(13, 9, -323948427691758),(12, 3, -107640757912522),(11, 9, -44592349027578),(10, 9, -336042095353575),(9, 3, -111197718989527),(8, 6, -225154822213874),(7, 3, -100246417008532),(6, 3, -111283953947812),(5, 3, -100315404975160),(4, 1, -30944055034759),(3, 2, -66193813410006),(2, 1, -30955553029197),(1, 1, -30955553029197),(0, 1, -30961302026416)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10442

namespace NOTTKernel.R10442
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10442

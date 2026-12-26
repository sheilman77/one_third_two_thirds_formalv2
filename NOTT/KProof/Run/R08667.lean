import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,21,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005417422388,[],[[466319361352500000,0,5,6],[418086492745000000,0,6,7],[17646569891200000,4,6,7],[9794757601120000000,32,8,100,997,9970,5],[6019358210000000,1,0],[6019358210000000,1,1],[6019358210000000,1,2],[6019358210000000,1,3],[6019358210000000,1,4],[6019358210000000,1,5],[6019358210000000,1,6],[6019358210000000,1,7],[6019358210000000,1,8]]⟩
def wire : List Int := (([9,7,-12682462969533,28,0,0,0,984893182499,0,0,1,1,0,984291246678,0,1,0,601935821,2,1,0,984291246678,0,1,0,601935821,3,2,1,983689310857,0,2,2,1203871642,1,1203871642,5,2,1,983689310857,0,1,1,1203871642,7,3,1,983087375036] ++ ([0,2,5,1805807463,3,1805807463,11,3,1,983087375036,0,1,3,1805807463,15,4,1,995332142096,0,2,11,-48979068240,7,-48979068240,21,3,1,995934077917,0,1,5,-36734301180,23,4,1,995332142096,0,2,21,2407743284,7,-48979068240,31,5,1,1007576909156,0,2] ++ [23,-61223835300,15,-61223835300,43,4,1,982485439215,0,1,11,2407743284,47,5,1,994730206275,0,2,43,-61223835300,15,3009679105,63,6,1,1006974973335,0,2,47,-73468602360,31,3611614926,79,5,1,805417804483,0,1,15,5612765301590,95,6,1,817662571543,0,2,79,-73468602360])) ++ ([31,5802679639203,111,6,1,804815868662,0,2,79,3611614926,47,1139486025678,127,7,1,817060635722,0,3,111,-85713369420,95,4213550747,63,1329400363291,149,4,1,1158951138128,0,1,21,3528796686606,151,5,1,1158349202307,0,2,149,3009679105,23,3365779626395,159,6,1,1170593969367,0,2] ++ ([151,-73468602360,31,3202762566184,191,7,1,1169992033546,0,2,159,4213550747,63,3039745505973,223,7,1,980679631754,0,2,159,5992593976816,95,-1141119421477,255,8,1,980077695933,0,3,223,4815486568,191,1519314700904,127,-1304136481688,415,7,1,190516273434,0,1,159,6860543871531,447,8,1,189914337613] ++ [0,2,415,4815486568,191,7840621567464,479,8,1,601935821,0,2,415,6182508314429,223,7840621567464,511,9,1,0,0,3,479,5417422389,447,1709229038517,255,8820699263397])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511],28,511,-12682462969533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,984893182499,0,8515130960877,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,984291246678,0,8514529025056,[(0, 601935821)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] [⟨2,984291246678,0,8514529025056,[(0, 601935821)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,983689310857,0,8513325153414,[(2, 1203871642),(1, 1203871642)],[3,7,11,15,23,31,43,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,983689310857,0,8526171856295,[(1, 1203871642)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,983087375036,0,8524366048832,[(5, 1805807463),(3, 1805807463)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,983087375036,0,8511519345951,[(3, 1805807463)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,995332142096,0,8573345117072,[(11, -48979068240),(7, -48979068240)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,995934077917,0,8790758667910,[(5, -36734301180)],[21,23,31,63,95,127,149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,995332142096,0,8788350924626,[(21, 2407743284),(7, -48979068240)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1007576909156,0,8849574759926,[(23, -61223835300),(15, -61223835300)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,982485439215,0,8509111602667,[(11, 2407743284)],[43,47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,994730206275,0,8570335437967,[(43, -61223835300),(15, 3009679105)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1006974973335,0,8845963145000,[(47, -73468602360),(31, 3611614926)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,805417804483,0,6631450966016,[(15, 5612765301590)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,817662571543,0,6704919568376,[(79, -73468602360),(31, 5802679639203)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,804815868662,0,7430849412289,[(79, 3611614926),(47, 1139486025678)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,817060635722,0,7516562781709,[(111, -85713369420),(95, 4213550747),(63, 1329400363291)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨18,1158951138128,0,8504129473361,[(21, 3528796686606)],[149,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1158349202307,0,8501119794256,[(149, 3009679105),(23, 3365779626395)],[151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1170593969367,0,8574588396616,[(151, -73468602360),(31, 3202762566184)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1169992033546,0,9549850605981,[(159, 4213550747),(63, 3039745505973)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,980679631754,0,7846038989853,[(159, 5992593976816),(95, -1141119421477)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,980077695933,0,8820699263397,[(223, 4815486568),(191, 1519314700904),(127, -1304136481688)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,190516273434,0,1714044525085,[(159, 6860543871531)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,189914337613,0,1709229038517,[(415, 4815486568),(191, 7840621567464)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,601935821,0,5417422389,[(415, 6182508314429),(223, 7840621567464)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 5417422389),(447, 1709229038517),(255, 8820699263397)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 186, 108826018109241),(26, 42, 104749458547374),(25, 44, -91145386305356),(24, 14, -37204448915618),(23, 100, -862281589907563),(22, 28, -164138612828006),(21, 30, -289227001225610),(20, 14, -133252063117052),(19, 5, -46620941580466),(18, 1, -9188594776644),(17, 42, -399856518274075),(16, 12, -116680303963865),(15, 14, -98807193485700),(14, 5, -35575325606285),(13, 16, -204669855914584),(12, 7, -89099438611956),(11, 2, -25352887222646),(10, 9, -115088641620442),(9, 4, -50898474988507),(8, 1, -12717391463250),(7, 5, -63639152114235),(6, 2, -25357702709214),(5, 3, -38036554063821),(4, 1, -12680657162070),(3, 2, -25361314324140),(2, 1, -12681861033712),(1, 1, -12681861033712),(0, 1, -12682462969533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,53,[]⟩]
def batchB001 : List Choice := [⟨5,45,[]⟩,⟨7,30,[]⟩]
def batchB003 : List Choice := [⟨11,31,[]⟩,⟨15,18,[]⟩,⟨21,17,[]⟩,⟨23,11,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨43,14,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨149,4,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,3,[2]⟩,⟨447,1,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R08667

namespace NOTTKernel.R08667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,21,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08667

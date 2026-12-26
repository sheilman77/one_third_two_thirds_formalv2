import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048726062810,[],[[239517904187000000,4,6,7],[38024104790650000,7,7,8],[24000516481510000000,1,9],[1407231437195000000000,5,8,9],[48726062810000000,1,0],[48726062810000000,1,1],[48726062810000000,1,2],[48726062810000000,1,3],[48726062810000000,1,4],[48726062810000000,1,5],[48726062810000000,1,6],[48726062810000000,1,7],[48726062810000000,1,8]]⟩
def wire : List Int := ((([10,2,-25345236536085,39,0,0,0,2443905104677,0,0,1,1,0,2439032498396,0,1,0,4872606281,2,1,1,2439032498396,0,1,0,4872606281,3,2,1,2434159892115,0,2,2,9745212562,1,9745212562,5,2,1,2434159892115,0,1,1,9745212562,7,3,1,2429287285834] ++ [0,2,5,14617818843,3,14617818843,9,2,1,2434159892115,0,1,1,9745212562,11,3,1,2429287285834,0,2,9,14617818843,3,14617818843,13,3,1,4781607847601,0,2,9,-7042343866458,5,-7042343866458,15,4,1,4776735241320,0,3,13,19490425124,11,-9389791821944,7,-9389791821944,23,4]) ++ ([1,2598783713802,0,1,7,-677985711872,31,5,1,5120600703537,0,2,23,-12609084948675,15,-1719327311085,35,3,1,2429287285834,0,1,3,14617818843,39,4,1,2424414679553,0,2,35,19490425124,7,19490425124,43,4,1,2424414679553,0,2,35,19490425124,11,19490425124,47,5,1,4771862635039] ++ [0,3,43,-11737239777430,39,-11737239777430,15,24363031405,55,5,1,2593911107521,0,2,39,-847482139840,23,24363031405,63,6,1,5115728097256,0,3,55,-15130901938410,47,-2063192773302,31,29235637686,87,5,1,24363031403,0,1,23,12872103411995,95,6,1,2546180021138,0,2,87,-15130901938410,31,15446524094394])) ++ (([119,6,1,19490425122,0,2,87,29235637686,55,15446524094394,127,7,1,2541307414857,0,3,119,-17652718928145,95,34108243967,63,18020944776793,159,6,1,2589038501242,0,1,31,15189373213770,191,7,1,2584165894961,0,2,159,34108243967,63,17720935416065,223,7,1,14617818843,0,2,159,18020944776793] ++ [95,17720935416065,255,8,1,9745212562,0,3,223,38980850248,191,20595365459192,127,20252497618360,269,4,1,5764682845995,0,1,13,-3932299993576,271,5,1,5759810239714,0,2,269,24363031405,15,-4915374991970,287,6,1,6103675701931,0,2,271,-2063192773302,31,-5898449990364,303,6,1,5754937633433,0,2]) ++ ([271,29235637686,47,-5898449990364,319,7,1,6098803095650,0,3,303,-2407058235519,287,34108243967,63,-6881524988758,351,7,1,3529255019532,0,2,287,18020944776793,95,-6881524988758,383,8,1,3524382413251,0,3,351,38980850248,319,20595365459192,127,-7864599987152,415,7,1,3572113499636,0,2,287,17720935416065,159,-6881524988758] ++ ([447,8,1,3567240893355,0,3,415,38980850248,319,20252497618360,191,-7864599987152,479,8,1,997692817237,0,3,415,20595365459192,351,20252497618360,223,-7864599987152,511,9,1,992820210956,0,4,479,43853456529,447,23169786141591,383,22784059820655,255,-8847674985546,959,9,1,2574420682399,0,1,447,8935381898604,1023,10] ++ [1,0,0,2,959,25744206823990,511,9928202109560]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023],39,1023,-25345236536085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2443905104677,0,15932894789724,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2439032498396,0,15928022183443,[(0, 4872606281)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2439032498396,0,15928022183443,[(0, 4872606281)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2434159892115,0,15918276970881,[(2, 9745212562),(1, 9745212562)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2434159892115,0,15918276970881,[(1, 9745212562)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2429287285834,0,15903659152038,[(5, 14617818843),(3, 14617818843)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2434159892115,0,23192466170535,[(1, 9745212562)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2429287285834,0,23177848351692,[(9, 14617818843),(3, 14617818843)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4781607847601,0,32587130598760,[(9, -7042343866458),(5, -7042343866458)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4776735241320,0,32567640173636,[(13, 19490425124),(11, -9389791821944),(7, -9389791821944)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2598783713802,0,16581644863910,[(7, -677985711872)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5120600703537,0,34286967484721,[(23, -12609084948675),(15, -1719327311085)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2429287285834,0,18298838193907,[(3, 14617818843)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2424414679553,0,18279347768783,[(35, 19490425124),(7, 19490425124)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2424414679553,0,25553536968435,[(35, 19490425124),(11, 19490425124)],[43,47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4771862635039,0,37290776745865,[(43, -11737239777430),(39, -11737239777430),(15, 24363031405)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2593911107521,0,19126829908623,[(39, -847482139840),(23, 24363031405)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5115728097256,0,39353969519167,[(55, -15130901938410),(47, -2063192773302),(31, 29235637686)],[63,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,24363031403,0,3709541451915,[(23, 12872103411995)],[87,95,119,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2546180021138,0,18840443390327,[(87, -15130901938410),(31, 15446524094394)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,19490425122,0,3680305814229,[(87, 29235637686),(55, 15446524094394)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2541307414857,0,21333024742374,[(119, -17652718928145),(95, 34108243967),(63, 18020944776793)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2589038501242,0,19140452751055,[(31, 15189373213770)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,2584165894961,0,21675892583206,[(159, 34108243967),(63, 17720935416065)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,14617818843,0,1119507974262,[(159, 18020944776793),(95, 17720935416065)],[223,255,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,9745212562,0,1080527124014,[(223, 38980850248),(191, 20595365459192),(127, 20252497618360)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,5764682845995,0,46206668219345,[(13, -3932299993576)],[269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,5759810239714,0,46182305187940,[(269, 24363031405),(15, -4915374991970)],[271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,6103675701931,0,48245497961242,[(271, -2063192773302),(31, -5898449990364)],[287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,5754937633433,0,50900569153888,[(271, 29235637686),(47, -5898449990364)],[303,319,383,447,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,6098803095650,0,53307627389407,[(303, -2407058235519),(287, 34108243967),(63, -6881524988758)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,3529255019532,0,30224553184449,[(287, 18020944776793),(95, -6881524988758)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,3524382413251,0,32712261930215,[(351, 38980850248),(319, 20595365459192),(127, -7864599987152)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,3572113499636,0,30567421025281,[(287, 17720935416065),(159, -6881524988758)],[415,447,479,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,3567240893355,0,33097988251151,[(415, 38980850248),(319, 20252497618360),(191, -7864599987152)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,997692817237,0,9972055566089,[(415, 20595365459192),(351, 20252497618360),(223, -7864599987152)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,992820210956,0,9928202109560,[(479, 43853456529),(447, 23169786141591),(383, 22784059820655),(255, -8847674985546)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨37,2574420682399,0,25744206823990,[(447, 8935381898604)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨38,0,0,0,[(959, 25744206823990),(511, 9928202109560)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(38, 742, 4312697752987981),(37, 166, -2694563074887388),(36, 576, -2984921920013531),(35, 92, -655103968097703),(34, 166, -4177836470055652),(33, 32, -811826470690695),(32, 183, -4743852883710407),(31, 35, -908100544804875),(30, 86, -3740016995079250),(29, 28, -1133790542011424),(28, 21, -872846911098464),(27, 10, -384826499666712),(26, 2, -72610525154552),(25, 135, -233394439785698),(24, 25, -106451064260077),(23, 48, -991454387289307),(22, 11, -235422428453258),(21, 62, -1380695903872050),(20, 11, -124334583728791),(19, 14, -317352124176452),(18, 3, -39365649594828),(17, 37, -1412081759914091),(16, 8, -208628833802173),(15, 18, -643084298895020),(14, 5, -126482552366375),(13, 5, -126482552366375),(12, 2, -50632001796798),(11, 11, -402505533804728),(10, 3, -77981959830813),(9, 8, -272941700639210),(8, 2, -64745925167400),(7, 3, -75948002695197),(6, 1, -25330618717242),(5, 3, -75948002695197),(4, 1, -25330618717242),(3, 2, -50661237434484),(2, 1, -25340363929804),(1, 1, -25340363929804),(0, 1, -25345236536085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,34,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,22,[]⟩,⟨31,6,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,20,[]⟩,⟨95,6,[]⟩,⟨119,3,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB008 batchB020)))⟩
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB008 passB020)))
end NOTTKernel.R04725

namespace NOTTKernel.R04725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04725

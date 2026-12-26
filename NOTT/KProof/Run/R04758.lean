import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,415],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041609992710,[],[[202995452237200000,4,6,7],[38660798908560000,7,7,8],[22720012175580000000,1,9],[1598239672569000000000,5,8,9],[237885695916000,13,5,7,8],[41609992710000000,1,0],[41609992710000000,1,1],[41609992710000000,1,2],[41609992710000000,1,3],[41609992710000000,1,4],[41609992710000000,1,5],[41609992710000000,1,6],[41609992710000000,1,7],[41609992710000000,1,8]]⟩
def wire : List Int := ((([10,2,-23646056789737,40,0,0,0,2309450210994,0,0,1,1,0,2305289211723,0,1,0,4160999271,2,1,1,2305289211723,0,1,0,4160999271,3,2,1,2301128212452,0,2,2,8321998542,1,8321998542,5,2,1,2301128212452,0,1,1,8321998542,7,3,1,2296967213181] ++ [0,2,5,12482997813,3,12482997813,9,2,1,2301128212452,0,1,1,8321998542,11,3,1,2296967213181,0,2,9,12482997813,3,12482997813,13,3,1,2296967213181,0,2,9,12482997813,5,12482997813,15,4,1,4851960043352,0,3,13,-10219971320684,11,-10219971320684,7,-10219971320684,23,4]) ++ ([1,2440586903139,0,1,7,-574478759832,31,5,1,5143360422539,0,2,23,-13513867597000,15,-1457001895935,35,3,1,2059081517265,0,1,3,726140085561,39,4,1,2054920517994,0,2,35,16643997084,7,968186780748,43,4,1,2054920517994,0,2,35,16643997084,11,968186780748,47,5,1,4609913348165] ++ [0,3,43,-12774964150855,39,-12774964150855,15,1210233475935,55,5,1,2198540207952,0,2,39,-718098449790,23,1210233475935,63,6,1,4901313727352,0,3,55,-16216641116400,47,-1748402275122,31,1452280171122,87,5,1,258690692268,0,1,23,10909481054355,95,6,1,2961464211668,0,2,87,-16216641116400,31,13091377265226])) ++ (([119,6,1,16643997081,0,2,87,1452280171122,55,13091377265226,127,7,1,2719417516481,0,3,119,-18919414635800,95,1694326866309,63,15273273476097,159,6,1,2432264904600,0,1,31,16266573107634,191,7,1,2190218209413,0,2,159,1694326866309,63,18977668625573,223,7,1,250368693729,0,2,159,15273273476097] ++ [95,18977668625573,255,8,1,8321998542,0,3,223,1936373561496,191,17455169686968,127,21688764143512,271,5,1,5517399589799,0,1,15,-3327197732235,287,6,1,5808799968986,0,2,271,-1748402275122,31,-3992637278682,303,6,1,5275352894612,0,2,271,1452280171122,47,-3992637278682,319,7,1,5566753273799,0,3]) ++ ([303,-2039802654309,287,1694326866309,63,-4658076825129,351,7,1,3626903758115,0,2,287,15273273476097,95,-4658076825129,383,8,1,3384857062928,0,3,351,1936373561496,319,17455169686968,127,-5323516371576,415,7,1,3097704451047,0,2,287,18977668625573,159,-4658076825129,447,8,1,2855657755860,0,3,415,1936373561496,319,21688764143512] ++ ([191,-5323516371576,479,8,1,915808240176,0,3,415,17455169686968,351,21688764143512,223,-5323516371576,511,9,1,673761544989,0,4,479,2178420256683,447,19637065897839,383,24399859661451,255,-5988955918023,927,8,1,2423942906058,0,1,415,5390092359912,959,9,1,2181896210871,0,2,927,2178420256683,447,6063853904901,991,9] ++ [1,242046695187,0,2,927,19637065897839,479,6063853904901,1023,10,1,0,0,3,991,2420466951870,959,21818962108710,511,6737615449890]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023],40,1023,-23646056789737,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2309450210994,0,15330257500850,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,2305289211723,0,15326096501579,[(0, 4160999271)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,2305289211723,0,15326096501579,[(0, 4160999271)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨3,2301128212452,0,15317774503037,[(2, 8321998542),(1, 8321998542)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2301128212452,0,15317774503037,[(1, 8321998542)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2296967213181,0,15305291505224,[(5, 12482997813),(3, 12482997813)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2301128212452,0,22560389458288,[(1, 8321998542)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2296967213181,0,22547906460475,[(9, 12482997813),(3, 12482997813)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2296967213181,0,22547906460475,[(9, 12482997813),(5, 12482997813)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4851960043352,0,32767877781159,[(13, -10219971320684),(11, -10219971320684),(7, -10219971320684)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2440586903139,0,15879770265056,[(7, -574478759832)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5143360422539,0,34224879677094,[(23, -13513867597000),(15, -1457001895935)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2059081517265,0,15907931852099,[(3, 726140085561)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2054920517994,0,15891287855015,[(35, 16643997084),(7, 968186780748)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2054920517994,0,22658131418431,[(35, 16643997084),(11, 968186780748)],[43,47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4609913348165,0,35433095569286,[(43, -12774964150855),(39, -12774964150855),(15, 1210233475935)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2198540207952,0,16609386304805,[(39, -718098449790),(23, 1210233475935)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4901313727352,0,37181497844408,[(55, -16216641116400),(47, -1748402275122),(31, 1452280171122)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,258690692268,0,4970289210701,[(23, 10909481054355)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2961464211668,0,21662701718936,[(87, -16216641116400),(31, 13091377265226)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,16643997081,0,3518009039579,[(87, 1452280171122),(55, 13091377265226)],[119,127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2719417516481,0,22437423675379,[(119, -18919414635800),(95, 1694326866309),(63, 15273273476097)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2432264904600,0,17958306569460,[(31, 16266573107634)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,2190218209413,0,18203829218835,[(159, 1694326866309),(63, 18977668625573)],[191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,250368693729,0,2685033093363,[(159, 15273273476097),(95, 18977668625573)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,8321998542,0,748659531867,[(223, 1936373561496),(191, 17455169686968),(127, 21688764143512)],[255,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,5517399589799,0,43168756894190,[(15, -3327197732235)],[271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5808799968986,0,44917159169312,[(271, -1748402275122),(31, -3992637278682)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5275352894612,0,46023642836932,[(271, 1452280171122),(47, -3992637278682)],[303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,5566753273799,0,48063445491241,[(303, -2039802654309),(287, 1694326866309),(63, -4658076825129)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3626903758115,0,30173085000283,[(287, 15273273476097),(95, -4658076825129)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,3384857062928,0,31137475111341,[(351, 1936373561496),(319, 17455169686968),(127, -5323516371576)],[383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3097704451047,0,25939490543739,[(287, 18977668625573),(159, -4658076825129)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,2855657755860,0,26374681347729,[(415, 1936373561496),(319, 21688764143512),(191, -5323516371576)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,915808240176,0,8484320856771,[(415, 17455169686968),(351, 21688764143512),(223, -5323516371576)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,673761544989,0,6737615449890,[(479, 2178420256683),(447, 19637065897839),(383, 24399859661451),(255, -5988955918023)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 415 (default : Site)) (HAppend.hAppend [⟨36,2423942906058,0,22057532849709,[(415, 5390092359912)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,2181896210871,0,21818962108710,[(927, 2178420256683),(447, 6063853904901)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,242046695187,0,2420466951870,[(927, 19637065897839),(479, 6063853904901)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 2420466951870),(959, 21818962108710),(511, 6737615449890)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(39, 868, 4246570881327488),(38, 118, 86007821780876),(37, 190, -2637913990532820),(36, 30, -496306020329254),(35, 560, -1405805502834528),(34, 88, -540417278456328),(33, 160, -3177177202688216),(32, 30, -658008791126614),(31, 177, -4381430880917431),(30, 33, -865801872556497),(29, 82, -3261134550641655),(28, 26, -973872161960264),(27, 19, -750765130581387),(26, 8, -297346078776240),(25, 135, -150677778158619),(24, 25, -122903012828753),(23, 48, -839074941697163),(22, 11, -216580519354695),(21, 62, -1419660684542311),(20, 11, -117057198805211),(19, 14, -340015862469147),(18, 3, -39858265498764),(17, 37, -1343305757018068),(16, 8, -186286791941621),(15, 18, -616276853536724),(14, 5, -113740291458647),(13, 5, -113740291458647),(12, 2, -45814867412726),(11, 11, -395512823538669),(10, 3, -72586708661829),(9, 8, -270728496918360),(8, 2, -47242181588222),(7, 3, -70863272382333),(6, 1, -23633573791924),(5, 3, -70863272382333),(4, 1, -23633573791924),(3, 2, -47267147583848),(2, 1, -23641895790466),(1, 1, -23641895790466),(0, 1, -23646056789737)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,10,[]⟩,⟨95,4,[]⟩]
def batchB018 : List Choice := [⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB018))⟩
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB018))
end NOTTKernel.R04758

namespace NOTTKernel.R04758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,415],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04758

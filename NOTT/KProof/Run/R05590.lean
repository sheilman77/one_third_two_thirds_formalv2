import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[22184608709240000,7,4,5],[38907695645380000,7,5,6],[21808064310040000000,1,7],[1722463133534000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-18846058084724,32,0,0,0,2268306431002,0,0,1,1,0,2255806431002,0,1,0,12500000000,2,1,1,4945320339802,0,1,0,-2677013908800,3,2,1,4932820339802,0,2,2,25000000000,1,-5354027817600,5,2,1,2243306431002,0,1,1,25000000000,7,3,1,5471718789271] ++ ([0,2,5,-9685237074807,3,-1616695348407,9,2,1,2243306431002,0,1,1,25000000000,11,3,1,4920320339802,0,2,9,-8031041726400,3,37500000000,13,3,1,2230806431002,0,2,9,37500000000,5,37500000000,15,4,1,5459218789271,0,3,13,-12913649433076,11,-2155593797876,7,50000000000,23,4] ++ [1,2689359468879,0,1,7,11129437281568,31,5,1,2676859468879,0,2,23,62500000000,15,13911796601960,39,4,1,2819859320392,0,1,7,10607437875516,47,5,1,2807359320392,0,2,39,62500000000,15,13259297344395,55,5,1,37500000000,0,2,39,13911796601960,23,13259297344395,63,6,1,25000000000])) ++ (([0,3,55,75000000000,47,16694155922352,31,15911156813274,66,2,1,5378663637272,0,1,2,-866686594940,67,3,1,5366163637272,0,2,66,37500000000,3,-1300029892410,71,4,1,5905062086741,0,2,67,-2155593797876,7,-1733373189880,75,4,1,5353663637272,0,2,67,50000000000,11,-1733373189880,79,5] ++ [1,5892562086741,0,3,75,-2694492247345,71,62500000000,15,-2166716487350,87,5,1,3122702766349,0,2,71,13911796601960,23,-2166716487350,95,6,1,3110202766349,0,3,87,75000000000,79,16694155922352,31,-2600059784820,103,5,1,3253202617862,0,2,71,13259297344395,39,-2166716487350,111,6,1,3240702617862,0,3]) ++ ([103,75000000000,79,15911156813274,47,-2600059784820,119,6,1,470843297470,0,3,103,16694155922352,87,15911156813274,55,-2600059784820,127,7,1,458343297470,0,4,119,87500000000,111,19476515242744,95,18563016282153,63,-3033403082290,203,5,1,4895320339802,0,1,75,2291716487350,207,6,1,5434218789271,0,2,203,-3233390696814] ++ [79,2750059784820,223,7,1,2651859468879,0,2,207,19476515242744,95,3208403082290,239,7,1,2782359320392,0,2,207,18563016282153,111,3208403082290,255,8,1,0,0,3,239,22258874563136,223,21214875751032,127,3666746379760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255],32,255,-18846058084724,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2268306431002,0,15449340848626,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2255806431002,0,15436840848626,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] [⟨2,4945320339802,0,23505382575026,[(0, -2677013908800)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4932820339802,0,23480382575026,[(2, 25000000000),(1, -5354027817600)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2243306431002,0,15411840848626,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5471718789271,0,25097077923433,[(5, -9685237074807),(3, -1616695348407)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2243306431002,0,17580147279628,[(1, 25000000000)],[9,11,13,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4920320339802,0,28300702914828,[(9, -8031041726400),(3, 37500000000)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2230806431002,0,17542647279628,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5459218789271,0,30456296712704,[(13, -12913649433076),(11, -2155593797876),(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2689359468879,0,13967640641865,[(7, 11129437281568)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2676859468879,0,16544500110744,[(23, 62500000000),(15, 13911796601960)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2819859320392,0,14620139899430,[(7, 10607437875516)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2807359320392,0,17327499219822,[(39, 62500000000),(15, 13259297344395)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,37500000000,0,708343297470,[(39, 13911796601960),(23, 13259297344395)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,25000000000,0,633343297470,[(55, 75000000000),(47, 16694155922352),(31, 15911156813274)],[63,127,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,5378663637272,0,31459105997118,[(2, -866686594940)],[66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨17,5366163637272,0,31421605997118,[(66, 37500000000),(3, -1300029892410)],[67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5905062086741,0,33577199794994,[(67, -2155593797876),(7, -1733373189880)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,5353663637272,0,36229426336920,[(67, 50000000000),(11, -1733373189880)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5892562086741,0,38923918584265,[(75, -2694492247345),(71, 62500000000),(15, -2166716487350)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3122702766349,0,19665403193034,[(71, 13911796601960),(23, -2166716487350)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3110202766349,0,22229762661913,[(87, 75000000000),(79, 16694155922352),(31, -2600059784820)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3253202617862,0,20448402302112,[(71, 13259297344395),(39, -2166716487350)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3240702617862,0,23143261622504,[(103, 75000000000),(79, 15911156813274),(47, -2600059784820)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,470843297470,0,3754246379760,[(103, 16694155922352),(87, 15911156813274),(55, -2600059784820)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,458343297470,0,3666746379760,[(119, 87500000000),(111, 19476515242744),(95, 18563016282153),(63, -3033403082290)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨27,4895320339802,0,37458000296962,[(75, 2291716487350)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,5434218789271,0,40691390993776,[(203, -3233390696814),(79, 2750059784820)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2651859468879,0,21214875751032,[(207, 19476515242744),(95, 3208403082290)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2782359320392,0,22258874563136,[(207, 18563016282153),(111, 3208403082290)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 22258874563136),(223, 21214875751032),(127, 3666746379760)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(31, 264, 2580243108810146),(30, 66, -609707859214086),(29, 66, -558029918014938),(28, 26, -659318260907728),(27, 6, -134388054621644),(26, 132, 394702843175762),(25, 24, 10721436469355),(24, 40, -561364144933936),(23, 9, -132252616505918),(22, 40, -533437176710154),(21, 9, -126771622742372),(20, 20, -560531057801600),(19, 6, -148138353545744),(18, 6, -159717720984593),(17, 3, -70637976269132),(16, 1, -22389758588464),(15, 28, 40036753658737),(14, 6, -8101780194069),(13, 11, -158877949258878),(12, 3, -45590530125645),(11, 11, -152091956980202),(10, 3, -44024531907489),(9, 8, -219549297888393),(8, 2, -37542116169448),(7, 3, -72450257706972),(6, 1, -18808558084724),(5, 3, -77412843752193),(4, 1, -18808558084724),(3, 2, -45685657895848),(2, 1, -21523071993524),(1, 1, -18833558084724),(0, 1, -18846058084724)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05590

namespace NOTTKernel.R05590
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05590

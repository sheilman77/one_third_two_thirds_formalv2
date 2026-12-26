import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005195969025,[],[[280917321103600000,0,3,4],[661778320030600000,0,4,5],[5736930847870000000,1,7],[6494961280000000,1,0],[6494961280000000,1,1],[6494961280000000,1,2],[6494961280000000,1,3],[6494961280000000,1,4],[6494961280000000,1,5],[6494961280000000,1,6]]⟩
def wire : List Int := (([8,7,-8539911732799,28,0,0,0,578239557683,0,0,1,1,0,577590061555,0,1,0,649496128,2,1,0,577590061555,0,1,0,649496128,3,2,1,576940565427,0,2,2,1298992256,1,1298992256,5,2,1,576940565427,0,1,1,1298992256,7,3,1,576291069299] ++ ([0,2,5,1948488384,3,1948488384,11,3,1,576291069299,0,1,3,1948488384,15,4,1,575641573171,0,2,11,2597984512,7,2597984512,21,3,1,576291069299,0,1,5,2811121699420,23,4,1,575641573171,0,2,21,2597984512,7,2811771195548,31,5,1,574992077043,0,2] ++ [23,3247480640,15,3247480640,37,3,1,576291069299,0,1,5,6619731688690,39,4,1,575641573171,0,2,37,2597984512,7,6620381184818,47,5,1,574992077043,0,2,39,3247480640,15,6621030680946,53,4,1,575641573171,0,2,37,2811771195548,21,2597984512,55,5,1,574992077043,0,3])) ++ ([53,3247480640,39,2812420691676,23,3247480640,63,6,1,574342580915,0,3,55,3896976768,47,3896976768,31,3896976768,75,4,1,575641573171,0,1,11,2597984512,79,5,1,574992077043,0,2,75,3247480640,15,3247480640,95,6,1,574342580915,0,2,79,3896976768,31,3896976768,111,6] ++ ([1,574342580915,0,2,79,6621680177074,47,3896976768,127,7,1,573693084787,0,3,111,4546472896,95,4546472896,63,4546472896,167,5,1,1948488384,0,1,39,2868465423935,175,6,1,1298992256,0,2,167,3896976768,47,3442158508722,183,6,1,1298992256,0,2,167,2813070187804,55,3442158508722] ++ [191,7,1,649496128,0,3,183,4546472896,175,4546472896,63,4015851593509,239,7,1,649496128,0,2,175,4546472896,111,4015851593509,255,8,1,0,0,3,239,5195969024,191,5195969024,127,4589544678296])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255],28,255,-8539911732799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,578239557683,0,4034686981221,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,577590061555,0,4034037485093,[(0, 649496128)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,577590061555,0,4034037485093,[(0, 649496128)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,576940565427,0,4032738492837,[(2, 1298992256),(1, 1298992256)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,576940565427,0,4032738492837,[(1, 1298992256)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,576291069299,0,4030790004453,[(5, 1948488384),(3, 1948488384)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,576291069299,0,4030790004453,[(3, 1948488384)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,575641573171,0,4028192019941,[(11, 2597984512),(7, 2597984512)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,576291069299,0,3457746415794,[(5, 2811121699420)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,575641573171,0,3455148431282,[(21, 2597984512),(7, 2811771195548)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,574992077043,0,4024944539301,[(23, 3247480640),(15, 3247480640)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,576291069299,0,2884702827135,[(5, 6619731688690)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,575641573171,0,2882104842623,[(37, 2597984512),(7, 6620381184818)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,574992077043,0,3451900950642,[(39, 3247480640),(15, 6621030680946)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,575641573171,0,3455148431282,[(37, 2811771195548),(21, 2597984512)],[53,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,574992077043,0,3451900950642,[(53, 3247480640),(39, 2812420691676),(23, 3247480640)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,574342580915,0,4021047562533,[(55, 3896976768),(47, 3896976768),(31, 3896976768)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,575641573171,0,4601235608600,[(11, 2597984512)],[75,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,574992077043,0,4597988127960,[(75, 3247480640),(15, 3247480640)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,574342580915,0,4594091151192,[(79, 3896976768),(31, 3896976768)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,574342580915,0,4021047562533,[(79, 6621680177074),(47, 3896976768)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,573693084787,0,4589544678296,[(111, 4546472896),(95, 4546472896),(63, 4546472896)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,1948488384,0,13639418688,[(39, 2868465423935)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1298992256,0,9742441920,[(167, 3896976768),(47, 3442158508722)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1298992256,0,9742441920,[(167, 2813070187804),(55, 3442158508722)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,649496128,0,5195969024,[(183, 4546472896),(175, 4546472896),(63, 4015851593509)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,649496128,0,5195969024,[(175, 4546472896),(111, 4015851593509)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 5195969024),(191, 5195969024),(127, 4589544678296)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(27, 144, 113743356218766),(26, 29, 51371770904213),(25, 55, 48767379883849),(24, 14, 25364148452424),(23, 13, 17594867081301),(22, 4, 3811327410888),(21, 60, -262204936665072),(20, 16, -30535825820880),(19, 16, -125183664181632),(18, 7, -59711185036153),(17, 2, -17066833543038),(16, 28, -106758235036320),(15, 10, -24121044796900),(14, 2, -4830703920660),(13, 9, -17211474815157),(12, 4, -7662534284852),(11, 1, -1918231555725),(10, 9, -65534830773767),(9, 4, -22896974241932),(8, 1, -5726841544995),(7, 5, -42667083857595),(6, 2, -17072029512062),(5, 3, -25608044268093),(4, 1, -8537963244415),(3, 2, -17075926488830),(2, 1, -8539262236671),(1, 1, -8539262236671),(0, 1, -8539911732799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,80,[]⟩]
def batchB001 : List Choice := [⟨5,37,[]⟩,⟨7,23,[]⟩,⟨11,28,[]⟩]
def batchB004 : List Choice := [⟨15,13,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R08165

namespace NOTTKernel.R08165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08165

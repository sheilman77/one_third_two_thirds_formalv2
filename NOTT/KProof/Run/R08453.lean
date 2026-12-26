import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054314433848,[],[[108179613048500000,4,4,5],[37777117681170000,7,5,6],[18956451882890000000,1,7],[1888855884058000000000,5,6,7],[1362780333282000,13,3,5,6],[67893042310000000,1,0],[67893042310000000,1,1],[67893042310000000,1,2],[67893042310000000,1,3],[67893042310000000,1,4],[67893042310000000,1,5],[67893042310000000,1,6]]⟩
def wire : List Int := (([8,7,-14459068433697,27,0,0,0,1943170317903,0,0,1,1,0,1936381013672,0,1,0,6789304231,2,1,0,1936381013672,0,1,0,6789304231,3,2,1,1929591709441,0,2,2,13578608462,1,13578608462,5,2,1,4836152611765,0,1,1,-5799543196186,7,3,1,4908118065834] ++ ([0,2,5,-215896362207,3,-8935579069179,11,3,1,560022071928,0,1,3,4108708912539,15,4,1,3538548428321,0,2,11,-11914105425572,7,5478278550052,21,3,1,3668812418750,0,1,5,3502020579045,23,4,1,3740777872819,0,2,21,-287861816276,7,4669360772060,31,5,1,2371208235306,0,2] ++ [23,6847848187565,15,5836700965075,39,4,1,2550488438989,0,1,7,9430518507380,47,5,1,1180918801476,0,2,39,6847848187565,15,11788148134225,55,5,1,1383148245974,0,2,39,5836700965075,23,11788148134225,63,6,1,13578608461,0,3,55,8217417825078,47,7004041158090,31,14145777761070,69,3,1,4829363307535])) ++ ([0,1,5,20367912690,71,4,1,4901328761604,0,2,69,-287861816276,7,27157216920,79,5,1,3531759124091,0,2,71,6847848187565,15,33946521150,85,4,1,3662023114520,0,2,69,4669360772060,21,27157216920,87,5,1,3733988568589,0,3,85,-359827270345,71,5836700965075,23,33946521150,95,6] ++ ([1,2364418931076,0,3,87,8217417825078,79,7004041158090,31,40735825380,103,5,1,2543699134759,0,2,71,11788148134225,39,33946521150,111,6,1,1174129497246,0,3,103,8217417825078,79,14145777761070,47,40735825380,119,6,1,1376358941744,0,3,103,7004041158090,87,14145777761070,55,40735825380,127,7,1,6789304231] ++ [0,4,119,9586987462591,111,8171381351105,95,16503407387915,63,47525129610,223,7,1,2357629626845,0,1,95,47525129617,255,8,1,0,0,2,223,18861037014760,127,54314433848])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,223,255],27,255,-14459068433697,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1943170317903,0,11109000255433,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,1936381013672,0,11102210951202,[(0, 6789304231)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,223,255]⟩] [⟨2,1936381013672,0,11102210951202,[(0, 6789304231)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,1929591709441,0,11088632342740,[(2, 13578608462),(1, 13578608462)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4836152611765,0,23168351054286,[(1, -5799543196186)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4908118065834,0,23384247416493,[(5, -215896362207),(3, -8935579069179)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,560022071928,0,6979923430201,[(3, 4108708912539)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3538548428321,0,18894028855773,[(11, -11914105425572),(7, 5478278550052)],[15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3668812418750,0,19819543706485,[(5, 3502020579045)],[21,23,31,55,63,85,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3740777872819,0,20107405522761,[(21, -287861816276),(7, 4669360772060)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2371208235306,0,14247617324528,[(23, 6847848187565),(15, 5836700965075)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2550488438989,0,13953728909113,[(7, 9430518507380)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1180918801476,0,7105880721548,[(39, 6847848187565),(15, 11788148134225)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1383148245974,0,8319257388536,[(39, 5836700965075),(23, 11788148134225)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,13578608461,0,101839563458,[(55, 8217417825078),(47, 7004041158090),(31, 14145777761070)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,4829363307535,0,27943399927980,[(5, 20367912690)],[69,71,79,85,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4901328761604,0,28231261744256,[(69, -287861816276),(7, 27157216920)],[71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3531759124091,0,22371473546023,[(71, 6847848187565),(15, 33946521150)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,3662023114520,0,23427252387164,[(69, 4669360772060),(21, 27157216920)],[85,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,3733988568589,0,23787079657509,[(85, -359827270345),(71, 5836700965075),(23, 33946521150)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2364418931076,0,16557721821763,[(87, 8217417825078),(79, 7004041158090),(31, 40735825380)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2543699134759,0,16443113610031,[(71, 11788148134225),(39, 33946521150)],[103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1174129497246,0,8225695784953,[(103, 8217417825078),(79, 14145777761070),(47, 40735825380)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1376358941744,0,9641301896439,[(103, 7004041158090),(87, 14145777761070),(55, 40735825380)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6789304231,0,54314433848,[(119, 9586987462591),(111, 8171381351105),(95, 16503407387915),(63, 47525129610)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨25,2357629626845,0,18861037014760,[(95, 47525129617)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 18861037014760),(127, 54314433848)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(26, 128, 679999877915128),(25, 28, -284817140798996),(24, 100, 431276538916044),(23, 24, -100482866554346),(22, 24, -104237308239466),(21, 7, -79324412692438),(20, 28, -286147844428272),(19, 10, -167421784328010),(18, 2, -32284738170589),(17, 9, -155362633376836),(16, 4, -87654122446703),(15, 1, -20231454412962),(14, 24, 32707696637164),(13, 7, -44507886028888),(12, 8, -54710073398408),(11, 3, -38924722346085),(10, 9, -108940597825436),(9, 4, -70245859114928),(8, 1, -16749801746607),(7, 5, -95269636286143),(6, 2, -20659983216930),(5, 3, -67216277868225),(4, 1, -20251822325652),(3, 2, -28877401042008),(2, 1, -14452279129466),(1, 1, -14452279129466),(0, 1, -14459068433697)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08453

namespace NOTTKernel.R08453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08453

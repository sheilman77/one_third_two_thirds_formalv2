import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039634002990,[],[[45897739907630000,7,5,6],[8248557965840000000,1,7],[25946885240290000000,1,8],[1999489244844000000000,5,6,8],[44037781100000000,1,0],[44037781100000000,1,1],[44037781100000000,1,2],[44037781100000000,1,3],[44037781100000000,1,4],[44037781100000000,1,5],[44037781100000000,1,6]]⟩
def wire : List Int := (([9,7,-33237769924671,26,0,0,0,3450370767382,0,0,1,1,0,3445966989272,0,1,0,4403778110,2,1,0,3445966989272,0,1,0,4403778110,3,2,1,3441563211162,0,2,2,8807556220,1,8807556220,5,2,1,6581840781411,0,1,1,-6271747584278,7,3,1,6577437003301] ++ ([0,2,5,13211334330,3,-9407621376417,11,3,1,3437159433052,0,1,3,13211334330,15,4,1,6573033225191,0,2,11,-12543495168556,7,17615112440,21,3,1,6577437003301,0,1,5,13211334330,23,4,1,6573033225191,0,2,21,17615112440,7,17615112440,31,5,1,6568629447081,0,2] ++ [23,22018890550,15,22018890550,47,5,1,838067130914,0,1,15,28674830471385,63,6,1,833663352804,0,2,47,26422668660,31,34409796565662,69,3,1,7168232504376,0,1,5,-1759175168895,71,4,1,7163828726266,0,2,69,17615112440,7,-2345566891860,79,5,1,7159424948156,0,2,71,22018890550])) ++ ([15,-2931958614825,85,4,1,7163828726266,0,2,69,17615112440,21,-2345566891860,87,5,1,7159424948156,0,3,85,22018890550,71,22018890550,23,-2931958614825,95,6,1,7155021170046,0,3,87,26422668660,79,26422668660,31,-3518350337790,111,6,1,1424458853879,0,2,79,34409796565662,47,-3518350337790,127,7] ++ ([1,1420055075769,0,3,111,30826446770,95,40144762659939,63,-4104742060755,191,7,1,8807556220,0,1,63,5773990576088,255,8,1,595199279185,0,2,191,-4691133783720,127,6598846372672,351,7,1,6559821890861,0,1,95,4166394954295,383,8,1,824855796584,0,2,351,45879728754216,127,4761594233480,511,9] ++ [1,0,0,2,383,7423702169256,255,5356793512665])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,351,383,511],26,511,-33237769924671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3450370767382,0,22623830945182,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨1,3445966989272,0,22619427167072,[(0, 4403778110)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,351,383,511]⟩] [⟨2,3445966989272,0,22619427167072,[(0, 4403778110)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩])) (HAppend.hAppend [⟨3,3441563211162,0,22610619610852,[(2, 8807556220),(1, 8807556220)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6581840781411,0,35171729891848,[(1, -6271747584278)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6577437003301,0,35158518557518,[(5, 13211334330),(3, -9407621376417)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3437159433052,0,22597408276522,[(3, 13211334330)],[11,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6573033225191,0,35140903445078,[(11, -12543495168556),(7, 17615112440)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6577437003301,0,40889080873685,[(5, 13211334330)],[21,23,31,63,85,87,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6573033225191,0,40871465761245,[(21, 17615112440),(7, 17615112440)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6568629447081,0,40849446870695,[(23, 22018890550),(15, 22018890550)],[31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,838067130914,0,6466072973693,[(15, 28674830471385)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,833663352804,0,6439650305033,[(47, 26422668660),(31, 34409796565662)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7168232504376,0,46435896900759,[(5, -1759175168895)],[69,71,79,85,87,95,111,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,7163828726266,0,46418281788319,[(69, 17615112440),(7, -2345566891860)],[71,79,87,95,111,127,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7159424948156,0,46396262897769,[(71, 22018890550),(15, -2931958614825)],[79,95,111,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7163828726266,0,52148844104486,[(69, 17615112440),(21, -2345566891860)],[85,87,95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7159424948156,0,52126825213936,[(85, 22018890550),(71, 22018890550),(23, -2931958614825)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,7155021170046,0,52100402545276,[(87, 26422668660),(79, 26422668660),(31, -3518350337790)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1424458853879,0,11986466332107,[(79, 34409796565662),(47, -3518350337790)],[111,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1420055075769,0,11955639885337,[(111, 30826446770),(95, 40144762659939),(63, -4104742060755)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,8807556220,0,665659728945,[(63, 5773990576088)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,595199279185,0,5356793512665,[(191, -4691133783720),(127, 6598846372672)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨23,6559821890861,0,53303430923472,[(95, 4166394954295)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,824855796584,0,7423702169256,[(351, 45879728754216),(127, 4761594233480)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 7423702169256),(255, 5356793512665)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(25, 154, 645239587281239),(24, 84, -86973854282662),(23, 28, -1130418361126972),(22, 70, -266353086540153),(21, 14, -62375435089087),(20, 56, -507837175348618),(19, 14, -184566988229569),(18, 28, -1247077419847232),(17, 10, -431897205261336),(16, 2, -83084143075663),(15, 9, -403824456146663),(14, 4, -173039636792899),(13, 1, -41264288899734),(12, 14, -143211303154319),(11, 5, -72838949484914),(10, 9, -380192636103663),(9, 4, -164177704276774),(8, 1, -39491902396509),(7, 5, -216213101841839),(6, 2, -66422694512022),(5, 3, -124756262330025),(4, 1, -39505113730839),(3, 2, -66449117180682),(2, 1, -33233366146561),(1, 1, -33233366146561),(0, 1, -33237769924671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,4,[]⟩,⟨7,7,[]⟩,⟨11,11,[]⟩,⟨15,8,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[]⟩]
def batchB019 : List Choice := [⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB019)⟩
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB019)
end NOTTKernel.R09122

namespace NOTTKernel.R09122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09122

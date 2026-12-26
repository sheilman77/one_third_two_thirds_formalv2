import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009815716728,[],[[24182104842390000,7,4,5],[27407933266580000,7,5,6],[24032882609980000,7,6,7],[243770792810500000,6,7],[12269645910000000,1,0],[12269645910000000,1,1],[12269645910000000,1,2],[12269645910000000,1,3],[12269645910000000,1,4],[12269645910000000,1,5],[12269645910000000,1,6],[12269645910000000,1,7]]⟩
def wire : List Int := (([8,7,-21145397570458,25,0,0,0,2447523644830,0,0,1,1,0,2446296680239,0,1,0,1226964591,2,1,0,2446296680239,0,1,0,1226964591,3,2,1,2445069715648,0,2,2,2453929182,1,2453929182,5,2,1,2445069715648,0,1,1,2453929182,7,3,1,3949111066983] ++ ([0,2,5,-4512124054005,3,-4512124054005,15,4,1,4548930318250,0,1,7,-2399277005068,31,5,1,1528446653563,0,1,15,15102418323435,47,5,1,3543896329900,0,1,15,5025169941750,63,6,1,523412665213,0,2,47,18122901988122,31,6030203930100,71,4,1,3688051870781,0,1,7,1044236784808] ++ [79,5,1,4287871122048,0,2,71,-2999096256335,15,1305295981010,95,6,1,1267387457361,0,2,79,18122901988122,31,1566355177212,111,6,1,3282837133698,0,2,79,6030203930100,47,1566355177212,127,7,1,262353469011,0,3,111,21143385652809,95,7035237918450,63,1827414373414,135,4,1,3686757597972,0,1])) ++ ([7,1049413876044,143,5,1,4286576849239,0,2,135,-2999096256335,15,1311767345055,159,6,1,1266093184552,0,2,143,18122901988122,31,1574120814066,175,6,1,3281542860889,0,2,143,6030203930100,47,1574120814066,191,7,1,261059196202,0,3,175,21143385652809,159,7035237918450,63,1836474283077,199,5,1,3425698401770] ++ ([0,2,135,1305295981010,71,1311767345055,207,6,1,4025517653037,0,3,199,-3598915507602,143,1566355177212,79,1574120814066,223,7,1,1005033988350,0,3,207,21143385652809,159,1827414373414,95,1836474283077,239,7,1,3020483664687,0,3,207,7035237918450,175,1827414373414,111,1836474283077,255,8,1,0,0,4] ++ [239,24163869317496,223,8040271906800,191,2088473569616,127,2098827752088])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255],25,255,-21145397570458,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2447523644830,0,18149849940928,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] [⟨1,2446296680239,0,18148622976337,[(0, 1226964591)],[1,3,5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2446296680239,0,18148622976337,[(0, 1226964591)],[2,3,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2445069715648,0,18146169047155,[(2, 2453929182),(1, 2453929182)],[3,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2445069715648,0,18146169047155,[(1, 2453929182)],[5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3949111066983,0,22658293101160,[(5, -4512124054005),(3, -4512124054005)],[7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4548930318250,0,25057570106228,[(7, -2399277005068)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1528446653563,0,9955151782793,[(15, 15102418323435)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3543896329900,0,22047849840815,[(15, 5025169941750)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,523412665213,0,3924947852693,[(47, 18122901988122),(31, 6030203930100)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3688051870781,0,24257871402325,[(7, 1044236784808)],[71,79,95,111,127,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4287871122048,0,27256967658660,[(71, -2999096256335),(15, 1305295981010)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1267387457361,0,9134065670538,[(79, 18122901988122),(31, 1566355177212)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3282837133698,0,23242213404897,[(79, 6030203930100),(47, 1566355177212)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,262353469011,0,2098827752088,[(111, 21143385652809),(95, 7035237918450),(63, 1827414373414)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3686757597972,0,24247517219853,[(7, 1049413876044)],[135,143,159,175,191,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4286576849239,0,27246613476188,[(135, -2999096256335),(15, 1311767345055)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,1266093184552,0,9123711488066,[(143, 18122901988122),(31, 1574120814066)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,3281542860889,0,23231859222425,[(143, 6030203930100),(47, 1574120814066)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,261059196202,0,2088473569616,[(175, 21143385652809),(159, 7035237918450),(63, 1836474283077)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,3425698401770,0,25584742052007,[(135, 1305295981010),(71, 1311767345055)],[199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4025517653037,0,29183657559609,[(199, -3598915507602),(143, 1566355177212),(79, 1574120814066)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1005033988350,0,8040271906800,[(207, 21143385652809),(159, 1827414373414),(95, 1836474283077)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3020483664687,0,24163869317496,[(207, 7035237918450),(175, 1827414373414),(111, 1836474283077)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 24163869317496),(223, 8040271906800),(191, 2088473569616),(127, 2098827752088)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239]⟩
def initial : Sparse.Cells := [(24, 120, 235163134546350),(23, 36, -691524443461722),(22, 36, -232001917256886),(21, 18, -468645725897280),(20, 6, -139790902423389),(19, 24, -50491988259903),(18, 9, -191214877864278),(17, 9, -88426944371091),(16, 6, -163034620505052),(15, 3, -73813280563938),(14, 24, -50662832270691),(13, 9, -191273120140683),(12, 9, -88485186647496),(11, 6, -163069565870895),(10, 3, -73828811837646),(9, 6, -35476623864327),(8, 3, -69083843382024),(7, 3, -38852098236969),(6, 3, -84159353207274),(5, 3, -76961522192070),(4, 1, -21141716676685),(3, 2, -42283433353370),(2, 1, -21144170605867),(1, 1, -21144170605867),(0, 1, -21145397570458)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,1,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,9,[2]⟩,⟨47,2,[]⟩,⟨63,6,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10556

namespace NOTTKernel.R10556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10556

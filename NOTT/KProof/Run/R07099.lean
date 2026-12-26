import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[126682087338800000,3,1,2,1],[277526096302100000,4,5,6],[16933194406760000,7,5,6],[1669071083205000000000,5,6,7],[129776381985500000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-20834457635724,24,0,0,0,2813341980933,0,0,1,1,1,2800841980933,0,1,0,12500000000,2,1,1,1416206766320,0,1,0,1397135214613,3,2,1,1403706766320,0,2,2,25000000000,1,2794270429226,5,2,1,6347147482614,0,1,1,-7092611003362,7,3,1,4950012268001] ++ [0,2,5,4191405643839,3,-10638916505043,11,3,1,1391206766320,0,1,3,37500000000,15,4,1,5139551266109,0,2,11,-14993377999156,7,-758155992432,21,3,1,6334647482614,0,1,5,37500000000,23,4,1,4937512268001,0,2,21,5588540858452,7,50000000000,31,5,1,5127051266109,0,2]) ++ ([23,-947694990540,15,62500000000,47,5,1,35557317325,0,1,15,25519969743920,63,6,1,23057317325,0,2,47,75000000000,31,30623963692704,69,3,1,7263046721794,0,1,5,-2747697717540,71,4,1,5865911507181,0,2,69,5588540858452,7,-3663596956720,79,5,1,6055450505289,0,2,71,-947694990540] ++ ([15,-4579496195900,85,4,1,7250546721794,0,2,69,50000000000,21,-3663596956720,87,5,1,5853411507181,0,3,85,6985676073065,71,62500000000,23,-4579496195900,95,6,1,6042950505289,0,3,87,-1137233988648,79,75000000000,31,-5495395435080,111,6,1,951456556505,0,2,79,30623963692704,47,-5495395435080,127,7] ++ [1,938956556505,0,3,111,87500000000,95,35727957641488,63,-6411294674260,215,6,1,4914454950676,0,1,87,5633739339030,223,7,1,5103993948784,0,2,215,-1326772986756,95,6572695895535,255,8,1,0,0,2,223,40831951590272,127,7511652452040])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255],24,255,-20834457635724,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2813341980933,0,13161584737157,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] [⟨1,2800841980933,0,14533719951770,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,1416206766320,0,11764449522544,[(0, 1397135214613)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,1403706766320,0,11739449522544,[(2, 25000000000),(1, 2794270429226)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6347147482614,0,30128577173107,[(1, -7092611003362)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4950012268001,0,25937171529268,[(5, 4191405643839),(3, -10638916505043)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1391206766320,0,11701949522544,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5139551266109,0,26695327521700,[(11, -14993377999156),(7, -758155992432)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6334647482614,0,36365167338396,[(5, 37500000000)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4937512268001,0,30776626479944,[(21, 5588540858452),(7, 50000000000)],[23,31,63,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5127051266109,0,31724321470484,[(23, -947694990540),(15, 62500000000)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,35557317325,0,1175357777780,[(15, 25519969743920)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,23057317325,0,1100357777780,[(47, 75000000000),(31, 30623963692704)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7263046721794,0,42863962012656,[(5, -2747697717540)],[69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5865911507181,0,37275421154204,[(69, 5588540858452),(7, -3663596956720)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6055450505289,0,38223116144744,[(71, -947694990540),(15, -4579496195900)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7250546721794,0,49088052177945,[(69, 50000000000),(21, -3663596956720)],[85,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,5853411507181,0,42102376104880,[(85, 6985676073065),(71, 62500000000),(23, -4579496195900)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6042950505289,0,43239610093528,[(87, -1137233988648),(79, 75000000000),(31, -5495395435080)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,951456556505,0,7599152452040,[(79, 30623963692704),(47, -5495395435080)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,938956556505,0,7511652452040,[(111, 87500000000),(95, 35727957641488),(63, -6411294674260)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨21,4914454950676,0,39505178603516,[(87, 5633739339030)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,5103993948784,0,40831951590272,[(215, -1326772986756),(95, 6572695895535)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 40831951590272),(127, 7511652452040)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(23, 94, 925942241132842),(22, 38, -969106065004978),(21, 10, -232997226614454),(20, 56, -77218391606756),(19, 14, -73589716636718),(18, 28, -906876593597944),(17, 10, -289334620004754),(16, 2, -62152931952432),(15, 9, -297261022179095),(14, 4, -118505522001276),(13, 1, -30662266356626),(12, 14, -8601769894118),(11, 5, -24467390516559),(10, 9, -260125052611895),(9, 4, -104579533413576),(8, 1, -27877068639086),(7, 5, -152067239236159),(6, 2, -37365009627609),(5, 3, -82441005632942),(4, 1, -27914568639086),(3, 2, -37440009627609),(2, 1, -19437322421111),(1, 1, -20821957635724),(0, 1, -20834457635724)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,13,[]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07099

namespace NOTTKernel.R07099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07099

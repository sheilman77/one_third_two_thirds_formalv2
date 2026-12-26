import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051241120928,[],[[23971294180810000,7,5,6],[2397129418081000000000,5,6,7],[2602870581919000,12,4,6],[130143529095950000000,25,7,20,173],[64051401160000000,1,0],[64051401160000000,1,1],[64051401160000000,1,2],[64051401160000000,1,3],[64051401160000000,1,4],[64051401160000000,1,5],[64051401160000000,1,6],[64051401160000000,1,7]]⟩
def wire : List Int := (([8,1,-18464622650569,20,0,0,0,2654111702846,0,0,1,1,1,2647706562730,0,1,0,6405140116,2,1,1,2647706562730,0,1,0,6405140116,3,2,1,2641301422614,0,2,2,12810280232,1,12810280232,5,2,1,2641301422614,0,1,1,12810280232,7,3,1,2634896282498] ++ [0,2,5,19215420348,3,19215420348,11,3,1,5627832217444,0,1,3,-8959592384490,15,4,1,5621427077328,0,2,11,25620560464,7,-11946123179320,21,3,1,32025700579,0,1,5,7827827166105,23,4,1,25620560463,0,2,21,25620560464,7,10437102888140,31,5,1,3012151355293,0,2]) ++ ([23,-14932653974150,15,13046378610175,47,5,1,2622086002267,0,1,15,14996705375305,63,6,1,12810280232,0,2,47,15655654332210,31,17996046450366,75,4,1,5827168241166,0,1,11,-797344094888,79,5,1,5820763101050,0,2,75,32025700580,15,-996680118610,95,6,1,3211487379015,0,2,79,15655654332210] ++ [31,-1196016142332,111,6,1,2821422025989,0,2,79,17996046450366,47,-1196016142332,127,7,1,212146303954,0,3,111,18264930054245,95,20995387525427,63,-1395352166054,239,7,1,2609275722035,0,1,111,1485024127678,255,8,1,0,0,2,239,20874205776280,127,1697170431632]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255],20,255,-18464622650569,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2654111702846,0,11237873888711,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255]⟩] [⟨1,2647706562730,0,11231468748595,[(0, 6405140116)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2647706562730,0,13834339330514,[(0, 6405140116)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,239,255]⟩] [⟨3,2641301422614,0,13821529050282,[(2, 12810280232),(1, 12810280232)],[3,7,11,15,23,31,47,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2641301422614,0,11218658468363,[(1, 12810280232)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2634896282498,0,13802313629934,[(5, 19215420348),(3, 19215420348)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5627832217444,0,30979798533557,[(3, -8959592384490)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5621427077328,0,30954177973093,[(11, 25620560464),(7, -11946123179320)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,32025700579,0,3390831302258,[(5, 7827827166105)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,25620560463,0,3365210741794,[(21, 25620560464),(7, 10437102888140)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3012151355293,0,18297864715944,[(23, -14932653974150),(15, 13046378610175)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2622086002267,0,15957472597788,[(15, 14996705375305)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,12810280232,0,301818265578,[(47, 15655654332210),(31, 17996046450366)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,5827168241166,0,37990172636823,[(11, -797344094888)],[75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5820763101050,0,37958146936243,[(75, 32025700580),(15, -996680118610)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3211487379015,0,22692557957059,[(79, 15655654332210),(31, -1196016142332)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,2821422025989,0,19962100485877,[(79, 17996046450366),(47, -1196016142332)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,212146303954,0,1697170431632,[(111, 18264930054245),(95, 20995387525427),(63, -1395352166054)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,2609275722035,0,20874205776280,[(111, 1485024127678)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 20874205776280),(127, 1697170431632)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 54, 270071909308261),(18, 12, -140279381913671),(17, 42, 88579663778028),(16, 12, -158099671445807),(15, 16, -283307956833328),(14, 7, -207199739687161),(13, 2, -56404687419198),(12, 14, -5583138675853),(11, 5, -70892176199548),(10, 9, -174933652190649),(9, 4, -34559226268851),(8, 1, -10617580064116),(7, 5, -145875703076073),(6, 2, -54809999229422),(5, 3, -55278575429619),(4, 1, -18445407230221),(3, 2, -36890814460442),(2, 1, -18458217510453),(1, 1, -18458217510453),(0, 1, -18464622650569)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07136

namespace NOTTKernel.R07136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07136

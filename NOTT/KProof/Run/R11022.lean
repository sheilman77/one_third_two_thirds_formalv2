import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215545423356818665340472,[],[[11116927512340844549282900000,3,5,6,5],[4988821839237422364051250000,7,6,7],[497780893763800000,24,7,1214711769170000,9492800247880647],[1042067733523331675590000000,1,0],[1042067733523331675590000000,1,1],[1042067733523331675590000000,1,2],[1042067733523331675590000000,1,3],[1042067733523331675590000000,1,4],[1042067733523331675590000000,1,5],[1042067733523331675590000000,1,6],[1042067733523331675590000000,1,7]]⟩
def wire : List Int := (([8,0,-37168692767980,20,0,0,1,4984671917052,0,0,1,1,1,4983814044625,0,1,0,857872427,3,2,1,4982956172198,0,1,1,1715744854,7,3,1,5067211022385,0,1,3,-252764550561,11,3,1,4982098299771,0,1,3,2573617281,15,4,1,6087148123395,0,2] ++ [11,-4420199294496,7,-4079748404040,23,4,1,5066353149958,0,1,7,3431489708,31,5,1,6086290250968,0,2,23,-5099685505050,15,4289362135,39,4,1,4066049861608,0,1,7,4004644643108,47,5,1,5085986962618,0,2,39,-5099685505050,15,5005805803885,55,5,1,4065191989181,0,2,39,4289362135]) ++ ([23,5005805803885,63,6,1,5085129090191,0,3,55,-6119622606060,47,5147234562,31,6006966964662,95,6,1,1872827474217,0,1,31,25280776660506,127,7,1,871666313440,0,2,95,7008128125439,63,29494239437257,143,5,1,5215481809955,0,1,15,4358331567200,159,6,1,5214623937528,0,2,143,5147234562] ++ [31,5229997880640,175,6,1,4214320649178,0,2,143,6006966964662,47,5229997880640,191,7,1,4213462776751,0,3,175,6005106989,159,7008128125439,63,6101664194080,223,7,1,1001161160777,0,2,159,29494239437257,95,6101664194080,255,8,1,0,0,3,223,8009289286216,191,33707702214008,127,6973330507520]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255],20,255,-37168692767980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4984671917052,0,33915790344843,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] [⟨1,4983814044625,0,33914932472416,[(0, 857872427)],[1,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4982956172198,0,33913216727562,[(1, 1715744854)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,5067211022385,0,34165981278123,[(3, -252764550561)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,4982098299771,0,34846325361104,[(3, 2573617281)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6087148123395,0,39266524655600,[(11, -4420199294496),(7, -4079748404040)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5066353149958,0,34162549788415,[(7, 3431489708)],[23,31,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6086290250968,0,39262235293465,[(23, -5099685505050),(15, 4289362135)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4066049861608,0,30352236700852,[(7, 4004644643108)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,5085986962618,0,36472717179339,[(39, -5099685505050),(15, 5005805803885)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4065191989181,0,30347947338717,[(39, 4289362135),(23, 5005805803885)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5085129090191,0,36467569944777,[(55, -6119622606060),(47, 5147234562),(31, 6006966964662)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1872827474217,0,13981458632959,[(31, 25280776660506)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,871666313440,0,6973330507520,[(95, 7008128125439),(63, 29494239437257)],[127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5215481809955,0,37508675958035,[(15, 4358331567200)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5214623937528,0,37503528723473,[(143, 5147234562),(31, 5229997880640)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4214320649178,0,33713707320997,[(143, 6006966964662),(47, 5229997880640)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4213462776751,0,33707702214008,[(175, 6005106989),(159, 7008128125439),(63, 6101664194080)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1001161160777,0,8009289286216,[(159, 29494239437257),(95, 6101664194080)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 8009289286216),(191, 33707702214008),(127, 6973330507520)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 37, 33517398786718),(18, 8, -68224777788819),(17, 18, -555812982547076),(16, 5, -158246476116216),(15, 5, -184254361613316),(14, 2, -74365713798814),(13, 11, -89964430601979),(12, 3, -49746605944028),(11, 8, -297196124532324),(10, 2, -65819596103684),(9, 3, -111584689888646),(8, 1, -33414239058152),(7, 3, -125588935925546),(6, 1, -37415452211552),(5, 2, -83082376933214),(4, 1, -37163545533418),(3, 1, -37418883701260),(2, 1, -37166119150699),(1, 1, -37167834895553),(0, 1, -37168692767980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11022

namespace NOTTKernel.R11022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11022

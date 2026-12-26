import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042256046399,[],[[155929404396400000,4,1,2],[242615098568400000,4,4,5],[1495580058747000000000,5,5,6],[1883363041058000,12,3,5],[131780593527350000000,25,6,20,157],[60365780570000000,1,0],[60365780570000000,1,1],[60365780570000000,1,2],[60365780570000000,1,3],[60365780570000000,1,4],[60365780570000000,1,5],[60365780570000000,1,6]]⟩
def wire : List Int := (([7,4,-16796068824677,27,0,0,0,2791384523343,0,0,1,1,1,2898864551687,0,1,0,-107480028344,2,1,1,2784741145427,0,1,0,6643377916,3,2,1,2892221173771,0,2,2,-214960056688,1,13286755832,5,2,1,4515229202952,0,1,1,-3232729302530,7,3,1,4508585825036] ++ ([0,2,5,19930133748,3,-4849093953795,9,2,1,1009464932572,0,1,1,3778799238230,11,3,1,1002821554656,0,2,9,19930133748,3,5668198857345,13,3,1,2625829583837,0,2,9,-4849093953795,5,5668198857345,15,4,1,2619186205921,0,3,13,26573511664,11,-6465458605060,7,7557598476460,21,3] ++ [1,1906417847454,0,1,5,7826434066494,23,4,1,1899774469538,0,2,21,26573511664,7,10435245421992,29,4,1,17018228339,0,2,21,7557598476460,13,10435245421992,31,5,1,10374850423,0,3,29,33216889580,23,9446998095575,15,13044056777490,34,2,1,3920434684861,0,1,2,-2271387078868,35,3])) ++ ([1,4027914713205,0,2,34,-322440085032,3,-3407080618302,39,4,1,5644279364470,0,2,35,-6465458605060,7,-4542774157736,43,4,1,2138515094090,0,2,35,7557598476460,11,-4542774157736,47,5,1,3754879745355,0,3,43,-8081823256325,39,9446998095575,15,-5678467697170,55,5,1,3035468008972,0,2,39,13044056777490] ++ ([23,-5678467697170,63,6,1,1146068389857,0,3,55,11336397714690,47,15652868132988,31,-6814161236604,99,4,1,2881846323348,0,1,35,4584273559428,103,5,1,4498210974613,0,2,99,-8081823256325,39,5730341949285,107,5,1,992446704233,0,2,99,9446998095575,43,5730341949285,111,6,1,2608811355498,0,3] ++ [107,-9698187907590,103,11336397714690,47,6876410339142,119,6,1,1889399619115,0,2,103,15652868132988,55,6876410339142,127,7,1,0,0,3,119,13225797333805,111,18261679488486,63,8022478728999])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119,127],27,127,-16796068824677,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2791384523343,0,10499005060058,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,2898864551687,0,10606485088402,[(0, -107480028344)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨2,2784741145427,0,13240154465482,[(0, 6643377916)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,2892221173771,0,13455114522170,[(2, -214960056688),(1, 13286755832)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4515229202952,0,16625566924929,[(1, -3232729302530)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4508585825036,0,21090561009962,[(5, 19930133748),(3, -4849093953795)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1009464932572,0,6827685850172,[(1, 3778799238230)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1002821554656,0,7786915664825,[(9, 19930133748),(3, 5668198857345)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2625829583837,0,11676779803967,[(9, -4849093953795),(5, 5668198857345)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2619186205921,0,14252374269885,[(13, 26573511664),(11, -6465458605060),(7, 7557598476460)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1906417847454,0,8799132858435,[(5, 7826434066494)],[21,23,29,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1899774469538,0,10655315587970,[(21, 26573511664),(7, 10435245421992)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,17018228339,0,1241534381975,[(21, 7557598476460),(13, 10435245421992)],[29,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,10374850423,0,1208317492395,[(29, 33216889580),(23, 9446998095575),(15, 13044056777490)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,3920434684861,0,21528991921609,[(2, -2271387078868)],[34,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨15,4027914713205,0,21851432006641,[(34, -322440085032),(3, -3407080618302)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5644279364470,0,32402933221179,[(35, -6465458605060),(7, -4542774157736)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2138515094090,0,14293833530181,[(35, 7557598476460),(11, -4542774157736)],[43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3754879745355,0,23675346861987,[(43, -8081823256325),(39, 9446998095575),(15, -5678467697170)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3035468008972,0,19358876443689,[(39, 13044056777490),(23, -5678467697170)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1146068389857,0,8022478728999,[(55, 11336397714690),(47, 15652868132988),(31, -6814161236604)],[63,127]⟩] (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨21,2881846323348,0,18010489676471,[(35, 4584273559428)],[99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,4498210974613,0,28878665466793,[(99, -8081823256325),(39, 5730341949285)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,992446704233,0,8563491580896,[(99, 9446998095575),(43, 5730341949285)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2608811355498,0,18261679488486,[(107, -9698187907590),(103, 11336397714690),(47, 6876410339142)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1889399619115,0,13225797333805,[(103, 15652868132988),(55, 6876410339142)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 13225797333805),(111, 18261679488486),(63, 8022478728999)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(26, 102, 378287293356473),(25, 19, -129350876752404),(24, 38, -520341262501562),(23, 9, -70326852645906),(22, 9, -193028602109206),(21, 3, -46339240769619),(20, 45, -278266080099279),(19, 10, -145962191231510),(18, 20, -409257902793190),(17, 6, -86710657858722),(16, 6, -156825943266322),(15, 3, -60092061447903),(14, 1, -19060812525629),(13, 15, -47254907332179),(12, 3, -16323677635405),(11, 4, -44686717841448),(10, 1, -12309844089057),(9, 8, -128484609126286),(8, 2, -32441922866792),(7, 3, -35663069366991),(6, 1, -13124749614791),(5, 3, -63709183530031),(4, 1, -20136278155551),(3, 2, -33894647600638),(2, 1, -16789425446761),(1, 1, -16903548853021),(0, 1, -16796068824677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,15,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,20,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00744

namespace NOTTKernel.R00744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00744

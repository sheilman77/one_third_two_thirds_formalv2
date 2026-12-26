import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051703444720,[],[[6577922736400000,4,3,4],[48504770111560000,7,4,5],[2397296809140000000,1,6],[25792721009080000000,1,7],[2277667840838000000000,5,5,7],[64629305900000000,1,0],[64629305900000000,1,1],[64629305900000000,1,2],[64629305900000000,1,3],[64629305900000000,1,4],[64629305900000000,1,5]]⟩
def wire : List Int := (([8,2,-24693068105208,29,0,0,0,2857779365359,0,0,1,1,0,2856105162522,0,1,0,1674202837,2,1,1,6334570336730,0,1,0,-3476790971371,3,2,1,6332896133893,0,2,2,3348405674,1,-6953581942742,5,2,1,2849642231932,0,1,1,12925861180,7,3,1,6331221931056] ++ ([0,2,5,-10444739097372,3,5022608511,9,2,1,2779074276816,0,1,1,154061771412,11,3,1,6255865248187,0,2,9,-10430372914113,3,231092657118,13,3,1,2772611346226,0,2,9,19388791770,5,231092657118,15,4,1,6254191045350,0,3,13,-13926318796496,11,6696811348,7,308123542824,23,4] ++ [1,329686427800,0,1,7,24006142013024,31,5,1,252655542094,0,2,23,385154428530,15,30007677516280,34,2,1,6623248735620,0,1,2,-577356797780,35,3,1,6621574532783,0,2,34,5022608511,3,-866035196670,39,4,1,6619900329946,0,2,35,6696811348,7,-1154713595560,43,4,1,6544543647077])) ++ (([0,2,35,308123542824,11,-1154713595560,47,5,1,6542869444240,0,3,43,8371014185,39,385154428530,15,-1443391994450,55,5,1,618364826690,0,2,39,30007677516280,23,-1443391994450,63,6,1,541333940984,0,3,55,462185314236,47,36009213019536,31,-1732070393340,71,4,1,6091492250142,0,1,7,958918723656] ++ [79,5,1,6014461364436,0,2,71,385154428530,15,1198648404570,87,5,1,89956746886,0,2,71,30007677516280,23,1198648404570,95,6,1,12925861180,0,3,87,462185314236,79,36009213019536,31,1438378085484,103,5,1,6380170649032,0,2,71,-1443391994450,39,1198648404570,111,6,1,6303139763326,0,3]) ++ ([103,462185314236,79,-1732070393340,47,1438378085484,119,6,1,378635145776,0,3,103,36009213019536,87,-1732070393340,55,1438378085484,127,7,1,301604260070,0,4,119,539216199942,111,42010748522792,95,-2020748792230,63,1678107766398,191,7,1,239729680914,0,1,63,2111229820490,255,8,1,0,0,2,191,1917837447312] ++ [127,2412834080560])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255],29,255,-24693068105208,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2857779365359,0,15628921986805,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,2856105162522,0,15627247783968,[(0, 1674202837)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] [⟨2,6334570336730,0,26067432034345,[(0, -3476790971371)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,6332896133893,0,26064083628671,[(2, 3348405674),(1, -6953581942742)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2849642231932,0,15614321922788,[(1, 12925861180)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6331221931056,0,26059061020160,[(5, -10444739097372),(3, 5022608511)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2779074276816,0,17931210885368,[(1, 154061771412)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6255865248187,0,31844837701442,[(9, -10430372914113),(3, 231092657118)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2772611346226,0,17911822093598,[(9, 19388791770),(5, 231092657118)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6254191045350,0,31838140890094,[(13, -13926318796496),(11, 6696811348),(7, 308123542824)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,329686427800,0,2052919007136,[(7, 24006142013024)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,252655542094,0,1830463373814,[(23, 385154428530),(15, 30007677516280)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6623248735620,0,34409825302125,[(2, -577356797780)],[34,35,39,43,47,55,63,103,111,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6621574532783,0,34404802693614,[(34, 5022608511),(3, -866035196670)],[35,39,43,47,55,63,103,111,119,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6619900329946,0,34398105882266,[(35, 6696811348),(7, -1154713595560)],[39,47,55,63,103,111,119,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6544543647077,0,40046651301523,[(35, 308123542824),(11, -1154713595560)],[43,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6542869444240,0,40038280287338,[(43, 8371014185),(39, 385154428530),(15, -1443391994450)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,618364826690,0,4390428365986,[(39, 30007677516280),(23, -1443391994450)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,541333940984,0,4029067267802,[(55, 462185314236),(47, 36009213019536),(31, -1732070393340)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6091492250142,0,30861948118846,[(7, 958918723656)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6014461364436,0,36401298307866,[(71, 385154428530),(15, 1198648404570)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,89956746886,0,854270602566,[(71, 30007677516280),(23, 1198648404570)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,12925861180,0,392085288330,[(87, 462185314236),(79, 36009213019536),(31, 1438378085484)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6380170649032,0,38961263300038,[(71, -1443391994450),(39, 1198648404570)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6303139763326,0,44423582603352,[(103, 462185314236),(79, -1732070393340),(47, 1438378085484)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,378635145776,0,2952050280502,[(103, 36009213019536),(87, -1732070393340),(55, 1438378085484)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,301604260070,0,2412834080560,[(119, 539216199942),(111, 42010748522792),(95, -2020748792230),(63, 1678107766398)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,239729680914,0,1917837447312,[(63, 2111229820490)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(191, 1917837447312),(127, 2412834080560)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(28, 172, 859930087544244),(27, 40, 56992966758208),(26, 132, 407729524259636),(25, 24, -8384648354868),(24, 40, -1260482672042580),(23, 9, -277840626787922),(22, 28, 138596534708),(21, 6, -21335136902528),(20, 11, -346418391682592),(19, 3, -92047892266591),(18, 40, -27456226061392),(17, 9, -35844782249558),(16, 20, -650098108783130),(15, 6, -187142526580268),(14, 6, -188654448965401),(13, 3, -90285750175206),(12, 1, -28747215874359),(11, 11, -46804488920808),(10, 3, -22906222398487),(9, 8, -265115149938151),(8, 2, -48965318723262),(7, 3, -94317006246854),(6, 1, -24537332130959),(5, 3, -94924648437559),(4, 1, -24678468041191),(3, 2, -59811486516018),(2, 1, -28169859076579),(1, 1, -24691393902371),(0, 1, -24693068105208)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,7,[]⟩,⟨5,16,[]⟩,⟨7,13,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,96,[1,2,3,4,24,38,39,55,56,72,73]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,5,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB008 batchB009))⟩
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB008 passB009))
end NOTTKernel.R03655

namespace NOTTKernel.R03655
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03655

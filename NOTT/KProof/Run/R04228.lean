import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048308909536,[],[[35644096784890000,7,4,5],[334056076901700000,4,5,6],[17017501797000000000,1,7],[1399317986486000000000,5,6,7],[60386136920000000,1,0],[60386136920000000,1,1],[60386136920000000,1,2],[60386136920000000,1,3],[60386136920000000,1,4],[60386136920000000,1,5],[60386136920000000,1,6]]⟩
def wire : List Int := (([8,2,-13668323310305,30,0,0,0,1744020475542,0,0,1,1,0,1737981861850,0,1,0,6038613692,2,1,1,1737981861850,0,1,0,6038613692,3,2,1,2861070097731,0,2,2,-2246176471762,1,-2246176471762,5,2,1,3374454058629,0,1,1,-3272944393558,7,3,1,4497542294510] ++ ([0,2,5,-3369264707643,3,-4909416590337,9,2,1,1731943248158,0,1,1,12077227384,11,3,1,2855031484039,0,2,9,-3369264707643,3,18115841076,13,3,1,3368415444937,0,2,9,-4909416590337,5,18115841076,15,4,1,4491503680818,0,3,13,-4492352943524,11,-6545888787116,7,24154454768,23,4] ++ [1,41159976741,0,1,7,17825529271076,31,5,1,35121363049,0,2,23,30193068460,15,22281911588845,35,3,1,2835687569527,0,1,3,76147584612,39,4,1,4472159766306,0,2,35,-6545888787116,7,101530112816,43,4,1,2829648955835,0,2,35,24154454768,11,101530112816,47,5,1,4466121152614])) ++ (([0,3,43,-8182360983895,39,30193068460,15,126912641020,55,5,1,15777448537,0,2,39,22281911588845,23,126912641020,63,6,1,9738834845,0,3,55,36231682152,47,26738293906614,31,152295169224,69,3,1,3667147416998,0,1,5,-878080075107,71,4,1,4790235652879,0,2,69,-4492352943524,7,-1170773433476] ++ [77,4,1,3661108803306,0,2,69,24154454768,13,-1170773433476,79,5,1,4784197039187,0,3,77,-5615441179405,71,30193068460,15,-1463466791845,87,5,1,333853335110,0,2,71,22281911588845,23,-1463466791845,95,6,1,327814721418,0,3,87,36231682152,79,26738293906614,31,-1756160150214,103,5,1,4764853124675]) ++ ([0,2,71,126912641020,39,-1463466791845,111,6,1,4758814510983,0,3,103,36231682152,79,152295169224,47,-1756160150214,119,6,1,308470806906,0,3,103,26738293906614,87,152295169224,55,-1756160150214,127,7,1,302432193214,0,4,119,42270295844,111,31194676224383,95,177677697428,63,-2048853508583,223,7,1,25382528204] ++ [0,1,95,2117025352498,255,8,1,0,0,2,223,203060225632,127,2419457545712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255],30,255,-13668323310305,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1744020475542,0,11209723182970,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,1737981861850,0,11203684569278,[(0, 6038613692)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] [⟨2,1737981861850,0,11203684569278,[(0, 6038613692)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2861070097731,0,13449861041040,[(2, -2246176471762),(1, -2246176471762)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3374454058629,0,14990012923734,[(1, -3272944393558)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4497542294510,0,18359277631377,[(5, -3369264707643),(3, -4909416590337)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1731943248158,0,12889657300439,[(1, 12077227384)],[9,11,13,15,31,43,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2855031484039,0,16258922008082,[(9, -3369264707643),(3, 18115841076)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3368415444937,0,18312457851674,[(9, -4909416590337),(5, 18115841076)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4491503680818,0,22804810795198,[(13, -4492352943524),(11, -6545888787116),(7, 24154454768)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,41159976741,0,533748360301,[(7, 17825529271076)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,35121363049,0,522899206353,[(23, 30193068460),(15, 22281911588845)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2835687569527,0,16142858521010,[(3, 76147584612)],[35,39,43,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4472159766306,0,22688747308126,[(35, -6545888787116),(7, 101530112816)],[39,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2829648955835,0,18926536959848,[(35, 24154454768),(11, 101530112816)],[43,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4466121152614,0,27108897943743,[(43, -8182360983895),(39, 30193068460),(15, 126912641020)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,15777448537,0,406835719281,[(39, 22281911588845),(23, 126912641020)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9738834845,0,370604037129,[(55, 36231682152),(47, 26738293906614),(31, 152295169224)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3667147416998,0,20145875905603,[(5, -878080075107)],[69,71,77,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4790235652879,0,24638228849127,[(69, -4492352943524),(7, -1170773433476)],[71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3661108803306,0,23442938305339,[(69, 24154454768),(13, -1170773433476)],[77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4784197039187,0,29058379484744,[(77, -5615441179405),(71, 30193068460),(15, -1463466791845)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,333853335110,0,2356317260282,[(71, 22281911588845),(23, -1463466791845)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,327814721418,0,2320085578130,[(87, 36231682152),(79, 26738293906614),(31, -1756160150214)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4764853124675,0,29200021748170,[(71, 126912641020),(39, -1463466791845)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4758814510983,0,33614133770095,[(103, 36231682152),(79, 152295169224),(47, -1756160150214)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,308470806906,0,2461727841556,[(103, 26738293906614),(87, 152295169224),(55, -1756160150214)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,302432193214,0,2419457545712,[(119, 42270295844),(111, 31194676224383),(95, 177677697428),(63, -2048853508583)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,25382528204,0,203060225632,[(95, 2117025352498)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 203060225632),(127, 2419457545712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(29, 169, 793901263152454),(28, 33, 88936595633203),(27, 136, 369217453856563),(26, 24, 12151374704315),(25, 42, -977542914671508),(24, 9, -200959978838161),(23, 33, 19074759000769),(22, 7, -11484647246633),(21, 15, -346566014549187),(20, 3, -55607438886123),(19, 4, -87758231724468),(18, 1, -17813309165278),(17, 37, 74287562101092),(16, 8, -3065429353273),(15, 18, -401016551258036),(14, 5, -80111890751012),(13, 5, -106392063718548),(12, 2, -31664627167526),(11, 11, -4884847925331),(10, 3, -8463661502010),(9, 8, -174767058339461),(8, 2, -35476737308661),(7, 3, -48800162831470),(6, 1, -13650207469229),(5, 3, -61940249315238),(4, 1, -16935229090171),(3, 2, -31816922336750),(2, 1, -13662284696613),(1, 1, -13662284696613),(0, 1, -13668323310305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04228

namespace NOTTKernel.R04228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04228

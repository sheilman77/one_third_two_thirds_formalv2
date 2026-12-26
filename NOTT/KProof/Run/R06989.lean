import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,85],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067625186185,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[84531482730000000,1,0],[84531482730000000,1,1],[84531482730000000,1,2],[84531482730000000,1,3],[84531482730000000,1,4],[84531482730000000,1,5],[84531482730000000,1,6],[84531482730000000,1,7]]⟩
def wire : List Int := (([8,1,-17080221001377,26,0,0,0,2522516557239,0,0,1,1,1,2514063408966,0,1,0,8453148273,2,1,1,2514063408966,0,1,0,8453148273,3,2,1,2505610260693,0,2,2,16906296546,1,16906296546,5,2,1,5139217723563,0,1,1,-5250308629194,7,3,1,5130764575290] ++ ([0,2,5,25359444819,3,-7875462943791,11,3,1,2675873204233,0,1,3,-510788830620,15,4,1,5301027518830,0,2,11,-10500617258388,7,-681051774160,21,3,1,2495438688460,0,1,5,7931337105309,23,4,1,2486985540187,0,2,21,33812593092,7,10575116140412,31,5,1,2657248483727,0,2] ++ [23,-851314717700,15,13218895175515,43,4,1,33812593091,0,1,11,10568242444568,47,5,1,2658966907688,0,2,43,-13125771572985,15,13210303055710,63,6,1,15187872585,0,2,47,15862674210618,31,15852363666852,69,3,1,5132482999251,0,1,5,20204172936,71,4,1,5124029850978,0,2,69,33812593092])) ++ ([7,26938897248,79,5,1,5294292794518,0,2,71,-851314717700,15,33673621560,85,4,1,2488703964148,0,2,69,10575116140412,21,26938897248,87,5,1,2480250815875,0,3,85,42265741365,71,13218895175515,23,33673621560,95,6,1,2650513759415,0,3,87,-1021577661240,79,15862674210618,31,40408345872,111,6] ++ ([1,2652232183376,0,2,79,15852363666852,47,40408345872,127,7,1,8453148273,0,3,111,18506453245721,95,18494424277994,63,47143070184,213,5,1,2480250815875,0,1,85,42265741365,215,6,1,2471797667602,0,2,213,50718889638,87,50718889638,223,7,1,2642060611142,0,2,215,-1191840604780,95,59172037911] ++ [255,8,1,0,0,2,223,21136484889136,127,67625186184])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255],26,255,-17080221001377,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2522516557239,0,12934483952768,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] (HAppend.hAppend [⟨1,2514063408966,0,12926030804495,[(0, 8453148273)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] [⟨2,2514063408966,0,12926030804495,[(0, 8453148273)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend [⟨3,2505610260693,0,12909124507949,[(2, 16906296546),(1, 16906296546)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5139217723563,0,23080966903921,[(1, -5250308629194)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5130764575290,0,25690933345932,[(5, 25359444819),(3, -7875462943791)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2675873204233,0,13419913338569,[(3, -510788830620)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5301027518830,0,29186027098735,[(11, -10500617258388),(7, -681051774160)],[15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2495438688460,0,15149629798612,[(5, 7931337105309)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2486985540187,0,15115817205520,[(21, 33812593092),(7, 10575116140412)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2657248483727,0,15967131923220,[(23, -851314717700),(15, 13218895175515)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,33812593091,0,2851670894001,[(11, 10568242444568)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2658966907688,0,15977442466986,[(43, -13125771572985),(15, 13210303055710)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,15187872585,0,114768256368,[(47, 15862674210618),(31, 15852363666852)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5132482999251,0,28157853684715,[(5, 20204172936)],[69,71,79,85,87,95,111,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,5124029850978,0,30759366978453,[(69, 33812593092),(7, 26938897248)],[71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5294292794518,0,34424723674796,[(71, -851314717700),(15, 33673621560)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2488703964148,0,17582737544303,[(69, 10575116140412),(21, 26938897248)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,2480250815875,0,17540471802938,[(85, 42265741365),(71, 13218895175515),(23, 33673621560)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2650513759415,0,18562049464178,[(87, -1021577661240),(79, 15862674210618),(31, 40408345872)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2652232183376,0,18574078431905,[(79, 15852363666852),(47, 40408345872)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,8453148273,0,67625186184,[(111, 18506453245721),(95, 18494424277994),(63, 47143070184)],[127,255]⟩] (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨22,2480250815875,0,19995363173994,[(85, 42265741365)],[213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,2471797667602,0,19944644284356,[(213, 50718889638),(87, 50718889638)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,2642060611142,0,21136484889136,[(215, -1191840604780),(95, 59172037911)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 21136484889136),(127, 67625186184)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223]⟩
def initial : Sparse.Cells := [(25, 100, 662177982876925),(24, 40, -499736649695895),(23, 12, -147526701931507),(22, 2, -26006025165961),(21, 60, 312397725836340),(20, 16, -189488325459149),(19, 28, -339564677568536),(18, 10, -122129303441202),(17, 2, -26090556648691),(16, 9, -227914556477492),(15, 4, -94344609062703),(14, 1, -22301872309362),(13, 16, 26749308025713),(12, 7, -104527900404429),(11, 2, -13994815885220),(10, 9, -122432784045852),(9, 4, -54788944400838),(8, 1, -14390739376989),(7, 5, -130333056651789),(6, 2, -35131300774356),(5, 3, -72157366038177),(4, 1, -22322076482298),(3, 2, -34109723113116),(2, 1, -17071767853104),(1, 1, -17071767853104),(0, 1, -17080221001377)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06989

namespace NOTTKernel.R06989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,85],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06989

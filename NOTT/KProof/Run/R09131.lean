import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[41473681364500000,4,4,5],[47926315931770000,7,5,6],[28107284095340000000,1,7],[1994403183644000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-25019461561245,24,0,0,0,2898228409531,0,0,1,1,0,2885728409531,0,1,0,12500000000,2,1,0,2885728409531,0,1,0,12500000000,3,2,1,2873228409531,0,2,2,25000000000,1,25000000000,5,2,1,6089033015694,0,1,1,-6406609212326,7,3,1,6076533015694] ++ [0,2,5,37500000000,3,-9609913818489,11,3,1,2860728409531,0,1,3,37500000000,15,4,1,6094225855728,0,2,11,-12933989784788,7,-70771360136,21,3,1,5631603362016,0,1,5,1372288961034,23,4,1,5619103362016,0,2,21,50000000000,7,1829718614712,31,5,1,5636796202050,0,2]) ++ ([23,-88464200170,15,2287148268390,47,5,1,482429653679,0,1,15,28058981010245,63,6,1,25000000001,0,2,47,2744577922068,31,33670777212294,69,3,1,6880358241583,0,1,5,-2373975677667,71,4,1,6867858241583,0,2,69,50000000000,7,-3165300903556,79,5,1,6885551081617,0,2,71,-88464200170] ++ ([15,-3956626129445,85,4,1,6422928587905,0,2,69,1829718614712,21,-3165300903556,87,5,1,6410428587905,0,3,85,62500000000,71,2287148268390,23,-3956626129445,95,6,1,6428121427939,0,3,87,-106157040204,79,2744577922068,31,-4747951355334,111,6,1,1273754879568,0,2,79,33670777212294,47,-4747951355334,127,7] ++ [1,816325225890,0,3,111,3202007575746,95,39282573414343,63,-5539276581223,215,6,1,5594103362015,0,1,87,4897951355340,223,7,1,5611796202049,0,2,215,-123849880238,95,5714276581230,255,8,1,0,0,2,223,44894369616392,127,6530601807120])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255],24,255,-25019461561245,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2898228409531,0,18935894373422,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] [⟨1,2885728409531,0,18923394373422,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2885728409531,0,18923394373422,[(0, 12500000000)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,2873228409531,0,18898394373422,[(2, 25000000000),(1, 25000000000)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6089033015694,0,31761612798074,[(1, -6406609212326)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6076533015694,0,31724112798074,[(5, 37500000000),(3, -9609913818489)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2860728409531,0,18860894373422,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6094225855728,0,31794884158210,[(11, -12933989784788),(7, -70771360136)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,5631603362016,0,34623638238021,[(5, 1372288961034)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5619103362016,0,34573638238021,[(21, 50000000000),(7, 1829718614712)],[23,31,63,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5636796202050,0,34662102438191,[(23, -88464200170),(15, 2287148268390)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,482429653679,0,3735903147965,[(15, 28058981010245)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,25000000001,0,991325225897,[(47, 2744577922068),(31, 33670777212294)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6880358241583,0,43364922394990,[(5, -2373975677667)],[69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,6867858241583,0,43314922394990,[(69, 50000000000),(7, -3165300903556)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6885551081617,0,43403386595160,[(71, -88464200170),(15, -3956626129445)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,6422928587905,0,45769518181259,[(69, 1829718614712),(21, -3165300903556)],[85,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6410428587905,0,45707018181259,[(85, 62500000000),(71, 2287148268390),(23, -3956626129445)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6428121427939,0,45813175221463,[(87, -106157040204),(79, 2744577922068),(31, -4747951355334)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1273754879568,0,9732609382866,[(79, 33670777212294),(47, -4747951355334)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,816325225890,0,6530601807120,[(111, 3202007575746),(95, 39282573414343),(63, -5539276581223)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨21,5594103362015,0,44770519736154,[(87, 4897951355340)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,5611796202049,0,44894369616392,[(215, -123849880238),(95, 5714276581230)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 44894369616392),(127, 6530601807120)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(23, 94, 917412974993710),(22, 38, -1123464650376468),(21, 10, -291593026639824),(20, 56, -30822121251438),(19, 14, -97396191568675),(18, 28, -990632869208704),(17, 10, -340572540193224),(16, 2, -65164410552619),(15, 9, -340459296448363),(14, 4, -143793270694945),(13, 1, -33787546451238),(12, 14, -9983349998985),(11, 5, -36234133254288),(10, 9, -290509101265683),(9, 4, -125061947501440),(8, 1, -30041281812537),(7, 5, -176529038305513),(6, 2, -49888923122490),(5, 3, -100559821533039),(4, 1, -31413570773571),(3, 2, -49963923122490),(2, 1, -25006961561245),(1, 1, -25006961561245),(0, 1, -25019461561245)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09131

namespace NOTTKernel.R09131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09131

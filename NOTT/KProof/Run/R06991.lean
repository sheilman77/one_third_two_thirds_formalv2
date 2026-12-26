import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066225931577,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[82782414470000000,1,0],[82782414470000000,1,1],[82782414470000000,1,2],[82782414470000000,1,3],[82782414470000000,1,4],[82782414470000000,1,5],[82782414470000000,1,6],[82782414470000000,1,7]]⟩
def wire : List Int := (([8,1,-17072021369373,24,0,0,0,2521117302631,0,0,1,1,1,2512839061184,0,1,0,8278241447,2,1,1,2512839061184,0,1,0,8278241447,3,2,1,2504560819737,0,2,2,16556482894,1,16556482894,5,2,1,5138168282607,0,1,1,-5250658442846,7,3,1,5129890041160] ++ [0,2,5,24834724341,3,-7875987664269,11,3,1,2674998670103,0,1,3,-511313551098,15,4,1,5300327891526,0,2,11,-10501316885692,7,-681751401464,21,3,1,2494564154330,0,1,5,7930812384831,23,4,1,2486285912883,0,2,21,33112965788,7,10574416513108,31,5,1,2656723763249,0,2]) ++ ([23,-852189251830,15,13218020641385,43,4,1,33112965787,0,1,11,10567542817264,47,5,1,2658442187210,0,2,43,-13126646107115,15,13209428521580,63,6,1,14838058933,0,2,47,15861624769662,31,15851314225896,69,3,1,5131608465121,0,1,5,19679452458,71,4,1,5123330223674,0,2,69,33112965788] ++ ([7,26239269944,79,5,1,5293768074040,0,2,71,-852189251830,15,32799087430,85,4,1,2488004336844,0,2,69,10574416513108,21,26239269944,87,5,1,2479726095397,0,3,85,41391207235,71,13218020641385,23,32799087430,95,6,1,2650163945763,0,3,87,-1022627102196,79,15861624769662,31,39358904916,111,6] ++ [1,2651882369724,0,2,79,15851314225896,47,39358904916,127,7,1,8278241447,0,3,111,18505228897939,95,18493199930212,63,45918722402,223,7,1,2641885704316,0,1,95,57947690129,255,8,1,0,0,2,223,21135085634528,127,66225931576])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255],24,255,-17072021369373,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2521117302631,0,12928187307032,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255]⟩] [⟨1,2512839061184,0,12919909065585,[(0, 8278241447)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2512839061184,0,12919909065585,[(0, 8278241447)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2504560819737,0,12903352582691,[(2, 16556482894),(1, 16556482894)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5138168282607,0,23075194978663,[(1, -5250658442846)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5129890041160,0,25685686141152,[(5, 24834724341),(3, -7875987664269)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2674998670103,0,13414666133789,[(3, -511313551098)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5300327891526,0,29181479521259,[(11, -10501316885692),(7, -681751401464)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2494564154330,0,15144382593832,[(5, 7930812384831)],[21,23,31,63,85,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2486285912883,0,15111269628044,[(21, 33112965788),(7, 10574416513108)],[23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2656723763249,0,15963458879874,[(23, -852189251830),(15, 13218020641385)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,33112965787,0,2847123316525,[(11, 10567542817264)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2658442187210,0,15973769423640,[(43, -13126646107115),(15, 13209428521580)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,14838058933,0,112144653978,[(47, 15861624769662),(31, 15851314225896)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5131608465121,0,28152606479935,[(5, 19679452458)],[69,71,79,85,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5123330223674,0,30754819400977,[(69, 33112965788),(7, 26239269944)],[71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5293768074040,0,34421050631450,[(71, -852189251830),(15, 32799087430)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2488004336844,0,17578189966827,[(69, 10574416513108),(21, 26239269944)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2479726095397,0,17536798759592,[(85, 41391207235),(71, 13218020641385),(23, 32799087430)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2650163945763,0,18559425861788,[(87, -1022627102196),(79, 15861624769662),(31, 39358904916)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2651882369724,0,18571454829515,[(79, 15851314225896),(47, 39358904916)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,8278241447,0,66225931576,[(111, 18505228897939),(95, 18493199930212),(63, 45918722402)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,2641885704316,0,21135085634528,[(95, 57947690129)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 21135085634528),(127, 66225931576)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(23, 88, 570536416187744),(22, 28, -337815397762500),(21, 60, 312595860288900),(20, 16, -189415900040621),(19, 28, -339437933086112),(18, 10, -122073543145062),(17, 2, -26077655521203),(16, 9, -227864372210966),(15, 4, -94318806807727),(14, 1, -22294722118314),(13, 16, 26821733444241),(12, 7, -104488868197131),(11, 2, -13981914757732),(10, 9, -122382599779326),(9, 4, -54763142145862),(8, 1, -14383589185941),(7, 5, -130300803833069),(6, 2, -35117000392260),(5, 3, -72135915465033),(4, 1, -22314401570772),(3, 2, -34094373290064),(2, 1, -17063743127926),(1, 1, -17063743127926),(0, 1, -17072021369373)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06991

namespace NOTTKernel.R06991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06991

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,127],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029884922953,[],[[19973457919310000,7,4,5],[37487206839860000,7,5,6],[18780959573620000000,1,7],[1874360341993000000000,5,6,7],[505212840098000,13,3,5,6],[37356153690000000,1,0],[37356153690000000,1,1],[37356153690000000,1,2],[37356153690000000,1,3],[37356153690000000,1,4],[37356153690000000,1,5],[37356153690000000,1,6]]⟩
def wire : List Int := (([8,5,-15115422971534,25,0,0,0,1904245264943,0,0,1,1,0,1900509649574,0,1,0,3735615369,2,1,0,1900509649574,0,1,0,3735615369,3,2,0,1896774034205,0,2,2,7471230738,1,7471230738,5,2,1,1896774034205,0,1,1,7471230738,7,3,1,5195583583419] ++ ([0,2,5,-9896428647642,3,-9896428647642,9,2,1,1391561194107,0,1,1,1017896910934,11,3,1,1387825578738,0,2,9,11206846107,3,1526845366401,13,3,1,1387825578738,0,2,9,11206846107,5,1526845366401,15,4,1,4686635127952,0,3,13,-13195238196856,11,-13195238196856,7,2035793821868,23,4] ++ [1,2698061879535,0,1,7,9990086815536,31,5,1,2189113424068,0,2,23,2544742277335,15,12487608519420,39,4,1,3013941390089,0,1,7,8726568773320,47,5,1,2504992934622,0,2,39,2544742277335,15,10908210966650,55,5,1,516419686205,0,2,39,12487608519420,23,10908210966650,63,6,1,7471230738])) ++ ([0,3,55,3053690732802,47,14985130223304,31,13089853159980,71,4,1,5191847968050,0,1,7,14942461476,79,5,1,4682899512583,0,2,71,2544742277335,15,18678076845,87,5,1,2694326264166,0,2,71,12487608519420,23,18678076845,95,6,1,2185377808699,0,3,87,3053690732802,79,14985130223304,31,22413692214] ++ ([103,5,1,3010205774720,0,2,71,10908210966650,39,18678076845,111,6,1,2501257319253,0,3,103,3053690732802,79,13089853159980,47,22413692214,119,6,1,512684070836,0,3,103,14985130223304,87,13089853159980,55,22413692214,127,7,1,3735615369,0,4,119,3562639188269,111,17482651927188,95,15271495353310,63,26149307583] ++ [255,8,1,0,0,1,127,29884922952])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255],25,255,-15115422971534,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1904245264943,0,13471097085489,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨1,1900509649574,0,13467361470120,[(0, 3735615369)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]) (HAppend.hAppend [⟨2,1900509649574,0,13972574310218,[(0, 3735615369)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨3,1896774034205,0,13965103079480,[(2, 7471230738),(1, 7471230738)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1896774034205,0,13965103079480,[(1, 7471230738)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5195583583419,0,24008022745523,[(5, -9896428647642),(3, -9896428647642)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1391561194107,0,12449464559186,[(1, 1017896910934)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1387825578738,0,12438257713079,[(9, 11206846107),(3, 1526845366401)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1387825578738,0,12438257713079,[(9, 11206846107),(5, 1526845366401)],[13,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4686635127952,0,25633495909935,[(13, -13195238196856),(11, -13195238196856),(7, 2035793821868)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2698061879535,0,14017935929987,[(7, 9990086815536)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2189113424068,0,13145887390515,[(23, 2544742277335),(15, 12487608519420)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3013941390089,0,15597333482757,[(7, 8726568773320)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2504992934622,0,15041164453839,[(39, 2544742277335),(15, 10908210966650)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,516419686205,0,3109724963337,[(39, 12487608519420),(23, 10908210966650)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7471230738,0,56034230535,[(55, 3053690732802),(47, 14985130223304),(31, 13089853159980)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5191847968050,0,29169985790621,[(7, 14942461476)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,4682899512583,0,30286510499566,[(71, 2544742277335),(15, 18678076845)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2694326264166,0,16682377271201,[(71, 12487608519420),(23, 18678076845)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2185377808699,0,15301380276262,[(87, 3053690732802),(79, 14985130223304),(31, 22413692214)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,3010205774720,0,18577654334525,[(71, 10908210966650),(39, 18678076845)],[103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2501257319253,0,17512536850140,[(103, 3053690732802),(79, 13089853159980),(47, 22413692214)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,512684070836,0,3592524111221,[(103, 14985130223304),(87, 13089853159980),(55, 22413692214)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,3735615369,0,29884922952,[(119, 3562639188269),(111, 17482651927188),(95, 15271495353310),(63, 26149307583)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 29884922952)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(24, 102, 292654723335240),(23, 102, 289606461194136),(22, 18, -28550649782772),(21, 28, -357073403581069),(20, 6, -90998667803541),(19, 28, -311270874550739),(18, 6, -82469921018583),(17, 11, -270941478801223),(16, 3, -74957106934779),(15, 28, 4525579253606),(14, 6, -23666443413636),(13, 11, -157690336747251),(12, 3, -48822227999247),(11, 11, -141264602198443),(10, 3, -45031673872599),(9, 8, -203768023313209),(8, 2, -27659954358150),(7, 3, -41237325117176),(6, 1, -14093790445231),(5, 3, -75001934319207),(4, 1, -15104216125427),(3, 2, -30208432250854),(2, 1, -15111687356165),(1, 1, -15111687356165),(0, 1, -15115422971534)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01379

namespace NOTTKernel.R01379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,127],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01379

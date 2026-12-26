import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011491822672,[],[[368726894341400000,0,5,6],[21957133025260000,7,4,5],[205850887703000000,4,5,6],[75650201231000000000,5,3,6],[19842951536330000000,1,7],[14364778340000000,1,0],[14364778340000000,1,1],[14364778340000000,1,2],[14364778340000000,1,3],[14364778340000000,1,4],[14364778340000000,1,5],[14364778340000000,1,6]]⟩
def wire : List Int := (([8,2,-18325284953752,26,0,0,0,1994350498468,0,0,1,1,0,2068564221865,0,1,0,-74213723397,2,1,1,2688518008225,0,1,0,-694167509757,3,2,1,2762731731622,0,2,2,-148427446794,1,-1388335019514,5,2,1,2067127744031,0,1,1,2872955668,7,3,1,2761295253788] ++ ([0,2,5,-2082502529271,3,4309433502,9,2,1,1915827341569,0,1,1,305473760592,11,3,1,2609994851326,0,2,9,-2082502529271,3,458210640888,13,3,1,2064250309983,0,2,9,-445268905242,5,8632302144,15,4,1,2758417819740,0,3,13,-2776670039028,11,-593691873656,7,11509736192,23,4] ++ [1,18400932086,0,1,7,10971577286808,31,5,1,15523498038,0,2,23,14387170240,15,13714471608510,34,2,1,2674426509640,0,1,2,28182997170,35,3,1,2748640233037,0,2,34,-222641170191,3,42274495755,39,4,1,2747203755203,0,2,35,5745911336,7,56365994340,43,4,1,2595903352741])) ++ ([0,2,35,610947521184,11,56365994340,47,5,1,2744326321155,0,3,43,-742114842070,39,14387170240,15,70457492925,55,5,1,4309433501,0,2,39,13714471608510,23,70457492925,63,6,1,1431999453,0,3,55,17264604288,47,16457365930212,31,84548991510,77,4,1,4047113464163,0,1,13,-4244183673306] ++ ([79,5,1,4741280973920,0,2,77,-3470837548785,15,-6227046827486,95,6,1,1998386652218,0,2,79,16457365930212,31,-8209909981666,111,6,1,4727189475335,0,2,79,84548991510,47,-11897178925080,127,7,1,1984295153633,0,3,111,19200260251914,95,98640490095,63,-13880042079260,223,7,1,14091498585,0,1] ++ [95,13890066075431,255,8,1,0,0,2,223,112731988680,127,15874361229064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,223,255],26,255,-18325284953752,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1994350498468,0,10899775236825,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,223,255]⟩] [⟨1,2068564221865,0,10973988960222,[(0, -74213723397)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2688518008225,0,12909500520533,[(0, -694167509757)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2762731731622,0,13057927967327,[(2, -148427446794),(1, -1388335019514)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2067127744031,0,10971116004554,[(1, 2872955668)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2761295253788,0,13053618533825,[(5, -2082502529271),(3, 4309433502)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1915827341569,0,12571400805554,[(1, 305473760592)],[9,11,13,15,31,43,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2609994851326,0,15199647876168,[(9, -2082502529271),(3, 458210640888)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2064250309983,0,13016669710796,[(9, -445268905242),(5, 8632302144)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2758417819740,0,15793339749824,[(13, -2776670039028),(11, -593691873656),(7, 11509736192)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,18400932086,0,2082041247017,[(7, 10971577286808)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,15523498038,0,2078868141314,[(23, 14387170240),(15, 13714471608510)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,2674426509640,0,15509160103747,[(2, 28182997170)],[34,35,39,43,47,55,63,111,127,255]⟩] [⟨13,2748640233037,0,15731801273938,[(34, -222641170191),(3, 42274495755)],[35,39,43,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2747203755203,0,15726055362602,[(35, 5745911336),(7, 56365994340)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2595903352741,0,17709570237946,[(35, 610947521184),(11, 56365994340)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2744326321155,0,18451685080016,[(43, -742114842070),(39, 14387170240),(15, 70457492925)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4309433501,0,2011583754092,[(39, 13714471608510),(23, 70457492925)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1431999453,0,1994319149804,[(55, 17264604288),(47, 16457365930212),(31, 84548991510)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,4047113464163,0,26989326445538,[(13, -4244183673306)],[77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,4741280973920,0,30460163994323,[(77, -3470837548785),(15, -6227046827486)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1998386652218,0,14002798064111,[(79, 16457365930212),(31, -8209909981666)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4727189475335,0,35074621480978,[(79, 84548991510),(47, -11897178925080)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1984295153633,0,15874361229064,[(111, 19200260251914),(95, 98640490095),(63, -13880042079260)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,14091498585,0,112731988680,[(95, 13890066075431)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 112731988680),(127, 15874361229064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(25, 112, 119243142418589),(24, 21, 23291343044517),(23, 91, -1350982444233032),(22, 30, -898436848968022),(21, 21, -268400044539534),(20, 10, -264042920798522),(19, 2, -45415654587748),(18, 40, -207023125404491),(17, 9, -61338251526127),(16, 20, -397295839583000),(15, 6, -114298954476432),(14, 6, -117324962525672),(13, 3, -58085075251986),(12, 1, -18991269466339),(11, 11, -78621773244806),(10, 3, -26511491130290),(9, 8, -161869216493316),(8, 2, -36927287241136),(7, 3, -58215819771018),(6, 1, -18094024916557),(5, 3, -59426222990714),(4, 1, -18396625721481),(3, 2, -38955713606966),(2, 1, -19019452463509),(1, 1, -18399498677149),(0, 1, -18325284953752)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,68,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,46,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨34,9,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R03732

namespace NOTTKernel.R03732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03732

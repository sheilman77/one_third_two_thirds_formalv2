import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,31,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004888302512,[],[[337237658789100000,0,3,4],[622540979801100000,0,4,5],[4028246519120000000,1,7],[6110378140000000,1,0],[6110378140000000,1,1],[6110378140000000,1,2],[6110378140000000,1,3],[6110378140000000,1,4],[6110378140000000,1,5],[6110378140000000,1,6]]⟩
def wire : List Int := (([8,7,-6996146207658,22,0,0,0,407101916610,0,0,1,1,0,406490878796,0,1,0,611037814,2,1,0,406490878796,0,1,0,611037814,3,2,1,405879840982,0,2,2,1222075628,1,1222075628,5,2,1,405879840982,0,1,1,1222075628,7,3,1,405268803168] ++ [0,2,5,1833113442,3,1833113442,11,3,1,405268803168,0,1,3,1833113442,15,4,1,404657765354,0,2,11,2444151256,7,2444151256,23,4,1,404657765354,0,1,7,3374820739147,31,5,1,404046727540,0,2,23,3055189070,15,3055189070,37,3,1,405268803168,0,1]) ++ ([5,6227242911453,39,4,1,404657765354,0,2,37,2444151256,7,6227853949267,47,5,1,404046727540,0,2,39,3055189070,15,6228464987081,55,5,1,404046727540,0,2,39,3375431776961,23,3055189070,63,6,1,403435689726,0,3,55,3666226884,47,3666226884,31,3666226884,95,6,1,403435689726] ++ ([0,1,31,3666226884,127,7,1,402824651912,0,2,95,4277264698,63,4277264698,167,5,1,1833113442,0,1,39,2014123259560,175,6,1,1222075628,0,2,167,3666226884,47,2416947911472,183,6,1,1222075628,0,2,167,3376042814775,55,2416947911472,191,7,1,611037814,0,3] ++ [183,4277264698,175,4277264698,63,2819772563384,255,8,1,0,0,2,191,4888302512,127,3222597215296])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,167,175,183,191,255],22,255,-6996146207658,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,407101916610,0,2837492659990,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,406490878796,0,2836881622176,[(0, 611037814)],[1,3,5,7,11,15,23,31,37,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,406490878796,0,2836881622176,[(0, 611037814)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,405879840982,0,2835659546548,[(2, 1222075628),(1, 1222075628)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,405879840982,0,2835659546548,[(1, 1222075628)],[5,7,15,23,31,37,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,405268803168,0,2833826433106,[(5, 1833113442),(3, 1833113442)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,405268803168,0,2833826433106,[(3, 1833113442)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,404657765354,0,2831382281850,[(11, 2444151256),(7, 2444151256)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,404657765354,0,2429168667752,[(7, 3374820739147)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,404046727540,0,2828327092780,[(23, 3055189070),(15, 3055189070)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,405268803168,0,2029399204910,[(5, 6227242911453)],[37,39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,404657765354,0,2026955053654,[(37, 2444151256),(7, 6227853949267)],[39,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,404046727540,0,2426113478682,[(39, 3055189070),(15, 6228464987081)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,404046727540,0,2426113478682,[(39, 3375431776961),(23, 3055189070)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,403435689726,0,2824660865896,[(55, 3666226884),(47, 3666226884),(31, 3666226884)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,403435689726,0,3226874479994,[(31, 3666226884)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,402824651912,0,3222597215296,[(95, 4277264698),(63, 4277264698)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨17,1833113442,0,12831794094,[(39, 2014123259560)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1222075628,0,9165567210,[(167, 3666226884),(47, 2416947911472)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1222075628,0,9165567210,[(167, 3376042814775),(55, 2416947911472)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,611037814,0,4888302512,[(183, 4277264698),(175, 4277264698),(63, 2819772563384)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 4888302512),(127, 3222597215296)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(21, 80, 74562780681371),(20, 48, 69762997018309),(19, 11, 35020206375761),(18, 13, 19911047441063),(17, 4, 4997988912212),(16, 32, -98557965746986),(15, 8, -45749385544839),(14, 24, -52945452672483),(13, 7, -400589175855),(12, 9, -6854137581933),(11, 4, -3058504126028),(10, 1, -767070182763),(9, 8, -45778715359911),(8, 3, -10852977724881),(7, 5, -34950179147590),(6, 2, -13984959961548),(5, 3, -20977439942322),(4, 1, -6994313094216),(3, 2, -13988626188432),(2, 1, -6995535169844),(1, 1, -6995535169844),(0, 1, -6996146207658)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,77,[72]⟩]
def batchB001 : List Choice := [⟨5,32,[]⟩,⟨7,19,[]⟩,⟨11,37,[25,26,35]⟩]
def batchB004 : List Choice := [⟨15,13,[7]⟩,⟨23,8,[]⟩,⟨31,6,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09721

namespace NOTTKernel.R09721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,31,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09721

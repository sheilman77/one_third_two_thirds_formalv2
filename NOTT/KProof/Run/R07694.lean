import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[213025556828900000,0,5,6],[844534784873000000000,5,0,2],[35126048234190000,7,5,6],[1756302411709000000000,5,6,7],[87815120585450000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-14586982272881,19,0,0,0,2700837196581,0,0,1,1,1,999267626835,0,1,0,1701569569746,2,1,1,2688337196581,0,1,0,12500000000,3,2,1,986767626835,0,2,2,3403139139492,1,25000000000,5,2,1,1831302411708,0,1,1,-1664069569746,7,3,1,4448162752278] ++ [0,2,5,-7850581021710,3,-10384185376329,15,4,1,4435662752278,0,1,7,50000000000,23,4,1,4435662752278,0,1,7,50000000000,31,5,1,4423162752278,0,2,23,62500000000,15,62500000000,47,5,1,37499999999,0,1,15,21990813761395,63,6,1,24999999999,0,2,47,75000000000]) ++ ([31,26388976513674,71,4,1,4435662752279,0,1,7,2180255568285,79,5,1,4423162752279,0,2,71,62500000000,15,2192755568284,87,5,1,4423162752279,0,2,71,62500000000,23,2192755568284,95,6,1,4410662752279,0,3,87,75000000000,79,75000000000,31,2205255568283,111,6,1,25000000000,0,2] ++ [79,26388976513674,47,74999999994,127,7,1,12500000000,0,3,111,87500000000,95,30787139265953,63,87499999993,223,7,1,4398162752279,0,1,95,87500000000,255,8,1,0,0,2,223,35185302018232,127,100000000000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255],19,255,-14586982272881,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2700837196581,0,13645697954805,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨1,999267626835,0,11944128385059,[(0, 1701569569746)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2688337196581,0,15322267524551,[(0, 12500000000)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨3,986767626835,0,11919128385059,[(2, 3403139139492),(1, 25000000000)],[3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1831302411708,0,14452732739678,[(1, -1664069569746)],[5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4448162752278,0,22303313761388,[(5, -7850581021710),(3, -10384185376329)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4435662752278,0,22253313761388,[(7, 50000000000)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4435662752278,0,26638976513667,[(7, 50000000000)],[23,31,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4423162752278,0,26576476513667,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,37499999999,0,262499999993,[(15, 21990813761395)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,24999999999,0,187499999993,[(47, 75000000000),(31, 26388976513674)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4435662752279,0,26638976513674,[(7, 2180255568285)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4423162752279,0,26576476513674,[(71, 62500000000),(15, 2192755568284)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4423162752279,0,30962139265953,[(71, 62500000000),(23, 2192755568284)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4410662752279,0,30887139265953,[(87, 75000000000),(79, 75000000000),(31, 2205255568283)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,25000000000,0,187500000000,[(79, 26388976513674),(47, 74999999994)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,12500000000,0,100000000000,[(111, 87500000000),(95, 30787139265953),(63, 87499999993)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,4398162752279,0,35185302018232,[(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 35185302018232),(127, 100000000000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 54, 531583859807724),(17, 18, -359906539073526),(16, 36, 254554962553074),(15, 9, 36537264124599),(14, 18, -361481539073526),(13, 6, -120943846357839),(12, 6, -120943846357839),(11, 3, -60659423178918),(10, 9, 23755730714910),(9, 3, -1077748599588),(8, 6, -133725379767546),(7, 3, -67050189883773),(6, 3, -67050189883773),(5, 3, -67200189883773),(4, 1, -14549482272881),(3, 2, -24031755836524),(2, 1, -14574482272881),(1, 1, -12885412703135),(0, 1, -14586982272881)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07694

namespace NOTTKernel.R07694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07694

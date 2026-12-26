import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005383528352,[],[[297474747514000000,0,3,4],[18135919888730000,7,0,1],[90679599443650000,2,3,4],[15844765582400000,7,5,6],[90679599443650000000,25,6,20,157],[7690754790000000,1,0],[7690754790000000,1,1],[7690754790000000,1,2],[7690754790000000,1,3],[7690754790000000,1,4],[7690754790000000,1,5],[7690754790000000,1,6]]⟩
def wire : List Int := (([7,1,-12590709148129,16,0,0,0,2269743806059,0,0,1,1,1,4614452873,0,1,0,2265129353186,2,1,1,4082566719453,0,1,0,-1812822913394,3,2,1,1817437366267,0,2,2,4530258706372,1,-3625645826788,5,2,1,3845377394,0,1,1,1538150958,7,3,1,2210489939339] ++ [0,2,5,-6619933685835,3,-1179157719216,11,3,1,3076301915,0,1,3,5443083193056,15,4,1,396128874987,0,2,11,-1572210292288,7,7257444257408,23,4,1,4023312852733,0,1,7,-4276544178436,31,5,1,2208951788381,0,2,23,9071805321760,15,-9064114566970,63,6,1,229884506112,0,1]) ++ ([31,11874403693614,71,4,1,1980605433227,0,1,7,919538024448,79,5,1,166244368875,0,2,71,9071805321760,15,1149422530560,87,5,1,3793428346621,0,2,71,-6089367091830,23,1149422530560,95,6,1,1979067282269,0,3,87,10886166386112,79,-10876937480364,31,1379307036672,127,7,1,0,0,2] ++ [95,13853470975883,63,1609191542784]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,71,79,87,95,127],16,127,-12590709148129,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2269743806059,0,6636312453245,[],[0,1,2,3,5,7,11,15,23,31,63,71,79,87,95,127]⟩] (HAppend.hAppend [⟨1,4614452873,0,4371183100059,[(0, 2265129353186)],[1,3,5,7,11,15,23,31,63,71,79,87,95,127]⟩] [⟨2,4082566719453,0,12527087633219,[(0, -1812822913394)],[2,3,7,11,15,23,31,63,71,79,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1817437366267,0,7996828926847,[(2, 4530258706372),(1, -3625645826788)],[3,7,11,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3845377394,0,4763466597652,[(1, 1538150958)],[5,7,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2210489939339,0,11383400283487,[(5, -6619933685835),(3, -1179157719216)],[7,15,23,31,63,71,79,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3076301915,0,2553745733791,[(3, 5443083193056)],[11,15,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,396128874987,0,4125956026079,[(11, -1572210292288),(7, 7257444257408)],[15,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4023312852733,0,22555400558158,[(7, -4276544178436)],[23,31,63,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2208951788381,0,13483595236398,[(23, 9071805321760),(15, -9064114566970)],[31,63,95,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,229884506112,0,1609191542784,[(31, 11874403693614)],[63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1980605433227,0,12048338817279,[(7, 919538024448)],[71,79,87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,166244368875,0,2976533495519,[(71, 9071805321760),(15, 1149422530560)],[79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3793428346621,0,24739637361995,[(71, -6089367091830),(23, 1149422530560)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1979067282269,0,13853470975883,[(87, 10886166386112),(79, -10876937480364),(31, 1379307036672)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 13853470975883),(63, 1609191542784)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,63,71,79,87,95]⟩
def initial : Sparse.Cells := [(15, 30, 22996210693202),(14, 22, -278150123369140),(13, 6, -111144431636042),(12, 8, -44842857201966),(11, 3, -40368175671790),(10, 8, -16503559749356),(9, 8, -111498789298268),(8, 3, -55956422280442),(7, 5, -37437210148256),(6, 2, -12938332590770),(5, 3, -43126789745134),(4, 1, -10324041643985),(3, 2, -23824498976882),(2, 1, -14403532061523),(1, 1, -10325579794943),(0, 1, -12590709148129)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩,⟨2,12,[]⟩,⟨3,18,[]⟩,⟨5,12,[]⟩]
def batchB004 : List Choice := [⟨7,6,[]⟩,⟨11,16,[14]⟩,⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,2,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R07380

namespace NOTTKernel.R07380
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07380

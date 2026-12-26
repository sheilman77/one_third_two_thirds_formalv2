import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031602036784,[],[[22915458490450000,7,5,6],[37854688670380000,7,6,7],[196149264195850000000,25,7,20,173],[39502545980000000,1,0],[39502545980000000,1,1],[39502545980000000,1,2],[39502545980000000,1,3],[39502545980000000,1,4],[39502545980000000,1,5],[39502545980000000,1,6],[39502545980000000,1,7]]⟩
def wire : List Int := (([8,1,-30517426868797,18,0,0,0,3954587320699,0,0,1,1,1,3950637066101,0,1,0,3950254598,2,1,1,3950637066101,0,1,0,3950254598,3,2,1,3946686811503,0,2,2,7900509196,1,7900509196,5,2,1,4887565098406,0,1,1,-1873856064610,7,3,1,4883614843808] ++ [0,2,5,11850763794,3,-2810784096915,15,4,1,4879664589210,0,1,7,15801018392,31,5,1,5445278055393,0,1,15,-2828067330915,63,6,1,2580218230970,0,1,31,17190358946538,95,6,1,3006526495900,0,1,31,14632509356958,127,7,1,141466671477,0,2,95,20055418770961,63,17071260916451]) ++ ([133,3,1,4746098426929,0,1,5,424400014431,135,4,1,4742148172331,0,2,133,15801018392,7,565866685908,143,5,1,4738197917733,0,2,135,19751272990,15,707333357385,159,6,1,5303811383916,0,2,143,-3393680797098,31,848800028862,191,7,1,2438751559493,0,2,159,20055418770961,63,990266700339] ++ [223,7,1,2865059824423,0,2,159,17071260916451,95,990266700339,255,8,1,0,0,3,223,22920478595384,191,19510012475944,127,1131733371816]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255],18,255,-30517426868797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3954587320699,0,29782153589161,[],[0,1,2,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩] [⟨1,3950637066101,0,29778203334563,[(0, 3950254598)],[1,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3950637066101,0,29778203334563,[(0, 3950254598)],[2,3,7,15,31,63,95,127,135,143,159,191,223,255]⟩] [⟨3,3946686811503,0,29770302825367,[(2, 7900509196),(1, 7900509196)],[3,7,15,31,63,95,127,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4887565098406,0,32592937686076,[(1, -1873856064610)],[5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4883614843808,0,32581086922282,[(5, 11850763794),(3, -2810784096915)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4879664589210,0,32565285903890,[(7, 15801018392)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5445278055393,0,35393353234805,[(15, -2828067330915)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,2580218230970,0,18202994288267,[(31, 17190358946538)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3006526495900,0,21187152142777,[(31, 14632509356958)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,141466671477,0,1131733371816,[(95, 20055418770961),(63, 17071260916451)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,4746098426929,0,36207302741189,[(5, 424400014431)],[133,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4742148172331,0,36191501722797,[(133, 15801018392),(7, 565866685908)],[135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4738197917733,0,36171750449807,[(135, 19751272990),(15, 707333357385)],[143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5303811383916,0,39565431246905,[(143, -3393680797098),(31, 848800028862)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2438751559493,0,19510012475944,[(159, 20055418770961),(63, 990266700339)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2865059824423,0,22920478595384,[(159, 17071260916451),(95, 990266700339)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 22920478595384),(191, 19510012475944),(127, 1131733371816)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,133,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(17, 32, 98788635579460),(16, 13, -244535958676212),(15, 13, -207020831362372),(14, 10, -354671894756193),(13, 7, -226017528006673),(12, 4, -129257733907113),(11, 1, -31962932664378),(10, 6, -8041358540116),(9, 3, -63547473185546),(8, 3, -55873924416806),(7, 3, -107445001256420),(6, 3, -98960799263675),(5, 3, -99008202318851),(4, 1, -32387332678809),(3, 2, -61011152210006),(2, 1, -30513476614199),(1, 1, -30513476614199),(0, 1, -30517426868797)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07987

namespace NOTTKernel.R07987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07987

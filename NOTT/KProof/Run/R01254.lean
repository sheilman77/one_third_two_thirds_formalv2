import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011486088208,[],[[92131809011400000,0,4,5],[75655682582400000,2,4,5],[1513113651648000000000,5,3,5],[3026227303295000,12,1,3],[151311365164750000000,25,6,20,157],[16408697440000000,1,0],[16408697440000000,1,1],[16408697440000000,1,2],[16408697440000000,1,3],[16408697440000000,1,4],[16408697440000000,1,5],[16408697440000000,1,6]]⟩
def wire : List Int := (([7,4,-18989612853699,17,0,0,0,3037713391503,0,0,1,1,1,4549186173407,0,1,0,-1511472781904,2,1,1,9845218464,0,1,0,3027868173039,3,2,1,1521318000368,0,2,2,-3022945563808,1,6055736346078,5,2,1,4547545303663,0,1,1,3281739488,7,3,1,1519677130624] ++ [0,2,5,9083604519117,3,4922609232,9,2,1,4547545303662,0,1,1,3281739490,11,3,1,1519677130623,0,2,9,9083604519117,3,4922609235,13,3,1,4545904433918,0,2,9,4922609232,5,4922609235,15,4,1,1518036260879,0,3,13,12111472692156,11,6563478976,7,6563478980,23,4]) ++ ([1,4922609232,0,1,7,6059018085568,31,5,1,3281739487,0,2,23,8204348725,15,7573772606960,45,4,1,7570490867470,0,1,13,-11177027644094,47,5,1,4542622694431,0,2,45,15139340865195,15,-14201614077646,63,6,1,3027868173039,0,2,47,9088527128352,31,-18147518601312,111,6,1,1514754521392] ++ [0,1,47,18167209038234,127,7,1,0,0,2,111,10603281649744,63,21195077211273]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,111,127],17,127,-18989612853699,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3037713391503,0,9124626262717,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,111,127]⟩] (HAppend.hAppend [⟨1,4549186173407,0,15175439999564,[(0, -1511472781904)],[1,3,5,7,9,11,13,15,23,31,45,47,63,111,127]⟩] [⟨2,9845218464,0,6096758089678,[(0, 3027868173039)],[2,3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1521318000368,0,9119703653486,[(2, -3022945563808),(1, 6055736346078)],[3,7,11,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4547545303663,0,18198385563371,[(1, 3281739488)],[5,7,13,15,23,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1519677130624,0,9114781044254,[(5, 9083604519117),(3, 4922609232)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4547545303662,0,19711499215014,[(1, 3281739490)],[9,11,13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1519677130623,0,10627894695897,[(9, 9083604519117),(3, 4922609235)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4545904433918,0,22732803909077,[(9, 4922609232),(5, 4922609235)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1518036260879,0,10621331216921,[(13, 12111472692156),(11, 6563478976),(7, 6563478980)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4922609232,0,3055762958686,[(7, 6059018085568)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3281739487,0,3047558609961,[(23, 8204348725),(15, 7573772606960)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,7570490867470,0,43909831553173,[(13, -11177027644094)],[45,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4542622694431,0,28770490687978,[(45, 15139340865195),(15, -14201614077646)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3027868173039,0,21195077211273,[(47, 9088527128352),(31, -18147518601312)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,1514754521392,0,10603281649744,[(47, 18167209038234)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 10603281649744),(63, 21195077211273)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,111]⟩
def initial : Sparse.Cells := [(16, 31, 45496780844298),(15, 10, -71394182071014),(14, 21, -434238475018861),(13, 10, -253066272453354),(12, 2, -63339817861949),(11, 11, -72434769234595),(10, 3, -26657339435823),(9, 8, -106392223700627),(8, 2, -40985762573761),(7, 3, -44834393692519),(6, 1, -20497803896113),(5, 3, -44834393692527),(4, 1, -20497803896115),(3, 2, -33430039533993),(2, 1, -15961744680660),(1, 1, -20501085635603),(0, 1, -18989612853699)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,21,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,31,[]⟩,⟨5,14,[]⟩,⟨7,14,[]⟩,⟨9,5,[]⟩,⟨11,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R01254

namespace NOTTKernel.R01254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01254

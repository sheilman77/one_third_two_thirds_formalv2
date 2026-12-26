import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[393767922240600000,0,7,8],[30311603887970000,8,7,8],[151558019439850000000,26,8,20,177],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-20660978954201,21,0,0,0,3122069479706,0,0,1,1,1,3111968469605,0,1,0,10101010101,2,1,1,3111968469605,0,1,0,10101010101,3,2,1,3101867459504,0,2,2,20202020202,1,20202020202,5,2,1,3101867459504,0,1,1,20202020202,7,3,1,3091766449403] ++ [0,2,5,30303030303,3,30303030303,15,4,1,3081665439302,0,1,7,40404040404,31,5,1,3071564429201,0,1,15,50505050505,47,5,1,3071564429201,0,1,15,50505050505,63,6,1,3061463419100,0,2,47,60606060606,31,60606060606,95,6,1,3061463419100,0,1,31,60606060606]) ++ ([127,7,1,3051362408999,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,24330091191184,263,4,1,3081665439302,0,1,7,3978083262810,271,5,1,3071564429201,0,2,263,50505050505,15,3988184272911,287,6,1,3061463419100,0,2,271,60606060606,31,3998285283012,303,6] ++ ([1,3061463419100,0,2,271,60606060606,47,3998285283012,319,7,1,3051362408999,0,3,303,70707070707,287,70707070707,63,4008386293113,351,7,1,3051362408999,0,2,287,70707070707,95,4008386293113,383,8,1,3041261398898,0,3,351,80808080808,319,80808080808,127,4018487303214,511,9,1,0,0,2] ++ [383,27371352590082,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511],21,511,-20660978954201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3122069479706,0,24703828564921,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] [⟨1,3111968469605,0,24693727554820,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,3111968469605,0,24693727554820,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] [⟨3,3101867459504,0,24673525534618,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3101867459504,0,24673525534618,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3091766449403,0,24643222504315,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3081665439302,0,24602818463911,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3071564429201,0,24552313413406,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3071564429201,0,24552313413406,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3061463419100,0,24491707352800,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,3061463419100,0,24491707352800,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3051362408999,0,24421000282093,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨12,10101010101,0,90909090909,[(127, 24330091191184)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3081665439302,0,27633978852708,[(7, 3978083262810)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3071564429201,0,27583473802203,[(263, 50505050505),(15, 3988184272911)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3061463419100,0,27522867741597,[(271, 60606060606),(31, 3998285283012)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3061463419100,0,27522867741597,[(271, 60606060606),(47, 3998285283012)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3051362408999,0,27452160670890,[(303, 70707070707),(287, 70707070707),(63, 4008386293113)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3051362408999,0,27452160670890,[(287, 70707070707),(95, 4008386293113)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3041261398898,0,27371352590082,[(351, 80808080808),(319, 80808080808),(127, 4018487303214)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 27371352590082),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(20, 54, 531911661483015),(19, 45, -736184851567155),(18, 12, -197285657387604),(17, 24, -394571314775208),(16, 9, -148600606677066),(15, 9, -148600606677066),(14, 6, -99430707481680),(13, 3, -49866868892355),(12, 9, 35567464678299),(11, 9, -183403356042357),(10, 3, -61346573226240),(9, 6, -122693146452480),(8, 3, -61528391408058),(7, 3, -61528391408058),(6, 3, -61679906559573),(5, 3, -61801118680785),(4, 1, -20630675923898),(3, 2, -41261351847796),(2, 1, -20650877944100),(1, 1, -20650877944100),(0, 1, -20660978954201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07958

namespace NOTTKernel.R07958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07958

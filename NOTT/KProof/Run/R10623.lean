import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032382454950,[],[[23246586297460000,7,6,7],[33456781728870000,7,7,8],[900682418681000,13,5,7,8],[6857961557372000000,32,8,500,4721,9442,3],[35980505500000000,1,0],[35980505500000000,1,1],[35980505500000000,1,2],[35980505500000000,1,3],[35980505500000000,1,4],[35980505500000000,1,5],[35980505500000000,1,6],[35980505500000000,1,7],[35980505500000000,1,8]]⟩
def wire : List Int := (([9,7,-28070435474714,27,0,0,0,3461363233634,0,0,1,1,0,3457765183084,0,1,0,3598050550,2,1,0,3457765183084,0,1,0,3598050550,3,2,1,3454167132534,0,2,2,7196101100,1,7196101100,5,2,1,3454167132534,0,1,1,7196101100,7,3,1,4282137391856] ++ ([0,2,5,-2483910777966,3,-2483910777966,15,4,1,4278539341306,0,1,7,14392202200,31,5,1,4852735193180,0,1,15,-2870979259370,47,5,1,3374258872075,0,1,15,4521402346155,63,6,1,3948454723949,0,2,47,-3445175111244,31,5425682815386,95,6,1,1946684610461,0,1,31,17436303496314] ++ [127,7,1,1042404141230,0,2,95,6329963284617,63,20342354079033,159,6,1,3897231708299,0,1,31,5733020909286,191,7,1,2992951239068,0,2,159,6329963284617,63,6688524394167,223,7,1,991181125580,0,2,159,20342354079033,95,6688524394167,255,8,1,86900656349,0,3,223,7234243753848,191,23248404661752])) ++ ([127,7644027879048,263,4,1,4195236735507,0,1,7,347602625396,271,5,1,4191638684957,0,2,263,17990252750,15,434503281745,287,6,1,4765834536831,0,2,271,-3445175111244,31,521403938094,303,6,1,3287358215726,0,2,271,5425682815386,47,521403938094,319,7,1,3861554067600,0,3,303,-4019370963118] ++ ([287,6329963284617,63,608304594443,351,7,1,1859783954112,0,2,287,20342354079033,95,608304594443,383,8,1,955503484881,0,3,351,7234243753848,319,23248404661752,127,695205250792,415,7,1,3810331051950,0,2,287,6688524394167,159,608304594443,447,8,1,2906050582719,0,3,415,7234243753848,319,7644027879048,191,695205250792] ++ [479,8,1,904280469231,0,3,415,23248404661752,351,7644027879048,223,695205250792,511,9,1,0,0,4,479,8138524223079,447,26154455244471,383,8599531363929,255,782105907141])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511],27,511,-28070435474714,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3461363233634,0,26811473867984,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3457765183084,0,26807875817434,[(0, 3598050550)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3457765183084,0,26807875817434,[(0, 3598050550)],[2,3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3454167132534,0,26800679716334,[(2, 7196101100),(1, 7196101100)],[3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3454167132534,0,26800679716334,[(1, 7196101100)],[5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4282137391856,0,29284590494300,[(5, -2483910777966),(3, -2483910777966)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4278539341306,0,29270198292100,[(7, 14392202200)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4852735193180,0,32141177551470,[(15, -2870979259370)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3374258872075,0,25323312753978,[(15, 4521402346155)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,3948454723949,0,28768487865222,[(47, -3445175111244),(31, 5425682815386)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1946684610461,0,14704874055156,[(31, 17436303496314)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1042404141230,0,8426133786189,[(95, 6329963284617),(63, 20342354079033)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3897231708299,0,28358703740022,[(31, 5733020909286)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,2992951239068,0,24030510568893,[(159, 6329963284617),(63, 6688524394167)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,991181125580,0,8016349660989,[(159, 20342354079033),(95, 6688524394167)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,86900656349,0,782105907141,[(223, 7234243753848),(191, 23248404661752),(127, 7644027879048)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4195236735507,0,32697721322666,[(7, 347602625396)],[263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4191638684957,0,32679731069916,[(263, 17990252750),(15, 434503281745)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4765834536831,0,36124906181160,[(271, -3445175111244),(31, 521403938094)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3287358215726,0,27828565062563,[(271, 5425682815386),(47, 521403938094)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3861554067600,0,31847936025681,[(303, -4019370963118),(287, 6329963284617),(63, 608304594443)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1859783954112,0,15782552102127,[(287, 20342354079033),(95, 608304594443)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,955503484881,0,8599531363929,[(351, 7234243753848),(319, 23248404661752),(127, 695205250792)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3810331051950,0,31386928884831,[(287, 6688524394167),(159, 608304594443)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,2906050582719,0,26154455244471,[(415, 7234243753848),(319, 7644027879048),(191, 695205250792)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,904280469231,0,8138524223079,[(415, 23248404661752),(351, 7644027879048),(223, 695205250792)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 8138524223079),(447, 26154455244471),(383, 8599531363929),(255, 782105907141)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(26, 144, 486742106772024),(25, 30, -159135139920768),(24, 45, -913427793290304),(23, 12, -321104825263599),(22, 45, -263895609710250),(21, 12, -163110510338721),(20, 24, -672684923879073),(19, 9, -224722811471334),(18, 9, -300125103847689),(17, 6, -180817847519907),(16, 3, -90587848426902),(15, 24, -3655016148408),(14, 6, -49800226312800),(13, 9, -196162485548088),(12, 3, -83001354746742),(11, 9, -79129659677808),(10, 3, -47891506985658),(9, 6, -172282167020199),(8, 3, -78023272658025),(7, 3, -100200417474600),(6, 3, -91587479696490),(5, 3, -91630656303090),(4, 1, -28059641323064),(3, 2, -56119282646128),(2, 1, -28066837424164),(1, 1, -28066837424164),(0, 1, -28070435474714)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10623

namespace NOTTKernel.R10623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10623

import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007337106420,[],[[1549732288600000,0,2,3],[2225256619600000,0,3,4],[29272236902310000,8,1,2],[283382626678800000,4,2,3],[21006000769500000,7,3,4],[10535097258120000000,1,5],[1048313202207000000000,5,4,5],[12228510700000000,1,0],[12228510700000000,1,1],[12228510700000000,1,2],[12228510700000000,1,3],[12228510700000000,1,4]]⟩
def wire : List Int := ([6,3,-2586835780768,13,0,0,0,1265926533383,0,0,1,1,1,1264703682313,0,1,0,1222851070,3,2,1,112977044568,0,1,1,2303453275490,4,1,1,1151798553534,0,1,0,114127979849,5,2,1,1150575702464,0,2,4,2445702140,1,228255959698,7,3,1,-1150935281] ++ ([0,2,5,3455179913235,3,342383939547,11,3,1,116573681988,0,1,3,4707410626,15,4,1,2445702139,0,2,11,456511919396,7,-14386549680,19,3,1,115727866034,0,1,3,14000101798,23,4,1,1599886185,0,2,19,456511919396,7,11249280332,27,4,1,119324503454,0,2] ++ [19,1110773206,11,-11003285864,31,5,1,5196523605,0,3,27,570639899245,23,-17983187100,15,-13754107330,63,6,1,0,0,1,31,31179141630]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,63],13,63,-2586835780768,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1265926533383,0,2650098550727,[],[0,1,3,4,5,7,11,15,19,23,27,31,63]⟩] [⟨1,1264703682313,0,2648875699657,[(0, 1222851070)],[1,3,5,7,11,15,19,23,27,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,112977044568,0,345422424167,[(1, 2303453275490)],[3,7,11,15,19,23,27,31,63]⟩] [⟨3,1151798553534,0,3460664099995,[(0, 114127979849)],[4,5,7,15,23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨4,1150575702464,0,3458218397855,[(4, 2445702140),(1, 228255959698)],[5,7,15,23,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,-1150935281,0,3038484620,[(5, 3455179913235),(3, 342383939547)],[7,15,23,31,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,116573681988,0,473936953696,[(3, 4707410626)],[11,15,27,31,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2445702139,0,17425034300,[(11, 456511919396),(7, -14386549680)],[15,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,115727866034,0,469707873926,[(3, 14000101798)],[19,23,27,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,1599886185,0,13195954530,[(19, 456511919396),(7, 11249280332)],[23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,119324503454,0,601819040875,[(19, 1110773206),(11, -11003285864)],[27,31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,5196523605,0,31179141630,[(27, 570639899245),(23, -17983187100),(15, -13754107330)],[31,63]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,0,0,0,[(31, 31179141630)],[63]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31]⟩
def initial : Sparse.Cells := [(12, 10, 5414548049236),(11, 10, 5102756632936),(10, 2, -555504308650),(9, 4, 2365065251012),(8, 1, -268159552410),(7, 4, 2278865069804),(6, 1, -277452243582),(5, 3, 2142965043030),(4, 2, -4827619068779),(3, 1, -2472707800919),(2, 1, -282159654208),(1, 1, -2585612929698),(0, 1, -2586835780768)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,124,[]⟩]
def batchB001 : List Choice := [⟨3,19,[]⟩,⟨4,74,[]⟩]
def batchB003 : List Choice := [⟨5,19,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 11, 9186248129178100082692560067016858551098096079932341321741670775898859895849906118105868636476079464198971975811579476297841362867011035415293011015800499401991419655453467544806272074049584253916872154994660193302643210465970472319372395098842896221339470267434626665131057579236645774267934761700597922354326589290788153985043701452407159627788)] 4 60150519809)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(281474976710656, 9, 960962154087001629436308185025199684214209060113686857238537739926537425225428656737493678859224383482872273089003773768706125304695747226850713683288926612737038886873969432285997110505982584401375270713655433450490642831616328653638352967666618075437072396)] 1 7),(Sparse.frame 125 [(562949953421312, 9, 63002635864616420611347412120681717921006337433974017528600205205461338333518501866666761319598616500506515133184588635892763055606070542338579484033873624789924131926322324133632859400769863025637932557221845315062187177359128878968095906080421472650998772670476)] 1 7),(Sparse.frame 126 [(281474976710656, 9, 125168841736364419850388355284056345107759915992812963987481445920979229479340148504067505651437650712931243617699510324217907855104332123023730974061482044702293389262587553561237983726269680225128291047419223898115182701228080211213908280575279518208134462156032578774515483238700933132)] 1 7),(Sparse.frame 127 [(140737488355328, 11, 9186248129178100082692560067016858551098096079932341321741670775898859895849906118105868636476079464198971975811579476297841362867011035415293011015800499401991419655453467544806272074049584253916872154994660193302643210465970472319372395098842896221339470267434626665131057579236645774267934761700597922354326589290788153985043701452407159627788)] 2 14341)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 124 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 28 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10834

namespace NOTTKernel.R10834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10834

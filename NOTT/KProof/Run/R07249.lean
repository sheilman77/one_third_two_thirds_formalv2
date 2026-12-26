import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043921125928,[],[[195855508274500000,4,6,7],[40207224586280000,7,7,8],[40207224586280000000,25,8,100,943],[48801251030000000,1,0],[48801251030000000,1,1],[48801251030000000,1,2],[48801251030000000,1,3],[48801251030000000,1,4],[48801251030000000,1,5],[48801251030000000,1,6],[48801251030000000,1,7],[48801251030000000,1,8]]⟩
def wire : List Int := (([9,1,-34418532420766,31,0,0,0,4064643584553,0,0,1,1,1,4059763459450,0,1,0,4880125103,2,1,1,4059763459450,0,1,0,4880125103,3,2,1,5054233901439,0,2,2,-1988940883978,1,-1988940883978,5,2,1,4054883334347,0,1,1,9760250206,7,3,1,5049353776336] ++ ([0,2,5,-2983411325967,3,14640375309,11,3,1,5049353776336,0,1,3,14640375309,15,4,1,5044473651233,0,2,11,19520500412,7,19520500412,21,3,1,4050003209244,0,1,5,14640375309,23,4,1,5044473651233,0,2,21,-3977881767956,7,19520500412,31,5,1,5182176336154,0,2] ++ [23,-688513424605,15,-688513424605,47,5,1,5182176336154,0,1,15,-688513424605,63,6,1,5319879021075,0,2,47,-826216109526,31,-826216109526,95,6,1,3076158318283,0,1,31,12636108107226,127,7,1,3213861003204,0,2,95,-963918794447,63,14742126125097,175,6,1,1973195458053,0,1,47,19253885268606])) ++ (([191,7,1,2110898142974,0,2,175,-963918794447,63,22462866146707,255,8,1,4880125103,0,2,191,16848144142968,127,25671847024808,259,3,1,5049353776336,0,1,3,14640375309,263,4,1,5044473651233,0,2,259,19520500412,7,19520500412,267,4,1,5044473651233,0,2,259,19520500412,11,19520500412] ++ [271,5,1,5039593526130,0,3,267,24400625515,263,24400625515,15,24400625515,279,5,1,5039593526130,0,2,263,24400625515,23,24400625515,287,6,1,5177296211051,0,3,279,-826216109526,271,-826216109526,31,29280750618,303,6,1,5177296211051,0,2,271,-826216109526,47,29280750618,319,7,1,5314998895972]) ++ ([0,3,303,-963918794447,287,-963918794447,63,34160875721,351,7,1,3071278193180,0,2,287,14742126125097,95,34160875721,383,8,1,3208980878101,0,3,351,-1101621479368,319,16848144142968,127,39041000824,431,7,1,1968315332950,0,2,303,22462866146707,175,34160875721,447,8,1,2106018017871,0,3,431,-1101621479368] ++ [319,25671847024808,191,39041000824,511,9,1,0,0,3,447,18954162160839,383,28880827902909,255,43921125927])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511],31,511,-34418532420766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4064643584553,0,31544267868203,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4059763459450,0,31539387743100,[(0, 4880125103)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,4059763459450,0,32538738310192,[(0, 4880125103)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5054233901439,0,34527679194170,[(2, -1988940883978),(1, -1988940883978)],[3,7,11,15,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4054883334347,0,31529627492894,[(1, 9760250206)],[5,7,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5049353776336,0,34513038818861,[(5, -2983411325967),(3, 14640375309)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5049353776336,0,34513038818861,[(3, 14640375309)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5044473651233,0,34493518318449,[(11, 19520500412),(7, 19520500412)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4050003209244,0,32721562270953,[(5, 14640375309)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5044473651233,0,36699444038909,[(21, -3977881767956),(7, 19520500412)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5182176336154,0,37387957463514,[(23, -688513424605),(15, -688513424605)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5182176336154,0,35182031743054,[(15, -688513424605)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5319879021075,0,39354931415602,[(47, -826216109526),(31, -826216109526)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3076158318283,0,24751849356288,[(31, 12636108107226)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3213861003204,0,25715768150735,[(95, -963918794447),(63, 14742126125097)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,1973195458053,0,15928146474448,[(47, 19253885268606)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2110898142974,0,16892065268895,[(175, -963918794447),(63, 22462866146707)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,4880125103,0,43921125927,[(191, 16848144142968),(127, 25671847024808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5049353776336,0,39533111844579,[(3, 14640375309)],[259,263,267,271,279,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5044473651233,0,39513591344167,[(259, 19520500412),(7, 19520500412)],[263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5044473651233,0,39513591344167,[(259, 19520500412),(11, 19520500412)],[267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5039593526130,0,39489190718652,[(267, 24400625515),(263, 24400625515),(15, 24400625515)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5039593526130,0,41695116439112,[(263, 24400625515),(23, 24400625515)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5177296211051,0,42521332548638,[(279, -826216109526),(271, -826216109526),(31, 29280750618)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5177296211051,0,40315406828178,[(271, -826216109526),(47, 29280750618)],[303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5314998895972,0,44626009185647,[(303, -963918794447),(287, -963918794447),(63, 34160875721)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3071278193180,0,27779206423541,[(287, 14742126125097),(95, 34160875721)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3208980878101,0,28880827902909,[(351, -1101621479368),(319, 16848144142968),(127, 39041000824)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,1968315332950,0,17852540681471,[(303, 22462866146707),(175, 34160875721)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2106018017871,0,18954162160839,[(431, -1101621479368),(319, 25671847024808),(191, 39041000824)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 18954162160839),(383, 28880827902909),(255, 43921125927)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,259,263,267,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(30, 279, 1321730563867827),(29, 108, -1535032116593566),(28, 24, -371569237322494),(27, 129, -2951178937780294),(26, 41, -949887646569962),(25, 65, -2490720660041218),(24, 19, -708519845621845),(23, 32, -1198158189594496),(22, 9, -331093687374013),(21, 14, -510815144631854),(20, 4, -145473729215680),(19, 5, -182841512086692),(18, 2, -72775905608664),(17, 42, 33420618106880),(16, 19, -315715139353198),(15, 5, -90014652866687),(14, 23, -561431462826898),(13, 9, -223784940860059),(12, 14, -535361018568174),(11, 5, -186284079209717),(10, 9, -337509913825093),(9, 4, -148471780916956),(8, 1, -34389251670148),(7, 5, -182841512086692),(6, 2, -72775905608664),(5, 3, -110163208980088),(4, 1, -34403892045457),(3, 2, -72805186359282),(2, 1, -34413652295663),(1, 1, -34413652295663),(0, 1, -34418532420766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07249

namespace NOTTKernel.R07249
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07249

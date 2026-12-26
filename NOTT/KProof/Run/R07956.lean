import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[187703494975700000,0,7,8],[40614825251220000,7,7,8],[40614825251220000000,25,8,100,943],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-34767218459731,22,0,0,0,4152391616030,0,0,1,1,1,4142290605929,0,1,0,10101010101,2,1,1,4142290605929,0,1,0,10101010101,3,2,1,5141671077448,0,2,2,-1998760943038,1,-1998760943038,5,2,1,4132189595828,0,1,1,20202020202,7,3,1,5131570067347] ++ [0,2,5,-2998141414557,3,30303030303,15,4,1,5121469057246,0,1,7,40404040404,31,5,1,5111368047145,0,1,15,50505050505,47,5,1,5111368047145,0,1,15,50505050505,63,6,1,5101267037044,0,2,47,60606060606,31,60606060606,95,6,1,5101267037044,0,1,31,60606060606]) ++ ([127,7,1,5091166026943,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,40648520134736,259,3,1,5131570067347,0,1,3,1907337980060,263,4,1,5121469057246,0,2,259,40404040404,7,1917438990161,271,5,1,5111368047145,0,2,263,50505050505,15,1927540000262,287,6] ++ ([1,5101267037044,0,2,271,60606060606,31,1937641010363,303,6,1,5101267037044,0,2,271,60606060606,47,1937641010363,319,7,1,5091166026943,0,3,303,70707070707,287,70707070707,63,1947742020464,351,7,1,5091166026943,0,2,287,70707070707,95,1947742020464,383,8,1,5081065016842,0,3,351,80808080808] ++ [319,80808080808,127,1957843030565,511,9,1,0,0,2,383,45729585151578,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511],22,511,-34767218459731,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4152391616030,0,37993813063613,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] [⟨1,4142290605929,0,37983712053512,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4142290605929,0,38993193535132,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,5141671077448,0,40991954478170,[(2, -1998760943038),(1, -1998760943038)],[3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4132189595828,0,37963510033310,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5131570067347,0,40961651447867,[(5, -2998141414557),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5121469057246,0,40921247407463,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5111368047145,0,40870742356958,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,5111368047145,0,40870742356958,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5101267037044,0,40810136296352,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,5101267037044,0,40810136296352,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5091166026943,0,40739429225645,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 40648520134736)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5131570067347,0,46032615454608,[(3, 1907337980060)],[259,263,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5121469057246,0,45992211414204,[(259, 40404040404),(7, 1917438990161)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5111368047145,0,45941706363699,[(263, 50505050505),(15, 1927540000262)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5101267037044,0,45881100303093,[(271, 60606060606),(31, 1937641010363)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5101267037044,0,45881100303093,[(271, 60606060606),(47, 1937641010363)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5091166026943,0,45810393232386,[(303, 70707070707),(287, 70707070707),(63, 1947742020464)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5091166026943,0,45810393232386,[(287, 70707070707),(95, 1947742020464)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,5081065016842,0,45729585151578,[(351, 80808080808),(319, 80808080808),(127, 1957843030565)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 45729585151578),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(21, 60, 590341845242358),(20, 51, -1776963237812778),(19, 14, -488806380591884),(18, 28, -977612761183768),(17, 11, -384695722316883),(16, 11, -384695722316883),(15, 8, -280080013536832),(14, 5, -175050163342640),(13, 2, -69697080825216),(12, 9, 34278058506477),(11, 9, -331558622706147),(10, 3, -110731662114170),(9, 6, -221463324228340),(8, 3, -110913480295988),(7, 3, -110913480295988),(6, 3, -111064995447503),(5, 3, -111186207568715),(4, 1, -34736915429428),(3, 2, -73511756785336),(2, 1, -34757117449630),(1, 1, -34757117449630),(0, 1, -34767218459731)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07956

namespace NOTTKernel.R07956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07956

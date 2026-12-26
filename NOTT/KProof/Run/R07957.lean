import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[73819845724900000,0,7,8],[46309007713760000,8,7,8],[46309007713760000000,25,8,100,943],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-32184747132176,22,0,0,0,4721809862285,0,0,1,1,1,4711708852184,0,1,0,10101010101,2,1,1,4711708852184,0,1,0,10101010101,3,2,1,4701607842083,0,2,2,20202020202,1,20202020202,5,2,1,4701607842083,0,1,1,20202020202,7,3,1,4691506831982] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4681405821881,0,1,7,40404040404,31,5,1,4671304811780,0,1,15,50505050505,47,5,1,4671304811780,0,1,15,50505050505,63,6,1,4661203801679,0,2,47,60606060606,31,60606060606,95,6,1,4661203801679,0,1,31,60606060606]) ++ ([127,7,1,4651102791578,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,37128014251816,261,3,1,4691506831982,0,1,5,768501487552,263,4,1,4681405821881,0,2,261,40404040404,7,778602497653,271,5,1,4671304811780,0,2,263,50505050505,15,788703507754,287,6] ++ ([1,4661203801679,0,2,271,60606060606,31,798804517855,303,6,1,4661203801679,0,2,271,60606060606,47,798804517855,319,7,1,4651102791578,0,3,303,70707070707,287,70707070707,63,808905527956,351,7,1,4651102791578,0,2,287,70707070707,95,808905527956,383,8,1,4641001781477,0,3,351,80808080808] ++ [319,80808080808,127,819006538057,511,9,1,0,0,2,383,41769016033293,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511],22,511,-32184747132176,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4721809862285,0,37501751625553,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩] [⟨1,4711708852184,0,37491650615452,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4711708852184,0,37491650615452,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,4701607842083,0,37471448595250,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4701607842083,0,37471448595250,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4691506831982,0,37441145564947,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4681405821881,0,37400741524543,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4671304811780,0,37350236474038,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,4671304811780,0,37350236474038,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4661203801679,0,37289630413432,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4661203801679,0,37289630413432,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4651102791578,0,37218923342725,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 37128014251816)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,4691506831982,0,42072046336323,[(5, 768501487552)],[261,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4681405821881,0,42031642295919,[(261, 40404040404),(7, 778602497653)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4671304811780,0,41981137245414,[(263, 50505050505),(15, 788703507754)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4661203801679,0,41920531184808,[(271, 60606060606),(31, 798804517855)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,4661203801679,0,41920531184808,[(271, 60606060606),(47, 798804517855)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4651102791578,0,41849824114101,[(303, 70707070707),(287, 70707070707),(63, 808905527956)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4651102791578,0,41849824114101,[(287, 70707070707),(95, 808905527956)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4641001781477,0,41769016033293,[(351, 80808080808),(319, 80808080808),(127, 819006538057)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 41769016033293),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(21, 57, 560786019096489),(20, 48, -1491979790941968),(19, 13, -405128365097287),(18, 26, -810256730194574),(17, 10, -312344274628060),(16, 10, -312344274628060),(15, 7, -219065234663884),(14, 4, -125382154295668),(13, 1, -31385942614321),(12, 9, 47034858622212),(11, 9, -287117269644132),(10, 3, -95917877760165),(9, 6, -191835755520330),(8, 3, -96099695941983),(7, 3, -96099695941983),(6, 3, -96251211093498),(5, 3, -96372423214710),(4, 1, -32154444101873),(3, 2, -64308888203746),(2, 1, -32174646122075),(1, 1, -32174646122075),(0, 1, -32184747132176)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07957

namespace NOTTKernel.R07957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07957

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[77944412343300000,0,7,8],[46102779382840000,8,7,8],[9220555876568000000,32,8,500,4721,9442,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-32114177351684,21,0,0,0,4701187029193,0,0,1,1,0,4691086019092,0,1,0,10101010101,2,1,0,4691086019092,0,1,0,10101010101,3,2,1,4680985008991,0,2,2,20202020202,1,20202020202,5,2,1,4680985008991,0,1,1,20202020202,7,3,1,4670883998890] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4660782988789,0,1,7,40404040404,31,5,1,4650681978688,0,1,15,50505050505,47,5,1,4650681978688,0,1,15,50505050505,63,6,1,4640580968587,0,2,47,60606060606,31,60606060606,95,6,1,4640580968587,0,1,31,60606060606]) ++ ([127,7,1,4630479958486,0,2,95,70707070707,63,70707070707,255,8,1,10101010101,0,1,127,36963031587080,263,4,1,4660782988789,0,1,7,819848163837,271,5,1,4650681978688,0,2,263,50505050505,15,829949173938,287,6,1,4640580968587,0,2,271,60606060606,31,840050184039,303,6] ++ ([1,4640580968587,0,2,271,60606060606,47,840050184039,319,7,1,4630479958486,0,3,303,70707070707,287,70707070707,63,850151194140,351,7,1,4630479958486,0,2,287,70707070707,95,850151194140,383,8,1,4620378948385,0,3,351,80808080808,319,80808080808,127,860252204241,511,9,1,0,0,2] ++ [383,41583410535465,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511],21,511,-32114177351684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4701187029193,0,37336768960817,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] [⟨1,4691086019092,0,37326667950716,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4691086019092,0,37326667950716,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] [⟨3,4680985008991,0,37306465930514,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4680985008991,0,37306465930514,[(1, 20202020202)],[5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4670883998890,0,37276162900211,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4660782988789,0,37235758859807,[(7, 40404040404)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4650681978688,0,37185253809302,[(15, 50505050505)],[31,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4650681978688,0,37185253809302,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4640580968587,0,37124647748696,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,4640580968587,0,37124647748696,[(31, 60606060606)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4630479958486,0,37053940677989,[(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨12,10101010101,0,90909090909,[(127, 36963031587080)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4660782988789,0,41846036798091,[(7, 819848163837)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4650681978688,0,41795531747586,[(263, 50505050505),(15, 829949173938)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4640580968587,0,41734925686980,[(271, 60606060606),(31, 840050184039)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4640580968587,0,41734925686980,[(271, 60606060606),(47, 840050184039)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,4630479958486,0,41664218616273,[(303, 70707070707),(287, 70707070707),(63, 850151194140)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4630479958486,0,41664218616273,[(287, 70707070707),(95, 850151194140)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4620378948385,0,41583410535465,[(351, 80808080808),(319, 80808080808),(127, 860252204241)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 41583410535465),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(20, 54, 524557439670447),(19, 45, -1393699358907675),(18, 12, -372622859345076),(17, 24, -745245718690152),(16, 9, -280103508145170),(15, 9, -280103508145170),(14, 6, -187099308460416),(13, 3, -93701169381723),(12, 9, 46185142664016),(11, 9, -286482141619704),(10, 3, -95706168418689),(9, 6, -191412336837378),(8, 3, -95887986600507),(7, 3, -95887986600507),(6, 3, -96039501752022),(5, 3, -96160713873234),(4, 1, -32083874321381),(3, 2, -64167748642762),(2, 1, -32104076341583),(1, 1, -32104076341583),(0, 1, -32114177351684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10670

namespace NOTTKernel.R10670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10670

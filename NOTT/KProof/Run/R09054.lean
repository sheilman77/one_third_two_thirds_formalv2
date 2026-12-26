import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[50000000000000000,7,5,6],[32889020371590000000,1,8],[1721198972942000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-32880810468594,30,0,0,0,3369710117967,0,0,1,1,0,3359609107866,0,1,0,10101010101,2,1,0,3359609107866,0,1,0,10101010101,3,2,1,3349508097765,0,2,2,20202020202,1,20202020202,5,2,1,6313457070707,0,1,1,-5907695925682,7,3,1,6303356060606] ++ ([0,2,5,30303030303,3,-8861543888523,11,3,1,3339407087664,0,1,3,30303030303,15,4,1,6293255050505,0,2,11,-11815391851364,7,40404040404,21,3,1,6303356060606,0,1,5,30303030303,23,4,1,6293255050505,0,2,21,40404040404,7,40404040404,31,5,1,6283154040404,0,2] ++ [23,50505050505,15,50505050505,47,5,1,40404040404,0,1,15,31264255050505,63,6,1,30303030303,0,2,47,60606060606,31,37517106060606,69,3,1,7860958114722,0,1,5,-4642503132045,71,4,1,7850857104621,0,2,69,40404040404,7,-6190004176060,79,5,1,7840756094520,0,2,71,50505050505])) ++ (([15,-7737505220075,85,4,1,7850857104621,0,2,69,40404040404,21,-6190004176060,87,5,1,7840756094520,0,3,85,50505050505,71,50505050505,23,-7737505220075,95,6,1,7830655084419,0,3,87,60606060606,79,60606060606,31,-9285006264090,111,6,1,1587905084419,0,2,79,37517106060606,47,-9285006264090,127,7] ++ [1,1577804074318,0,3,111,70707070707,95,43769957070707,63,-10832507308105,159,6,1,6273053030303,0,1,31,60606060606,191,7,1,20202020202,0,2,159,43769957070707,63,70707070707,223,7,1,7820554074318,0,2,159,-10832507308105,95,70707070707,255,8,1,1567703064217,0,3,223,50022808080808,191,-12380008352120]) ++ ([127,80808080808,343,6,1,6273053030303,0,1,87,9406218385302,351,7,1,6262952020202,0,2,343,70707070707,95,10973921449519,383,8,1,10101010101,0,2,351,50022808080808,127,12541624513736,479,8,1,6252851010101,0,2,351,80808080808,223,12541624513736,511,9,1,0,0,3,479,56275659090909] ++ [383,90909090909,255,14109327577953])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,343,351,383,479,511],30,511,-32880810468594,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3369710117967,0,21370101616893,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3359609107866,0,21360000606792,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] [⟨2,3359609107866,0,21360000606792,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3349508097765,0,21339798586590,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6313457070707,0,33195594478358,[(1, -5907695925682)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6303356060606,0,33165291448055,[(5, 30303030303),(3, -8861543888523)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3339407087664,0,21309495556287,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6293255050505,0,33124887407651,[(11, -11815391851364),(7, 40404040404)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6303356060606,0,39408041448055,[(5, 30303030303)],[21,23,31,63,85,87,95,127,159,191,223,255,343,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6293255050505,0,39367637407651,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6283154040404,0,39317132357146,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,1860632357146,[(15, 31264255050505)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,1800026296540,[(47, 60606060606),(31, 37517106060606)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7860958114722,0,50311255826867,[(5, -4642503132045)],[69,71,79,85,87,95,111,127,223,255,343,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7850857104621,0,50270851786463,[(69, 40404040404),(7, -6190004176060)],[71,79,87,95,111,127,223,255,343,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7840756094520,0,50220346735958,[(71, 50505050505),(15, -7737505220075)],[79,95,111,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7850857104621,0,56513601786463,[(69, 40404040404),(21, -6190004176060)],[85,87,95,127,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,7840756094520,0,56463096735958,[(85, 50505050505),(71, 50505050505),(23, -7737505220075)],[87,95,127,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,7830655084419,0,56402490675352,[(87, 60606060606),(79, 60606060606),(31, -9285006264090)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1587905084419,0,12703240675352,[(79, 37517106060606),(47, -9285006264090)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1577804074318,0,12632533604645,[(111, 70707070707),(95, 43769957070707),(63, -10832507308105)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6273053030303,0,45499276296540,[(31, 60606060606)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,20202020202,0,1729319225833,[(159, 43769957070707),(63, 70707070707)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,7820554074318,0,64132135658761,[(159, -10832507308105),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1567703064217,0,14109327577953,[(223, 50022808080808),(191, -12380008352120),(127, 80808080808)],[255,511]⟩] (List.replicate 87 (default : Site))) (HAppend.hAppend [⟨25,6273053030303,0,50184424242424,[(87, 9406218385302)],[343,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6262952020202,0,50113717171717,[(343, 70707070707),(95, 10973921449519)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,10101010101,0,90909090909,[(351, 50022808080808),(127, 12541624513736)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,6252851010101,0,56275659090909,[(351, 80808080808),(223, 12541624513736)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 56275659090909),(383, 90909090909),(255, 14109327577953)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,343,351,383,479]⟩
def initial : Sparse.Cells := [(29, 285, 2851342583229435),(28, 75, -2764925390935834),(27, 94, 626276057182780),(26, 38, -1413625260132260),(25, 10, -369784830941250),(24, 116, -875909968423680),(23, 37, -1818410944882510),(22, 23, -64831620432674),(21, 9, -371080876604749),(20, 56, -563296362524880),(19, 14, -197702400242306),(18, 28, -1351817300484612),(17, 10, -463847014794270),(16, 2, -88318611005748),(15, 9, -433930413314843),(14, 4, -184122722011496),(13, 1, -43420908516220),(12, 14, -88670256454186),(11, 5, -55000910152467),(10, 9, -371626331150203),(9, 4, -160758691199756),(8, 1, -38748102353872),(7, 5, -211322185404992),(6, 2, -65640408815976),(5, 3, -122172205007500),(4, 1, -38778405384175),(3, 2, -65701014876582),(2, 1, -32870709458493),(1, 1, -32870709458493),(0, 1, -32880810468594)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,12,[]⟩,⟨7,16,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,22,[1]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09054

namespace NOTTKernel.R09054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09054

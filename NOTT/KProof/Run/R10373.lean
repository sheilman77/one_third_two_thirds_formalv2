import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[69885259381200000,0,5,7],[39474009409880000,7,6,7],[2325286851547000000000,5,7,8],[703172762106000,28,5,7,3],[11626434257735000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-20034039706720,22,0,0,0,2416195942455,0,0,1,1,0,2406094932354,0,1,0,10101010101,2,1,0,2406094932354,0,1,0,10101010101,3,2,1,2395993922253,0,2,2,20202020202,1,20202020202,5,2,1,2395993922253,0,1,1,20202020202,7,3,1,2385892912152] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5682205257481,0,1,7,-13185249381316,23,4,1,2375791902051,0,1,7,40404040404,31,5,1,5672104247380,0,2,23,-16481561726645,15,50505050505,47,5,1,4968931485274,0,1,15,3566368861035,63,6,1,4958830475173,0,2,47,60606060606]) ++ ([31,4279642633242,95,6,1,733475792409,0,1,31,29631770729826,127,7,1,20202020202,0,2,95,4992916405449,63,34570399184797,143,5,1,5672104247380,0,1,15,749357644317,159,6,1,5662003237279,0,2,143,60606060606,31,759458654418,175,6,1,4958830475173,0,2,143,4279642633242,47,60606060606] ++ ([191,7,1,4948729465072,0,3,175,70707070707,159,4992916405449,63,70707070707,223,7,1,723374782308,0,2,159,34570399184797,95,769559664519,255,8,1,10101010101,0,3,223,5706190177656,191,39509027639768,127,80808080808,431,7,1,4948729465072,0,1,175,70707070707,447,8,1,4938628454971,0,2] ++ [431,80808080808,191,80808080808,511,9,1,0,0,2,447,44447656094739,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511],22,511,-20034039706720,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2416195942455,0,18415852681357,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨1,2406094932354,0,18405751671256,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,2406094932354,0,18405751671256,[(0, 10101010101)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨3,2395993922253,0,18385549651054,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2395993922253,0,18385549651054,[(1, 20202020202)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2385892912152,0,18355246620751,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5682205257481,0,34846909357497,[(7, -13185249381316)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2375791902051,0,18314842580347,[(7, 40404040404)],[23,31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5672104247380,0,34796404306992,[(23, -16481561726645),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4968931485274,0,34802722417120,[(15, 3566368861035)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4958830475173,0,34742116356514,[(47, 60606060606),(31, 4279642633242)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,733475792409,0,5164633577166,[(31, 29631770729826)],[95,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,20202020202,0,171717171717,[(95, 4992916405449),(63, 34570399184797)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,5672104247380,0,40428104513968,[(15, 749357644317)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5662003237279,0,40367498453362,[(143, 60606060606),(31, 759458654418)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4958830475173,0,39670643801384,[(143, 4279642633242),(47, 60606060606)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4948729465072,0,39599936730677,[(175, 70707070707),(159, 4992916405449),(63, 70707070707)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,723374782308,0,5797099268565,[(159, 34570399184797),(95, 769559664519)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,10101010101,0,90909090909,[(223, 5706190177656),(191, 39509027639768),(127, 80808080808)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4948729465072,0,44528464175547,[(175, 70707070707)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4938628454971,0,44447656094739,[(431, 80808080808),(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 44447656094739),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(21, 84, 826906888954044),(20, 30, -869666296990440),(19, 6, -172559930142738),(18, 54, 358234412193228),(17, 15, -16084446867450),(16, 24, -699530609271942),(15, 6, -172984172566980),(14, 9, -301057713968853),(13, 3, -97227976149339),(12, 15, 38827831101228),(11, 6, -30777683548884),(10, 9, -271485576445755),(9, 3, -88776942499185),(8, 6, -208568307927840),(7, 3, -59799088817130),(6, 3, -99476049082290),(5, 3, -59920300938342),(4, 1, -20003736676417),(3, 2, -40007473352834),(2, 1, -20023938696619),(1, 1, -20023938696619),(0, 1, -20034039706720)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10373

namespace NOTTKernel.R10373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10373

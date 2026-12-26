import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048675251421,[],[[36973229383230000,7,6,7],[31559501779720000,7,7,8],[314672688370500000,6,8],[54083612690000000,1,0],[54083612690000000,1,1],[54083612690000000,1,2],[54083612690000000,1,3],[54083612690000000,1,4],[54083612690000000,1,5],[54083612690000000,1,6],[54083612690000000,1,7],[54083612690000000,1,8]]⟩
def wire : List Int := (([9,7,-30956092687313,30,0,0,0,3195402135123,0,0,1,1,0,3189993773854,0,1,0,5408361269,2,1,0,3189993773854,0,1,0,5408361269,3,2,1,3184585412585,0,2,2,10816722538,1,10816722538,5,2,1,4261642429505,0,1,1,-2143297311302,7,3,1,4256234068236] ++ ([0,2,5,16225083807,3,-3214945966953,15,4,1,5169795323288,0,1,7,-3654245020208,23,4,1,4250825706967,0,1,7,21633445076,31,5,1,5164386962019,0,2,23,-4567806275260,15,27041806345,47,5,1,5164386962019,0,1,15,27041806345,63,6,1,5158978600750,0,2,47,32450167614] ++ [31,32450167614,127,7,1,537277684838,0,1,63,32351906411384,143,5,1,4921348305636,0,1,15,1242235088260,159,6,1,4915939944367,0,2,143,32450167614,31,1490682105912,175,6,1,4915939944367,0,2,143,32450167614,47,1490682105912,191,7,1,4910531583098,0,3,175,37858528883,159,37858528883])) ++ (([63,1739129123564,255,8,1,288830667186,0,2,191,36973607327296,127,1987576141216,261,3,1,3972811762319,0,1,5,866492001558,263,4,1,3967403401050,0,2,261,21633445076,7,1155322668744,271,5,1,4880964656102,0,2,263,-4567806275260,15,1444153335930,279,5,1,3961995039781,0,2,263,27041806345] ++ [23,1444153335930,287,6,1,4875556294833,0,3,279,-5481367530312,271,32450167614,31,1732984003116,303,6,1,4875556294833,0,2,271,32450167614,47,1732984003116,319,7,1,4870147933564,0,3,303,37858528883,287,37858528883,63,2021814670302,383,8,1,248447017652,0,2,319,36973607327296,127,2310645337488,399,6]) ++ ([1,4632517638450,0,2,271,1490682105912,143,1732984003116,415,7,1,4627109277181,0,3,399,37858528883,287,1739129123564,159,2021814670302,431,7,1,4627109277181,0,3,399,37858528883,303,1739129123564,175,2021814670302,447,8,1,4621700915912,0,4,431,43266890152,415,43266890152,319,1987576141216,191,2310645337488,511,9] ++ [1,0,0,3,447,41595308243208,383,2236023158868,255,2599476004674])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,261,263,271,279,287,303,319,383,399,415,431,447,511],30,511,-30956092687313,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3195402135123,0,29186131362024,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,261,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend [⟨1,3189993773854,0,29180723000755,[(0, 5408361269)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,261,263,271,279,287,303,319,383,399,415,431,447,511]⟩] [⟨2,3189993773854,0,29180723000755,[(0, 5408361269)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3184585412585,0,29169906278217,[(2, 10816722538),(1, 10816722538)],[3,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4261642429505,0,32401077328977,[(1, -2143297311302)],[5,7,15,23,31,47,63,127,143,159,175,191,255,261,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4256234068236,0,32384852245170,[(5, 16225083807),(3, -3214945966953)],[7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5169795323288,0,36958066881699,[(7, -3654245020208)],[15,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4250825706967,0,32363218800094,[(7, 21633445076)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5164386962019,0,36931025075354,[(23, -4567806275260),(15, 27041806345)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5164386962019,0,36931025075354,[(15, 27041806345)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5158978600750,0,36898574907740,[(47, 32450167614),(31, 32450167614)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,537277684838,0,4546668496356,[(63, 32351906411384)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4921348305636,0,39643392028467,[(15, 1242235088260)],[143,159,175,191,255,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4915939944367,0,39610941860853,[(143, 32450167614),(31, 1490682105912)],[159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4915939944367,0,39610941860853,[(143, 32450167614),(47, 1490682105912)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4910531583098,0,39573083331970,[(175, 37858528883),(159, 37858528883),(63, 1739129123564)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,288830667186,0,2599476004674,[(191, 36973607327296),(127, 1987576141216)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3972811762319,0,33814796736156,[(5, 866492001558)],[261,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3967403401050,0,33793163291080,[(261, 21633445076),(7, 1155322668744)],[263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4880964656102,0,39279939182661,[(263, -4567806275260),(15, 1444153335930)],[271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3961995039781,0,33766121484735,[(263, 27041806345),(23, 1444153335930)],[279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4875556294833,0,39247489015047,[(279, -5481367530312),(271, 32450167614),(31, 1732984003116)],[287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4875556294833,0,39247489015047,[(271, 32450167614),(47, 1732984003116)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4870147933564,0,39209630486164,[(303, 37858528883),(287, 37858528883),(63, 2021814670302)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,248447017652,0,2236023158868,[(319, 36973607327296),(127, 2310645337488)],[383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,4632517638450,0,41676433662243,[(271, 1490682105912),(143, 1732984003116)],[399,415,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4627109277181,0,41638575133360,[(399, 37858528883),(287, 1739129123564),(159, 2021814670302)],[415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4627109277181,0,41638575133360,[(399, 37858528883),(303, 1739129123564),(175, 2021814670302)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4621700915912,0,41595308243208,[(431, 43266890152),(415, 43266890152),(319, 1987576141216),(191, 2310645337488)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 41595308243208),(383, 2236023158868),(255, 2599476004674)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,261,263,271,279,287,303,319,383,399,415,431,447]⟩
def initial : Sparse.Cells := [(29, 209, 1088599106314522),(28, 128, -4412608898946145),(27, 26, -899087133806992),(26, 39, -1361389905320560),(25, 10, -349405842466837),(24, 48, -7001677947727),(23, 39, -1421663492103544),(22, 10, -363259045880668),(21, 20, -738464696773509),(20, 7, -227009128004996),(19, 7, -256416155727268),(18, 4, -130127271878937),(17, 1, -32227489635788),(16, 33, -9101591702136),(15, 24, -866251673182065),(14, 6, -216323010005769),(13, 9, -326876865873042),(12, 3, -108623413490301),(11, 9, -48104679646119),(10, 9, -339271837348575),(9, 3, -112268993336046),(8, 6, -227294895521055),(7, 3, -101322483359229),(6, 3, -112350118755081),(5, 3, -101387383694457),(4, 1, -33093981637346),(3, 2, -61879735207012),(2, 1, -30950684326044),(1, 1, -30950684326044),(0, 1, -30956092687313)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10443

namespace NOTTKernel.R10443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10443

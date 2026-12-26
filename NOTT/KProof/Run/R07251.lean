import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046385401401,[],[[200470487329400000,4,6,7],[39976475633530000,7,7,8],[199882378167650000000,26,8,20,177],[51539334890000000,1,0],[51539334890000000,1,1],[51539334890000000,1,2],[51539334890000000,1,3],[51539334890000000,1,4],[51539334890000000,1,5],[51539334890000000,1,6],[51539334890000000,1,7],[51539334890000000,1,8]]⟩
def wire : List Int := (([9,1,-32730036100230,29,0,0,0,4044032964752,0,0,1,1,1,4038879031263,0,1,0,5153933489,2,1,1,4038879031263,0,1,0,5153933489,3,2,1,4033725097774,0,2,2,10307866978,1,10307866978,5,2,1,4033725097774,0,1,1,10307866978,7,3,1,5022186466157] ++ ([0,2,5,-2965384105149,3,-2965384105149,11,3,1,4028571164285,0,1,3,15461800467,15,4,1,5017032532668,0,2,11,-3953845473532,7,20615733956,21,3,1,4028571164285,0,1,5,15461800467,23,4,1,5017032532668,0,2,21,-3953845473532,7,20615733956,31,5,1,5157821113955,0,2] ++ [23,-703942906435,15,-703942906435,47,5,1,5157821113955,0,1,15,-703942906435,63,6,1,5298609695242,0,2,47,-844731487722,31,-844731487722,95,6,1,3002019792397,0,1,31,12934807929348,127,7,1,3142808373684,0,2,95,-985520069009,63,15090609250906,175,6,1,2020166673760,0,1,47,18825926641170])) ++ ([191,7,1,2160955255047,0,2,175,-985520069009,63,21963581081365,255,8,1,5153933489,0,2,191,17246410572464,127,25101235521560,263,4,1,5017032532668,0,1,7,20615733956,271,5,1,5011878599179,0,2,263,25769667445,15,25769667445,279,5,1,5011878599179,0,2,263,25769667445,23,25769667445] ++ ([287,6,1,5152667180466,0,3,279,-844731487722,271,-844731487722,31,30923600934,303,6,1,5152667180466,0,2,271,-844731487722,47,30923600934,319,7,1,5293455761753,0,3,303,-985520069009,287,-985520069009,63,36077534423,351,7,1,2996865858908,0,2,287,15090609250906,95,36077534423,383,8,1,3137654440195] ++ [0,3,351,-1126308650296,319,17246410572464,127,41231467912,431,7,1,2015012740271,0,2,303,21963581081365,175,36077534423,447,8,1,2155801321558,0,3,431,-1126308650296,319,25101235521560,191,41231467912,511,9,1,0,0,3,447,19402211894022,383,28238889961755,255,46385401401])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511],29,511,-32730036100230,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4044032964752,0,30506337766993,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4038879031263,0,30501183833504,[(0, 5153933489)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,4038879031263,0,30501183833504,[(0, 5153933489)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4033725097774,0,30490875966526,[(2, 10307866978),(1, 10307866978)],[3,7,11,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4033725097774,0,31484491268398,[(1, 10307866978)],[5,7,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5022186466157,0,34449875373547,[(5, -2965384105149),(3, -2965384105149)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4028571164285,0,30475414166059,[(3, 15461800467)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5017032532668,0,34429259639591,[(11, -3953845473532),(7, 20615733956)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4028571164285,0,32439120403333,[(5, 15461800467)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5017032532668,0,36392965876865,[(21, -3953845473532),(7, 20615733956)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5157821113955,0,37096908783300,[(23, -703942906435),(15, -703942906435)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5157821113955,0,35133202546026,[(15, -703942906435)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5298609695242,0,39256377055230,[(47, -844731487722),(31, -844731487722)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3002019792397,0,24162100853952,[(31, 12934807929348)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,3142808373684,0,25147620922961,[(95, -985520069009),(63, 15090609250906)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2020166673760,0,16307275904856,[(47, 18825926641170)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2160955255047,0,17292795973865,[(175, -985520069009),(63, 21963581081365)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,5153933489,0,46385401401,[(191, 17246410572464),(127, 25101235521560)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5017032532668,0,39420522504814,[(7, 20615733956)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5011878599179,0,39394752837369,[(263, 25769667445),(15, 25769667445)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5011878599179,0,41358459074643,[(263, 25769667445),(23, 25769667445)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5152667180466,0,42203190562365,[(279, -844731487722),(271, -844731487722),(31, 30923600934)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5152667180466,0,40239484325091,[(271, -844731487722),(47, 30923600934)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5293455761753,0,44503447415582,[(303, -985520069009),(287, -985520069009),(63, 36077534423)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,2996865858908,0,27112581311459,[(287, 15090609250906),(95, 36077534423)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3137654440195,0,28238889961755,[(351, -1126308650296),(319, 17246410572464),(127, 41231467912)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,2015012740271,0,18275903243726,[(303, 21963581081365),(175, 36077534423)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2155801321558,0,19402211894022,[(431, -1126308650296),(319, 25101235521560),(191, 41231467912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 19402211894022),(383, 28238889961755),(255, 46385401401)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(28, 237, 1187558848828977),(27, 88, -1253178439181622),(26, 18, -281429790574626),(25, 107, -2344866572123592),(24, 33, -731465341874292),(23, 51, -1919429696479830),(22, 13, -477462707019637),(21, 24, -880127516967840),(20, 7, -250428626326449),(19, 8, -287055814631832),(18, 3, -106978028012868),(17, 42, 54699800693628),(16, 19, -312991805911726),(15, 5, -89674025284849),(14, 23, -537318611267342),(13, 9, -213837144738003),(12, 14, -525880315420942),(11, 5, -183803658490699),(10, 9, -330250416102135),(9, 4, -143630985985696),(8, 1, -32699112499296),(7, 5, -180283943958524),(6, 2, -65398224998592),(5, 3, -107039875214736),(4, 1, -32714574299763),(3, 2, -65429148599526),(2, 1, -32724882166741),(1, 1, -32724882166741),(0, 1, -32730036100230)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07251

namespace NOTTKernel.R07251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07251

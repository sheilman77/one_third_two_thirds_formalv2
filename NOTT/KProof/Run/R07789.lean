import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044197101287,[],[[197380932205900000,4,6,7],[40130953389700000,7,7,8],[40130953389700000000,25,8,100,943],[49107890320000000,1,0],[49107890320000000,1,1],[49107890320000000,1,2],[49107890320000000,1,3],[49107890320000000,1,4],[49107890320000000,1,5],[49107890320000000,1,6],[49107890320000000,1,7],[49107890320000000,1,8]]⟩
def wire : List Int := (([9,1,-34348149944982,28,0,0,0,4057292440256,0,0,1,1,1,4052381651224,0,1,0,4910789032,2,1,1,4052381651224,0,1,0,4910789032,3,2,1,5044925708693,0,2,2,-1985088114938,1,-1985088114938,5,2,1,4047470862192,0,1,1,9821578064,7,3,1,5040014919661] ++ ([0,2,5,-2977632172407,3,14732367096,15,4,1,5035104130629,0,1,7,19643156128,23,4,1,5035104130629,0,1,7,19643156128,31,5,1,5173886660243,0,2,23,-693912648070,15,-693912648070,47,5,1,5173886660243,0,1,15,-693912648070,63,6,1,5312669189857,0,2,47,-832695177684] ++ [31,-832695177684,95,6,1,3051473230507,0,1,31,12734480578416,127,7,1,3190255760121,0,2,95,-971477707298,63,14856894008152,175,6,1,1988541689154,0,1,47,19112069826534,191,7,1,2127324218768,0,2,175,-971477707298,63,22297414797623,255,8,1,4910789032,0,2,191,16979307437888,127,25482759768712])) ++ ([259,3,1,5040014919661,0,1,3,14732367096,263,4,1,5035104130629,0,2,259,19643156128,7,19643156128,271,5,1,5030193341597,0,2,263,24553945160,15,24553945160,279,5,1,5030193341597,0,2,263,24553945160,23,24553945160,287,6,1,5168975871211,0,3,279,-832695177684,271,-832695177684] ++ ([31,29464734192,303,6,1,5168975871211,0,2,271,-832695177684,47,29464734192,319,7,1,5307758400825,0,3,303,-971477707298,287,-971477707298,63,34375523224,351,7,1,3046562441475,0,2,287,14856894008152,95,34375523224,383,8,1,3185344971089,0,3,351,-1110260236912,319,16979307437888,127,39286312256,431,7] ++ [1,1983630900122,0,2,303,22297414797623,175,34375523224,447,8,1,2122413429736,0,3,431,-1110260236912,319,25482759768712,191,39286312256,511,9,1,0,0,3,447,19101720867624,383,28668104739801,255,44197101288])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511],28,511,-34348149944982,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4057292440256,0,31526927361159,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4052381651224,0,31522016572127,[(0, 4910789032)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,4052381651224,0,32519471418628,[(0, 4910789032)],[2,3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,5044925708693,0,34504559533566,[(2, -1985088114938),(1, -1985088114938)],[3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4047470862192,0,31512194994063,[(1, 9821578064)],[5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5040014919661,0,34489827166470,[(5, -2977632172407),(3, 14732367096)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5035104130629,0,34470184010342,[(7, 19643156128)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5035104130629,0,36596047093048,[(7, 19643156128)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5173886660243,0,37289959741118,[(23, -693912648070),(15, -693912648070)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5173886660243,0,35164096658412,[(15, -693912648070)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5312669189857,0,39320919336799,[(47, -832695177684),(31, -832695177684)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3051473230507,0,24555479162702,[(31, 12734480578416)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3190255760121,0,25526956870000,[(95, -971477707298),(63, 14856894008152)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1988541689154,0,16052026831878,[(47, 19112069826534)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2127324218768,0,17023504539176,[(175, -971477707298),(63, 22297414797623)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,4910789032,0,44197101288,[(191, 16979307437888),(127, 25482759768712)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,5040014919661,0,39500377351939,[(3, 14732367096)],[259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5035104130629,0,39480734195811,[(259, 19643156128),(7, 19643156128)],[263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5030193341597,0,39456180250651,[(263, 24553945160),(15, 24553945160)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5030193341597,0,41582043333357,[(263, 24553945160),(23, 24553945160)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5168975871211,0,42414738511041,[(279, -832695177684),(271, -832695177684),(31, 29464734192)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5168975871211,0,40288875428335,[(271, -832695177684),(47, 29464734192)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5307758400825,0,44584480636336,[(303, -971477707298),(287, -971477707298),(63, 34375523224)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3046562441475,0,27557844502889,[(287, 14856894008152),(95, 34375523224)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3185344971089,0,28668104739801,[(351, -1110260236912),(319, 16979307437888),(127, 39286312256)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,1983630900122,0,17991460630712,[(303, 22297414797623),(175, 34375523224)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2122413429736,0,19101720867624,[(431, -1110260236912),(319, 25482759768712),(191, 39286312256)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 19101720867624),(383, 28668104739801),(255, 44197101288)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(27, 180, 858110429785280),(26, 68, -972150400486636),(25, 14, -219934456576209),(24, 85, -1929382126464465),(23, 28, -641825906009488),(22, 42, -1607179707428982),(21, 11, -410684307365633),(20, 22, -821368614731266),(19, 8, -292150092113034),(18, 8, -292150092113034),(17, 5, -182467213584821),(16, 2, -72627189807584),(15, 27, 22743713120088),(14, 12, -200239939197653),(13, 3, -54624838554101),(12, 15, -363009433467595),(11, 6, -147515212596910),(10, 9, -343377400700265),(9, 3, -111961048033703),(8, 6, -223922096067406),(7, 3, -109879310089493),(6, 3, -109879310089493),(5, 3, -109938239557877),(4, 1, -34333417577886),(3, 2, -72656654541776),(2, 1, -34343239155950),(1, 1, -34343239155950),(0, 1, -34348149944982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07789

namespace NOTTKernel.R07789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07789

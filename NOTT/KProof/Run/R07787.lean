import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039117884795,[],[[185452288254500000,4,6,7],[42420135317310000,7,7,8],[390346358572300000,6,8],[43464316440000000,1,0],[43464316440000000,1,1],[43464316440000000,1,2],[43464316440000000,1,3],[43464316440000000,1,4],[43464316440000000,1,5],[43464316440000000,1,6],[43464316440000000,1,7],[43464316440000000,1,8]]⟩
def wire : List Int := (([9,3,-38083081558604,30,0,0,0,3942581470517,0,0,1,1,1,5355609615657,0,1,0,-1413028145140,2,1,1,3938235038873,0,1,0,4346431644,3,2,1,5351263184013,0,2,2,-2826056290280,1,8692863288,5,2,1,5351263184013,0,1,1,8692863288,7,3,1,5346916752369] ++ ([0,2,5,13039294932,3,13039294932,15,4,1,5342570320725,0,1,7,17385726576,23,4,1,5342570320725,0,1,7,17385726576,31,5,1,5473233154931,0,2,23,-653314171030,15,-653314171030,47,5,1,5473233154931,0,1,15,-653314171030,63,6,1,5603895989137,0,2,47,-783977005236] ++ [31,-783977005236,95,6,1,3479354574893,0,1,31,11963271480228,127,7,1,3610017409099,0,2,95,-914639839442,63,13957150060266,175,6,1,1892034344940,0,1,47,21487192859946,191,7,1,2022697179146,0,2,175,-914639839442,63,25068391669937,255,8,1,28818599108,0,2,191,15951028640304,127,28649590479928])) ++ (([257,2,1,5326791016549,0,1,1,57637198216,259,3,1,5322444584905,0,2,257,13039294932,3,86455797324,261,3,1,5322444584905,0,2,257,13039294932,5,86455797324,263,4,1,5318098153261,0,3,261,17385726576,259,17385726576,7,115274396432,271,5,1,5313751721617,0,2,263,21732158220] ++ [15,144092995540,279,5,1,5313751721617,0,2,263,21732158220,23,144092995540,287,6,1,5444414555823,0,3,279,-783977005236,271,-783977005236,31,172911594648,303,6,1,5444414555823,0,2,271,-783977005236,47,172911594648,319,7,1,5575077390029,0,3,303,-914639839442,287,-914639839442,63,201730193756,351,7]) ++ ([1,3450535975785,0,2,287,13957150060266,95,201730193756,383,8,1,3581198809991,0,3,351,-1045302673648,319,15951028640304,127,230548792864,431,7,1,1863215745832,0,2,303,25068391669937,175,201730193756,447,8,1,1993878580038,0,3,431,-1045302673648,319,28649590479928,191,230548792864,511,9,1,0,0,3] ++ [447,17944907220342,383,32230789289919,255,259367391972])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,257,259,261,263,271,279,287,303,319,351,383,431,447,511],30,511,-38083081558604,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3942581470517,0,33338350044622,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,257,259,261,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,5355609615657,0,36168752766546,[(0, -1413028145140)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,257,259,261,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,3938235038873,0,33334003612978,[(0, 4346431644)],[2,3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5351263184013,0,36160059903258,[(2, -2826056290280),(1, 8692863288)],[3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5351263184013,0,36160059903258,[(1, 8692863288)],[5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5346916752369,0,36147020608326,[(5, 13039294932),(3, 13039294932)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5342570320725,0,36129634881750,[(7, 17385726576)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5342570320725,0,39304275341656,[(7, 17385726576)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5473233154931,0,39957589512686,[(23, -653314171030),(15, -653314171030)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5473233154931,0,36782949052780,[(15, -653314171030)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5603895989137,0,41278787702213,[(47, -783977005236),(31, -783977005236)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,3479354574893,0,27994318032458,[(31, 11963271480228)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3610017409099,0,28908957871900,[(95, -914639839442),(63, 13957150060266)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1892034344940,0,15295756192834,[(47, 21487192859946)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2022697179146,0,16210396032276,[(175, -914639839442),(63, 25068391669937)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,28818599108,0,259367391972,[(191, 15951028640304),(127, 28649590479928)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,5326791016549,0,41236176391123,[(1, 57637198216)],[257,259,261,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5322444584905,0,41223137096191,[(257, 13039294932),(3, 86455797324)],[259,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,5322444584905,0,41223137096191,[(257, 13039294932),(5, 86455797324)],[261,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5318098153261,0,41205751369615,[(261, 17385726576),(259, 17385726576),(7, 115274396432)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5313751721617,0,41184019211395,[(263, 21732158220),(15, 144092995540)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5313751721617,0,44358659671301,[(263, 21732158220),(23, 144092995540)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5444414555823,0,45142636676537,[(279, -783977005236),(271, -783977005236),(31, 172911594648)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5444414555823,0,41967996216631,[(271, -783977005236),(47, 172911594648)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5575077390029,0,46594497700270,[(303, -914639839442),(287, -914639839442),(63, 201730193756)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,3450535975785,0,31185486616271,[(287, 13957150060266),(95, 201730193756)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3581198809991,0,32230789289919,[(351, -1045302673648),(319, 15951028640304),(127, 230548792864)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,1863215745832,0,16899604546694,[(303, 25068391669937),(175, 201730193756)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1993878580038,0,17944907220342,[(431, -1045302673648),(319, 28649590479928),(191, 230548792864)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 17944907220342),(383, 32230789289919),(255, 259367391972)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,257,259,261,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(29, 207, 847702853344690),(28, 80, -1142871829291583),(27, 17, -272638438126664),(26, 100, -2665649049912144),(25, 34, -913535169602424),(24, 51, -2109643166560548),(23, 14, -566914398120170),(22, 28, -1133828796240340),(21, 11, -437061093299800),(20, 11, -437061093299800),(19, 8, -317878879518552),(18, 2, -78826394253728),(17, 3, -119644729873644),(16, 1, -39438472505528),(15, 27, -9450693654087),(14, 12, -206715779143051),(13, 3, -57286713966880),(12, 15, -423891115393604),(11, 6, -171716956212068),(10, 9, -372300670687278),(9, 3, -121748292546718),(8, 6, -243496585093436),(7, 3, -119788350033628),(6, 3, -119788350033628),(5, 3, -119840507213356),(4, 1, -39487416840456),(3, 2, -80392208257696),(2, 1, -38078735126960),(1, 1, -39496109703744),(0, 1, -38083081558604)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,3,[1,2]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07787

namespace NOTTKernel.R07787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07787

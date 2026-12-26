import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060212442006,[],[[39501995847590000,7,6,7],[31604125008070000,7,7,8],[288938791443400000,6,8],[66902713340000000,1,0],[66902713340000000,1,1],[66902713340000000,1,2],[66902713340000000,1,3],[66902713340000000,1,4],[66902713340000000,1,5],[66902713340000000,1,6],[66902713340000000,1,7],[66902713340000000,1,8]]⟩
def wire : List Int := (([9,3,-26928288034196,26,0,0,0,2949600356438,0,0,1,1,1,3997143688222,0,1,0,-1047543331784,2,1,1,2942910085104,0,1,0,6690271334,3,2,1,3990453416888,0,2,2,-2095086663568,1,13380542668,5,2,1,3990453416888,0,1,1,13380542668,7,3,1,3983763145554] ++ ([0,2,5,20070814002,3,20070814002,15,4,1,3977072874220,0,1,7,26761085336,23,4,1,3977072874220,0,1,7,26761085336,31,5,1,3970382602886,0,2,23,33451356670,15,33451356670,47,5,1,3970382602886,0,1,15,33451356670,63,6,1,4945514438344,0,2,47,-5850791012748] ++ [31,-5850791012748,127,7,1,6802475460,0,1,63,34570983740188,191,7,1,4943090723887,0,1,63,16966001199,255,8,1,4378761003,0,2,191,39509695703072,127,19389715656,257,2,1,3992764927219,0,1,1,8757522006,259,3,1,3986074655885,0,2,257,20070814002,3,13136283009,261,3])) ++ ([1,3986074655885,0,2,257,20070814002,5,13136283009,263,4,1,3979384384551,0,3,261,26761085336,259,26761085336,7,17515044012,271,5,1,3972694113217,0,2,263,33451356670,15,21893805015,279,5,1,3972694113217,0,2,263,33451356670,23,21893805015,287,6,1,3966003841883,0,3,279,40141628004] ++ ([271,40141628004,31,26272566018,303,6,1,3966003841883,0,2,271,40141628004,47,26272566018,319,7,1,4941135677341,0,3,303,-6825922848206,287,-6825922848206,63,30651327021,383,8,1,2423714457,0,2,319,39509695703072,127,35030088024,447,8,1,4938711962884,0,2,319,19389715656,191,35030088024,511,9] ++ [1,0,0,3,447,44448407665956,383,21813430113,255,39408849027])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,257,259,261,263,271,279,287,303,319,383,447,511],26,511,-26928288034196,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2949600356438,0,26768923109351,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,257,259,261,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3997143688222,0,28870700044253,[(0, -1047543331784)],[1,3,5,7,15,23,31,47,63,127,191,255,257,259,261,263,271,279,287,303,319,383,447,511]⟩] [⟨2,2942910085104,0,26762232838017,[(0, 6690271334)],[2,3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,3990453416888,0,28857319501585,[(2, -2095086663568),(1, 13380542668)],[3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3990453416888,0,28857319501585,[(1, 13380542668)],[5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3983763145554,0,28837248687583,[(5, 20070814002),(3, 20070814002)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3977072874220,0,28810487602247,[(7, 26761085336)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3977072874220,0,28810487602247,[(7, 26761085336)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3970382602886,0,28777036245577,[(23, 33451356670),(15, 33451356670)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,3970382602886,0,28777036245577,[(15, 33451356670)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4945514438344,0,34627827258325,[(47, -5850791012748),(31, -5850791012748)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,6802475460,0,56843518137,[(63, 34570983740188)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,4943090723887,0,39549104552099,[(63, 16966001199)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,4378761003,0,39408849027,[(191, 39509695703072),(127, 19389715656)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3992764927219,0,32826011168991,[(1, 8757522006)],[257,259,261,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3986074655885,0,32805940354989,[(257, 20070814002),(3, 13136283009)],[259,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3986074655885,0,32805940354989,[(257, 20070814002),(5, 13136283009)],[261,263,271,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3979384384551,0,32779179269653,[(261, 26761085336),(259, 26761085336),(7, 17515044012)],[263,271,279,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3972694113217,0,32745727912983,[(263, 33451356670),(15, 21893805015)],[271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3972694113217,0,32745727912983,[(263, 33451356670),(23, 21893805015)],[279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,3966003841883,0,32705586284979,[(279, 40141628004),(271, 40141628004),(31, 26272566018)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3966003841883,0,32705586284979,[(271, 40141628004),(47, 26272566018)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4941135677341,0,39531509133185,[(303, -6825922848206),(287, -6825922848206),(63, 30651327021)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨23,2423714457,0,21813430113,[(319, 39509695703072),(127, 35030088024)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,4938711962884,0,44448407665956,[(319, 19389715656),(191, 35030088024)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 44448407665956),(383, 21813430113),(255, 39408849027)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,257,259,261,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(25, 138, 885663432586626),(24, 60, -2080892808925254),(23, 60, 244098956083863),(22, 51, -1775590321196895),(21, 14, -394139365161870),(20, 28, -788278730323740),(19, 11, -309959004462938),(18, 11, -309959004462938),(17, 8, -225491206356303),(16, 2, -55896317570275),(15, 3, -84899865713696),(14, 1, -27967073843974),(13, 18, 53534660381391),(12, 9, -306606634019031),(11, 9, 4379525631870),(10, 9, -306759328029822),(9, 3, -84700736305030),(8, 6, -169401472610060),(7, 3, -84801090375040),(6, 3, -84801090375040),(5, 3, -84881373631048),(4, 1, -27962450823312),(3, 2, -56979135249742),(2, 1, -26921597762862),(1, 1, -27975831365980),(0, 1, -26928288034196)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07839

namespace NOTTKernel.R07839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07839

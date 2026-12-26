import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,34],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10096700181438,[],[[32809479095250000,7,4,5],[2500000000000000000000,5,5,6],[928878691903000,12,2,5],[790173398572000,12,3,5],[125000000000000000000,25,6,20,157],[138143116340000000,1,0],[138143116340000000,1,1],[138143116340000000,1,2],[138143116340000000,1,3],[138143116340000000,1,4],[138143116340000000,1,5],[138143116340000000,1,6]]⟩
def wire : List Int := (([7,4,-15877094453006,32,0,0,0,2596700181437,0,0,1,1,1,2582885869803,0,1,0,13814311634,2,1,1,5898365472716,0,1,0,-3301665291279,3,2,1,5884551161082,0,2,2,27628623268,1,-6603330582558,5,2,1,1640192866266,0,1,1,1885386007074,7,3,1,4941858157545] ++ ([0,2,5,-9904995873837,3,2828079010611,9,2,1,1778898159597,0,1,1,1607975420412,11,3,1,5080563450876,0,2,9,-9904995873837,3,2411963130618,13,3,1,836205156060,0,2,9,2828079010611,5,2411963130618,15,4,1,4137870447339,0,3,13,-13206661165116,11,3770772014148,7,3215950840824,19,3] ++ [1,1774309337011,0,1,3,12330725472213,23,4,1,831616333474,0,2,19,3770772014148,7,16440967296284,27,4,1,970321626805,0,2,19,3215950840824,11,16440967296284,31,5,1,27628623268,0,3,27,4713465017685,23,4019938551030,15,20551209120355,34,2,1,5884551161082,0,1,2,27628623268,35,3])) ++ (([1,5870736849448,0,2,34,41442934902,3,41442934902,39,4,1,4928043845911,0,2,35,3770772014148,7,55257246536,43,4,1,5066749139242,0,2,35,3215950840824,11,55257246536,47,5,1,4124056135705,0,3,43,4713465017685,39,4019938551030,15,69071558170,51,4,1,1760495025377,0,2,35,16440967296284] ++ [19,55257246536,55,5,1,817802021840,0,3,51,4713465017685,39,20551209120355,23,69071558170,59,5,1,956507315171,0,3,51,4019938551030,43,20551209120355,27,69071558170,63,6,1,13814311634,0,4,59,5656158021222,55,4823926261236,47,24661450944426,31,82885869804,98,3,1,5870736849448,0,1,34,41442934902]) ++ ([99,4,1,5856922537814,0,2,98,55257246536,35,55257246536,103,5,1,4914229534277,0,2,99,4713465017685,39,69071558170,107,5,1,5052934827608,0,2,99,4019938551030,43,69071558170,111,6,1,4110241824071,0,3,107,5656158021222,103,4823926261236,47,82885869804,115,5,1,1746680713743,0,2] ++ [99,20551209120355,51,69071558170,119,6,1,803987710206,0,3,115,5656158021222,103,24661450944426,55,82885869804,123,6,1,942693003537,0,3,115,4823926261236,107,24661450944426,59,82885869804,127,7,1,0,0,4,123,6598851024759,119,5627913971442,111,28771692768497,63,96700181438])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127],32,127,-15877094453006,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2596700181437,0,11835297455807,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2582885869803,0,11821483144173,[(0, 13814311634)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,5898365472716,0,20328650711901,[(0, -3301665291279)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5884551161082,0,20301022088633,[(2, 27628623268),(1, -6603330582558)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1640192866266,0,9936097137099,[(1, 1885386007074)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4941858157545,0,20640491898556,[(5, -9904995873837),(3, 2828079010611)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1778898159597,0,10352213017092,[(1, 1607975420412)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5080563450876,0,21334018365211,[(9, -9904995873837),(3, 2411963130618)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,836205156060,0,7524134006481,[(9, 2828079010611),(5, 2411963130618)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4137870447339,0,20730795171597,[(13, -13206661165116),(11, 3770772014148),(7, 3215950840824)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1774309337011,0,7970296616420,[(3, 12330725472213)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,831616333474,0,4199524602272,[(19, 3770772014148),(7, 16440967296284)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,970321626805,0,4893051068927,[(19, 3215950840824),(11, 16440967296284)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,27628623268,0,179586051242,[(27, 4713465017685),(23, 4019938551030),(15, 20551209120355)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5884551161082,0,26116501691545,[(2, 27628623268)],[34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩] [⟨15,5870736849448,0,26075058756643,[(34, 41442934902),(3, 41442934902)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4928043845911,0,25471835563029,[(35, 3770772014148),(7, 55257246536)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,5066749139242,0,26304067323015,[(35, 3215950840824),(11, 55257246536)],[43,47,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4124056135705,0,24758151125864,[(43, 4713465017685),(39, 4019938551030),(15, 69071558170)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,1760495025377,0,9634091460359,[(35, 16440967296284),(19, 55257246536)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,817802021840,0,4920626442674,[(51, 4713465017685),(39, 20551209120355),(23, 69071558170)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,956507315171,0,5752858202660,[(51, 4019938551030),(43, 20551209120355),(27, 69071558170)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,13814311634,0,96700181438,[(59, 5656158021222),(55, 4823926261236),(47, 24661450944426),(31, 82885869804)],[63,127]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨23,5870736849448,0,31890538359555,[(34, 41442934902)],[98,99,103,107,111,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5856922537814,0,31835281113019,[(98, 55257246536),(35, 55257246536)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4914229534277,0,30289364915868,[(99, 4713465017685),(39, 69071558170)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,5052934827608,0,31260301969185,[(99, 4019938551030),(43, 69071558170)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,4110241824071,0,28771692768497,[(107, 5656158021222),(103, 4823926261236),(47, 82885869804)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1746680713743,0,11284071992664,[(99, 20551209120355),(51, 69071558170)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,803987710206,0,5627913971442,[(115, 5656158021222),(103, 24661450944426),(55, 82885869804)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,942693003537,0,6598851024759,[(115, 4823926261236),(107, 24661450944426),(59, 82885869804)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,0,0,0,[(123, 6598851024759),(119, 5627913971442),(111, 28771692768497),(63, 96700181438)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(31, 180, 1532198997228609),(30, 35, 73025783059719),(29, 35, 94525103526024),(28, 9, -25150427768814),(27, 40, -554729212718465),(26, 10, -174824055885775),(25, 10, -169275844152535),(24, 4, -79533203361229),(23, 1, -19109688186115),(22, 70, 333803825053756),(21, 16, -18355752997940),(20, 16, -9894730104749),(19, 5, -28167418679855),(18, 20, -317087872900815),(17, 6, -111785036077686),(16, 6, -109010930211066),(15, 3, -60644544161258),(14, 1, -19151131121017),(13, 18, 16739867992940),(12, 5, -22155603508529),(11, 5, -19936318815233),(10, 2, -16956290900521),(9, 8, -149244900489713),(8, 2, -22993156714029),(7, 3, -60954116178508),(6, 1, -14255304720960),(5, 3, -59844473831860),(4, 1, -13977894134298),(3, 2, -41617741844947),(2, 1, -19178759744285),(1, 1, -15863280141372),(0, 1, -15877094453006)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨98,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00585

namespace NOTTKernel.R00585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,34],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00585

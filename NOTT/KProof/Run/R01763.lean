import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,55],5)
def packet : Insertion.Rows.Replay.Packet := ⟨2356200000000000,23563003334444481600,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,6,34,15,100],([[606645068376140640000000,0,3,4],[473479093094321160000000,0,4,5],[4237073769103560000000,0,6,7],[2662570172567844000000000,1,7],[1006130885816770560000000,22],[239094718898541660000000,23],[1254168055602000000000,1,0],[1254168055602000000000,1,1],[1254168055602000000000,1,2],[1254168055602000000000,1,3],[1254168055602000000000,1,4],[1254168055602000000000,1,5],[1254168055602000000000,1,6],[1,33,7,0,10061308858167705600000000000],[1,34,7,1,3353769619389235200000000000],[1,33,11,0,7172841566956249800000000000],[1,34,11,1,2390947188985416600000000000],[1,33,13,1,39747715330444783200000000000],[1,34,13,0,19873857665222391600000000000],[1,33,15,1,22513564905320827800000000000],[1,34,15,0,2814195613165103475000000000],[1,33,23,0,10061308858167705600000000000],[1,34,23,1,3353769619389235200000000000],[1,33,31,1,12452256047153122200000000000],[1,34,31,0,1132023277013920200000000000],[1,33,39,0,10061308858167705600000000000],[1,34,39,1,3353769619389235200000000000],[1,33,47,1,12452256047153122200000000000],[1,34,47,0,1132023277013920200000000000],[1,33,55,0,20122617716335411200000000000],[1,34,55,1,3353769619389235200000000000],[1,33,63,1,4781894377970833200000000000],[1,34,63,0,170781942070386900000000000],[1,33,87,0,10061308858167705600000000000],[1,34,87,1,3353769619389235200000000000],[1,33,95,1,2390947188985416600000000000],[1,34,95,0,170781942070386900000000000],[1,33,119,0,30183926574503116800000000000],[1,34,119,1,3353769619389235200000000000],[1,33,127,0,23011085007546867000000000000],[1,34,127,1,451197745246017000000000000],[1,33,183,0,20122617716335411200000000000],[1,34,183,1,3353769619389235200000000000],[1,33,191,0,15340723338364578000000000000],[1,34,191,1,451197745246017000000000000],[1,33,247,0,50306544290838528000000000000],[1,34,247,1,3353769619389235200000000000],[1,33,255,0,88658352636749973000000000000]] ++ [[1,34,255,1,886583526367499730000000000]])⟩
def wire : List Int := (([8,5,-2601257222340,24,0,0,0,113375322509,0,0,1,1,0,113322094088,0,1,0,53228421,2,1,0,113322094088,0,1,0,53228421,3,2,0,113268865667,0,2,2,106456842,1,106456842,5,2,1,113268865667,0,1,1,106456842,7,3,1,113215637246] ++ [-1423380705963,2,5,159685263,3,159685263,9,2,1,113268865667,0,1,1,106456842,11,3,1,113215637246,-1014747130543,2,9,159685263,3,159685263,13,3,1,113215637246,8434707437918,2,9,159685263,5,159685263,15,4,1,113162408825,1194378920789,3,13,212913684,11,212913684,7,212913684,23,4]) ++ ([1,113162408825,-1423380705963,1,7,2574888528556,31,5,1,113109180404,480444477130,2,23,266142105,15,266142105,39,4,1,113162408825,-1423380705963,1,7,2009715897702,47,5,1,113109180404,480444477130,2,39,266142105,15,2009769126123,55,5,1,113109180404,-1423380705963,2,39,2574941756977,23,266142105,63,6,1,113055951983] ++ ([72481937895,3,55,319370526,47,319370526,31,319370526,87,5,1,113109180404,-1423380705963,1,23,266142105,95,6,1,113055951983,72481937895,2,87,319370526,31,319370526,119,6,1,113055951983,-1423380705963,2,87,319370526,55,319370526,127,7,1,113002723562,-191493822785,3,119,372598947,95,372598947,63,372598947] ++ [183,6,1,106456842,-1423380705963,1,55,695998998910,191,7,1,53228421,-191493822785,2,183,372598947,63,809001722472,247,7,1,53228421,-1423380705963,2,183,372598947,119,791019064934,255,8,1,0,-376276855262,3,247,425827368,191,425827368,127,904021788496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255],24,255,-2601257222340,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,113375322509,0,810545346681,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨1,113322094088,0,810492118260,[(0, 53228421)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩]) (HAppend.hAppend [⟨2,113322094088,0,810492118260,[(0, 53228421)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨3,113268865667,0,810385661418,[(2, 106456842),(1, 106456842)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,113268865667,0,810385661418,[(1, 106456842)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,113215637246,-1423380705963,810225976155,[(5, 159685263),(3, 159685263)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,113268865667,0,810385661418,[(1, 106456842)],[9,11,13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,113215637246,-1014747130543,810225976155,[(9, 159685263),(3, 159685263)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,113215637246,8434707437918,810225976155,[(9, 159685263),(5, 159685263)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,113162408825,1194378920789,810013062471,[(13, 212913684),(11, 212913684),(7, 212913684)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,113162408825,-1423380705963,697063567330,[(7, 2574888528556)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,113109180404,480444477130,809746920366,[(23, 266142105),(15, 266142105)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,113162408825,-1423380705963,810013062471,[(7, 2009715897702)],[39,47,55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,113109180404,480444477130,809746920366,[(39, 266142105),(15, 2009769126123)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,113109180404,-1423380705963,696797425225,[(39, 2574941756977),(23, 266142105)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,113055951983,72481937895,809427549840,[(55, 319370526),(47, 319370526),(31, 319370526)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,113109180404,-1423380705963,791764262828,[(23, 266142105)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,113055951983,72481937895,904394387443,[(87, 319370526),(31, 319370526)],[95,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,113055951983,-1423380705963,791444892302,[(87, 319370526),(55, 319370526)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,113002723562,-191493822785,904021788496,[(119, 372598947),(95, 372598947),(63, 372598947)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨20,106456842,-1423380705963,798426315,[(55, 695998998910)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,53228421,-191493822785,425827368,[(183, 372598947),(63, 809001722472)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨22,53228421,-1423380705963,425827368,[(183, 372598947),(119, 791019064934)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,-376276855262,0,[(247, 425827368),(191, 425827368),(127, 904021788496)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(23, 100, 6039800329927),(22, 15, 1619835103650),(21, 34, 4694516102932),(20, 6, 1509519622818),(19, 51, -46400527630953),(18, 9, -7011091697256),(17, 14, -19939151137224),(16, 3, -4347491661348),(15, 28, -19469287342812),(14, 6, -2666474370642),(13, 11, -1215624683647),(12, 3, -6043807980225),(11, 11, -15596130663229),(10, 3, -4348290087663),(9, 8, -11250768138728),(8, 2, 11667539172208),(7, 3, -10847054947071),(6, 1, -2601097537077),(5, 3, -12072955673331),(4, 1, -2601097537077),(3, 2, -5202195074154),(2, 1, -2601203993919),(1, 1, -2601203993919),(0, 1, -2601257222340)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,41,[]⟩]
def batchB001 : List Choice := [⟨7,92,[1,43,44,64,75,76]⟩]
def batchB002 : List Choice := [⟨9,40,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,28,44,45,65,66,67,89,90]
def batchB003 : List Choice := [⟨11,100,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,8,[]⟩,⟨23,24,[1,2,18]⟩,⟨31,6,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,7,[1]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 9, 762924483047595239018561247646570973533163389335440690973236625542639601692589888671386802234723570606420634574406298466547381625792575450493484329444067542539972346355098047744703701998049678357035211317088046703928746633217210906326642133806011689195680397188310659169179722525269128323190807)] 7 9374369833872831576075)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 9, 762924483047595239018561247646570973533163389335440690973236625542639601692589888671386802234723570606420634574406298466547381625792575450493484329444067542539972346355098047744703701998049678357035211317088046703928746633217210906326642133806011689195680397188310659169179722525269128323190807)] 4 1091320281135)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R01763

namespace NOTTKernel.R01763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,55],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01763

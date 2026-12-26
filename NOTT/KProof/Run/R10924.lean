import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,7,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨357125260135980000000000,3573305457621192523557608820,[1,1,1,1,2,1,3,2,5,2,5,4,14],[[174001029603148867529350668000000,0,1,2],[2061341583368511982030655400000,7,1,2],[1789802270248693198102021200000,7,4,5],[44285491486789169062510575000000000,10,0],[169698000438162000000,24,5,1214711769170000,7714446721778647],[3421427101725663829121400000000,1,0],[3421427101725663829121400000000,1,1],[3421427101725663829121400000000,1,2],[3421427101725663829121400000000,1,3],[3421427101725663829121400000000,1,4],[3421427101725663829121400000000,1,5],[1,33,0,1,44285491486789169062510575000000000],[1,34,0,1,1195708270143307564687785525000000000],[1,33,1,1,44285491486789169062510575000000000],[1,34,1,0,44285491486789169062510575000000000],[1,33,3,1,44285491486789169062510575000000000],[1,34,3,0,44285491486789169062510575000000000],[1,33,5,1,44285491486789169062510575000000000],[1,34,5,0,44285491486789169062510575000000000],[1,33,7,1,88570982973578338125021150000000000],[1,34,7,0,44285491486789169062510575000000000],[1,33,11,1,44285491486789169062510575000000000],[1,34,11,0,44285491486789169062510575000000000],[1,33,15,1,132856474460367507187531725000000000],[1,34,15,0,44285491486789169062510575000000000],[1,33,23,1,88570982973578338125021150000000000],[1,34,23,0,44285491486789169062510575000000000],[1,33,31,1,221427457433945845312552875000000000],[1,34,31,0,44285491486789169062510575000000000],[1,33,39,1,88570982973578338125021150000000000],[1,34,39,0,44285491486789169062510575000000000],[1,33,47,1,221427457433945845312552875000000000],[1,34,47,0,44285491486789169062510575000000000],[1,33,55,1,177141965947156676250042300000000000],[1,34,55,0,44285491486789169062510575000000000],[1,33,63,1,619996880815048366875148050000000000],[1,34,63,0,44285491486789169062510575000000000]]⟩
def wire : List Int := ([6,0,-4960286611489,13,0,0,1,582952363879,-3348148125081,0,1,1,1,725458391947,124005486114,1,0,-142506028068,3,2,1,3832187171,124005486114,1,1,1443252409552,5,2,1,1301704428277,124005486114,1,1,3719776820806,7,3,1,704643860248,124005486114,2,5,1791181704087,3,-2102435019231,11,3,1,2874140378] ++ ([124005486114,1,3,2874140379,15,4,1,703685813455,124005486114,2,11,-2803246692308,7,3832187172,23,4,1,77950847615,124005486114,1,7,2506772050532,31,5,1,76992800822,124005486114,2,23,4790233965,15,3133465063165,39,4,1,627651059426,124005486114,1,7,307971203288,47,5,1,626693012633,124005486114,2,39,4790233965] ++ [15,384964004110,55,5,1,958046793,124005486114,2,39,3133465063165,23,384964004110,63,6,1,0,124005486114,3,55,5748280758,47,3760158075798,31,461956804932]))
def view : Image := ⟨[0,1,3,5,7,11,15,23,31,39,47,55,63],13,63,-4960286611489,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,582952363879,-3348148125081,2095795697652,[],[0,1,3,5,7,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,725458391947,124005486114,2238301725720,[(0, -142506028068)],[1,3,5,7,11,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,3832187171,124005486114,795049316168,[(1, 1443252409552)],[3,7,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,1301704428277,124005486114,4688666039487,[(1, 3719776820806)],[5,7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,704643860248,124005486114,2897484335400,[(5, 1791181704087),(3, -2102435019231)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,2874140378,124005486114,792175175789,[(3, 2874140379)],[11,15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,703685813455,124005486114,3595421868097,[(11, -2803246692308),(7, 3832187172)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨7,77950847615,124005486114,390712284868,[(7, 2506772050532)],[23,31,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨8,76992800822,124005486114,461956804932,[(23, 4790233965),(15, 3133465063165)],[31,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,627651059426,124005486114,3139213343923,[(7, 307971203288)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,626693012633,124005486114,3760158075798,[(39, 4790233965),(15, 384964004110)],[47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,958046793,124005486114,5748280758,[(39, 3133465063165),(23, 384964004110)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,0,124005486114,0,[(55, 5748280758),(47, 3760158075798),(31, 461956804932)],[63]⟩])))))).toArray,[0,1,3,5,7,11,15,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(12, 14, 6712570621213),(11, 4, 2454747858846),(10, 5, -14759424817984),(9, 2, -4489855985096),(8, 5, -2116319946331),(7, 2, -92254290608),(6, 3, -11434041313148),(5, 1, -3532660603512),(4, 2, -5105798391672),(3, 1, -1259010332637),(2, 1, -3535534743891),(1, 1, -4978787153443),(0, 1, -8308434736570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [44,45,46,55,56,59,67,70,71,74,77,78,82,86,87,90,93]
def batchB000 : List Choice := [⟨0,97,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨1,14,[]⟩,⟨3,25,[1,2,15,18,21]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[1,4,7]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 2966468754502067955732492175238700644458620959578167611941781435180608851838559588660467928529186172187534614924112452248645628714469403045770848943759140189441351324278774551014262272275296210952079684754204506249586769641936601134973119039932290014615733055722742370577077504045778426449597247271309605417091374452407981511233008083825382910461636637226347396356276969187838401067466866890786974724835766749356236812)] 9 9597512073394173567391762432)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 2966468754502067955732492175238700644458620959578167611941781435180608851838559588660467928529186172187534614924112452248645628714469403045770848943759140189441351324278774551014262272275296210952079684754204506249586769641936601134973119039932290014615733055722742370577077504045778426449597247271309605417091374452407981511233008083825382910461636637226347396356276969187838401067466866890786974724835766749356236812)] 1 31)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  Sparse.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10924

namespace NOTTKernel.R10924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,7,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10924

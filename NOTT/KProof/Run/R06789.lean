import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015028427513,[],[[31204124133650000,7,0,1],[34397937933180000,7,3,4],[319381379953000000000,5,4,6],[156020620668250000000,25,6,20,157],[21469182160000000,1,0],[21469182160000000,1,1],[21469182160000000,1,2],[21469182160000000,1,3],[21469182160000000,1,4],[21469182160000000,1,5],[21469182160000000,1,6]]⟩
def wire : List Int := (([7,1,-22390257128639,19,0,0,0,3911019346217,0,0,1,1,1,12881509295,0,1,0,3898137836922,2,1,1,7029284841366,0,1,0,-3118265495149,3,2,1,4305489131727,0,2,2,5447591419278,1,-8585215244864,5,2,1,10734591079,0,1,1,4293836432,7,3,1,4303342213511] ++ [0,2,5,-12877822867296,3,6440754648,11,3,1,8587672864,0,1,3,12890704376589,15,4,1,6440754648,0,2,11,8587672864,7,17187605835452,19,3,1,7104373246923,0,1,3,-8396652345588,23,4,1,7102226328707,0,2,19,8587672864,7,-11195536460784,27,4,1,2807471788060,0,2]) ++ ([19,17187605835452,11,-11195536460784,31,5,1,2805324869844,0,3,27,10734591080,23,21484507294315,15,-13994420575980,37,3,1,8587672863,0,1,5,6440754648,39,4,1,4301195295295,0,2,37,-17170430489728,7,8587672864,47,5,1,4293836432,0,2,39,21484507294315,15,10734591080,55,5,1,7100079410491] ++ [0,2,39,-13994420575980,23,10734591080,63,6,1,2803177951628,0,3,55,25781408753178,47,-16793304691176,31,12881509296,119,6,1,4296901458863,0,1,55,16819067709768,127,7,1,0,0,2,119,30078310212041,63,19622245661396]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,119,127],19,127,-22390257128639,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3911019346217,0,11051890202809,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,119,127]⟩] [⟨1,12881509295,0,7153752365887,[(0, 3898137836922)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,7029284841366,0,21186559030031,[(0, -3118265495149)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] [⟨3,4305489131727,0,15738967610753,[(2, 5447591419278),(1, -8585215244864)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,10734591079,0,7149458529455,[(1, 4293836432)],[5,7,15,23,31,37,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4303342213511,0,20027281396752,[(5, -12877822867296),(3, 6440754648)],[7,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,8587672864,0,2848263234164,[(3, 12890704376589)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6440754648,0,2839675561300,[(11, 8587672864),(7, 17187605835452)],[15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,7104373246923,0,36833467597224,[(3, -8396652345588)],[19,23,27,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,7102226328707,0,41119634465007,[(19, 8587672864),(7, -11195536460784)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2807471788060,0,19645861761772,[(19, 17187605835452),(11, -11195536460784)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2805324869844,0,19635127170692,[(27, 10734591080),(23, 21484507294315),(15, -13994420575980)],[31,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8587672863,0,7143017774807,[(5, 6440754648)],[37,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,4301195295295,0,24313448264535,[(37, -17170430489728),(7, 8587672864)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4293836432,0,2828940970220,[(39, 21484507294315),(15, 10734591080)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,7100079410491,0,45403654414574,[(39, -13994420575980),(23, 10734591080)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2803177951628,0,19622245661396,[(55, 25781408753178),(47, -16793304691176),(31, 12881509296)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨17,4296901458863,0,30078310212041,[(55, 16819067709768)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(119, 30078310212041),(63, 19622245661396)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(18, 41, 102531148241228),(17, 9, -194661521710024),(16, 32, -601423983121789),(15, 9, -346033131097936),(14, 9, -76393279283694),(13, 4, -114117084726149),(12, 1, -18481384700637),(11, 14, -260070850428321),(10, 4, -73304288670844),(9, 5, -175992037023267),(8, 2, -63931570432267),(7, 5, -48267896690205),(6, 2, -21356856987913),(5, 3, -78491032554376),(4, 1, -18487825455285),(3, 2, -47138265741091),(2, 1, -25508522623788),(1, 1, -18492119291717),(0, 1, -22390257128639)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[]⟩,⟨2,17,[]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨5,23,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,6,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06789

namespace NOTTKernel.R06789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06789

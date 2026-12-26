import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010959534035,[],[[34894189783850000,7,3,4],[151058102161450000,2,6,7],[17447094891925000000,32,8,200,1849,9245,3],[12177260040000000,1,0],[12177260040000000,1,1],[12177260040000000,1,2],[12177260040000000,1,3],[12177260040000000,1,4],[12177260040000000,1,5],[12177260040000000,1,6],[12177260040000000,1,7],[12177260040000000,1,8]]⟩
def wire : List Int := (([9,7,-29158865816969,17,0,0,0,3500378512420,0,0,1,1,0,3499160786416,0,1,0,1217726004,2,1,0,3499160786416,0,1,0,1217726004,3,2,1,3497943060412,0,2,2,2435452008,1,2435452008,5,2,1,3497943060412,0,1,1,2435452008,7,3,1,4364020421486] ++ [0,2,5,-2598232083222,3,-2598232083222,15,4,1,6088630020,0,1,7,17431727165864,23,4,1,7852221673867,0,1,7,-13952805009524,31,5,1,3494289882401,0,2,23,21789658957330,15,-17441006261905,47,5,1,4870904016,0,1,15,6088630020,63,6,1,3493072156397,0,2,47,-20929207514286]) ++ ([31,7306356024,95,6,1,471910113168,0,1,31,18134278615398,127,7,1,470692387164,0,2,95,8524082028,63,21156658384631,191,7,1,6513016473622,0,1,63,-21139610220575,255,8,1,3490636704389,0,2,191,24179038153864,127,-24159554537800,447,8,1,3022379769233,0,1,191,27925093635112,511,9] ++ [1,0,0,2,447,27201417923097,255,31415730339501]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,447,511],17,511,-29158865816969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3500378512420,0,22326863562720,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,3499160786416,0,22325645836716,[(0, 1217726004)],[1,3,5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] [⟨2,3499160786416,0,22325645836716,[(0, 1217726004)],[2,3,7,15,23,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3497943060412,0,22323210384708,[(2, 2435452008),(1, 2435452008)],[3,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3497943060412,0,22323210384708,[(1, 2435452008)],[5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4364020421486,0,24921442467930,[(5, -2598232083222),(3, -2598232083222)],[7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6088630020,0,7489715302066,[(7, 17431727165864)],[15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,7852221673867,0,47188637456457,[(7, -13952805009524)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3494289882401,0,25398978499127,[(23, 21789658957330),(15, -17441006261905)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4870904016,0,7483626672046,[(15, 6088630020)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3493072156397,0,28412834186332,[(47, -20929207514286),(31, 7306356024)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,471910113168,0,7264699883729,[(31, 18134278615398)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,470692387164,0,7256175801701,[(95, 8524082028),(63, 21156658384631)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6513016473622,0,55126511558209,[(63, -21139610220575)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,3490636704389,0,31415730339501,[(191, 24179038153864),(127, -24159554537800)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,3022379769233,0,27201417923097,[(191, 27925093635112)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 27201417923097),(255, 31415730339501)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(16, 33, 38864126497653),(15, 9, -211659264232545),(14, 24, -748266898725699),(13, 9, -462985106948553),(12, 15, -140499817094922),(11, 6, -58232272085391),(10, 9, -272728614963378),(9, 3, -42946886778885),(8, 6, -167037943777779),(7, 3, -137118749195109),(6, 3, -42965152668945),(5, 3, -95260334166537),(4, 1, -29155212638957),(3, 2, -58310425277914),(2, 1, -29157648090965),(1, 1, -29157648090965),(0, 1, -29158865816969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10402

namespace NOTTKernel.R10402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10402

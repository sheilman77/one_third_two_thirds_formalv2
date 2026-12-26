import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034920821475,[],[[19178887880220000,7,6,7],[684984635580000000000,5,7,8],[3082111211978000,28,5,7,3],[21575076822100000000,32,8,200,1849,9245,3],[38800912750000000,1,0],[38800912750000000,1,1],[38800912750000000,1,2],[38800912750000000,1,3],[38800912750000000,1,4],[38800912750000000,1,5],[38800912750000000,1,6],[38800912750000000,1,7],[38800912750000000,1,8]]⟩
def wire : List Int := (([9,7,-35269619869085,18,0,0,0,4349936185894,0,0,1,1,0,4346056094619,0,1,0,3880091275,2,1,0,4346056094619,0,1,0,3880091275,3,2,1,4342176003344,0,2,2,7760182550,1,7760182550,5,2,1,4342176003344,0,1,1,7760182550,7,3,1,4338295912069] ++ [0,2,5,11640273825,3,11640273825,15,4,1,4334415820794,0,1,7,15520365100,31,5,1,5492211623362,0,1,15,-5788979012840,47,5,1,1248424517541,0,1,15,15429956516265,63,6,1,2406220320109,0,2,47,-6946774815408,31,18515947819518,95,6,1,3093751485803,0,1,31,14390760825354]) ++ ([127,7,1,7760182550,0,2,95,21601939122771,63,16789220962913,159,6,1,9118362260927,0,1,31,-21756903825390,191,7,1,6032370957674,0,2,159,21601939122771,63,-25383054462955,223,7,1,6719902123368,0,2,159,16789220962913,95,-25383054462955,255,8,1,3633910820115,0,3,223,24687930426024,191,19187681100472] ++ [127,-29009205100520,479,8,1,3085991303253,0,1,223,29071286560920,511,9,1,0,0,2,479,27773921729277,255,32705197381035]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511],18,511,-35269619869085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4349936185894,0,29007195857035,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨1,4346056094619,0,29003315765760,[(0, 3880091275)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,4346056094619,0,29003315765760,[(0, 3880091275)],[2,3,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨3,4342176003344,0,28995555583210,[(2, 7760182550),(1, 7760182550)],[3,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4342176003344,0,28995555583210,[(1, 7760182550)],[5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4338295912069,0,28983915309385,[(5, 11640273825),(3, 11640273825)],[7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4334415820794,0,28968394944285,[(7, 15520365100)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5492211623362,0,39001161062946,[(15, -5788979012840)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1248424517541,0,13538438428020,[(15, 15429956516265)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2406220320109,0,20485213243428,[(47, -6946774815408),(31, 18515947819518)],[63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3093751485803,0,25297931403286,[(31, 14390760825354)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,7760182550,0,3695992280515,[(95, 21601939122771),(63, 16789220962913)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,9118362260927,0,73494817604278,[(31, -21756903825390)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6032370957674,0,51892878481507,[(159, 21601939122771),(63, -25383054462955)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6719902123368,0,56845208290197,[(159, 16789220962913),(95, -25383054462955)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3633910820115,0,32705197381035,[(223, 24687930426024),(191, 19187681100472),(127, -29009205100520)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨16,3085991303253,0,27773921729277,[(223, 29071286560920)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(479, 27773921729277),(255, 32705197381035)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(17, 30, 112054911301572),(16, 6, -119570997949764),(15, 24, -719942358269166),(14, 6, -293998717315284),(13, 9, -423577077008517),(12, 3, -188330105383695),(11, 9, -62100430501077),(10, 3, -79887111431463),(9, 6, -147754462215405),(8, 3, -59402587320210),(7, 3, -123059393907525),(6, 3, -105692456869005),(5, 3, -105739017964305),(4, 1, -35257979595260),(3, 2, -70515959190520),(2, 1, -35265739777810),(1, 1, -35265739777810),(0, 1, -35269619869085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,4,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10632

namespace NOTTKernel.R10632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10632

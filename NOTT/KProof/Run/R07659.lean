import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002375916556,[],[[398352268924400000,0,1,2],[422771233518500000,0,3,4],[79071430961800000,0,5,6],[24951266648800000,2,1,2],[24951266648800000000,25,6,20,157],[3394166510000000,1,0],[3394166510000000,1,1],[3394166510000000,1,2],[3394166510000000,1,3],[3394166510000000,1,4],[3394166510000000,1,5],[3394166510000000,1,6]]⟩
def wire : List Int := (([7,1,-6602357091819,16,0,0,0,501401249533,0,0,1,1,1,501061832882,0,1,0,339416651,2,1,1,2036499906,0,1,0,499364749627,3,2,1,1697083255,0,2,2,678833302,1,998729499254,5,2,1,999747749207,0,1,1,2986150856594,7,3,1,500382999580] ++ [0,2,5,1498094248881,3,-1496057748975,15,4,1,500043582929,0,1,7,1357666604,23,4,1,500043582929,0,1,7,4229070001789,31,5,1,499704166278,0,2,23,1697083255,15,1697083255,37,3,1,999408332556,0,1,5,1018249953,39,4,1,500043582929,0,2,37,1997458998508]) ++ ([7,1357666604,47,5,1,499704166278,0,2,39,1697083255,15,1697083255,55,5,1,499704166278,0,2,39,4229409418440,23,1697083255,63,6,1,499364749627,0,3,55,2036499906,47,2036499906,31,2036499906,95,6,1,339416651,0,1,31,3786902807380,127,7,1,0,0,2] ++ [95,2375916557,63,3495553247389]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,37,39,47,55,63,95,127],16,127,-6602357091819,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,501401249533,0,2504630331108,[],[0,1,2,3,5,7,15,23,31,37,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,501061832882,0,3003316247433,[(0, 339416651)],[1,3,5,7,15,23,31,37,39,47,55,63,95,127]⟩] [⟨2,2036499906,0,2005265581481,[(0, 499364749627)],[2,3,7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1697083255,0,2004586748179,[(2, 678833302),(1, 998729499254)],[3,7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,999747749207,0,4998738746035,[(1, 2986150856594)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,500382999580,0,3500644497154,[(5, 1498094248881),(3, -1496057748975)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,500043582929,0,3499286830550,[(7, 1357666604)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,500043582929,0,3499286830550,[(7, 4229070001789)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,499704166278,0,3497589747295,[(23, 1697083255),(15, 1697083255)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨9,999408332556,0,5496745829058,[(5, 1018249953)],[37,39,47,55,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,500043582929,0,3499286830550,[(37, 1997458998508),(7, 1357666604)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,499704166278,0,3497589747295,[(39, 1697083255),(15, 1697083255)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,499704166278,0,3497589747295,[(39, 4229409418440),(23, 1697083255)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,499364749627,0,3495553247389,[(55, 2036499906),(47, 2036499906),(31, 2036499906)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,339416651,0,2375916557,[(31, 3786902807380)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 2375916557),(63, 3495553247389)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,37,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(15, 26, 9965738650251),(14, 6, 1791902844095),(13, 20, -61751484640966),(12, 7, -5634357146303),(11, 7, -35228343492598),(10, 4, -18428806322748),(9, 1, -3614848568621),(8, 6, -20929514000185),(7, 3, -4128279747080),(6, 3, -16811416752635),(5, 3, -16815489752447),(4, 1, -3615866818574),(3, 2, -11705601684804),(2, 1, -6102992342192),(1, 1, -6602017675168),(0, 1, -6602357091819)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07659

namespace NOTTKernel.R07659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07659

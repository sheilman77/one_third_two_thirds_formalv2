import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011440277655,[],[[24067487732150000,7,2,3],[37966256133920000,7,5,6],[1389876840177000000000,5,6,7],[2406748773215000000,27,8688],[14300347070000000,1,0],[14300347070000000,1,1],[14300347070000000,1,2],[14300347070000000,1,3],[14300347070000000,1,4],[14300347070000000,1,5],[14300347070000000,1,6],[14300347070000000,1,7]]⟩
def wire : List Int := (([8,6,-18910219201870,16,0,0,0,2418189050869,-14440492639290,0,1,1,0,3014956423745,-14440492639290,1,0,-596767372876,2,1,1,2416759016162,0,1,0,1430034707,3,2,1,3013526389038,0,2,2,-1193534745752,1,2860069414,5,2,1,8580208241,-14440492639290,1,1,6012752431008,7,3,1,7150173534] ++ [0,2,5,4290104121,3,9019128646512,9,2,1,5420275162253,-14440492639290,1,1,-4810637477016,11,3,1,5418845127546,0,2,9,4290104121,3,-7215956215524,13,3,1,2413898946749,-14440492639290,2,9,9019128646512,5,-7215956215524,15,4,1,2412468912042,0,3,13,5720138828,11,12025504862016,7,-9621274954032,23,4]) ++ ([1,5720138827,0,1,7,5720138828,31,5,1,4744567013721,0,2,23,-23694234374470,15,-11660490508395,63,6,1,2860069414,0,1,31,28450241665842,95,6,1,5760008912052,0,1,31,-6092651389986,127,7,1,1018301967745,0,2,95,33191948610149,63,-7108093288317,255,8,1,0,0,1] ++ [127,8146415741960]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,255],16,255,-18910219201870,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2418189050869,-14440492639290,11220325046096,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,255]⟩] (HAppend.hAppend [⟨1,3014956423745,-14440492639290,11817092418972,[(0, -596767372876)],[1,3,5,7,9,11,13,15,23,31,63,95,127,255]⟩] [⟨2,2416759016162,0,13625643784603,[(0, 1430034707)],[2,3,7,11,15,23,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3013526389038,0,14819178530355,[(2, -1193534745752),(1, 2860069414)],[3,7,11,15,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,8580208241,-14440492639290,5804339987964,[(1, 6012752431008)],[5,7,13,15,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,7150173534,0,5800049883843,[(5, 4290104121),(3, 9019128646512)],[7,15,23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5420275162253,-14440492639290,26852922396430,[(1, -4810637477016)],[9,11,13,15,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5418845127546,0,29853578473106,[(9, 4290104121),(3, -7215956215524)],[11,15,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2413898946749,-14440492639290,17833793749918,[(9, 9019128646512),(5, -7215956215524)],[13,15,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2412468912042,0,17828073611090,[(13, 5720138828),(11, 12025504862016),(7, -9621274954032)],[15,31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5720138827,0,5794329745015,[(7, 5720138828)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4744567013721,0,29488564119485,[(23, -23694234374470),(15, -11660490508395)],[31,63,95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2860069414,0,1038322453643,[(31, 28450241665842)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5760008912052,0,41338364352109,[(31, -6092651389986)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1018301967745,0,8146415741960,[(95, 33191948610149),(63, -7108093288317)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 8146415741960)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127]⟩
def initial : Sparse.Cells := [(15, 22, 28873060570476),(14, 22, -150348085752644),(13, 11, -408621158953452),(12, 11, -28649335339344),(11, 11, -341601993663606),(10, 3, -35040976748356),(9, 8, -142194389724680),(8, 2, -64889671043092),(7, 3, -78351696796936),(6, 1, -38758116691052),(5, 3, -35058137164840),(4, 1, -27934726783028),(3, 2, -39606450418247),(2, 1, -18908789167163),(1, 1, -33947479214036),(0, 1, -33350711841160)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,31,[]⟩,⟨7,7,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06592

namespace NOTTKernel.R06592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06592

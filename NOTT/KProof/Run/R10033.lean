import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005142187768,[],[[785275629282700000,0,5,6],[8134953753600000,7,0,1],[29877971433100000,4,4,5],[2214732421220000,7,5,6],[8141381488310000000,1,7],[6427734710000000,1,0],[6427734710000000,1,1],[6427734710000000,1,2],[6427734710000000,1,3],[6427734710000000,1,4],[6427734710000000,1,5],[6427734710000000,1,6]]⟩
def wire : List Int := (([8,7,-9803919492795,20,0,0,0,1020831838670,0,0,1,1,0,4499414294,0,1,0,1016332424376,2,1,0,1833684440559,0,1,0,-812852601889,3,2,1,839103179387,0,2,2,1989162522344,1,-1669207530186,5,2,1,3856640823,0,1,1,1285546942,7,3,1,838460405916] ++ [0,2,5,-2503811295279,3,1928320413,15,4,1,914615969979,0,1,7,-304622256252,19,3,1,517929528382,0,1,3,963520953015,23,4,1,517286754911,0,2,19,2571093884,7,1284694604020,31,5,1,593442318974,0,2,23,-380777820315,15,1605868255025,47,5,1,914481331185,0,1]) ++ ([15,673193970,63,6,1,593307680180,0,2,47,1927041906030,31,807832764,79,5,1,1135446438630,0,1,15,6748603949572,95,6,1,814272787625,0,2,79,1927041906030,31,6527773480921,111,6,1,1135311799836,0,2,79,807832764,47,-1324982811906,127,7,1,814138148831,0,3,111,2248215557035] ++ [95,942471558,63,-1545813280557,207,6,1,321308289799,0,1,79,4884828892986,223,7,1,134638794,0,2,207,2248215557035,95,5698967041817,239,7,1,321173651005,0,2,207,942471558,111,5698967041817,255,8,1,0,0,3,239,2569389208040,223,1077110352,127,6513105190648]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255],20,255,-9803919492795,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1020831838670,0,4385823202599,[],[0,1,2,3,5,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,4499414294,0,3369490778223,[(0, 1016332424376)],[1,3,5,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1833684440559,0,7542576491783,[(0, -812852601889)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,839103179387,0,5553413969439,[(2, 1989162522344),(1, -1669207530186)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3856640823,0,3368205231281,[(1, 1285546942)],[5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,838460405916,0,5872016526560,[(5, -2503811295279),(3, 1928320413)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,914615969979,0,6573967997880,[(7, -304622256252)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,517929528382,0,4589893016424,[(3, 963520953015)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,517286754911,0,4587321922540,[(19, 2571093884),(7, 1284694604020)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,593442318974,0,4968099742855,[(23, -380777820315),(15, 1605868255025)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,914481331185,0,6894333816121,[(15, 673193970)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,593307680180,0,4967291910091,[(47, 1927041906030),(31, 807832764)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1135446438630,0,7134121560373,[(15, 6748603949572)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,814272787625,0,5700044152169,[(79, 1927041906030),(31, 6527773480921)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,1135311799836,0,8268356249857,[(79, 807832764),(47, -1324982811906)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,814138148831,0,6513105190648,[(111, 2248215557035),(95, 942471558),(63, -1545813280557)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨16,321308289799,0,2249292667387,[(79, 4884828892986)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,134638794,0,1077110352,[(207, 2248215557035),(95, 5698967041817)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,321173651005,0,2569389208040,[(207, 942471558),(111, 5698967041817)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 2569389208040),(223, 1077110352),(127, 6513105190648)],[255]⟩]))))))).toArray,[3,5,7,15,19,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(19, 51, 72591656594571),(18, 9, -8481346660443),(17, 14, 47974045777585),(16, 3, 3615771412043),(15, 28, -172407570278003),(14, 6, -46293747738062),(13, 11, -25075009765550),(12, 3, -11038715266915),(11, 11, -97534527217612),(10, 3, -31282507533721),(9, 8, -72039608064093),(8, 5, -43668796611962),(7, 2, -17157362264915),(6, 3, -31284527115631),(5, 3, -30370660346875),(4, 1, -8786301521477),(3, 2, -19084404170945),(2, 1, -10616772094684),(1, 1, -8787587068419),(0, 1, -9803919492795)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,50,[]⟩]
def batchB001 : List Choice := [⟨5,60,[]⟩,⟨7,21,[]⟩,⟨15,10,[]⟩]
def batchB004 : List Choice := [⟨19,18,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨47,4,[]⟩,⟨63,4,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10033

namespace NOTTKernel.R10033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10033

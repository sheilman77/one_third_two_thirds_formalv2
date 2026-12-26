import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006435558094,[],[[214882321669200000,0,1,2],[282236672671300000,0,4,5],[127018632599300000,4,1,2],[18793118653010000,7,2,3],[609125539308000000000,5,3,5],[1270186325993000000,27,7958],[9193654420000000,1,0],[9193654420000000,1,1],[9193654420000000,1,2],[9193654420000000,1,3],[9193654420000000,1,4],[9193654420000000,1,5],[9193654420000000,1,6]]⟩
def wire : List Int := (([7,6,-10681455257654,16,0,0,0,1369091448617,-7621117955958,0,1,1,0,2536870151137,-7621117955958,1,0,-1167778702520,2,1,1,5516192650,0,1,0,1363575255967,3,2,1,1173294895170,0,2,2,-2335557405040,1,2727150511934,5,2,1,1367252717735,-7621117955958,1,1,4488058083496,7,3,1,3677461768] ++ [0,2,5,4090725767901,3,3508852300206,9,2,1,3197011572380,-7621117955958,1,1,-1320282842486,11,3,1,1833436316413,0,2,9,4090725767901,3,-1980424263729,13,3,1,2027394138978,-7621117955958,2,9,5657675516898,5,-1980424263729,15,4,1,663818883011,0,3,13,5454301023868,11,4678469733608,7,-2640565684972,23,4]) ++ ([1,2758096326,0,1,7,3677461768,31,5,1,662899517569,0,2,23,-3300707106215,15,4596827210,45,4,1,2635600312844,-7621117955958,1,13,389542031249,47,5,1,1272025056877,0,2,45,6817876279835,15,-218664142617,63,6,1,1271105691435,0,2,47,5516192652,31,-3649237043196,127,7,1,0] ++ [0,1,63,8897739840045]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,127],16,127,-10681455257654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1369091448617,-7621117955958,4488343303535,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,127]⟩] (HAppend.hAppend [⟨1,2536870151137,-7621117955958,8187475964542,[(0, -1167778702520)],[1,3,5,7,9,11,13,15,23,31,45,47,63,127]⟩] [⟨2,5516192650,0,3124768047568,[(0, 1363575255967)],[2,3,7,11,15,23,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1173294895170,0,5460325452608,[(2, -2335557405040),(1, 2727150511934)],[3,7,11,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1367252717735,-7621117955958,6042198920303,[(1, 4488058083496)],[5,7,13,15,23,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3677461768,0,1951473152402,[(5, 4090725767901),(3, 3508852300206)],[7,15,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3197011572380,-7621117955958,14022295125568,[(1, -1320282842486)],[9,11,13,15,31,45,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1833436316413,0,9931569357667,[(9, 4090725767901),(3, -1980424263729)],[11,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2027394138978,-7621117955958,10707400647927,[(9, 5657675516898),(5, -1980424263729)],[13,15,31,45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,663818883011,0,5253099624059,[(13, 5454301023868),(11, 4678469733608),(7, -2640565684972)],[15,31,47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2758096326,0,1947795690634,[(7, 3677461768)],[23,31,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,662899517569,0,5248502796849,[(23, -3300707106215),(15, 4596827210)],[31,63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2635600312844,-7621117955958,15721132312532,[(13, 389542031249)],[45,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1272025056877,0,8903256032697,[(45, 6817876279835),(15, -218664142617)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1271105691435,0,8897739840045,[(47, 5516192652),(31, -3649237043196)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(63, 8897739840045)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63]⟩
def initial : Sparse.Cells := [(15, 21, 14346484442297),(14, 21, -172506052198648),(13, 10, -54862471957978),(12, 2, -31316593275587),(11, 11, -77557134692034),(10, 3, -17017233978028),(9, 8, -50674554013041),(8, 2, -32095677338085),(7, 3, -33815160417184),(6, 1, -20790634758618),(5, 3, -17028266363332),(4, 1, -14982293832636),(3, 2, -20775520854967),(2, 1, -9317880001687),(1, 1, -19470351916132),(0, 1, -18302573213612)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩,⟨3,23,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,10,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06326

namespace NOTTKernel.R06326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06326

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨224478734942616000000000,2245577800082049013459725000,[1,1,1,2,1,3,1,3,2,8,3,11,11],[[23091435056150336854648084800000,4,1,2],[3869655091957555500983219760000,7,2,3],[150911712845954021298803928000000000,5,3,5],[44283642159747180447211878000000000,10,0],[194329060062614400000,24,5,1214711769170000,7714446721778647],[1317417760189153657779360000000,1,0],[1317417760189153657779360000000,1,1],[1317417760189153657779360000000,1,2],[1317417760189153657779360000000,1,3],[1317417760189153657779360000000,1,4],[1317417760189153657779360000000,1,5],[1,33,0,1,44283642159747180447211878000000000],[1,34,0,1,1195658338313173872074720706000000000],[1,33,1,1,44283642159747180447211878000000000],[1,34,1,0,44283642159747180447211878000000000],[1,33,2,1,44283642159747180447211878000000000],[1,34,2,0,44283642159747180447211878000000000],[1,33,3,1,88567284319494360894423756000000000],[1,34,3,0,44283642159747180447211878000000000],[1,33,5,1,44283642159747180447211878000000000],[1,34,5,0,44283642159747180447211878000000000],[1,33,7,1,132850926479241541341635634000000000],[1,34,7,0,44283642159747180447211878000000000],[1,33,9,1,44283642159747180447211878000000000],[1,34,9,0,44283642159747180447211878000000000],[1,33,11,1,132850926479241541341635634000000000],[1,34,11,0,44283642159747180447211878000000000],[1,33,13,1,88567284319494360894423756000000000],[1,34,13,0,44283642159747180447211878000000000],[1,33,15,1,354269137277977443577695024000000000],[1,34,15,0,44283642159747180447211878000000000],[1,33,23,1,132850926479241541341635634000000000],[1,34,23,0,44283642159747180447211878000000000],[1,33,31,1,487120063757218984919330658000000000],[1,34,31,0,44283642159747180447211878000000000],[1,33,63,1,487120063757218984919330658000000000],[1,34,63,0,44283642159747180447211878000000000]]⟩
def wire : List Int := ([6,0,-5721088114592,13,0,0,1,1129972564177,-5326376855335,0,1,1,1,2305009536695,197273216864,1,0,-1175036972518,2,1,1,25829416178,197273216864,1,0,1104143147999,3,2,1,1200866388696,197273216864,2,2,-2350073945036,1,2208286295998,5,2,1,1105903783937,197273216864,1,1,2398211505516,7,3,1,1760635938] ++ ([197273216864,2,5,3312429443997,3,3597317258274,9,2,1,2683710627244,197273216864,1,1,-757402181098,11,3,1,1579567479245,197273216864,2,9,3312429443997,3,-1136103271647,13,3,1,1484604874486,197273216864,2,9,3597317258274,5,-1136103271647,15,4,1,380461726487,197273216864,3,13,4416572591996,11,4796423011032,7,-1514804362196,23,4] ++ [1,1173757292,197273216864,1,7,2347514584,31,5,1,379874847841,197273216864,2,23,-1893505452745,15,2934393230,63,6,1,0,197273216864,1,31,2279249087046]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63],13,63,-5721088114592,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1129972564177,-5326376855335,2739477610122,[],[0,1,2,3,5,7,9,11,13,15,23,31,63]⟩] [⟨1,2305009536695,197273216864,6098732098398,[(0, -1175036972518)],[1,3,5,7,9,11,13,15,23,31,63]⟩]) (HAppend.hAppend [⟨2,25829416178,197273216864,1635334462123,[(0, 1104143147999)],[2,3,7,11,15,23,31,63]⟩] (HAppend.hAppend [⟨3,1200866388696,197273216864,3985408407159,[(2, -2350073945036),(1, 2208286295998)],[3,7,11,15,23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1105903783937,197273216864,3700520592882,[(1, 2398211505516)],[5,7,13,15,23,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1760635938,197273216864,388091148885,[(5, 3312429443997),(3, 3597317258274)],[7,15,23,31,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2683710627244,197273216864,10296073330546,[(1, -757402181098)],[9,11,13,15,31,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1579567479245,197273216864,7078606491308,[(9, 3312429443997),(3, -1136103271647)],[11,15,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1484604874486,197273216864,6698756072272,[(9, 3597317258274),(5, -1136103271647)],[13,15,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,380461726487,197273216864,2282183480276,[(13, 4416572591996),(11, 4796423011032),(7, -1514804362196)],[15,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1173757292,197273216864,385743634301,[(7, 2347514584)],[23,31,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,379874847841,197273216864,2279249087046,[(23, -1893505452745),(15, 2934393230)],[31,63]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,0,197273216864,0,[(31, 2279249087046)],[63]⟩])))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31]⟩
def initial : Sparse.Cells := [(12, 11, 1019944223866),(11, 11, -24051795733640),(10, 3, -5046845129446),(9, 8, -13347909391799),(8, 2, -9295680429447),(7, 3, -17676342419654),(6, 1, -7456254051344),(5, 3, -5053887673198),(4, 1, -4300640364730),(3, 2, -11260311269013),(2, 1, -4419671749729),(1, 1, -6698851870246),(0, 1, -11047464969927)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,84,[]⟩,⟨1,7,[]⟩]
def batchB002 : List Choice := [⟨2,24,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00252

namespace NOTTKernel.R00252
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00252

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034972106200,[],[[24538322564290000,7,5,6],[38721624546290000,7,6,7],[367400528894200000,6,7],[43715132750000000,1,0],[43715132750000000,1,1],[43715132750000000,1,2],[43715132750000000,1,3],[43715132750000000,1,4],[43715132750000000,1,5],[43715132750000000,1,6],[43715132750000000,1,7]]⟩
def wire : List Int := (([8,3,-32117971154323,20,0,0,0,3708977395140,0,0,1,1,1,5008714351835,0,1,0,-1299736956695,2,1,1,3704605881865,0,1,0,4371513275,3,2,1,5004342838560,0,2,2,-2599473913390,1,8743026550,5,2,1,5004342838560,0,1,1,8743026550,7,3,1,4999971325285] ++ [0,2,5,13114539825,3,13114539825,15,4,1,4995599812010,0,1,7,17486053100,31,5,1,5601128306071,0,1,15,-3027642470305,63,6,1,2533024529032,0,1,31,18408622662234,95,6,1,3216000616498,0,1,31,14310766137438,127,7,1,147896839459,0,2,95,21476726439273,63,16695893827011]) ++ ([129,2,1,4860817512376,0,1,1,295793678918,131,3,1,4856445999101,0,2,129,13114539825,3,443690518377,133,3,1,4856445999101,0,2,129,13114539825,5,443690518377,135,4,1,4852074485826,0,3,133,17486053100,131,17486053100,7,591587357836,143,5,1,4847702972551,0,2,135,21857566375] ++ [15,739484197295,159,6,1,5453231466612,0,2,143,-3633170964366,31,887381036754,191,7,1,2385127689573,0,2,159,21476726439273,63,1035277876213,223,7,1,3068103777039,0,2,159,16695893827011,95,1035277876213,255,8,1,0,0,3,223,24544830216312,191,19081021516584,127,1183174715672]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,129,131,133,135,143,159,191,223,255],20,255,-32117971154323,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3708977395140,0,30695546927422,[],[0,1,2,3,5,7,15,31,63,95,127,129,131,133,135,143,159,191,223,255]⟩] [⟨1,5008714351835,0,33299392354087,[(0, -1299736956695)],[1,3,5,7,15,31,63,95,127,129,131,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3704605881865,0,30691175414147,[(0, 4371513275)],[2,3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩] [⟨3,5004342838560,0,33290649327537,[(2, -2599473913390),(1, 8743026550)],[3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5004342838560,0,33290649327537,[(1, 8743026550)],[5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4999971325285,0,33277534787712,[(5, 13114539825),(3, 13114539825)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4995599812010,0,33260048734612,[(7, 17486053100)],[15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5601128306071,0,36287691204917,[(15, -3027642470305)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2533024529032,0,17879068542683,[(31, 18408622662234)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,3216000616498,0,22659901154945,[(31, 14310766137438)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,147896839459,0,1183174715672,[(95, 21476726439273),(63, 16695893827011)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,4860817512376,0,36977035150791,[(1, 295793678918)],[129,131,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,4856445999101,0,36963920610966,[(129, 13114539825),(3, 443690518377)],[131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4856445999101,0,36963920610966,[(129, 13114539825),(5, 443690518377)],[133,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4852074485826,0,36946434557866,[(133, 17486053100),(131, 17486053100),(7, 591587357836)],[135,143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4847702972551,0,36924576991491,[(135, 21857566375),(15, 739484197295)],[143,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5453231466612,0,40557747955857,[(143, -3633170964366),(31, 887381036754)],[159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2385127689573,0,19081021516584,[(159, 21476726439273),(63, 1035277876213)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,3068103777039,0,24544830216312,[(159, 16695893827011),(95, 1035277876213)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 24544830216312),(191, 19081021516584),(127, 1183174715672)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,129,131,133,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(19, 40, 132277044127994),(18, 17, -343659239129083),(17, 17, -264434012983027),(16, 14, -512917755392676),(15, 11, -365092888539398),(14, 8, -266046999717684),(13, 2, -66074074458366),(12, 3, -100343457494427),(11, 1, -33121914432100),(10, 6, -8368231513160),(9, 3, -67589830943200),(8, 3, -55296261368812),(7, 3, -110522129355514),(6, 3, -101439201944599),(5, 3, -101491660103899),(4, 1, -33408965084468),(3, 2, -68122038638906),(2, 1, -32113599641048),(1, 1, -33417708111018),(0, 1, -32117971154323)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07984

namespace NOTTKernel.R07984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07984

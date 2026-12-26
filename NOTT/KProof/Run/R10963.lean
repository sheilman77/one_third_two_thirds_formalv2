import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219063373967479279423936,[],[[12812536858736616220081000000,4,5,6],[5136378167127197331824940000,7,6,7],[471674514408800000,24,7,1214711769170000,9492800247880647],[5439505996849099279920000000,1,0],[5439505996849099279920000000,1,1],[5439505996849099279920000000,1,2],[5439505996849099279920000000,1,3],[5439505996849099279920000000,1,4],[5439505996849099279920000000,1,5],[5439505996849099279920000000,1,6],[5439505996849099279920000000,1,7]]⟩
def wire : List Int := (([8,0,-34370912564560,19,0,0,1,4752569319894,0,0,1,1,1,4748091297918,0,1,0,4478021976,3,2,1,4743613275942,0,1,1,8956043952,5,2,1,4743613275942,0,1,1,8956043952,7,3,1,4739135253966,0,2,5,13434065928,3,13434065928,11,3,1,5790122678178] ++ [0,1,3,-3139528206708,15,4,1,5862432640561,0,2,11,-289239849532,7,-4493189546380,31,5,1,5934742602944,0,1,15,-361549811915,47,5,1,4726386629297,0,1,15,5680230056320,63,6,1,4798696591680,0,2,47,-433859774298,31,6816276067584,95,6,1,1628794326346,0,1,31,25835689659588]) ++ ([127,7,1,492748315082,0,2,95,7952322078848,63,30141637936186,139,4,1,5297374363096,0,1,11,1970993260328,143,5,1,5369684325479,0,2,139,-361549811915,15,2463741575410,159,6,1,5441994287862,0,2,143,-433859774298,31,2956489890492,175,6,1,4233638314215,0,2,143,6816276067584,47,2956489890492] ++ [191,7,1,4305948276598,0,3,175,-506169736681,159,7952322078848,63,3449238205574,223,7,1,1136046011264,0,2,159,30141637936186,95,3449238205574,255,8,1,0,0,3,223,9088368090112,191,34447586212784,127,3941986520656]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,139,143,159,175,191,223,255],19,255,-34370912564560,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4752569319894,0,32902127032653,[],[0,1,3,5,7,11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] [⟨1,4748091297918,0,32897649010677,[(0, 4478021976)],[1,3,5,7,11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4743613275942,0,32888692966725,[(1, 8956043952)],[3,7,11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,4743613275942,0,32888692966725,[(1, 8956043952)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,4739135253966,0,32875258900797,[(5, 13434065928),(3, 13434065928)],[7,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5790122678178,0,37079208597645,[(3, -3139528206708)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,5862432640561,0,37368448447177,[(11, -289239849532),(7, -4493189546380)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5934742602944,0,37729998259092,[(15, -361549811915)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,4726386629297,0,33649764682544,[(15, 5680230056320)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4798696591680,0,34083624456842,[(47, -433859774298),(31, 6816276067584)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1628794326346,0,11894308599504,[(31, 25835689659588)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,492748315082,0,3941986520656,[(95, 7952322078848),(63, 30141637936186)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,5297374363096,0,38434596440085,[(11, 1970993260328)],[139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5369684325479,0,38796146252000,[(139, -361549811915),(15, 2463741575410)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5441994287862,0,39230006026298,[(143, -433859774298),(31, 2956489890492)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4233638314215,0,33941416476103,[(143, 6816276067584),(47, 2956489890492)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4305948276598,0,34447586212784,[(175, -506169736681),(159, 7952322078848),(63, 3449238205574)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,1136046011264,0,9088368090112,[(159, 30141637936186),(95, 3449238205574)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 9088368090112),(191, 34447586212784),(127, 3941986520656)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(18, 39, 131485608446464),(17, 10, -71067501218235),(16, 20, -582610533648637),(15, 7, -206242503446005),(14, 7, -253368386418238),(13, 4, -143957053043737),(12, 1, -35526013445012),(11, 9, -30149640529368),(10, 3, -39038294970021),(9, 6, -195818139413007),(8, 3, -98420024344080),(7, 3, -116545363948785),(6, 3, -115460714513040),(5, 1, -37497006705340),(4, 2, -68688088865408),(3, 1, -34357478498632),(2, 1, -34357478498632),(1, 1, -34366434542584),(0, 1, -34370912564560)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10963

namespace NOTTKernel.R10963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10963

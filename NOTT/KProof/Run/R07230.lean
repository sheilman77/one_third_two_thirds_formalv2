import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,175],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042962336757,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[47735929730000000,1,0],[47735929730000000,1,1],[47735929730000000,1,2],[47735929730000000,1,3],[47735929730000000,1,4],[47735929730000000,1,5],[47735929730000000,1,6],[47735929730000000,1,7],[47735929730000000,1,8]]⟩
def wire : List Int := (([9,1,-41199990471818,22,0,0,0,5042962336757,0,0,1,1,1,5038188743784,0,1,0,4773592973,2,1,1,5038188743784,0,1,0,4773592973,3,2,1,5033415150811,0,2,2,9547185946,1,9547185946,5,2,1,5033415150811,0,1,1,9547185946,7,3,1,5028641557838] ++ [0,2,5,14320778919,3,14320778919,11,3,1,5028641557838,0,1,3,14320778919,15,4,1,5023867964865,0,2,11,19094371892,7,19094371892,21,3,1,5028641557838,0,1,5,14320778919,23,4,1,5023867964865,0,2,21,19094371892,7,19094371892,31,5,1,5019094371892,0,2]) ++ ([23,23867964865,15,23867964865,47,5,1,5019094371892,0,1,15,23867964865,63,6,1,5014320778919,0,2,47,28641557838,31,28641557838,87,5,1,19094371892,0,1,23,25023867964865,95,6,1,14320778919,0,2,87,28641557838,31,30028641557838,127,7,1,9547185946,0,2,95,33415150811] ++ ([63,35033415150811,175,6,1,10014320778919,0,1,47,-29971358442162,191,7,1,10009547185946,0,2,175,33415150811,63,-34966584849189,255,8,1,5004773592973,0,2,191,40038188743784,127,-39961811256216,431,7,1,5009547185946,0,1,175,35033415150811,447,8,1,5004773592973,0,2,431,38188743784,191,40038188743784] ++ [511,9,1,0,0,2,447,45042962336757,255,45042962336757])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,431,447,511],22,511,-41199990471818,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5042962336757,0,30214811683785,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] [⟨1,5038188743784,0,30210038090812,[(0, 4773592973)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,5038188743784,0,30210038090812,[(0, 4773592973)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend [⟨3,5033415150811,0,30200490904866,[(2, 9547185946),(1, 9547185946)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5033415150811,0,30200490904866,[(1, 9547185946)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5028641557838,0,30186170125947,[(5, 14320778919),(3, 14320778919)],[7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5028641557838,0,35186170125947,[(3, 14320778919)],[11,15,31,47,63,95,127,175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5023867964865,0,35167075754055,[(11, 19094371892),(7, 19094371892)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5028641557838,0,30186170125947,[(5, 14320778919)],[21,23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5023867964865,0,30167075754055,[(21, 19094371892),(7, 19094371892)],[23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5019094371892,0,35143207789190,[(23, 23867964865),(15, 23867964865)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5019094371892,0,40143207789190,[(15, 23867964865)],[47,63,127,175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5014320778919,0,40114566231352,[(47, 28641557838),(31, 28641557838)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,19094371892,0,5143207789190,[(23, 25023867964865)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,14320778919,0,5114566231352,[(87, 28641557838),(31, 30028641557838)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,9547185946,0,5081151080541,[(95, 33415150811),(63, 35033415150811)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,10014320778919,0,80114566231352,[(47, -29971358442162)],[175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,10009547185946,0,85081151080541,[(175, 33415150811),(63, -34966584849189)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,5004773592973,0,45042962336757,[(191, 40038188743784),(127, -39961811256216)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5009547185946,0,45081151080541,[(175, 35033415150811)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5004773592973,0,45042962336757,[(431, 38188743784),(191, 40038188743784)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 45042962336757),(255, 45042962336757)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(21, 70, 326037484837690),(20, 24, -839675386994960),(19, 5, -180331649342870),(18, 46, -1987294491740340),(17, 19, -1420260267502906),(16, 5, -355498725096925),(15, 27, -248790906451498),(14, 13, -164296685252005),(13, 4, -64513546308892),(12, 14, -575396430271390),(11, 5, -205641932886115),(10, 9, -370155479195007),(9, 4, -164609018168352),(8, 1, -41171348913980),(7, 5, -205761272710440),(6, 2, -82342697827960),(5, 3, -123514046741940),(4, 1, -41185669692899),(3, 2, -82371339385798),(2, 1, -41195216878845),(1, 1, -41195216878845),(0, 1, -41199990471818)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[]⟩]
def batchB001 : List Choice := [⟨2,64,[]⟩]
def batchB002 : List Choice := [⟨3,51,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩]
def batchB004 : List Choice := [⟨7,38,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩]
def batchB007 : List Choice := [⟨21,40,[]⟩,⟨23,30,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨87,13,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB007 passB012)))
end NOTTKernel.R07230

namespace NOTTKernel.R07230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,175],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07230

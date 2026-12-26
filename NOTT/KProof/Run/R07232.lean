import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017355335058,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[19283705620000000,1,0],[19283705620000000,1,1],[19283705620000000,1,2],[19283705620000000,1,3],[19283705620000000,1,4],[19283705620000000,1,5],[19283705620000000,1,6],[19283705620000000,1,7],[19283705620000000,1,8]]⟩
def wire : List Int := (([9,1,-41037129940987,20,0,0,0,5017355335058,0,0,1,1,1,5015426964496,0,1,0,1928370562,2,1,1,5015426964496,0,1,0,1928370562,3,2,1,5013498593934,0,2,2,3856741124,1,3856741124,5,2,1,5013498593934,0,1,1,3856741124,7,3,1,5011570223372] ++ [0,2,5,5785111686,3,5785111686,11,3,1,5011570223372,0,1,3,5785111686,15,4,1,5009641852810,0,2,11,7713482248,7,7713482248,21,3,1,5011570223372,0,1,5,5785111686,23,4,1,5009641852810,0,2,21,7713482248,7,7713482248,31,5,1,5007713482248,0,2]) ++ ([23,9641852810,15,9641852810,47,5,1,5007713482248,0,1,15,9641852810,63,6,1,5005785111686,0,2,47,11570223372,31,11570223372,87,5,1,7713482248,0,1,23,25009641852810,95,6,1,5785111686,0,2,87,11570223372,31,30011570223372,127,7,1,3856741124,0,2,95,13498593934] ++ [63,35013498593934,175,6,1,10005785111686,0,1,47,-29988429776628,191,7,1,10003856741124,0,2,175,13498593934,63,-34986501406066,255,8,1,5001928370562,0,2,191,40015426964496,127,-39984573035504,511,9,1,0,0,1,255,45017355335058]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,511],20,511,-41037129940987,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5017355335058,0,30086776675290,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,511]⟩] [⟨1,5015426964496,0,30084848304728,[(0, 1928370562)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,5015426964496,0,30084848304728,[(0, 1928370562)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,511]⟩] [⟨3,5013498593934,0,30080991563604,[(2, 3856741124),(1, 3856741124)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5013498593934,0,30080991563604,[(1, 3856741124)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5011570223372,0,30075206451918,[(5, 5785111686),(3, 5785111686)],[7,15,23,31,47,63,87,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5011570223372,0,35075206451918,[(3, 5785111686)],[11,15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5009641852810,0,35067492969670,[(11, 7713482248),(7, 7713482248)],[15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5011570223372,0,30075206451918,[(5, 5785111686)],[21,23,31,63,87,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5009641852810,0,30067492969670,[(21, 7713482248),(7, 7713482248)],[23,31,63,87,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5007713482248,0,35057851116860,[(23, 9641852810),(15, 9641852810)],[31,63,95,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5007713482248,0,40057851116860,[(15, 9641852810)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5005785111686,0,40046280893488,[(47, 11570223372),(31, 11570223372)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,7713482248,0,5057851116860,[(23, 25009641852810)],[87,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5785111686,0,5046280893488,[(87, 11570223372),(31, 30011570223372)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3856741124,0,5032782299554,[(95, 13498593934),(63, 35013498593934)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨16,10005785111686,0,85046280893488,[(47, -29988429776628)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10003856741124,0,85032782299554,[(175, 13498593934),(63, -34986501406066)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,5001928370562,0,45017355335058,[(191, 40015426964496),(127, -39984573035504)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 45017355335058)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(19, 46, 86283749777938),(18, 46, -1984514595634730),(17, 19, -1418679575739769),(16, 5, -354983170795925),(15, 27, -246544660261777),(14, 13, -162956244069405),(13, 4, -64032817530228),(12, 14, -573952878228590),(11, 5, -205041021912785),(10, 9, -369073839443013),(9, 4, -164071384941468),(8, 1, -41025559717615),(7, 5, -205089231176835),(6, 2, -82051119435230),(5, 3, -123076679152845),(4, 1, -41031344829301),(3, 2, -82062689658602),(2, 1, -41035201570425),(1, 1, -41035201570425),(0, 1, -41037129940987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[]⟩]
def batchB001 : List Choice := [⟨2,64,[]⟩]
def batchB002 : List Choice := [⟨3,51,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩]
def batchB004 : List Choice := [⟨7,38,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩]
def batchB007 : List Choice := [⟨21,40,[]⟩,⟨23,30,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨87,13,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB007 passB012)))
end NOTTKernel.R07232

namespace NOTTKernel.R07232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07232

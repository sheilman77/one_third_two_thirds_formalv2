import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004115400687,[],[[253783021664600000,0,3,4],[373962490188000000,0,4,5],[348927295851100000,0,5,6],[1166359614810000,7,3,4],[1171503865670000000,1,7],[5144250860000000,1,0],[5144250860000000,1,1],[5144250860000000,1,2],[5144250860000000,1,3],[5144250860000000,1,4],[5144250860000000,1,5],[5144250860000000,1,6]]⟩
def wire : List Int := (([8,7,-4336128746238,19,0,0,0,120751362168,0,0,1,1,0,120236937082,0,1,0,514425086,2,1,0,120236937082,0,1,0,514425086,3,2,1,119722511996,0,2,2,1028850172,1,1028850172,5,2,1,119722511996,0,1,1,1028850172,7,3,1,148197955137] ++ [0,2,5,-85426329423,3,-85426329423,15,4,1,2057700344,0,1,7,584561019172,23,4,1,264319491532,0,1,7,2073344071066,31,5,1,118179236739,0,2,23,730701273965,15,-580607681975,39,4,1,147683530051,0,1,7,3741682602224,47,5,1,1543275258,0,2,39,730701273965]) ++ ([15,3742197027310,55,5,1,263805066446,0,2,39,1957222534671,23,2572125430,63,6,1,117664811653,0,3,55,876841528758,47,-696729218370,31,3086550516,79,5,1,1543275258,0,1,15,3491845083941,95,6,1,117664811653,0,2,79,-696729218370,31,3492359509027,111,6,1,1028850172,0,2] ++ [79,3742711452396,47,3086550516,127,7,1,117150386567,0,3,111,-812850754765,95,3600975602,63,3600975602,223,7,1,514425086,0,1,95,820052705969,255,8,1,0,0,2,223,4115400688,127,937203092536]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,223,255],19,255,-4336128746238,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,120751362168,0,863960901686,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,120236937082,0,863446476600,[(0, 514425086)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,120236937082,0,863446476600,[(0, 514425086)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨3,119722511996,0,862417626428,[(2, 1028850172),(1, 1028850172)],[3,7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,119722511996,0,862417626428,[(1, 1028850172)],[5,7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,148197955137,0,947843955851,[(5, -85426329423),(3, -85426329423)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2057700344,0,363282936679,[(7, 584561019172)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,264319491532,0,1674591892619,[(7, 2073344071066)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,118179236739,0,943890618654,[(23, 730701273965),(15, -580607681975)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,147683530051,0,858140162252,[(7, 3741682602224)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1543275258,0,127438888287,[(39, 730701273965),(15, 3742197027310)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,263805066446,0,1817645596896,[(39, 1957222534671),(23, 2572125430)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,117664811653,0,940804068138,[(55, 876841528758),(47, -696729218370),(31, 3086550516)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1543275258,0,127438888287,[(15, 3491845083941)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,117664811653,0,824168106657,[(79, -696729218370),(31, 3492359509027)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1028850172,0,124352337771,[(79, 3742711452396),(47, 3086550516)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,117150386567,0,937203092536,[(111, -812850754765),(95, 3600975602),(63, 3600975602)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,514425086,0,4115400688,[(95, 820052705969)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 4115400688),(127, 937203092536)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 45, 23190607049523),(17, 9, 7117551905169),(16, 36, -17703294793134),(15, 9, 10093191534009),(14, 9, -262922448552),(13, 3, -1030817091870),(12, 18, -20315133426960),(11, 6, -3195606802245),(10, 6, -122645034405),(9, 3, -2034987594537),(8, 6, -18096074755734),(7, 3, -7040003188011),(6, 3, -11506352343693),(5, 3, -13260035401209),(4, 1, -4334585470980),(3, 2, -8669170941960),(2, 1, -4335614321152),(1, 1, -4335614321152),(0, 1, -4336128746238)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,89,[80]⟩]
def batchB001 : List Choice := [⟨5,81,[72]⟩]
def batchB002 : List Choice := [⟨7,47,[38]⟩,⟨15,39,[1,14,20,23,26,27,31,33]⟩,⟨23,6,[]⟩]
def batchB005 : List Choice := [⟨31,10,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R10165

namespace NOTTKernel.R10165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10165

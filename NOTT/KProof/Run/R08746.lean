import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008892554346,[],[[528991480493900000,0,4,5],[161532882350400000,4,4,5],[79907710829000000,4,6,7],[22956792632670000000,32,8,100,997,9970,5],[9880615940000000,1,0],[9880615940000000,1,1],[9880615940000000,1,2],[9880615940000000,1,3],[9880615940000000,1,4],[9880615940000000,1,5],[9880615940000000,1,6],[9880615940000000,1,7],[9880615940000000,1,8]]⟩
def wire : List Int := (([9,7,-23770761013955,24,0,0,0,2304571817609,0,0,1,1,0,2303583756015,0,1,0,988061594,2,1,0,2303583756015,0,1,0,988061594,3,2,1,2302595694421,0,2,2,1976123188,1,1976123188,5,2,1,2420191632773,0,1,1,-233215753516,7,3,1,2419203571179] ++ [0,2,5,2964184782,3,-349823630274,11,3,1,2419203571179,0,1,3,-349823630274,15,4,1,2593984261421,0,2,11,-699122760968,7,-699122760968,21,3,1,686278809324,0,1,5,5201738470347,23,4,1,685290747730,0,2,21,3952246376,7,6935651293796,31,5,1,860071437972,0,2]) ++ ([23,-873903451210,15,8669564117245,43,4,1,3915948394738,0,1,11,-697064489297,47,5,1,4148901898464,0,2,43,-1164767518630,15,-2484673380276,63,6,1,2414989075015,0,2,47,10403476940694,31,-9329505822258,79,5,1,1735746278054,0,1,15,4291189916835,95,6,1,1833454605,0,2,79,10403476940694] ++ ([31,5149427900202,111,6,1,3290663915097,0,2,79,-4039591017319,47,5149427900202,127,7,1,1556751091648,0,3,111,12137389764143,95,-10884423459301,63,6007665883569,175,6,1,4888818131677,0,1,47,-4439497399278,191,7,1,3154905308228,0,2,175,12137389764143,63,-5179413632491,239,7,1,4030580148310,0,2] ++ [175,6007665883569,111,-5179413632491,255,8,1,2296667324861,0,3,239,13871302587592,191,6865903866936,127,-5919329865704,447,8,1,858237983367,0,1,191,18373338598888,511,9,1,0,0,2,447,7724141850303,255,20670005923749])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,447,511],24,511,-23770761013955,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2304571817609,0,13115240072537,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨1,2303583756015,0,13114252010943,[(0, 988061594)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,2303583756015,0,14729580834446,[(0, 988061594)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend [⟨3,2302595694421,0,14727604711258,[(2, 1976123188),(1, 1976123188)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2420191632773,0,13347467764459,[(1, -233215753516)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2419203571179,0,15077428341532,[(5, 2964184782),(3, -349823630274)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2419203571179,0,16986121855223,[(3, -349823630274)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2593984261421,0,17685244616191,[(11, -699122760968),(7, -699122760968)],[15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,686278809324,0,8145729294112,[(5, 5201738470347)],[21,23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,685290747730,0,8141777047736,[(21, 3952246376),(7, 6935651293796)],[23,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,860071437972,0,9015680498946,[(23, -873903451210),(15, 8669564117245)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,3915948394738,0,29997051363678,[(11, -697064489297)],[43,47,63,111,127,175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4148901898464,0,31161818882308,[(43, -1164767518630),(15, -2484673380276)],[47,63,111,127,175,191,239,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2414989075015,0,20758341941614,[(47, 10403476940694),(31, -9329505822258)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,1735746278054,0,14269729539438,[(15, 4291189916835)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1833454605,0,3866252598744,[(79, 10403476940694),(31, 5149427900202)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3290663915097,0,26888065822188,[(79, -4039591017319),(47, 5149427900202)],[111,127,239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1556751091648,0,14750676058045,[(111, 12137389764143),(95, -10884423459301),(63, 6007665883569)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4888818131677,0,38234870213334,[(47, -4439497399278)],[175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3154905308228,0,26097480449191,[(175, 12137389764143),(63, -5179413632491)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,4030580148310,0,34541308511341,[(175, 6007665883569),(111, -5179413632491)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,2296667324861,0,20670005923749,[(239, 13871302587592),(191, 6865903866936),(127, -5919329865704)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨22,858237983367,0,7724141850303,[(191, 18373338598888)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 7724141850303),(255, 20670005923749)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,447]⟩
def initial : Sparse.Cells := [(23, 107, 154583042546376),(22, 23, -148576104536636),(21, 84, -1610776613068873),(20, 19, -514534698564286),(19, 23, -571162892311060),(18, 7, -219424873794797),(17, 42, -697937705937735),(16, 12, -275010522364580),(15, 14, -158487457704353),(14, 5, -102510170579548),(13, 16, -353829128745408),(12, 7, -188348391999851),(11, 2, -49629369897488),(10, 9, -154339522930093),(9, 4, -70225609547755),(8, 1, -18801250235530),(7, 5, -123966120163723),(6, 2, -48235240918894),(5, 3, -72235265439989),(4, 1, -24002988705877),(3, 2, -47535593658346),(2, 1, -23769772952361),(1, 1, -23769772952361),(0, 1, -23770761013955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,57,[]⟩]
def batchB001 : List Choice := [⟨5,95,[]⟩]
def batchB002 : List Choice := [⟨7,43,[]⟩,⟨11,18,[]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,45,[]⟩,⟨23,21,[]⟩,⟨31,10,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,8,[]⟩,⟨95,4,[]⟩]
def batchB013 : List Choice := [⟨111,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB013)))⟩
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB013)))
end NOTTKernel.R08746

namespace NOTTKernel.R08746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08746

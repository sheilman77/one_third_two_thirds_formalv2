import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065340342728,[],[[33162390182300000,4,4,5],[48341880490890000,7,5,6],[24252615673850000000,1,7],[2417094024544000000000,5,6,7],[81675428410000000,1,0],[81675428410000000,1,1],[81675428410000000,1,2],[81675428410000000,1,3],[81675428410000000,1,4],[81675428410000000,1,5],[81675428410000000,1,6]]⟩
def wire : List Int := (([8,7,-20260454833586,19,0,0,0,2482434367269,0,0,1,1,0,2474266824428,0,1,0,8167542841,2,1,0,2474266824428,0,1,0,8167542841,3,2,1,2466099281587,0,2,2,16335085682,1,16335085682,5,2,1,2466099281587,0,1,1,16335085682,7,3,1,6100705422945] ++ [0,2,5,-10903818424074,3,-10903818424074,15,4,1,6116680100157,0,1,7,-63898708848,23,4,1,5736771758229,0,1,7,1455734658864,31,5,1,5752746435441,0,2,23,-79873386060,15,1819668323580,47,5,1,380268750397,0,1,15,28682056748800,63,6,1,16335085681,0,2,47,2183601988296]) ++ ([31,34418468098560,71,4,1,6092537880105,0,1,7,32670171360,79,5,1,6108512557317,0,2,71,-79873386060,15,40837714200,87,5,1,5728604215389,0,2,71,1819668323580,23,40837714200,95,6,1,5744578892601,0,3,87,-95848063272,79,2183601988296,31,49005257040,111,6,1,372101207557,0,2] ++ [79,34418468098560,47,49005257040,127,7,1,8167542841,0,3,111,2547535653012,95,40154879448320,63,57172799880,223,7,1,5736411349760,0,1,95,57172799887,255,8,1,0,0,2,223,45891290798080,127,65340342728]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255],19,255,-20260454833586,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2482434367269,0,20044957375305,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨1,2474266824428,0,20036789832464,[(0, 8167542841)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2474266824428,0,20036789832464,[(0, 8167542841)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨3,2466099281587,0,20020454746782,[(2, 16335085682),(1, 16335085682)],[3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2466099281587,0,20020454746782,[(1, 16335085682)],[5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6100705422945,0,30924273170856,[(5, -10903818424074),(3, -10903818424074)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6116680100157,0,30988171879704,[(7, -63898708848)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5736771758229,0,34461107855108,[(7, 1455734658864)],[23,31,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5752746435441,0,34540981241168,[(23, -79873386060),(15, 1819668323580)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,380268750397,0,2306115130904,[(15, 28682056748800)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,16335085681,0,122513142608,[(47, 2183601988296),(31, 34418468098560)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6092537880105,0,36951470708240,[(7, 32670171360)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6108512557317,0,37031344094300,[(71, -79873386060),(15, 40837714200)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5728604215389,0,40124371727776,[(71, 1819668323580),(23, 40837714200)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5744578892601,0,40220219791048,[(87, -95848063272),(79, 2183601988296),(31, 49005257040)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,372101207557,0,2612875995740,[(79, 34418468098560),(47, 49005257040)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,8167542841,0,65340342728,[(111, 2547535653012),(95, 40154879448320),(63, 57172799880)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,5736411349760,0,45891290798080,[(95, 57172799887)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 45891290798080),(127, 65340342728)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 54, 558822451928928),(17, 18, -527435373195540),(16, 36, 257862338420820),(15, 9, 12043570192059),(14, 18, -528464483593506),(13, 6, -176791891170810),(12, 6, -187049416402866),(11, 3, -93321301373331),(10, 9, 28053045676479),(9, 3, -7564837767555),(8, 6, -177443731112214),(7, 3, -89052107910819),(6, 3, -93611008013955),(5, 3, -93419311887411),(4, 1, -20235952205063),(3, 2, -40471904410126),(2, 1, -20252287290745),(1, 1, -20252287290745),(0, 1, -20260454833586)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10241

namespace NOTTKernel.R10241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10241

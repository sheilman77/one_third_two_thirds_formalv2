import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002530536075,[],[[520932523950300000,0,3,4],[299753245549900000,0,6,7],[89657115249900000,4,1,2],[896571152499000000,27,9418],[2811706750000000,1,0],[2811706750000000,1,1],[2811706750000000,1,2],[2811706750000000,1,3],[2811706750000000,1,4],[2811706750000000,1,5],[2811706750000000,1,6],[2811706750000000,1,7],[2811706750000000,1,8]]⟩
def wire : List Int := (([9,6,-10849953225291,20,0,0,0,964372068474,-5379426914994,0,1,1,0,1029361277701,-5379426914994,1,0,-64989209227,2,1,1,2249365399,0,1,0,962122703075,3,2,1,67238574626,0,2,2,-129978418454,1,1924245406150,5,2,1,1860380879624,-5379426914994,1,1,-1662039203846,7,3,1,898258176549] ++ [0,2,5,2886368109225,3,-2493058805769,9,2,1,1029080107026,-5379426914994,1,1,562341350,11,3,1,66957403951,0,2,9,2886368109225,3,843512025,13,3,1,1860099708949,-5379426914994,2,9,-2493058805769,5,843512025,15,4,1,897977005874,0,3,13,3848490812300,11,-3324078407692,7,1124682700,23,4]) ++ ([1,897977005874,0,1,7,5210449922203,31,5,1,897695835199,0,2,23,1405853375,15,1405853375,55,5,1,897695835199,0,1,23,1405853375,63,6,1,897414664524,0,2,55,1687024050,31,1687024050,95,6,1,897414664524,0,1,31,1687024050,127,7,1,897133493849,0,2] ++ [95,1968194725,63,1968194725,191,7,1,897133493849,0,1,63,2999500650224,255,8,1,896852323174,0,2,191,2249365400,127,2249365400,447,8,1,281170675,0,1,191,7174818585392,511,9,1,0,0,2,447,2530536075,255,8071670908566]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,447,511],20,511,-10849953225291,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,964372068474,-5379426914994,5587890735070,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,447,511]⟩] [⟨1,1029361277701,-5379426914994,6679991856599,[(0, -64989209227)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2249365399,0,4625768031995,[(0, 962122703075)],[2,3,7,11,15,23,31,55,63,95,127,191,255,447,511]⟩] [⟨3,67238574626,0,4755746450449,[(2, -129978418454),(1, 1924245406150)],[3,7,11,15,23,31,55,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1860380879624,-5379426914994,10966474138041,[(1, -1662039203846)],[5,7,13,15,23,31,55,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,898258176549,0,8080106028816,[(5, 2886368109225),(3, -2493058805769)],[7,15,23,31,55,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1029080107026,-5379426914994,7641271047649,[(1, 562341350)],[9,11,13,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,66957403951,0,4754902938424,[(9, 2886368109225),(3, 843512025)],[11,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1860099708949,-5379426914994,11927472158416,[(9, -2493058805769),(5, 843512025)],[13,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,897977005874,0,8078981346116,[(13, 3848490812300),(11, -3324078407692),(7, 1124682700)],[15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,897977005874,0,8078981346116,[(7, 5210449922203)],[23,31,55,63,95,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,897695835199,0,8077575492741,[(23, 1405853375),(15, 1405853375)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,897695835199,0,8077575492741,[(23, 1405853375)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,897414664524,0,8075888468691,[(55, 1687024050),(31, 1687024050)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,897414664524,0,8075888468691,[(31, 1687024050)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,897133493849,0,8073920273966,[(95, 1968194725),(63, 1968194725)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,897133493849,0,7177349121467,[(63, 2999500650224)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,896852323174,0,8071670908566,[(191, 2249365400),(127, 2249365400)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,281170675,0,2530536075,[(191, 7174818585392)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 2530536075),(255, 8071670908566)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(19, 53, 17285614104200),(18, 14, 17400470282064),(17, 39, -314945449116988),(16, 14, -83046989913424),(15, 25, -231986184454164),(14, 11, -106995390305729),(13, 14, -125039999016560),(12, 3, -18049669782981),(11, 11, -107013947570279),(10, 3, -18053887343106),(9, 8, -88975524614298),(8, 2, -36742430855264),(7, 3, -27034830928931),(6, 1, -16293807008162),(5, 3, -33685237109715),(4, 1, -17956408553358),(3, 2, -19008505969038),(2, 1, -9887830522216),(1, 1, -16294369349512),(0, 1, -16229380140285)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,18,[]⟩,⟨7,8,[]⟩,⟨9,62,[]⟩]
def batchB005 : List Choice := [⟨11,17,[]⟩,⟨13,17,[]⟩,⟨15,5,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R06483

namespace NOTTKernel.R06483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06483

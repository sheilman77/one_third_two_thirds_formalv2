import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039360564927,[],[[16362844997000000,4,6,7],[6013345536000000000,5,4,7],[4836371550030000,28,5,7,3],[24969933272320000000,32,8,200,1849,9245,3],[43733961030000000,1,0],[43733961030000000,1,1],[43733961030000000,1,2],[43733961030000000,1,3],[43733961030000000,1,4],[43733961030000000,1,5],[43733961030000000,1,6],[43733961030000000,1,7],[43733961030000000,1,8]]⟩
def wire : List Int := (([9,7,-39756392102131,23,0,0,0,5033347219389,0,0,1,1,0,5028973823286,0,1,0,4373396103,2,1,0,5028973823286,0,1,0,4373396103,3,2,1,5024600427183,0,2,2,8746792206,1,8746792206,5,2,1,5024600427183,0,1,1,8746792206,7,3,1,5026240376616] ++ [0,2,5,-4919848299,3,-4919848299,15,4,1,5033779131671,0,1,7,-30155020220,23,4,1,5009840289441,0,1,7,65600348700,31,5,1,5029291195654,0,2,23,-97254531065,15,22439680085,47,5,1,193034185538,0,1,15,24203724730665,63,6,1,188546249521,0,2,47,26927616102]) ++ ([31,29044469676798,79,5,1,4853865134441,0,1,15,899569986150,95,6,1,4849377198424,0,2,79,26927616102,31,1079483983380,111,6,1,13120188308,0,2,79,29044469676798,47,1079483983380,127,7,1,8632252291,0,3,111,31415552119,95,33885214622931,63,1259397980610,159,6,1,10019018993930,0,1] ++ ([31,-29938366789656,191,7,1,5178274047797,0,2,159,33885214622931,63,-34928094587932,223,7,1,9839104996700,0,2,159,1259397980610,95,-34928094587932,255,8,1,4998360050567,0,3,223,38725959569064,191,1439311977840,127,-39917822386208,415,7,1,5020658943363,0,1,159,34988520353969,447,8,1,179913997230,0,2] ++ [415,38725959569064,191,39986880404536,479,8,1,4840744946133,0,2,415,1439311977840,223,39986880404536,511,9,1,0,0,3,479,43566704515197,447,1619225975070,255,44985240455103])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511],23,511,-39756392102131,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5033347219389,0,30360087654849,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨1,5028973823286,0,30355714258746,[(0, 4373396103)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5028973823286,0,30355714258746,[(0, 4373396103)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5024600427183,0,30346967466540,[(2, 8746792206),(1, 8746792206)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5024600427183,0,30346967466540,[(1, 8746792206)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5026240376616,0,30351887314839,[(5, -4919848299),(3, -4919848299)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5033779131671,0,30382042335059,[(7, -30155020220)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5009840289441,0,35274031195238,[(7, 65600348700)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5029291195654,0,35371285726303,[(23, -97254531065),(15, 22439680085)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,193034185538,0,6178317604394,[(15, 24203724730665)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,188546249521,0,6326816049505,[(47, 26927616102),(31, 29044469676798)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4853865134441,0,34143303297812,[(15, 899569986150)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4849377198424,0,38952632691826,[(79, 26927616102),(31, 1079483983380)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,13120188308,0,5098833621014,[(79, 29044469676798),(47, 1079483983380)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,8632252291,0,5067418068895,[(111, 31415552119),(95, 33885214622931),(63, 1259397980610)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,10019018993930,0,75333705898103,[(31, -29938366789656)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,5178274047797,0,41606106379606,[(159, 33885214622931),(63, -34928094587932)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9839104996700,0,83553584919733,[(159, 1259397980610),(95, -34928094587932)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4998360050567,0,44985240455103,[(223, 38725959569064),(191, 1439311977840),(127, -39917822386208)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨19,5020658943363,0,40345185544134,[(159, 34988520353969)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,179913997230,0,1619225975070,[(415, 38725959569064),(191, 39986880404536)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,4840744946133,0,43566704515197,[(415, 1439311977840),(223, 39986880404536)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 43566704515197),(447, 1619225975070),(255, 44985240455103)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(22, 96, 402411722961234),(21, 21, -673587085885371),(20, 21, -16409922090048),(19, 6, -208306337754348),(18, 54, -2285698793934516),(17, 15, -1073719826066103),(16, 15, -640262547818124),(15, 6, -418237459878162),(14, 24, -216167755984857),(13, 6, -72988335563067),(12, 9, -348685902780213),(11, 3, -116636330388573),(10, 9, -110983524386160),(9, 3, -46723866155028),(8, 6, -238607259140226),(7, 3, -119047774240263),(6, 3, -119335040347023),(5, 3, -119244575286363),(4, 1, -39743271913822),(3, 2, -79486543827644),(2, 1, -39752018706028),(1, 1, -39752018706028),(0, 1, -39756392102131)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨15,24,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,21,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10296

namespace NOTTKernel.R10296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10296

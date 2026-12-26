import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009994273426,[],[[46094977274360000,7,5,6],[1443762493154000000000,5,6,8],[39050227256400000,32,7,20000,171607,9245,3],[15828676171415000000,32,8,200,1849,9245,3],[11104748250000000,1,0],[11104748250000000,1,1],[11104748250000000,1,2],[11104748250000000,1,3],[11104748250000000,1,4],[11104748250000000,1,5],[11104748250000000,1,6],[11104748250000000,1,7],[11104748250000000,1,8]]⟩
def wire : List Int := (([9,7,-34496424010834,21,0,0,0,3956734052835,0,0,1,1,0,3955623578010,0,1,0,1110474825,2,1,0,3955623578010,0,1,0,1110474825,3,2,1,3954513103185,0,2,2,2220949650,1,2220949650,5,2,1,3954513103185,0,1,1,2220949650,7,3,1,3953402628360] ++ [0,2,5,3331424475,3,3331424475,15,4,1,6541745306844,0,1,7,-10353370713936,23,4,1,3952292153535,0,1,7,4441899300,31,5,1,6540634832019,0,2,23,-12941713392420,15,5552374125,47,5,1,785446444429,0,1,15,28781494312075,63,6,1,784335969604,0,2,47,6662848950]) ++ ([31,34537793174490,79,5,1,8262607573147,0,1,15,-8604311331515,95,6,1,8261497098322,0,2,79,6662848950,31,-10325173597818,111,6,1,2506308710732,0,2,79,34537793174490,47,-10325173597818,127,7,1,2505198235907,0,3,111,7773323775,95,40294092036905,63,-12046035864121,159,6,1,5758519812066,0,1] ++ ([31,4692690119718,191,7,1,2220949651,0,2,159,40294092036905,63,5474805139671,223,7,1,7479382078369,0,2,159,-12046035864121,95,5474805139671,255,8,1,1723083215954,0,3,223,46050390899320,191,-13766898130424,127,6256920159624,383,8,1,782115019953,0,1,127,13784665727632,511,9,1,0,0,2] ++ [383,7039035179577,255,15507748943586])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511],21,511,-34496424010834,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3956734052835,0,25657105248872,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨1,3955623578010,0,25655994774047,[(0, 1110474825)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,3955623578010,0,25655994774047,[(0, 1110474825)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨3,3954513103185,0,25653773824397,[(2, 2220949650),(1, 2220949650)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3954513103185,0,25653773824397,[(1, 2220949650)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3953402628360,0,25650442399922,[(5, 3331424475),(3, 3331424475)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6541745306844,0,36003813113858,[(7, -10353370713936)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3952292153535,0,28811735734903,[(7, 4441899300)],[23,31,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6540634832019,0,41753449127323,[(23, -12941713392420),(15, 5552374125)],[31,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,785446444429,0,7222318801783,[(15, 28781494312075)],[47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,784335969604,0,7215655952833,[(47, 6662848950),(31, 34537793174490)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,8262607573147,0,55369267405474,[(15, -8604311331515)],[79,95,111,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,8261497098322,0,61117792944114,[(79, 6662848950),(31, -10325173597818)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2506308710732,0,20831474230984,[(79, 34537793174490),(47, -10325173597818)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2505198235907,0,20823700907209,[(111, 7773323775),(95, 40294092036905),(63, -12046035864121)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5758519812066,0,42034942850067,[(31, 4692690119718)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2220949651,0,1740850813162,[(159, 40294092036905),(63, 5474805139671)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,7479382078369,0,61558139842906,[(159, -12046035864121),(95, 5474805139671)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1723083215954,0,15507748943586,[(223, 46050390899320),(191, -13766898130424),(127, 6256920159624)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,782115019953,0,7039035179577,[(127, 13784665727632)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 7039035179577),(255, 15507748943586)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(20, 78, 128747039868138),(19, 24, -167577481322052),(18, 54, -710030766073302),(17, 15, -770707883811636),(16, 15, -75331898840862),(15, 6, -248637695751789),(14, 24, -498409458785220),(13, 6, -135889383583224),(12, 9, -499067219132160),(11, 3, -160342329622005),(10, 9, -117732001567542),(9, 3, -48184912691235),(8, 6, -276793836470097),(7, 3, -103455957787752),(6, 3, -134529395627460),(5, 3, -103469283485652),(4, 1, -34493092586359),(3, 2, -68986185172718),(2, 1, -34495313536009),(1, 1, -34495313536009),(0, 1, -34496424010834)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,13,[]⟩,⟨15,11,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩]
def batchB013 : List Choice := [⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R10295

namespace NOTTKernel.R10295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10295

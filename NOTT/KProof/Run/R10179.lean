import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004279377656,[],[[727907515310500000,0,3,4],[132193165841900000,0,5,6],[6994965942380000,7,3,4],[7000315164450000000,1,7],[5349222070000000,1,0],[5349222070000000,1,1],[5349222070000000,1,2],[5349222070000000,1,3],[5349222070000000,1,4],[5349222070000000,1,5],[5349222070000000,1,6]]⟩
def wire : List Int := (([8,7,-9209483967772,17,0,0,0,703775971893,0,0,1,1,0,703241049686,0,1,0,534922207,2,1,0,703241049686,0,1,0,534922207,3,2,1,702706127479,0,2,2,1069844414,1,1069844414,5,2,1,702706127479,0,1,1,1069844414,7,3,1,876031083770] ++ [0,2,5,-519974868873,3,-519974868873,15,4,1,2139688828,0,1,7,3495565579768,23,4,1,1574992755801,0,1,7,4483228464981,31,5,1,701101360859,0,2,23,4369456974710,15,-3494808360155,39,4,1,875496161563,0,1,7,2139688828,47,5,1,1604766621,0,2,39,4369456974710]) ++ ([15,2674611035,55,5,1,1574457833594,0,2,39,3784266792950,23,2674611035,63,6,1,700566438652,0,3,55,5243348369652,47,-4193770032186,31,3209533242,95,6,1,700566438652,0,1,31,1325141191661,127,7,1,700031516445,0,2,95,3744455449,63,3744455449,223,7,1,534922207,0,1] ++ [95,4900220615115,255,8,1,0,0,2,223,4279377656,127,5600252131560]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,223,255],17,255,-9209483967772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,703775971893,0,4390096643374,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,703241049686,0,4389561721167,[(0, 534922207)],[1,3,5,7,15,23,31,39,47,55,63,95,127,223,255]⟩] [⟨2,703241049686,0,4389561721167,[(0, 534922207)],[2,3,7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,702706127479,0,4388491876753,[(2, 1069844414),(1, 1069844414)],[3,7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,702706127479,0,4388491876753,[(1, 1069844414)],[5,7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,876031083770,0,4908466745626,[(5, -519974868873),(3, -519974868873)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2139688828,0,1412901165858,[(7, 3495565579768)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1574992755801,0,9976663094961,[(7, 4483228464981)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,701101360859,0,5607206120251,[(23, 4369456974710),(15, -3494808360155)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,875496161563,0,5779683529533,[(7, 2139688828)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1604766621,0,1410226554823,[(39, 4369456974710),(15, 2674611035)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1574457833594,0,10847344956661,[(39, 3784266792950),(23, 2674611035)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,700566438652,0,5603996587009,[(55, 5243348369652),(47, -4193770032186),(31, 3209533242)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,700566438652,0,4904499992771,[(31, 1325141191661)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,700031516445,0,5600252131560,[(95, 3744455449),(63, 3744455449)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,534922207,0,4279377656,[(95, 4900220615115)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 4279377656),(127, 5600252131560)],[255]⟩])))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(16, 30, 22413140638443),(15, 6, 5545374398424),(14, 24, -117563961183357),(13, 6, -23855949292266),(12, 18, -93797878821867),(11, 6, -33550195746762),(10, 6, -34757613857121),(9, 3, -29177143143588),(8, 6, -31806796442232),(7, 3, -15733876815129),(6, 3, -18696865470768),(5, 3, -29183562210072),(4, 1, -9207879201151),(3, 2, -18415758402302),(2, 1, -9208949045565),(1, 1, -9208949045565),(0, 1, -9209483967772)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,41,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨15,14,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10179

namespace NOTTKernel.R10179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10179

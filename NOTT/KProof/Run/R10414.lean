import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012833552250,[],[[184074402843300000,4,4,5],[322719350859700000,4,6,7],[24335330525030000,7,7,8],[12492647052335000000,32,8,200,1849,9245,3],[14259502500000000,1,0],[14259502500000000,1,1],[14259502500000000,1,2],[14259502500000000,1,3],[14259502500000000,1,4],[14259502500000000,1,5],[14259502500000000,1,6],[14259502500000000,1,7],[14259502500000000,1,8]]⟩
def wire : List Int := (([9,7,-20398873357498,25,0,0,0,2511362962713,0,0,1,1,0,2509937012463,0,1,0,1425950250,2,1,0,2509937012463,0,1,0,1425950250,3,2,1,2508511062213,0,2,2,2851900500,1,2851900500,5,2,1,2508511062213,0,1,1,2851900500,7,3,1,2641091277233] ++ [0,2,5,-397740645060,3,-397740645060,15,4,1,3378526132453,0,1,7,-2949739420880,23,4,1,664915133281,0,1,7,7904704575808,31,5,1,1637289675927,0,2,23,-4861872713230,15,8706182282630,47,5,1,5318777732793,0,1,15,-9701258001700,63,6,1,3577541276267,0,2,47,10447418739156]) ++ ([31,-11641509602040,111,6,1,1855218586521,0,1,47,20781354877632,127,7,1,113982129995,0,2,111,12188655195682,63,24244914023904,159,6,1,1589729854146,0,1,31,285358930686,191,7,1,3529981454486,0,2,159,-13581761202380,63,332918752467,255,8,1,66422308214,0,2,191,27708473170176,127,380478574248] ++ ([271,5,1,3312103824239,0,1,15,332111541070,287,6,1,1570867367713,0,2,271,10447418739156,31,398533849284,303,6,1,5252355424579,0,2,271,-11641509602040,47,398533849284,319,7,1,3511118968053,0,3,303,12188655195682,287,-13581761202380,63,464956157498,367,7,1,1788796278307,0,2,303,24244914023904] ++ [111,464956157498,383,8,1,47559821781,0,3,367,13929891652208,319,27708473170176,127,531378465712,415,7,1,1523307545932,0,2,287,332918752467,159,464956157498,447,8,1,3463559146272,0,3,415,-15522012802720,319,380478574248,191,531378465712,511,9,1,0,0,3,447,31172032316448,383,428038396029,255,597800773926])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511],25,511,-20398873357498,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2511362962713,0,16212190351873,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] [⟨1,2509937012463,0,16210764401623,[(0, 1425950250)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,2509937012463,0,16210764401623,[(0, 1425950250)],[2,3,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend [⟨3,2508511062213,0,16207912501123,[(2, 2851900500),(1, 2851900500)],[3,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2508511062213,0,16207912501123,[(1, 2851900500)],[5,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2641091277233,0,16605653146183,[(5, -397740645060),(3, -397740645060)],[7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3378526132453,0,22269003566235,[(7, -2949739420880)],[15,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,664915133281,0,8700948570375,[(7, 7904704575808)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1637289675927,0,13562821283605,[(23, -4861872713230),(15, 8706182282630)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5318777732793,0,33929426935055,[(15, -9701258001700)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3577541276267,0,25204330885645,[(47, 10447418739156),(31, -11641509602040)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,1855218586521,0,13148072057423,[(47, 20781354877632)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,113982129995,0,959416861741,[(111, 12188655195682),(63, 24244914023904)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1589729854146,0,14724512741722,[(31, 285358930686)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,3529981454486,0,28306273944102,[(159, -13581761202380),(63, 332918752467)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,66422308214,0,597800773926,[(191, 27708473170176),(127, 380478574248)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3312103824239,0,25002169102981,[(15, 332111541070)],[271,287,303,319,367,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,1570867367713,0,14554750363825,[(271, 10447418739156),(31, 398533849284)],[287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5252355424579,0,38602844072141,[(271, -11641509602040),(47, 398533849284)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3511118968053,0,28136511566205,[(303, 12188655195682),(287, -13581761202380),(63, 464956157498)],[319,383,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨20,1788796278307,0,14357930048237,[(303, 24244914023904),(111, 464956157498)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,47559821781,0,428038396029,[(367, 13929891652208),(319, 27708473170176),(127, 531378465712)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1523307545932,0,15650019513728,[(287, 332918752467),(159, 464956157498)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,3463559146272,0,31172032316448,[(415, -15522012802720),(319, 380478574248),(191, 531378465712)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 31172032316448),(383, 428038396029),(255, 597800773926)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447]⟩
def initial : Sparse.Cells := [(24, 126, 290797112457870),(23, 54, -1475023775362374),(22, 15, -225710658956103),(21, 45, 59676025166640),(20, 9, -95410403550636),(19, 24, -621253754681478),(18, 6, -204288820076286),(17, 9, -134852625519546),(16, 3, -70229892094854),(15, 27, -12547231151895),(14, 15, -412331332451625),(13, 6, -96644039153748),(12, 12, -20408739143886),(11, 3, -37985936090268),(10, 9, -237192994855800),(9, 3, -100330000723164),(8, 6, -98356192737864),(7, 3, -38662894728000),(6, 3, -71226226718064),(5, 3, -62377008455424),(4, 1, -20394595506748),(3, 2, -40789191013496),(2, 1, -20397447407248),(1, 1, -20397447407248),(0, 1, -20398873357498)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,2,[]⟩,⟨127,8,[1,2,4,6]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10414

namespace NOTTKernel.R10414
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10414

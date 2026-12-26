import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003445857711,[],[[662829548836700000,0,3,4],[211294931326600000,0,6,7],[6196445292770000,7,7,8],[63911066909000000,6,8],[3828730790000000,1,0],[3828730790000000,1,1],[3828730790000000,1,2],[3828730790000000,1,3],[3828730790000000,1,4],[3828730790000000,1,5],[3828730790000000,1,6],[3828730790000000,1,7],[3828730790000000,1,8]]⟩
def wire : List Int := (([9,7,-9452356498918,31,0,0,0,642556526799,0,0,1,1,0,642173653720,0,1,0,382873079,2,1,0,642173653720,0,1,0,382873079,3,2,1,641790780641,0,2,2,765746158,1,765746158,5,2,1,855240720619,0,1,1,-426134133798,7,3,1,854857847540] ++ ([0,2,5,1148619237,3,-639201200697,11,3,1,641407907562,0,1,3,1148619237,15,4,1,854474974461,0,2,11,-852268267596,7,1531492316,21,3,1,854857847540,0,1,5,6629444107604,23,4,1,854474974461,0,2,21,1531492316,7,6629826980683,31,5,1,854092101382,0,2] ++ [23,1914365395,15,1914365395,47,5,1,854092101382,0,1,15,1914365395,63,6,1,853709228303,0,2,47,2297238474,31,2297238474,87,5,1,854092101382,0,1,23,1914365395,95,6,1,853709228303,0,2,87,2297238474,31,2297238474,127,7,1,853326355224,0,2,95,2680111553])) ++ (([63,2680111553,191,7,1,79669178196,0,1,63,7531229664015,255,8,1,79286305117,0,2,191,3062984632,127,6192320400856,261,3,1,775954415502,0,1,5,237858915351,263,4,1,775571542423,0,2,261,1531492316,7,317145220468,271,5,1,775188669344,0,2,263,1914365395,15,396431525585] ++ [277,4,1,775571542423,0,2,261,6629826980683,21,317145220468,279,5,1,775188669344,0,3,277,1914365395,263,6630209853762,23,396431525585,287,6,1,774805796265,0,3,279,2297238474,271,2297238474,31,475717830702,303,6,1,774805796265,0,2,271,2297238474,47,475717830702,319,7,1,774422923186]) ++ ([0,3,303,2680111553,287,2680111553,63,555004135819,343,6,1,774805796265,0,2,279,2297238474,87,475717830702,351,7,1,774422923186,0,3,343,2680111553,287,2680111553,95,555004135819,383,8,1,774040050107,0,3,351,3062984632,319,3062984632,127,634290440936,447,8,1,382873079,0,2] ++ [319,8305269714122,191,634290440936,511,9,1,0,0,3,447,3445857711,383,6966360450963,255,713576746053])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,261,263,271,277,279,287,303,319,343,351,383,447,511],31,511,-9452356498918,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,642556526799,0,6062817833209,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,261,263,271,277,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,642173653720,0,6062434960130,[(0, 382873079)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,261,263,271,277,279,287,303,319,343,351,383,447,511]⟩] [⟨2,642173653720,0,6062434960130,[(0, 382873079)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,641790780641,0,6061669213972,[(2, 765746158),(1, 765746158)],[3,7,11,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,855240720619,0,6915468973884,[(1, -426134133798)],[5,7,15,21,23,31,47,63,87,95,127,191,255,261,263,271,277,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,854857847540,0,6914320354647,[(5, 1148619237),(3, -639201200697)],[7,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,641407907562,0,6060520594735,[(3, 1148619237)],[11,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,854474974461,0,6912788862331,[(11, -852268267596),(7, 1531492316)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,854857847540,0,6914320354647,[(5, 6629444107604)],[21,23,31,63,87,95,127,191,255,277,279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,854474974461,0,6912788862331,[(21, 1531492316),(7, 6629826980683)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,854092101382,0,6910874496936,[(23, 1914365395),(15, 1914365395)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,854092101382,0,6910874496936,[(15, 1914365395)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,853709228303,0,6908577258462,[(47, 2297238474),(31, 2297238474)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,854092101382,0,6910874496936,[(23, 1914365395)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,853709228303,0,6908577258462,[(87, 2297238474),(31, 2297238474)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,853326355224,0,6905897146909,[(95, 2680111553),(63, 2680111553)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,79669178196,0,637736298647,[(63, 7531229664015)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,79286305117,0,713576746053,[(191, 3062984632),(127, 6192320400856)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,775954415502,0,6977846643333,[(5, 237858915351)],[261,263,271,277,279,287,303,319,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,775571542423,0,6976315151017,[(261, 1531492316),(7, 317145220468)],[263,271,279,287,303,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,775188669344,0,6974400785622,[(263, 1914365395),(15, 396431525585)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,775571542423,0,6976315151017,[(261, 6629826980683),(21, 317145220468)],[277,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,775188669344,0,6974400785622,[(277, 1914365395),(263, 6630209853762),(23, 396431525585)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,774805796265,0,6972103547148,[(279, 2297238474),(271, 2297238474),(31, 475717830702)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,774805796265,0,6972103547148,[(271, 2297238474),(47, 475717830702)],[303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,774422923186,0,6969423435595,[(303, 2680111553),(287, 2680111553),(63, 555004135819)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,774805796265,0,6972103547148,[(279, 2297238474),(87, 475717830702)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,774422923186,0,6969423435595,[(343, 2680111553),(287, 2680111553),(95, 555004135819)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,774040050107,0,6966360450963,[(351, 3062984632),(319, 3062984632),(127, 634290440936)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,382873079,0,3445857711,[(319, 8305269714122),(191, 634290440936)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 3445857711),(383, 6966360450963),(255, 713576746053)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,261,263,271,277,279,287,303,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(30, 249, 119103210609237),(29, 70, 45152596417054),(28, 138, -882871867866648),(27, 55, -288716330967272),(26, 14, -41473960907232),(25, 56, -419587647217858),(24, 14, -135662083536042),(23, 28, -177136044443274),(22, 10, -29992033557536),(21, 2, -5941940295168),(20, 9, -87413081782505),(19, 4, -38745058991722),(18, 1, -9640248844286),(17, 41, -34033116802006),(16, 14, -9234926529024),(15, 27, -192033722880942),(14, 13, -77433944067639),(13, 4, -13407771057244),(12, 14, -114672141825234),(11, 5, -50648266053313),(10, 9, -64056037110557),(9, 4, -13415428518824),(8, 1, -3248663652033),(7, 5, -50657837880288),(6, 2, -18900118520888),(5, 3, -30057777301156),(4, 1, -9878107759637),(3, 2, -18902415759362),(2, 1, -9451973625839),(1, 1, -9451973625839),(0, 1, -9452356498918)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,35,[]⟩,⟨5,34,[]⟩,⟨7,19,[]⟩]
def batchB003 : List Choice := [⟨11,26,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,5,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨261,11,[]⟩,⟨263,3,[]⟩,⟨271,4,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,2,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09428

namespace NOTTKernel.R09428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09428

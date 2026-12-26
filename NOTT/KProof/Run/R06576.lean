import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004064682285,[],[[30737551017750000,7,2,3],[34617638372300000,2,6,7],[31601370290040000,7,7,8],[307375510177500000,6,8],[4516313650000000,1,0],[4516313650000000,1,1],[4516313650000000,1,2],[4516313650000000,1,3],[4516313650000000,1,4],[4516313650000000,1,5],[4516313650000000,1,6],[4516313650000000,1,7],[4516313650000000,1,8]]⟩
def wire : List Int := (([9,2,-29732832576022,29,0,0,0,3077819784057,0,0,1,1,0,3841349983239,0,1,0,-763530199182,2,1,1,4148679435717,0,1,0,-1070859651660,3,2,1,4912209634899,0,2,2,-1527060398364,1,-2141719303320,5,2,1,3161419553,0,1,1,7676377127372,7,3,1,1074021071213] ++ ([0,2,5,-3212578954980,3,11514565691058,9,2,1,6914653453649,0,1,1,-6146606940820,11,3,1,7985513105309,0,2,9,-3212578954980,3,-9219910411230,13,3,1,3076464889963,0,2,9,11514565691058,5,-9219910411230,15,4,1,4147324541623,0,3,13,-4283438606640,11,15352754254744,7,-12293213881640,23,4] ++ [1,1073569439848,0,1,7,1806525460,31,5,1,4146872910258,0,2,23,-15366517352050,15,2258156825,63,6,1,4146421278893,0,1,31,2709788190,95,6,1,3454068511447,0,1,31,4156826392866,127,7,1,3453616880082,0,2,95,3161419555,63,4849630791677,191,7,1,892733327412,0,1])) ++ ([63,22775815660367,255,8,1,199928928601,0,2,191,5542435190488,127,26029503611848,258,2,1,3948750507116,0,1,2,399857857202,259,3,1,4712280706298,0,2,258,-2290590597546,3,599786785803,263,4,1,874092142612,0,2,259,15352754254744,7,799715714404,267,4,1,7785584176708,0,2,259,-12293213881640] ++ ([11,799715714404,271,5,1,3947395613022,0,3,267,19190942818430,263,-15366517352050,15,999644643005,279,5,1,873640511247,0,2,263,2258156825,23,999644643005,287,6,1,3946943981657,0,3,279,-18439820822460,271,2709788190,31,1199573571606,319,7,1,3946492350292,0,2,287,3161419555,63,1399502500207,351,7] ++ [1,3254139582846,0,2,287,4849630791677,95,1399502500207,383,8,1,3253687951481,0,3,351,3613050920,319,5542435190488,127,1599431428808,447,8,1,692804398811,0,2,319,26029503611848,191,1599431428808,511,9,1,0,0,3,447,6235239589299,383,29283191563329,255,1799360357409])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,258,259,263,267,271,279,287,319,351,383,447,511],29,511,-29732832576022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3077819784057,0,18330325642681,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,258,259,263,267,271,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,3841349983239,0,19093855841863,[(0, -763530199182)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,259,263,267,271,279,287,319,351,383,447,511]⟩] [⟨2,4148679435717,0,24617562962165,[(0, -1070859651660)],[2,3,7,11,15,23,31,63,95,127,191,255,258,259,263,267,271,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4912209634899,0,26144623360529,[(2, -1527060398364),(1, -2141719303320)],[3,7,11,15,23,31,63,95,127,191,255,259,263,267,271,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3161419553,0,11417478714491,[(1, 7676377127372)],[5,7,13,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1074021071213,0,14630057669471,[(5, -3212578954980),(3, 11514565691058)],[7,15,23,31,63,95,127,191,255,263,271,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6914653453649,0,37353706237697,[(1, -6146606940820)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,7985513105309,0,45475333408023,[(9, -3212578954980),(3, -9219910411230)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3076464889963,0,25839140546639,[(9, 11514565691058),(5, -9219910411230)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4147324541623,0,30122579153279,[(13, -4283438606640),(11, 15352754254744),(7, -12293213881640)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1073569439848,0,14753803644404,[(7, 1806525460)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4146872910258,0,30120320996454,[(23, -15366517352050),(15, 2258156825)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4146421278893,0,30117611208264,[(31, 2709788190)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3454068511447,0,27832025388812,[(31, 4156826392866)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3453616880082,0,27828863969257,[(95, 3161419555),(63, 4849630791677)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,892733327412,0,7341795547897,[(63, 22775815660367)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,199928928601,0,1799360357409,[(191, 5542435190488),(127, 26029503611848)],[255,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,3948750507116,0,26892505612265,[(2, 399857857202)],[258,259,263,267,271,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨18,4712280706298,0,29183096209811,[(258, -2290590597546),(3, 599786785803)],[259,263,267,271,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,874092142612,0,13830341955067,[(259, 15352754254744),(7, 799715714404)],[263,271,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7785584176708,0,51461557227322,[(259, -12293213881640),(11, 799715714404)],[267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,3947395613022,0,32270614408892,[(267, 19190942818430),(263, -15366517352050),(15, 999644643005)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,873640511247,0,13828083798242,[(263, 2258156825),(23, 999644643005)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3946943981657,0,32267904620702,[(279, -18439820822460),(271, 2709788190),(31, 1199573571606)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,3946492350292,0,32264743201147,[(287, 3161419555),(63, 1399502500207)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3254139582846,0,29286804614249,[(287, 4849630791677),(95, 1399502500207)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3253687951481,0,29283191563329,[(351, 3613050920),(319, 5542435190488),(127, 1599431428808)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,692804398811,0,6235239589299,[(319, 26029503611848),(191, 1599431428808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 6235239589299),(383, 29283191563329),(255, 1799360357409)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,258,259,263,267,271,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(28, 219, 255304487203617),(27, 62, -394989127772293),(26, 124, -3324577053658044),(25, 51, -1389255916639508),(24, 51, -1628809974175824),(23, 40, -1282519402678659),(22, 9, -180932909597733),(21, 20, -587036247278520),(20, 6, -254208384800732),(19, 6, -115978544118812),(18, 3, -96463686100990),(17, 1, -30403834370480),(16, 33, -102208831549877),(15, 11, -111277583517605),(14, 22, -624547114588296),(13, 11, -316116273130206),(12, 11, -361811555781642),(11, 11, -361841363451732),(10, 3, -67966848348886),(9, 8, -247793028301296),(8, 2, -57168300084028),(7, 3, -123264204198034),(6, 1, -36642969716024),(5, 3, -67972267925266),(4, 1, -22819985647832),(3, 2, -64968834704570),(2, 1, -30803692227682),(1, 1, -30496362775204),(0, 1, -29732832576022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,18,[]⟩,⟨5,40,[]⟩,⟨7,16,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,7,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,10,[4,5,6,7,8,9]⟩,⟨255,6,[1,2,3,4,5]⟩,⟨258,4,[]⟩,⟨259,3,[]⟩,⟨263,4,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R06576

namespace NOTTKernel.R06576
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06576

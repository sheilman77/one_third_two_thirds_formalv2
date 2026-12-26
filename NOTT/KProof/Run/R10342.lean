import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031020515640,[],[[173462479242100000,4,6,7],[40621632016900000,7,7,8],[8406424011778000000,32,8,500,4721,9442,3],[34467239600000000,1,0],[34467239600000000,1,1],[34467239600000000,1,2],[34467239600000000,1,3],[34467239600000000,1,4],[34467239600000000,1,5],[34467239600000000,1,6],[34467239600000000,1,7],[34467239600000000,1,8]]⟩
def wire : List Int := (([9,7,-36163815806866,29,0,0,0,4234232521526,0,0,1,1,0,4230785797566,0,1,0,3446723960,2,1,0,4230785797566,0,1,0,3446723960,3,2,1,4227339073606,0,2,2,6893447920,1,6893447920,5,2,1,4227339073606,0,1,1,6893447920,7,3,1,5233543013427] ++ ([0,2,5,-3018611819463,3,-3018611819463,15,4,1,5230096289467,0,1,7,13786895840,23,4,1,5356376974356,0,1,7,-491335843716,31,5,1,5352930250396,0,2,23,17233619800,15,-614169804645,47,5,1,5352930250396,0,1,15,-614169804645,63,6,1,5475764211325,0,2,47,-737003765574] ++ [31,-737003765574,87,5,1,3492024773087,0,1,23,9321761006345,95,6,1,3488578049127,0,2,87,20680343760,31,11186113207614,127,7,1,3611412010056,0,2,95,-859837726503,63,13050465408883,175,6,1,1886013768499,0,1,47,20801498891382,191,7,1,2008847729428,0,2,175,-859837726503,63,24268415373279])) ++ ([255,8,1,144495528159,0,2,191,14914817610152,127,27735331855176,263,4,1,5089047485268,0,1,7,577982112636,271,5,1,5085600761308,0,2,263,17233619800,15,722477640795,279,5,1,5211881446197,0,2,263,-614169804645,23,722477640795,287,6,1,5208434722237,0,3,279,20680343760,271,-737003765574] ++ ([31,866973168954,303,6,1,5208434722237,0,2,271,-737003765574,47,866973168954,319,7,1,5331268683166,0,3,303,-859837726503,287,-859837726503,63,1011468697113,343,6,1,3347529244928,0,2,279,11186113207614,87,866973168954,351,7,1,3344082520968,0,3,343,24127067720,287,13050465408883,95,1011468697113,383,8] ++ [1,3466916481897,0,3,351,-982671687432,319,14914817610152,127,1155964225272,431,7,1,1741518240340,0,2,303,24268415373279,175,1011468697113,447,8,1,1864352201269,0,3,431,-982671687432,319,27735331855176,191,1155964225272,511,9,1,0,0,3,447,16779169811421,383,31202248337073,255,1300459753431])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511],29,511,-36163815806866,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4234232521526,0,32548283972074,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4230785797566,0,32544837248114,[(0, 3446723960)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨2,4230785797566,0,32544837248114,[(0, 3446723960)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4227339073606,0,32537943800194,[(2, 6893447920),(1, 6893447920)],[3,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4227339073606,0,32537943800194,[(1, 6893447920)],[5,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5233543013427,0,35556555619657,[(5, -3018611819463),(3, -3018611819463)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5230096289467,0,35542768723817,[(7, 13786895840)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5356376974356,0,37518395232209,[(7, -491335843716)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5352930250396,0,39362067089718,[(23, 17233619800),(15, -614169804645)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5352930250396,0,36156938528462,[(15, -614169804645)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5475764211325,0,40483692736862,[(47, -737003765574),(31, -737003765574)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,3492024773087,0,28196634225864,[(23, 9321761006345)],[87,95,127,255,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3488578049127,0,28175953882104,[(87, 20680343760),(31, 11186113207614)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3611412010056,0,29035791608607,[(95, -859837726503),(63, 13050465408883)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,1886013768499,0,15355439637080,[(47, 20801498891382)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2008847729428,0,16215277363583,[(175, -859837726503),(63, 24268415373279)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,144495528159,0,1300459753431,[(191, 14914817610152),(127, 27735331855176)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5089047485268,0,39345143351494,[(7, 577982112636)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5085600761308,0,39327909731694,[(263, 17233619800),(15, 722477640795)],[271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5211881446197,0,41429816924975,[(263, -614169804645),(23, 722477640795)],[279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5208434722237,0,43270042058524,[(279, 20680343760),(271, -737003765574),(31, 866973168954)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5208434722237,0,40064913497268,[(271, -737003765574),(47, 866973168954)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5331268683166,0,44514501666597,[(303, -859837726503),(287, -859837726503),(63, 1011468697113)],[319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3347529244928,0,30243703717361,[(279, 11186113207614),(87, 866973168954)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,3344082520968,0,30219576649641,[(343, 24127067720),(287, 13050465408883),(95, 1011468697113)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3466916481897,0,31202248337073,[(351, -982671687432),(319, 14914817610152),(127, 1155964225272)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,1741518240340,0,15796498123989,[(303, 24268415373279),(175, 1011468697113)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1864352201269,0,16779169811421,[(431, -982671687432),(319, 27735331855176),(191, 1155964225272)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 16779169811421),(383, 31202248337073),(255, 1300459753431)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(28, 180, 580571651720505),(27, 60, -825704276675730),(26, 12, -187639368060591),(25, 90, -2404028050916400),(24, 36, -976466385987342),(23, 9, -255755050534398),(22, 36, -1433333251515156),(21, 9, -352176598095825),(20, 18, -702837827972982),(19, 6, -234447662411484),(18, 6, -231038083919481),(17, 3, -115782316025439),(16, 30, -43662352312125),(15, 12, -205283114340399),(14, 3, -56912914415616),(13, 18, -516593022686718),(12, 9, -262102246723353),(11, 3, -91024986875460),(10, 9, -364206425104785),(9, 3, -119317411089762),(8, 6, -238255980124857),(7, 3, -118990269894495),(6, 3, -117474901675827),(5, 3, -117516262363347),(4, 1, -36153475634986),(3, 2, -72306951269972),(2, 1, -36160369082906),(1, 1, -36160369082906),(0, 1, -36163815806866)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10342

namespace NOTTKernel.R10342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10342

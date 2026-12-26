import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003408749343,[],[[888748624207100000,0,1,2],[14199340783400000,0,7,8],[14328735606700000,3,6,7,6],[4298589154940000,7,7,8],[39737407853400000,6,8],[3787499270000000,1,0],[3787499270000000,1,1],[3787499270000000,1,2],[3787499270000000,1,3],[3787499270000000,1,4],[3787499270000000,1,5],[3787499270000000,1,6],[3787499270000000,1,7],[3787499270000000,1,8]]⟩
def wire : List Int := (([9,7,-6987943735733,33,0,0,0,400782827875,0,0,1,1,0,400404077948,0,1,0,378749927,2,1,0,400404077948,0,1,0,378749927,3,2,1,543822550771,0,2,2,-286836945646,1,-286836945646,5,2,1,400025328021,0,1,1,8888243741925,7,3,1,543443800844] ++ ([0,2,5,-430255418469,3,1136249781,13,3,1,399646578094,0,1,5,1136249781,15,4,1,556390775032,0,2,13,-626976787752,7,-51787896752,19,3,1,543443800844,0,1,3,1136249781,23,4,1,543065050917,0,2,19,1514999708,7,1514999708,31,5,1,556012025105,0,2] ++ [23,-64734870940,15,1893749635,47,5,1,556012025105,0,1,15,1893749635,63,6,1,555633275178,0,2,47,2272499562,31,2272499562,79,5,1,399398944924,0,1,15,784959150540,95,6,1,399020194997,0,2,79,2272499562,31,941950980648,111,6,1,399020194997,0,2,79,2272499562])) ++ (([47,941950980648,127,7,1,398641445070,0,3,111,2651249489,95,2651249489,63,1098942810756,191,7,1,161841532378,0,1,63,2756542199600,255,8,1,4849702270,0,2,191,1255934640864,127,3150333942400,259,3,1,538972848501,0,1,3,156542514644,263,4,1,538594098574,0,2,259,1514999708] ++ [7,161392216914,271,5,1,551541072762,0,2,263,-64734870940,15,166241919184,275,4,1,538594098574,0,2,259,1514999708,19,161392216914,279,5,1,538215348647,0,3,275,1893749635,263,1893749635,23,166241919184,287,6,1,551162322835,0,3,279,-77681845128,271,2272499562,31,171091621454,303,6]) ++ ([1,551162322835,0,2,271,2272499562,47,171091621454,319,7,1,550783572908,0,3,303,2651249489,287,2651249489,63,175941323724,335,6,1,394549242654,0,2,271,941950980648,79,171091621454,351,7,1,394170492727,0,3,335,2651249489,287,1098942810756,95,175941323724,367,7,1,394170492727,0,3] ++ [335,2651249489,303,1098942810756,111,175941323724,383,8,1,393791742800,0,4,367,3029999416,351,3029999416,319,1255934640864,127,180791025994,447,8,1,156991830108,0,2,319,3150333942400,191,38797618160,511,9,1,0,0,3,447,1412926470972,383,3544125685200,255,43647320430])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447,511],33,511,-6987943735733,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,400782827875,0,3646754319731,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,400404077948,0,3646375569804,[(0, 378749927)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,400404077948,0,3646375569804,[(0, 378749927)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,543822550771,0,3933212515450,[(2, -286836945646),(1, -286836945646)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,400025328021,0,3358023624450,[(1, 8888243741925)],[5,7,13,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,543443800844,0,3932076265669,[(5, -430255418469),(3, 1136249781)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,399646578094,0,3356887374669,[(5, 1136249781)],[13,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,556390775032,0,3983864162421,[(13, -626976787752),(7, -51787896752)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,543443800844,0,3995176789224,[(3, 1136249781)],[19,23,31,63,95,127,191,255,275,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,543065050917,0,3993661789516,[(19, 1514999708),(7, 1514999708)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,556012025105,0,4058396660456,[(23, -64734870940),(15, 1893749635)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,556012025105,0,4058396660456,[(15, 1893749635)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,555633275178,0,4056124160894,[(47, 2272499562),(31, 2272499562)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,399398944924,0,3198905011881,[(15, 784959150540)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,399020194997,0,3196632512319,[(79, 2272499562),(31, 941950980648)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,399020194997,0,3196632512319,[(79, 2272499562),(47, 941950980648)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,398641445070,0,3193981262830,[(111, 2651249489),(95, 2651249489),(63, 1098942810756)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,161841532378,0,1299581961294,[(63, 2756542199600)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,4849702270,0,43647320430,[(191, 1255934640864),(127, 3150333942400)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,538972848501,0,4428538043521,[(3, 156542514644)],[259,263,271,275,279,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,538594098574,0,4427023043813,[(259, 1514999708),(7, 161392216914)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,551541072762,0,4491757914753,[(263, -64734870940),(15, 166241919184)],[271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,538594098574,0,4490123567368,[(259, 1514999708),(19, 161392216914)],[275,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,538215348647,0,4488229817733,[(275, 1893749635),(263, 1893749635),(23, 166241919184)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,551162322835,0,4565911662861,[(279, -77681845128),(271, 2272499562),(31, 171091621454)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,551162322835,0,4565911662861,[(271, 2272499562),(47, 171091621454)],[303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,550783572908,0,4563260413372,[(303, 2651249489),(287, 2651249489),(63, 175941323724)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,394549242654,0,3549806934105,[(271, 941950980648),(79, 171091621454)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,394170492727,0,3547155684616,[(335, 2651249489),(287, 1098942810756),(95, 175941323724)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,394170492727,0,3547155684616,[(335, 2651249489),(303, 1098942810756),(111, 175941323724)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,393791742800,0,3544125685200,[(367, 3029999416),(351, 3029999416),(319, 1255934640864),(127, 180791025994)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,156991830108,0,1412926470972,[(319, 3150333942400),(191, 38797618160)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 1412926470972),(383, 3544125685200),(255, 43647320430)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,259,263,271,275,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(32, 302, 111388068342281),(31, 71, -91736390068358),(30, 184, -564157823623222),(29, 34, -89039739972289),(28, 58, -200727797281698),(27, 13, -38094831968906),(26, 58, -258987863109030),(25, 13, -49684199902300),(24, 32, -159902893392739),(23, 14, -82047867020723),(22, 4, -28456435763714),(21, 9, -38439960384914),(20, 5, -26824620209150),(19, 2, -14235718833616),(18, 47, 12793952457839),(17, 13, -15972264654608),(16, 34, -94672287260385),(15, 8, -16988961474060),(14, 13, -40217945316014),(13, 4, -8816796895640),(12, 13, -51807313249408),(11, 4, -11949058499260),(10, 9, -39887797244454),(9, 5, -27615064390494),(8, 2, -14546531363342),(7, 4, -11956633497800),(6, 1, 1901815005900),(5, 3, -13076108025692),(4, 1, 1900678756119),(3, 2, -14548803862904),(2, 1, -6987564985806),(1, 1, -6987564985806),(0, 1, -6987943735733)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,35,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,13,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,10,[]⟩,⟨263,4,[]⟩,⟨271,0,[]⟩,⟨275,3,[]⟩,⟨279,2,[]⟩]
def batchB021 : List Choice := [⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R09898

namespace NOTTKernel.R09898
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09898

import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003062091565,[],[[77728718348600000,0,3,4],[382139759682700000,0,4,5],[500195849319300000,0,5,6],[56329750740000,7,5,6],[19686187571050000000,25,6,20,157],[4374416520000000,1,0],[4374416520000000,1,1],[4374416520000000,1,2],[4374416520000000,1,3],[4374416520000000,1,4],[4374416520000000,1,5],[4374416520000000,1,6]]⟩
def wire : List Int := (([7,4,-6309002304165,30,0,0,0,396785842984,0,0,1,1,1,396348401332,0,1,0,437441652,2,1,1,396348401332,0,1,0,437441652,3,2,1,397311035635,0,2,2,-1925268606,1,-1925268606,5,2,1,395910959680,0,1,1,874883304,7,3,1,396873593983] ++ ([0,2,5,-2887902909,3,1312324956,9,2,1,395910959680,0,1,1,874883304,11,3,1,396873593983,0,2,9,-2887902909,3,1312324956,13,3,1,395473518028,0,2,9,1312324956,5,1312324956,15,4,1,396436152331,0,3,13,-3850537212,11,1749766608,7,1749766608,23,4] ++ [1,396436152331,0,1,7,779036950094,31,5,1,395998710679,0,2,23,2187208260,15,2187208260,35,3,1,389840542955,0,1,3,3843809074867,39,4,1,389403101303,0,2,35,1749766608,7,3851279567547,43,4,1,389403101303,0,2,35,1749766608,11,3851279567547,47,5,1,388965659651])) ++ (([0,3,43,2187208260,39,2187208260,15,3858750060227,55,5,1,388965659651,0,2,39,779474391746,23,37352463400,63,6,1,388528217999,0,3,55,2624649912,47,2624649912,31,44822956080,67,3,1,8782817636,0,1,3,6167543147190,71,4,1,8345375984,0,2,67,1749766608,7,6556071365189] ++ [75,4,1,8345375984,0,2,67,1749766608,11,6556071365189,79,5,1,7907934332,0,3,75,2187208260,71,2187208260,15,6944599583188,87,5,1,7907934332,0,2,71,779474391746,23,6944599583188,95,6,1,7470492680,0,3,87,2624649912,79,2624649912,31,7333127801187,99,4,1,1312324956]) ++ ([0,2,67,3851279567547,35,1554112871996,103,5,1,874883304,0,3,99,2187208260,71,3858750060227,39,1942641089995,107,5,1,874883304,0,3,99,2187208260,75,3858750060227,43,1942641089995,111,6,1,437441652,0,4,107,2624649912,103,2624649912,79,3866220552907,47,2331169307994,119,6,1,437441652] ++ [0,3,103,779911833398,87,44822956080,55,2331169307994,127,7,1,0,0,4,119,3062091564,111,3062091564,95,52293448760,63,2719697525993])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119,127],30,127,-6309002304165,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,396785842984,0,2765481803033,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,396348401332,0,2765044361381,[(0, 437441652)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119,127]⟩] [⟨2,396348401332,0,2767844513291,[(0, 437441652)],[2,3,7,11,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,397311035635,0,2769769781897,[(2, -1925268606),(1, -1925268606)],[3,7,11,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,395910959680,0,2764169478077,[(1, 874883304)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,396873593983,0,2768457456941,[(5, -2887902909),(3, 1312324956)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,395910959680,0,2764169478077,[(1, 874883304)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,396873593983,0,2768457456941,[(9, -2887902909),(3, 1312324956)],[11,15,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,395473518028,0,2762857153121,[(9, 1312324956),(5, 1312324956)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,396436152331,0,2766707690333,[(13, -3850537212),(11, 1749766608),(7, 1749766608)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,396436152331,0,2371583862958,[(7, 779036950094)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,395998710679,0,2764520482073,[(23, 2187208260),(15, 2187208260)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,389840542955,0,1561986821732,[(3, 3843809074867)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,389403101303,0,1948327831471,[(35, 1749766608),(7, 3851279567547)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,389403101303,0,1948327831471,[(35, 1749766608),(11, 3851279567547)],[43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,388965659651,0,2334231399558,[(43, 2187208260),(39, 2187208260),(15, 3858750060227)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,388965659651,0,2334231399558,[(39, 779474391746),(23, 37352463400)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,388528217999,0,2719697525993,[(55, 2624649912),(47, 2624649912),(31, 44822956080)],[63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,8782817636,0,58855073540,[(3, 6167543147190)],[67,71,75,79,87,95,99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,8345375984,0,57105306932,[(67, 1749766608),(7, 6556071365189)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,8345375984,0,57105306932,[(67, 1749766608),(11, 6556071365189)],[75,79,95,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,7907934332,0,54918098672,[(75, 2187208260),(71, 2187208260),(15, 6944599583188)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,7907934332,0,47885047644,[(71, 779474391746),(23, 6944599583188)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,7470492680,0,52293448760,[(87, 2624649912),(79, 2624649912),(31, 7333127801187)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1312324956,0,7873949736,[(67, 3851279567547),(35, 1554112871996)],[99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,874883304,0,5686741476,[(99, 2187208260),(71, 3858750060227),(39, 1942641089995)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,874883304,0,5686741476,[(99, 2187208260),(75, 3858750060227),(43, 1942641089995)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,437441652,0,3062091564,[(107, 2624649912),(103, 2624649912),(79, 3866220552907),(47, 2331169307994)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,437441652,0,3062091564,[(103, 779911833398),(87, 44822956080),(55, 2331169307994)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(119, 3062091564),(111, 3062091564),(95, 52293448760),(63, 2719697525993)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,67,71,75,79,87,95,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(29, 168, 151000230402504),(28, 30, 36394749522718),(27, 64, 118983581409242),(26, 14, 22759162178264),(25, 14, 22759162178264),(24, 4, 5591528798724),(23, 37, 28317909124806),(22, 8, 8596234230613),(21, 18, 6024616308896),(20, 5, 456886166481),(19, 5, 456886166481),(18, 2, -285893967858),(17, 37, -135547512327139),(16, 8, -24887350666323),(15, 18, -44185866949936),(14, 5, -12304957371091),(13, 5, -12304957371091),(12, 2, -4933362112504),(11, 11, -67035588125472),(10, 3, -16591822644162),(9, 8, -50467824772170),(8, 2, -12612755308506),(7, 3, -18928933494444),(6, 1, -6307689979209),(5, 3, -18928933494444),(4, 1, -6307689979209),(3, 2, -12620980262238),(2, 1, -6308564862513),(1, 1, -6308564862513),(0, 1, -6309002304165)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [151,160,163,165,169,171,176,179]
def batchB000 : List Choice := [⟨1,180,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,88,[65,72,75,77,79,81,87]⟩]
def batchB002 : List Choice := [⟨3,58,[35,42,45,47,49,51,57]⟩]
def batchB003 : List Choice := [⟨5,73,[47,56,59,61,65,69,72]⟩]
def batchB004 : List Choice := [⟨7,37,[15,22,25,27,29,33,36]⟩,⟨9,50,[41,45,49]⟩]
def batchB006 : List Choice := [⟨11,19,[10,14,18]⟩,⟨13,21,[12,16,17,20]⟩,⟨15,15,[6,10,11,14]⟩,⟨23,30,[1,8,9,12,14,15,17,19,20,22,23,26,28,29]⟩]
def batchB010 : List Choice := [⟨31,10,[1,5,6,8,9]⟩,⟨35,4,[1]⟩,⟨39,1,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,3,[2]⟩,⟨63,2,[1]⟩,⟨67,4,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB010)))⟩
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 28, 5442602106954481915908292821201072231141567204163376314898380381919143610621339795285971056205904199831657390902672130113240704927256341229286213365412083721598014728695498696803975860033499286933606570691574389200800320341027070043784424876230174487970972872898962634866262833951733763521299580690717866643071694123742176776185325899350742938109941865084089731735119371380623373395826935508760720913788659166047661752682716622255316957503834195045215238812155919115813436625656866933627358904869448384336093411009041153352035895372068134356187820493481521428090580655024810019718398880530647462193479476290700370848706346555537569633800144392598955945560368597040665272669347778555938029097780241065814286143982289080413684863573619949610690658927114497085856012405486869540668817796740750463612512965472352854664766306830319143910429544215824091626554309572606676092384383764389532838434468833272655841036063869192640026966346631843396453104286289189729632182976541)] 16 2947643803130411686941133843705610492692672693671937)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 8, 920368877435739887826967457833490284912180835400852966631945448720752761327695745545939282659134135038911552746479246022884027224807540938043019593989283017328306420206986188672326396442436153344560470432289104146624530911846057881850902377710328560466095140496001489343800393757)] 2 63503),(Sparse.frame 126 [(9007199254740992, 18, 1637716081622672309270209687022839543864301510079610962300373991953159302045029198692065279490983614857575411320327104938161075726439741754501699493898632289551052772320314855169733045452366417636443167756423512967169789013588335163755736611121781252467892204606313270241067616434480692145889483467523024732746759114371559395957830035137064376166313003624997276865236525353531862814074650155093163891259845613148162556246711611597573335388903195740331332686453400877758419381682746023935602813436282331820292827595840802077316835144476657458438327212165391733160622460486303158113055029952941308662184856839411618663378474015055901)] 6 2270782186317740055),(Sparse.frame 127 [(4503599627370496, 28, 5442602106954481915908292821201072231141567204163376314898380381919143610621339795285971056205904199831657390902672130113240704927256341229286213365412083721598014728695498696803975860033499286933606570691574389200800320341027070043784424876230174487970972872898962634866262833951733763521299580690717866643071694123742176776185325899350742938109941865084089731735119371380623373395826935508760720913788659166047661752682716622255316957503834195045215238812155919115813436625656866933627358904869448384336093411009041153352035895372068134356187820493481521428090580655024810019718398880530647462193479476290700370848706346555537569633800144392598955945560368597040665272669347778555938029097780241065814286143982289080413684863573619949610690658927114497085856012405486869540668817796740750463612512965472352854664766306830319143910429544215824091626554309572606676092384383764389532838434468833272655841036063869192640026966346631843396453104286289189729632182976541)] 13 343150901972596962812954308896513014646791)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 180 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 84 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB010)))
end NOTTKernel.R00902

namespace NOTTKernel.R00902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00902

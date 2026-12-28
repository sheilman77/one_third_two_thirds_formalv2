module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,3],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003449367408,[],[[503284416492000000,0,1,2],[441928721174000000,0,4,5],[536846080550000000,1,4],[4953338044210000000,1,5],[5748945680000000,1,0],[5748945680000000,1,1],[5748945680000000,1,2],[5748945680000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,549018412476,0,3789444279277,[(13,2299578272),(7,2299578272)],[15,31,47,63]⟩ (.node 3 ⟨3,550168201612,0,3794618330389,[(2,1149789136),(1,1149789136)],[3,7,15,31,35,39,47,63]⟩ (.node 1 ⟨1,550743096180,0,3796343014093,[(0,574894568)],[1,3,5,7,13,15,29,31,35,39,47,63]⟩ (.node 0 ⟨0,551317990748,0,3797492803229,[],[0,1,2,3,5,7,13,15,29,31,35,39,47,63]⟩ .empty .empty) (.node 2 ⟨2,550743096180,0,3796343014093,[(0,574894568)],[2,3,7,15,31,35,39,47,63]⟩ .empty .empty)) (.node 7 ⟨5,549593307044,0,3792318752117,[(5,1724683704),(3,1724683704)],[7,15,31,39,47,63]⟩ (.node 5 ⟨4,550168201612,0,3741508616902,[(1,5033993954056)],[5,7,13,15,29,31,39,47,63]⟩ .empty .empty) (.node 13 ⟨6,549593307044,0,3739209038630,[(5,1724683704)],[13,15,29,31,47,63]⟩ .empty .empty))) (.node 39 ⟨11,54259502623,0,379241623793,[(35,2299578272),(7,6400622429424)],[39,47,63]⟩ (.node 31 ⟨9,495333804421,0,3467336630947,[(29,2874472840),(15,268423040275)],[31,63]⟩ (.node 29 ⟨8,495908698989,0,3470785998355,[(13,214738432220)],[29,31,63]⟩ .empty .empty) (.node 35 ⟨10,54834397191,0,382116096633,[(3,5905288625003)],[35,39,47,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(47,322107648330),(31,2972002826526)],[63]⟩ (.node 47 ⟨12,53684608055,0,375792256385,[(39,2874472840),(15,6895956233845)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,35,39,47,63],14,63,-7150143530294,#[],[3,5,7,13,15,29,31,35,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,1444),(7,12),(15,2),(31,3),(35,567)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,3],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09980

namespace NOTTKernel.R09981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,5],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30089622163800,[],[[877434361311900000,3,1,2,1],[87892806404190000000,1,5],[72467125995480000,7,4,5],[173486672473800000,16],[149370273000000000,1,0],[149370273000000000,1,1],[149370273000000000,1,2],[149370273000000000,1,3],[149370273000000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 29 ⟨8,5450820937174,0,33219114970001,[(13,12083760057952)],[29,31,61,63]⟩ (.node 5 ⟨4,8476739960762,0,41496386921995,[(1,-7040384668292)],[5,7,13,15,29,31,37,39,45,47,61,63]⟩ (.node 2 ⟨2,24895045499,0,7684028251843,[(0,4936631590217)],[2,3,7,15,31,39,47,63]⟩ (.node 1 ⟨1,4956547626616,0,22478985995194,[(0,4979009100)],[1,3,5,7,13,15,29,31,37,39,45,47,61,63]⟩ (.node 0 ⟨0,4961526635716,0,17557291432277,[],[0,1,2,3,5,7,13,15,29,31,37,39,45,47,61,63]⟩ .empty .empty) .empty) (.node 3 ⟨3,19916036399,0,7669091224543,[(2,9958018200),(1,9873263180434)],[3,7,15,31,39,47,63]⟩ .empty .empty)) (.node 13 ⟨6,8471760951662,0,46408123466712,[(5,14937027300)],[13,15,29,31,45,47,61,63]⟩ (.node 7 ⟨5,3540108370545,0,21749860561127,[(5,14809894770651),(3,-10560577002438)],[7,15,31,39,47,63]⟩ .empty .empty) (.node 15 ⟨7,3535129361445,0,21724965515627,[(13,19746526360868),(7,19916036400)],[15,31,47,63]⟩ .empty .empty))) (.node 45 ⟨12,7957571604705,0,50766369642718,[(37,19916036400),(13,2056757387828)],[45,47,61,63]⟩ (.node 37 ⟨10,7962550613805,0,45859612107101,[(5,1542568040871)],[37,39,45,47,61,63]⟩ (.node 31 ⟨9,514189346957,0,3599325428699,[(29,24683157951085),(15,15104700072440)],[31,63]⟩ .empty .empty) (.node 39 ⟨11,3025919023588,0,21176454156016,[(37,19746526360868),(7,2056757387828)],[39,47,63]⟩ .empty .empty)) (.node 61 ⟨14,4936631590217,0,34556421131519,[(45,15104700072440),(29,2570946734785)],[61,63]⟩ (.node 47 ⟨13,3020940014488,0,21146580101416,[(45,24683157951085),(39,24895045500),(15,2570946734785)],[47,63]⟩ .empty .empty) (.node 63 ⟨15,0,0,0,[(61,29619789541302),(47,18125640086928),(31,3085136081742)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,37,39,45,47,61,63],16,63,-23127739125356,#[],[3,5,7,13,15,29,31,37,39,45,47,61],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,6),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,5],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09981

namespace NOTTKernel.R09982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,7],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005513523732,[],[[300748520536700000,0,1,2],[541110036913300000,0,4,5],[39535360637500000,2,1,2],[1287240416160000000,1,4],[6638210123780000000,1,5],[9189206220000000,1,0],[9189206220000000,1,1],[9189206220000000,1,2],[9189206220000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,1584171187366,0,9377222003202,[(5,2756761866)],[13,15,29,31,47,63]⟩ (.node 3 ⟨3,3675682488,0,2264532770940,[(2,1837841244),(1,1583252266744)],[3,7,15,31,39,47,63]⟩ (.node 1 ⟨1,795301815860,0,4639411171056,[(0,918920622)],[1,3,5,7,13,15,29,31,39,47,63]⟩ (.node 0 ⟨0,796220736482,0,3850541799550,[],[0,1,2,3,5,7,13,15,29,31,39,47,63]⟩ .empty .empty) (.node 2 ⟨2,4594603110,0,2267289532806,[(0,791626133372)],[2,3,7,15,31,39,47,63]⟩ .empty .empty)) (.node 7 ⟨5,793463974616,0,5423685939452,[(5,2374878400116),(3,-2369364876384)],[7,15,31,39,47,63]⟩ (.node 5 ⟨4,1585090107988,0,8590190472940,[(1,1427908621111)],[5,7,13,15,29,31,39,47,63]⟩ .empty .empty) .empty)) (.node 39 ⟨10,129642962238,0,906581815044,[(7,8066384418645)],[39,47,63]⟩ (.node 29 ⟨8,1455447145750,0,9396503886878,[(13,514896166464)],[29,31,63]⟩ (.node 15 ⟨7,792545053994,0,5419091336342,[(13,3166504533488),(7,3675682488)],[15,31,47,63]⟩ .empty .empty) (.node 31 ⟨9,663821012378,0,4646747086646,[(29,3958130666860),(15,643620208080)],[31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(47,772344249696),(31,3982926074268)],[63]⟩ (.node 47 ⟨11,128724041616,0,901068291312,[(39,4594603110),(15,8730205431023)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,39,47,63],13,63,-8002334157446,#[],[3,5,7,13,15,29,31,39,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,116),(7,12),(15,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,7],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09982

namespace NOTTKernel.R09983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,13],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30061010893692,[],[[1049433359121900000,4,1,2],[87299523030720000000,1,4],[17847182527110000000,1,5],[300377760585400000,16],[101684822820000000,1,0],[101684822820000000,1,1],[101684822820000000,1,2],[101684822820000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,3504890185261,0,21624247195803,[(13,27039763168668),(7,13557976376)],[15,31,47,63]⟩ (.node 3 ⟨3,268220471522,0,8680957834941,[(2,-502546002106),(1,13519881584334)],[3,7,15,31,47,63]⟩ (.node 1 ⟨1,7028161263689,0,28960780211442,[(0,-251273001053)],[1,3,5,7,13,15,29,31,45,47,61,63]⟩ (.node 0 ⟨0,6776888262636,0,21447020416116,[],[0,1,2,3,5,7,13,15,29,31,45,47,61,63]⟩ .empty .empty) (.node 2 ⟨2,16947470469,0,7927138831782,[(0,6759940792167)],[2,3,7,15,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,3508279679355,0,21641194666273,[(5,20279822376501),(3,-9720177623499)],[7,15,31,47,63]⟩ (.node 5 ⟨4,10268220471522,0,48680957834941,[(1,-6480118415666)],[5,7,13,15,29,31,45,47,61,63]⟩ .empty .empty) (.node 13 ⟨6,10264830977428,0,55423951156638,[(5,10168482282)],[13,15,29,31,45,47,61,63]⟩ .empty .empty))) (.node 47 ⟨11,2909984101024,0,20369888707168,[(45,33799703960835),(15,2974530421185)],[47,63]⟩ (.node 31 ⟨9,594906084237,0,4164342589659,[(29,33799703960835),(15,14549920505120)],[31,63]⟩ (.node 29 ⟨8,7354846876404,0,44723987342661,[(13,11639936404096)],[29,31,61,63]⟩ .empty .empty) (.node 45 ⟨10,9669924893191,0,60929533460170,[(13,2379624336948)],[45,47,61,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(61,40559644753002),(47,17459904606144),(31,3569436505422)],[63]⟩ (.node 61 ⟨12,6759940792167,0,47319585545169,[(45,14549920505120),(29,2974530421185)],[61,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,45,47,61,63],14,63,-28599957051913,#[],[3,5,7,13,15,29,31,45,47,61],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,53),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,13],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09983

namespace NOTTKernel.R09984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,15],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008287197534,[],[[694835565237000000,0,1,2],[152582217381500000,4,1,2],[13132652207920000000,1,4],[2153193522010000000,1,5],[13811995890000000,1,0],[13811995890000000,1,1],[13811995890000000,1,2],[13811995890000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,3166867800650,0,17578242928444,[(5,4143598767)],[13,15,29,31,47,63]⟩ (.node 3 ⟨3,116604652609,0,3740288308212,[(2,-219397309330),(1,3276566455314)],[3,7,15,31,47,63]⟩ (.node 1 ⟨1,1754887880266,0,8655137991183,[(0,-109698654665)],[1,3,5,7,13,15,29,31,47,63]⟩ (.node 0 ⟨0,1645189225601,0,6687758799531,[],[0,1,2,3,5,7,13,15,29,31,47,63]⟩ .empty .empty) (.node 2 ⟨2,6905997944,0,3411192344217,[(0,1638283227657)],[2,3,7,15,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,1529965772582,0,9393732788104,[(5,4914849682971),(3,-4240083359919)],[7,15,31,47,63]⟩ (.node 5 ⟨4,3168249000239,0,15946865698732,[(1,4121633412424)],[5,7,13,15,29,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,215319352201,0,1507235465407,[(29,8191416138285),(15,6566326103960)],[31,63]⟩ (.node 29 ⟨8,1853602579858,0,11336934831349,[(13,5253060883168)],[29,31,63]⟩ (.node 15 ⟨7,1528584572993,0,9386826790159,[(13,6553132910628),(7,5524798356)],[15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,7879591324752),(31,1291916113206)],[63]⟩ (.node 47 ⟨10,1313265220792,0,9192856545544,[(15,1076596761005)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,47,63],12,63,-11683717005899,#[],[3,5,7,13,15,29,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,28),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,15],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09984

namespace NOTTKernel.R09985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,13,29],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30055871470659,[],[[1156102459305300000,4,1,2],[115703365048290000000,1,5],[229265027129900000,16],[93119117760000000,1,0],[93119117760000000,1,1],[93119117760000000,1,2],[93119117760000000,1,3],[93119117760000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 13 ⟨6,10289859441901,0,59165958849983,[(5,9311911776)],[13,15,29,31,61,63]⟩ (.node 3 ⟨3,292963412492,0,12751502066573,[(2,-554887119066),(1,12859953272732)],[3,7,15,31,63]⟩ (.node 1 ⟨1,6722940048858,0,32041431975671,[(0,-277443559533)],[1,3,5,7,13,15,29,31,61,63]⟩ (.node 0 ⟨0,6445496489325,0,24779124660706,[],[0,1,2,3,5,7,13,15,29,31,61,63]⟩ .empty .empty) (.node 2 ⟨2,15519852959,0,11919171387974,[(0,6429976636366)],[2,3,7,15,31,63]⟩ .empty .empty)) (.node 7 ⟨5,3862986776127,0,27031595521113,[(5,19289929909098),(3,-10710070090905)],[7,15,31,63]⟩ (.node 5 ⟨4,10292963412493,0,52751502066577,[(1,-7140046727270)],[5,7,13,15,29,31,61,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,3856778834943,0,26997451844601,[(29,32149883181830),(15,15519852960)],[31,63]⟩ (.node 29 ⟨8,10286755471309,0,65577311662797,[(13,12415882368)],[29,31,61,63]⟩ (.node 15 ⟨7,3859882805535,0,27016075668153,[(13,25719906545464),(7,12415882368)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(61,38579859818196),(31,23140673009658)],[63]⟩ (.node 61 ⟨10,6429976636366,0,45009836454562,[(29,19283894174715)],[61,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,29,31,61,63],12,63,-32314469600250,#[],[3,5,7,13,15,29,31,61],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,4),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,13,29],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09985

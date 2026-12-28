module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,2,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015793656280,[],[[40189229928120000,7,0,1],[26158565716260000,7,1,2],[7525225951930000000,1,3],[16643894296850000000,1,4],[954625873196000000000,5,2,4],[31587312560000000,1,0],[31587312560000000,1,1],[31587312560000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨7,1462286151682,0,8021194314899,[(6,15062955101793),(5,-2249209617159),(3,-2110338281934)],[7,15,23,31]⟩ (.node 3 ⟨3,758840057704,0,3751441249816,[(2,10041970067862),(1,-1499473078106)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,9103518651,0,1502231632657,[(0,5020985033931)],[1,3,5,7,11,15,23,31]⟩ (.node 0 ⟨0,5030088552582,0,11544201700519,[],[0,1,2,3,4,5,6,7,10,11,14,15,23,31]⟩ .empty .empty) (.node 2 ⟨2,5779825091635,0,18814396351609,[(0,-749736539053)],[2,3,6,7,10,11,14,15,23,31]⟩ .empty .empty)) (.node 5 ⟨5,712549612629,0,5022248158687,[(4,10041970067862),(1,-1406892187956)],[5,7,15,23,31]⟩ (.node 4 ⟨4,5733534646560,0,20085203260480,[(0,-703446093978)],[4,5,6,7,14,15,23,31]⟩ .empty .empty) (.node 6 ⟨6,6483271185613,0,28105134450623,[(4,-1499473078106),(2,-1406892187956)],[6,7,14,15,23,31]⟩ .empty .empty))) (.node 15 ⟨11,709763556489,0,4258581338934,[(14,20083940135724),(11,-2813784375912),(7,3010090380772)],[15,31]⟩ (.node 11 ⟨9,6317462511,0,741350869044,[(10,15062955101793),(3,2257567785579)],[11,15,31]⟩ (.node 10 ⟨8,5027302496442,0,20825291004768,[(2,1505045190386)],[10,11,14,15,31]⟩ .empty .empty) (.node 14 ⟨10,5730748590420,0,29363506508589,[(10,-2110338281934),(6,2257567785579)],[14,15,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(23,3762612975965),(15,3548817782445)],[31]⟩ (.node 23 ⟨12,752522595193,0,4515135571158,[(7,2839054225956)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,10,11,14,15,23,31],14,31,-12440501092215,#[],[1,2,3,4,5,6,7,10,11,14,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,128),(3,4),(5,2),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,2,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00059

namespace NOTTKernel.R00060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,2,10],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047009284145,[],[[50000000000000000,7,0,1],[2500000000000000000000,5,1,3],[25094018568290000000,1,4],[94018568290000000,1,0],[94018568290000000,1,1],[94018568290000000,1,2],[94018568290000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨8,8770955570487,0,37612027852435,[(2,-4981196286342)],[10,11,14,15,26,27,30,31]⟩ (.node 4 ⟨4,6280357427316,0,21397483422922,[(0,9401856829)],[4,5,6,7,14,15,30,31]⟩ (.node 2 ⟨2,6280357427316,0,21397483422922,[(0,9401856829)],[2,3,6,7,10,11,14,15,26,27,30,31]⟩ (.node 1 ⟨1,37607427316,0,2669233422922,[(0,6252151856829)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,6289759284145,0,15173537136580,[],[0,1,2,3,4,5,6,7,10,11,14,15,26,27,30,31]⟩ .empty .empty) .empty) (.node 3 ⟨3,28205570487,0,2641027852435,[(2,12504303713658),(1,18803713658)],[3,7,11,15,27,31]⟩ .empty .empty)) (.node 6 ⟨6,6270955570487,0,27612027852435,[(4,18803713658),(2,18803713658)],[6,7,14,15,30,31]⟩ (.node 5 ⟨5,28205570487,0,2641027852435,[(4,12504303713658),(1,18803713658)],[5,7,15,31]⟩ .empty .empty) (.node 7 ⟨7,18803713658,0,2603420425119,[(6,18756455570487),(5,28205570487),(3,28205570487)],[7,15,31]⟩ .empty .empty))) (.node 26 ⟨12,6261553713658,0,31317170425119,[(10,7528205570487)],[26,27,30,31]⟩ (.node 14 ⟨10,8761553713658,0,46317170425119,[(10,28205570487),(6,-7471794429513)],[14,15,30,31]⟩ (.node 11 ⟨9,2518803713658,0,12603420425119,[(10,18756455570487),(3,-7471794429513)],[11,15,27,31]⟩ .empty .empty) (.node 15 ⟨11,2509401856829,0,15056411140974,[(14,25008607427316),(11,37607427316),(7,-9962392572684)],[15,31]⟩ .empty .empty)) (.node 30 ⟨14,6252151856829,0,37512911140974,[(26,37607427316),(14,10037607427316)],[30,31]⟩ (.node 27 ⟨13,9401856829,0,56411140974,[(26,25008607427316),(11,10037607427316)],[27,31]⟩ .empty .empty) (.node 31 ⟨15,0,0,0,[(30,31260759284145),(27,47009284145),(15,12547009284145)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,10,11,14,15,26,27,30,31],16,31,-14439210488920,#[],[1,2,3,4,5,6,7,10,11,14,15,26,27,30],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16385),(3,4),(5,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,2,10],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00060

namespace NOTTKernel.R00061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,2,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036777978260,[],[[42812148538400000,7,0,1],[71878514616000000,4,2,3],[2167058720299000000000,5,1,3],[28402968753530000000,1,4],[73555956520000000,1,0],[73555956520000000,1,1],[73555956520000000,1,2],[73555956520000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨7,14136163186,0,2910977691283,[(6,16057999204239),(5,23791871307),(3,2335404901356)],[7,15,31]⟩ (.node 3 ⟨3,792604463638,0,6024850893091,[(2,10705332802826),(1,15861247538)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,800535087407,0,5278105087715,[(0,5352666401413)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,6153201488820,0,15983437890541,[],[0,1,2,3,4,5,6,7,10,11,14,15,27,31]⟩ .empty .empty) (.node 2 ⟨2,6145270865051,0,22082850097330,[(0,7930623769)],[2,3,6,7,10,11,14,15,27,31]⟩ .empty .empty)) (.node 5 ⟨5,22066786955,0,2942700186359,[(4,10705332802826),(1,1556936600904)],[5,7,15,31]⟩ (.node 4 ⟨4,5374733188368,0,19000699390598,[(0,778468300452)],[4,5,6,7,14,15,31]⟩ .empty .empty) (.node 6 ⟨6,5366802564599,0,24321643296935,[(4,15861247538),(2,1556936600904)],[6,7,14,15,31]⟩ .empty .empty))) (.node 15 ⟨11,2840296875353,0,17041781252118,[(14,21410665605652),(11,3113873201808),(7,-11304642848668)],[15,31]⟩ (.node 11 ⟨9,3618765175805,0,18872294179477,[(10,16057999204239),(3,-8478482136501)],[11,15,27,31]⟩ (.node 10 ⟨8,8971431577218,0,40282959785129,[(2,-5652321424334)],[10,11,14,15,27,31]⟩ .empty .empty) (.node 14 ⟨10,8192963276766,0,43805113259183,[(10,2335404901356),(6,-8478482136501)],[14,15,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,3892341502260),(15,14201484376765)],[31]⟩ (.node 27 ⟨12,778468300452,0,4670809802712,[(11,11361187501412)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,10,11,14,15,27,31],14,31,-16472036262251,#[],[1,2,3,4,5,6,7,10,11,14,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,256),(3,4),(5,4),(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,2,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00061

namespace NOTTKernel.R00062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,2,14],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053035921050,[],[[50000000000000000,7,0,1],[729375000000000000000,5,1,3],[42812321842100000000,1,4],[106071842100000000,1,0],[106071842100000000,1,1],[106071842100000000,1,2],[106071842100000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨7,3562464368420,0,22093554026310,[(6,18760071552630),(5,-10591928447370),(3,31821552630)],[7,15,31]⟩ (.node 3 ⟨3,3573071552630,0,22135982763150,[(2,12506714368420),(1,-7061285631580)],[3,7,11,15,31]⟩ (.node 1 ⟨1,42428736840,0,8002804315780,[(0,6253357184210)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,6295785921050,0,20509518684200,[],[0,1,2,3,4,5,6,7,10,11,14,15,30,31]⟩ .empty .empty) (.node 2 ⟨2,9826428736840,0,40896054315780,[(0,-3530642815790)],[2,3,6,7,10,11,14,15,30,31]⟩ .empty .empty)) (.node 5 ⟨5,31821552630,0,7970982763150,[(4,12506714368420),(1,21214368420)],[5,7,15,31]⟩ (.node 4 ⟨4,6285178736840,0,26731054315780,[(0,10607184210)],[4,5,6,7,14,15,30,31]⟩ .empty .empty) (.node 6 ⟨6,9815821552630,0,47106982763150,[(4,-7061285631580),(2,21214368420)],[6,7,14,15,30,31]⟩ .empty .empty))) (.node 15 ⟨11,4281232184210,0,25687393105260,[(14,25013428736840),(11,42428736840),(7,-2875071263160)],[15,31]⟩ (.node 11 ⟨9,4291839368420,0,25740429026310,[(10,18760071552630),(3,-2156303447370)],[11,15,31]⟩ (.node 10 ⟨8,10545196552630,0,50753857763150,[(2,-1437535631580)],[10,11,14,15,30,31]⟩ .empty .empty) (.node 14 ⟨10,10534589368420,0,56954179026310,[(10,31821552630),(6,-2156303447370)],[14,15,30,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(30,31266785921050),(15,21406160921050)],[31]⟩ (.node 30 ⟨12,6253357184210,0,37520143105260,[(14,17124928736840)],[30,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,10,11,14,15,30,31],14,31,-25726661625832,#[],[1,2,3,4,5,6,7,10,11,14,15,30],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4),(5,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,2,14],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00062

namespace NOTTKernel.R00063
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,2,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046588024220,[],[[50000000000000000,7,0,1],[1423763888889000000000,5,1,3],[35855537159550000000,1,4],[93176048440000000,1,0],[93176048440000000,1,1],[93176048440000000,1,2],[93176048440000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,8423175036754,0,39449361294881,[(4,-4286309234756),(2,18635209688)],[6,7,14,15,31]⟩ (.node 3 ⟨3,2180425036754,0,14478361294881,[(2,12504135209688),(1,-4286309234756)],[3,7,11,15,31]⟩ (.node 1 ⟨1,37270419376,0,5896425220525,[(0,6252067604844)],[1,3,5,7,11,15,31]⟩ (.node 0 ⟨0,6289338024220,0,18400560430213,[],[0,1,2,3,4,5,6,7,10,11,14,15,31]⟩ .empty .empty) (.node 2 ⟨2,8432492641598,0,33234564109413,[(0,-2143154617378)],[2,3,6,7,10,11,14,15,31]⟩ .empty .empty)) (.node 5 ⟨5,27952814532,0,5868472405993,[(4,12504135209688),(1,18635209688)],[5,7,15,31]⟩ (.node 4 ⟨4,6280020419376,0,24624675220525,[(0,9317604844)],[4,5,6,7,14,15,31]⟩ .empty .empty) .empty)) (.node 14 ⟨10,9837621320799,0,52773660319950,[(10,27952814532),(6,-4243338852135)],[14,15,31]⟩ (.node 10 ⟨8,9846938925643,0,46568180739326,[(2,-2828892568090)],[10,11,14,15,31]⟩ (.node 7 ⟨7,2171107431910,0,14441090875505,[(6,18756202814532),(5,-6429463852134),(3,27952814532)],[7,15,31]⟩ .empty .empty) (.node 11 ⟨9,3594871320799,0,21559910319950,[(10,18756202814532),(3,-4243338852135)],[11,15,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(15,17927768579775)],[31]⟩ (.node 15 ⟨11,3585553715955,0,21513322295730,[(14,25008270419376),(11,37270419376),(7,-5657785136180)],[15,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,10,11,14,15,31],13,31,-21282235462312,#[],[1,2,3,4,5,6,7,10,11,14,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,32),(3,3),(5,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,2,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00063

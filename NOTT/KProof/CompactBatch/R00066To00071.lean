module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00066
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,3],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003378729965,[],[[595316616732000000,0,0,1],[54947029968200000,0,2,3],[308778584276800000,0,3,4],[4102534362230000000,1,4],[6757459930000000,1,0],[6757459930000000,1,1],[6757459930000000,1,2],[6757459930000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨7,410929182216,0,2464899347303,[(6,2027237979),(5,2027237979),(3,2027237979)],[7,15,23,31]⟩ (.node 3 ⟨3,411604928209,0,2467602331275,[(2,1351491986),(1,1351491986)],[3,7,11,15,19,23,27,31]⟩ (.node 1 ⟨1,412280674202,0,2469629569254,[(0,675745993)],[1,3,5,7,11,15,19,23,27,31]⟩ (.node 0 ⟨0,412956420195,0,2470981061240,[],[0,1,2,3,4,5,6,7,11,15,19,23,27,31]⟩ .empty .empty) (.node 2 ⟨2,412280674202,0,2469629569254,[(0,5953841913313)],[2,3,6,7,11,15,19,23,27,31]⟩ .empty .empty)) (.node 5 ⟨5,411604928209,0,2467602331275,[(4,1351491986),(1,1351491986)],[5,7,15,23,31]⟩ (.node 4 ⟨4,412280674202,0,2469629569254,[(0,675745993)],[4,5,6,7,15,23,31]⟩ .empty .empty) (.node 6 ⟨6,411604928209,0,2467602331275,[(4,5954517659306),(2,1351491986)],[6,7,15,23,31]⟩ .empty .empty))) (.node 23 ⟨11,675745993,0,4054475958,[(19,2702983972),(7,4728799587660)],[23,31]⟩ (.node 15 ⟨9,410253436223,0,2461520617338,[(11,2702983972),(7,2702983972)],[15,31]⟩ (.node 11 ⟨8,410929182216,0,2055321657073,[(3,551497537661)],[11,15,27,31]⟩ .empty .empty) (.node 19 ⟨10,1351491986,0,7433205923,[(3,4318546151437)],[19,23,27,31]⟩ .empty .empty)) (.node 31 ⟨13,0,0,0,[(27,3378729965),(23,3378729965),(15,2051267181115)],[31]⟩ (.node 27 ⟨12,675745993,0,4054475958,[(19,552173283654),(11,1641013744892)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,19,23,27,31],14,31,-5819969307284,#[],[1,2,3,4,5,6,7,11,15,19,23,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,64872),(3,3),(4,4),(5,12),(7,3),(11,3),(15,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,3],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00066

namespace NOTTKernel.R00067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,4],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017109531020,[],[[30611045348790000,7,0,1],[34694477325610000,7,1,2],[19342320935890000000,1,4],[1538637545175000000000,5,2,4],[34219062040000000,1,0],[34219062040000000,1,1],[34219062040000000,1,2],[34219062040000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨7,399016454618,0,1998504179294,[(6,11476091919681),(5,3822289013442),(3,-1166252208021)],[7,15,23,31]⟩ (.node 3 ⟨3,10265718611,0,443501235265,[(2,7650727946454),(1,2548192675628)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,1284362056425,0,4265790248707,[(0,3825363973227)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,5109726029652,0,11916518195161,[],[0,1,2,3,4,5,6,7,11,15,20,21,22,23,31]⟩ .empty .empty) (.node 2 ⟨2,3835629691838,0,11919593154946,[(0,1274096337814)],[2,3,6,7,11,15,22,23,31]⟩ .empty .empty)) (.node 5 ⟨5,1673112792432,0,7094889530550,[(4,7650727946454),(1,-777501472014)],[5,7,15,21,23,31]⟩ (.node 4 ⟨4,5498476765659,0,18570981450231,[(0,-388750736007)],[4,5,6,7,15,20,21,22,23,31]⟩ .empty .empty) (.node 6 ⟨6,4224380427845,0,17299960072202,[(4,2548192675628),(2,-777501472014)],[6,7,15,22,23,31]⟩ .empty .empty))) (.node 21 ⟨11,1277518244018,0,6391013126294,[(20,11476091919681),(5,1186783645242)],[21,23,31]⟩ (.node 15 ⟨9,395594548414,0,2373567290484,[(11,-1555002944028),(7,13687624816)],[15,31]⟩ (.node 11 ⟨8,6843812407,0,429813610449,[(3,10265718612)],[11,15,31]⟩ .empty .empty) (.node 20 ⟨10,5102882217245,0,21692469019202,[(4,791189096828)],[20,21,22,23,31]⟩ .empty .empty)) (.node 23 ⟨13,3421906204,0,20531437224,[(22,15301455892908),(21,5096385351256),(7,1582378193656)],[23,31]⟩ (.node 22 ⟨12,3828785879431,0,19147351303359,[(20,3822289013442),(6,1186783645242)],[22,23,31]⟩ .empty .empty) (.node 31 ⟨14,0,0,0,[(23,17109531020),(15,1977972742070)],[31]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,20,21,22,23,31],15,31,-10178896869136,#[],[1,2,3,4,5,6,7,11,15,20,21,22,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16),(3,67),(11,6)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,4],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00067

namespace NOTTKernel.R00068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,5],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008882464364,[],[[458073275294600000,0,1,2],[20842309400570000,7,0,1],[16675181534980000,7,1,2],[11771370235420000000,1,4],[492157622829000000000,5,2,4],[17764928730000000,1,0],[17764928730000000,1,1],[17764928730000000,1,2],[17764928730000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,3290798926667,0,13851728093127,[(4,-949313270),(2,-1362852829934)],[6,7,15,23,31]⟩ (.node 3 ⟨3,5329478619,0,709850300935,[(2,5208086066162),(1,-949313270)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,4854821984,0,708426331030,[(0,2604043033081)],[1,3,5,7,11,15,21,23,31]⟩ (.node 0 ⟨0,2608897855065,0,5916512397192,[],[0,1,2,3,4,5,6,7,11,15,21,23,31]⟩ .empty .empty) (.node 2 ⟨2,2609372511700,0,8521979400178,[(0,-474656635)],[2,3,6,7,11,15,23,31]⟩ .empty .empty)) (.node 5 ⟨5,686281236951,0,2748203276915,[(4,5208086066162),(1,3217879923012)],[5,7,15,21,23,31]⟩ (.node 4 ⟨4,3290324270032,0,10560332376158,[(0,3899306337979)],[4,5,6,7,15,21,23,31]⟩ .empty .empty) .empty)) (.node 21 ⟨10,1301836238,0,8285674063,[(5,2054938202139)],[21,23,31]⟩ (.node 11 ⟨8,3552985746,0,702744329443,[(3,5329478619)],[11,15,31]⟩ (.node 7 ⟨7,686755893586,0,3435555960803,[(6,7812129099243),(5,-1423969905),(3,-2044279244901)],[7,15,23,31]⟩ .empty .empty) (.node 15 ⟨9,684979400713,0,4109876404278,[(11,-2725705659868),(7,7105971492)],[15,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(23,8882464365),(15,3424897003565)],[31]⟩ (.node 23 ⟨11,1776492873,0,10658957238,[(21,-1898626540),(7,2739917602852)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,21,23,31],13,31,-7792715838836,#[],[1,2,3,4,5,6,7,11,15,21,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,66),(3,17),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,5],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00068

namespace NOTTKernel.R00069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,6],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010826664285,[],[[34100048410450000,7,0,1],[32949975794780000,7,1,2],[19699054500880000000,1,4],[1327257462246000000000,5,2,4],[21653328570000000,1,0],[21653328570000000,1,1],[21653328570000000,1,2],[21653328570000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,4904540197842,0,20265139444924,[(4,1412259439338),(2,-1276634644258)],[6,7,15,22,23,31]⟩ (.node 3 ⟨3,6495998570,0,672962647835,[(2,8519453754286),(1,1412259439338)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,712625718239,0,2791351806842,[(0,4259726877143)],[1,3,5,7,11,15,23,31]⟩ (.node 0 ⟨0,4972352595382,0,11310805561128,[],[0,1,2,3,4,5,6,7,11,15,22,23,31]⟩ .empty .empty) (.node 2 ⟨2,4266222875713,0,13452143279264,[(0,706129719669)],[2,3,6,7,11,15,22,23,31]⟩ .empty .empty)) (.node 5 ⟨5,1350943040368,0,6050750815028,[(4,8519453754286),(1,-1276634644258)],[5,7,15,23,31]⟩ (.node 4 ⟨4,5610669917511,0,18829931446457,[(0,-638317322129)],[4,5,6,7,15,22,23,31]⟩ .empty .empty) .empty)) (.node 22 ⟨10,4261892210000,0,21311626382857,[(6,1927943963526)],[22,23,31]⟩ (.node 11 ⟨8,4330665713,0,664301316407,[(3,6495998571)],[11,15,31]⟩ (.node 7 ⟨7,644813320699,0,3226231936352,[(6,12779180631429),(5,2118389159007),(3,-1914951966387)],[7,15,23,31]⟩ .empty .empty) (.node 15 ⟨9,642647987842,0,3855887927052,[(11,-2553269288516),(7,8661331428)],[15,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(23,10826664285),(15,3213239939210)],[31]⟩ (.node 23 ⟨11,2165332857,0,12991997142,[(22,17038907508572),(7,2570591951368)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,22,23,31],13,31,-10328259855486,#[],[1,2,3,4,5,6,7,11,15,22,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,257),(3,4),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,6],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00069

namespace NOTTKernel.R00070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,7],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007183735099,[],[[393431993524600000,0,1,2],[23411316528620000,7,0,1],[18443097707370000,7,1,2],[373656174370000000,1,3],[12646262358250000000,1,4],[581120281932000000000,5,2,4],[14367470200000000,1,0],[14367470200000000,1,1],[14367470200000000,1,2]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,3645328243530,0,15339550162887,[(4,-73963883178),(2,-1361264919706)],[6,7,15,23,31]⟩ (.node 3 ⟨3,40239111477,0,847335893841,[(2,5848913344400),(1,-73963883178)],[3,7,11,15,23,31]⟩ (.node 1 ⟨1,3257169888,0,736390069074,[(0,2924456672200)],[1,3,5,7,11,15,23,31]⟩ (.node 0 ⟨0,2927713842088,0,6585303413474,[],[0,1,2,3,4,5,6,7,11,15,23,31]⟩ .empty .empty) (.node 2 ⟨2,2964695783677,0,9620705910441,[(0,-36981941589)],[2,3,6,7,11,15,23,31]⟩ .empty .empty)) (.node 5 ⟨5,683889629741,0,3493795707731,[(4,5848913344400),(1,2573055015540)],[5,7,15,23,31]⟩ (.node 4 ⟨4,3608346301941,0,12267165724331,[(0,3253687475393)],[4,5,6,7,15,23,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,683505953893,0,4101035723358,[(11,-2722529839412),(7,149462469748)],[15,31]⟩ (.node 11 ⟨8,2873494040,0,697873424093,[(3,112096852311)],[11,15,31]⟩ (.node 7 ⟨7,720871571330,0,3641723474087,[(6,8773370016600),(5,-110945824767),(3,-2041897379559)],[7,15,23,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(23,186828087185),(15,3417529769465)],[31]⟩ (.node 23 ⟨10,37365617437,0,224193704622,[(7,2734023815572)],[23,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,23,31],12,31,-8176287741398,#[],[1,2,3,4,5,6,7,11,15,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16),(3,17),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,7],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00070

namespace NOTTKernel.R00071
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,3,11],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006113396650,[],[[727907515310500000,0,0,1],[132193165841900000,0,2,3],[6994965942380000,7,0,1],[7007192735680000000,1,4],[12226793300000000,1,0],[12226793300000000,1,1],[12226793300000000,1,2],[12226793300000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,1576521104963,0,7708745646318,[(4,5882527323289),(2,2445358660)],[6,7,15,31]⟩ (.node 3 ⟨3,703164632228,0,4215319755378,[(2,1749158304130),(1,-1396547829816)],[3,7,11,15,27,31]⟩ (.node 1 ⟨1,4890717320,0,1421001416416,[(0,874579152065)],[1,3,5,7,11,15,27,31]⟩ (.node 0 ⟨0,879469869385,0,3170159720546,[],[0,1,2,3,4,5,6,7,11,15,27,31]⟩ .empty .empty) (.node 2 ⟨2,1577743784293,0,6839057211573,[(0,6580801238197)],[2,3,6,7,11,15,27,31]⟩ .empty .empty)) (.node 5 ⟨5,3668037990,0,1417333378426,[(4,1749158304130),(1,2445358660)],[5,7,15,31]⟩ (.node 4 ⟨4,878247190055,0,4041070834621,[(0,1222679330)],[4,5,6,7,15,31]⟩ .empty .empty) .empty)) (.node 15 ⟨9,700719273568,0,4204315641408,[(11,4890717320),(7,4890717320)],[15,31]⟩ (.node 11 ⟨8,701941952898,0,3510932443820,[(3,1325599696409)],[11,15,27,31]⟩ (.node 7 ⟨7,701941952898,0,4210429038058,[(6,2623737456195),(5,-2094821744724),(3,3668037990)],[7,15,31]⟩ .empty .empty) .empty) (.node 31 ⟨11,0,0,0,[(27,6113396650),(15,3503596367840)],[31]⟩ (.node 27 ⟨10,1222679330,0,7336075980,[(11,2802877094272)],[27,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,11,15,27,31],12,31,-7112571441389,#[],[1,2,3,4,5,6,7,11,15,27],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,64),(4,4),(5,4)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,3,11],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00071

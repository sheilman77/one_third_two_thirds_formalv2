module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,21],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005483021937,[],[[293154521462800000,0,1,2],[614100285452700000,0,3,4],[23186298271150000,2,1,2],[4645092542710000000,1,6],[7832888480000000,1,0],[7832888480000000,1,1],[7832888480000000,1,2],[7832888480000000,1,3],[7832888480000000,1,4],[7832888480000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨8,466075831967,0,2798804858346,[(21,1858037017084),(7,6144136009919)],[23,31,63,87,95,127]⟩ (.node 5 ⟨4,931368375086,0,5124484285093,[(1,2005659861478)],[5,7,15,21,23,31,47,63,85,87,95,127]⟩ (.node 2 ⟨2,4699733088,0,1417026428253,[(0,464509254271)],[2,3,7,15,23,31,47,63,87,95,127]⟩ (.node 1 ⟨1,468425698511,0,2808204324522,[(0,783288848)],[1,3,5,7,15,21,23,31,47,63,85,87,95,127]⟩ (.node 0 ⟨0,469208987359,0,2346044936795,[],[0,1,2,3,5,7,15,21,23,31,47,63,85,87,95,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,3916444240,0,1414676561709,[(2,1566577696),(1,929018508542)],[3,7,15,23,31,47,63,87,95,127]⟩ .empty .empty)) (.node 15 ⟨6,466075831967,0,3262530823769,[(7,3133155392)],[15,31,47,63,95,127]⟩ (.node 7 ⟨5,466859120815,0,3266447268009,[(5,1393527762813),(3,-1388828029725)],[7,15,23,31,47,63,87,95,127]⟩ .empty .empty) (.node 21 ⟨7,930585086238,0,5121351129701,[(5,6143352721071)],[21,23,31,63,85,87,95,127]⟩ .empty .empty))) (.node 85 ⟨12,466075831967,0,2798804858346,[(21,1858037017084)],[85,87,95,127]⟩ (.node 47 ⟨10,465292543119,0,3721557056104,[(15,3916444240)],[47,63,127]⟩ (.node 31 ⟨9,465292543119,0,3257831090681,[(23,3916444240),(15,3916444240)],[31,63,95,127]⟩ .empty .empty) (.node 63 ⟨11,464509254271,0,3716074034168,[(47,4699733088),(31,4699733088)],[63,127]⟩ .empty .empty)) (.node 95 ⟨14,783288848,0,6266310784,[(87,4699733088),(31,2787055525626)],[95,127]⟩ (.node 87 ⟨13,1566577696,0,11749332720,[(85,2322546271355),(23,2322546271355)],[87,95,127]⟩ .empty .empty) (.node 127 ⟨15,0,0,0,[(95,5483021936),(63,3251564779897)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,85,87,95,127],16,127,-6625431906278,#[],[3,5,7,15,21,23,31,47,63,85,87,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,528),(7,8),(15,327),(47,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,21],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10121

namespace NOTTKernel.R10122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004594884183,[],[[322102924842700000,0,1,2],[593483894853800000,0,3,4],[21103295075900000,2,1,2],[4227223135440000000,1,6],[6564120260000000,1,0],[6564120260000000,1,1],[6564120260000000,1,2],[6564120260000000,1,3],[6564120260000000,1,4],[6564120260000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 21 ⟨7,846757451140,0,4659791629374,[(5,5936808184616)],[21,23,31,63,87,95,127]⟩ (.node 3 ⟨3,3282060130,0,1285890065334,[(2,1312824052),(1,845444627088)],[3,7,15,23,31,47,63,87,95,127]⟩ (.node 1 ⟨1,426004373674,0,2554057005966,[(0,656412026)],[1,3,5,7,15,21,23,31,47,63,87,95,127]⟩ (.node 0 ⟨0,426660785700,0,2133303928500,[],[0,1,2,3,5,7,15,21,23,31,47,63,87,95,127]⟩ .empty .empty) (.node 2 ⟨2,3938472156,0,1287859301412,[(0,422722313544)],[2,3,7,15,23,31,47,63,87,95,127]⟩ .empty .empty)) (.node 7 ⟨5,424691549622,0,2971528023302,[(5,1268166940632),(3,-1264228468476)],[7,15,23,31,47,63,87,95,127]⟩ (.node 5 ⟨4,847413863166,0,4662417277478,[(1,2378210269443)],[5,7,15,21,23,31,47,63,87,95,127]⟩ .empty .empty) (.node 15 ⟨6,424035137596,0,2968245963172,[(7,2625648104)],[15,31,47,63,95,127]⟩ .empty .empty))) (.node 63 ⟨11,422722313544,0,3381778508352,[(47,3938472156),(31,3938472156)],[63,127]⟩ (.node 31 ⟨9,423378725570,0,2964307491016,[(23,3282060130),(15,3282060130)],[31,63,95,127]⟩ (.node 23 ⟨8,424035137596,0,2546180061654,[(21,1690889254176),(7,5937464596642)],[23,31,63,87,95,127]⟩ .empty .empty) (.node 47 ⟨10,423378725570,0,3386373392534,[(15,3282060130)],[47,63,127]⟩ .empty .empty)) (.node 95 ⟨13,656412026,0,5251296208,[(87,3938472156),(31,2536333881264)],[95,127]⟩ (.node 87 ⟨12,1312824052,0,9846180390,[(23,2113611567720)],[87,95,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(95,4594884182),(63,2959056194808)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,87,95,127],15,127,-6327886641794,#[],[3,5,7,15,21,23,31,47,63,87,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,528),(7,16),(15,327),(47,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10122

namespace NOTTKernel.R10123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002171353058,[],[[402994791666700000,0,1,2],[514973958333300000,0,3,4],[20507812500000000,2,1,2],[4104664432940000000,1,6],[3101932940000000,1,0],[3101932940000000,1,1],[3101932940000000,1,2],[3101932940000000,1,3],[3101932940000000,1,4],[3101932940000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 21 ⟨7,821553273176,0,4929940025644,[(5,5150670163215)],[21,23,31,63,95,127]⟩ (.node 3 ⟨3,1550966470,0,1239774548820,[(2,620386588),(1,820932886588)],[3,7,15,23,31,47,63,95,127]⟩ (.node 1 ⟨1,412017409764,0,2471173878702,[(0,310193294)],[1,3,5,7,15,21,23,31,47,63,95,127]⟩ (.node 0 ⟨0,412327603058,0,2061638015290,[],[0,1,2,3,5,7,15,21,23,31,47,63,95,127]⟩ .empty .empty) (.node 2 ⟨2,1861159764,0,1240705128702,[(0,410466443294)],[2,3,7,15,23,31,47,63,95,127]⟩ .empty .empty)) (.node 7 ⟨5,411397023176,0,2879158775644,[(5,1231399329882),(3,-1229538170118)],[7,15,23,31,47,63,95,127]⟩ (.node 5 ⟨4,821863466470,0,4521024548820,[(1,3210255803255)],[5,7,15,21,23,31,47,63,95,127]⟩ .empty .empty) (.node 15 ⟨6,411086829882,0,2877607809174,[(7,1240773176)],[15,31,47,63,95,127]⟩ .empty .empty))) (.node 63 ⟨11,410466443294,0,3283731546352,[(47,1861159764),(31,1861159764)],[63,127]⟩ (.node 31 ⟨9,410776636588,0,2875746649410,[(23,1550966470),(15,1550966470)],[31,63,95,127]⟩ (.node 23 ⟨8,411086829882,0,2877607809174,[(21,1641865773176),(7,5150980356509)],[23,31,63,95,127]⟩ .empty .empty) (.node 47 ⟨10,410776636588,0,3285902899410,[(15,1550966470)],[47,63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(95,2171353058),(63,2873265103058)],[127]⟩ (.node 95 ⟨12,310193294,0,2481546352,[(31,2462798659764)],[95,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,95,127],14,127,-6231196079581,#[],[3,5,7,15,21,23,31,47,63,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,1072),(7,8),(15,35),(47,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10123

namespace NOTTKernel.R10124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,47],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001248278276,[],[[318395036929000000,0,1,2],[368318006219400000,0,3,4],[296346235582100000,0,4,5],[1695855381630000000,1,6],[1783254680000000,1,0],[1783254680000000,1,1],[1783254680000000,1,2],[1783254680000000,1,3],[1783254680000000,1,4],[1783254680000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 21 ⟨7,170120514567,0,1359894163728,[(5,3683715038598)],[21,23,31,63,127]⟩ (.node 3 ⟨3,170298840035,0,1360607465600,[(2,356650936),(1,356650936)],[3,7,15,23,31,47,63,111,127]⟩ (.node 1 ⟨1,170477165503,0,1361142442004,[(0,178325468)],[1,3,5,7,15,21,23,31,47,63,111,127]⟩ (.node 0 ⟨0,170655490971,0,1361499092940,[],[0,1,2,3,5,7,15,21,23,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,170477165503,0,1361142442004,[(0,178325468)],[2,3,7,15,23,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,170120514567,0,1359894163728,[(5,534976404),(3,534976404)],[7,15,23,31,47,63,111,127]⟩ (.node 5 ⟨4,170298840035,0,1360607465600,[(1,3184307020226)],[5,7,15,21,23,31,47,63,111,127]⟩ .empty .empty) (.node 15 ⟨6,169942189099,0,1359002536388,[(7,713301872)],[15,31,47,63,111,127]⟩ .empty .empty))) (.node 63 ⟨11,169585538163,0,1356684305304,[(47,1069952808),(31,1069952808)],[63,127]⟩ (.node 31 ⟨9,169763863631,0,1357932583580,[(23,891627340),(15,891627340)],[31,63,127]⟩ (.node 23 ⟨8,169942189099,0,1359002536388,[(21,713301872),(7,3683893364066)],[23,31,63,127]⟩ .empty .empty) (.node 47 ⟨10,169763863631,0,1188525370885,[(15,2964353983161)],[47,63,111,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(111,1248278276),(63,1187098767141)],[127]⟩ (.node 111 ⟨12,178325468,0,1426603744,[(47,1017513228978)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,111,127],14,127,-4703403892815,#[],[3,5,7,15,21,23,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,2336),(5,8),(7,8),(15,17)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,47],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10124

namespace NOTTKernel.R10125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000702540805,[],[[547863710113600000,0,1,2],[412655489453800000,0,3,4],[3949083672990000000,1,6],[1003629720000000,1,0],[1003629720000000,1,1],[1003629720000000,1,2],[1003629720000000,1,3],[1003629720000000,1,4],[1003629720000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,395109093243,0,3160571657028,[(7,401451888)],[15,31,47,63,127]⟩ (.node 3 ⟨3,395309819187,0,3161474923776,[(2,200725944),(1,200725944)],[3,7,15,23,31,47,63,127]⟩ (.node 1 ⟨1,395410182159,0,3161776012692,[(0,100362972)],[1,3,5,7,15,21,23,31,47,63,127]⟩ (.node 0 ⟨0,395510545131,0,3161976738636,[],[0,1,2,3,5,7,15,21,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,395410182159,0,3161776012692,[(0,100362972)],[2,3,7,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,395209456215,0,3161073471888,[(5,301088916),(3,301088916)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,395309819187,0,3161474923776,[(1,5478837827080)],[5,7,15,21,23,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨10,395008730271,0,3159969479196,[(15,501814860)],[47,63,127]⟩ (.node 23 ⟨8,395109093243,0,3160571657028,[(21,401451888),(7,4126956346426)],[23,31,63,127]⟩ (.node 21 ⟨7,395209456215,0,3161073471888,[(5,4126855983454)],[21,23,31,63,127]⟩ .empty .empty) (.node 31 ⟨9,395008730271,0,3159969479196,[(23,501814860),(15,501814860)],[31,63,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(63,2764358571093)],[127]⟩ (.node 63 ⟨11,394908367299,0,3159266938392,[(47,602177832),(31,602177832)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,127],13,127,-6509613113841,#[],[3,5,7,15,21,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,128),(7,8),(15,9),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10125

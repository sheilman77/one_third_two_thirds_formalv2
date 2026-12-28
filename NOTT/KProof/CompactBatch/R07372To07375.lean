module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,15,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000253838543,[],[[844031519320000000,0,0,1],[124575671670300000,0,5,6],[15696404504850000000,25,6,20,157],[362626490000000,1,0],[362626490000000,1,1],[362626490000000,1,2],[362626490000000,1,3],[362626490000000,1,4],[362626490000000,1,5],[362626490000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,314036878044,0,2512186236405,[(11,145050596),(7,145050596)],[15,31,47,63,95,127]⟩ (.node 3 ⟨3,314109403342,0,2512512600246,[(2,72525298),(1,72525298)],[3,7,11,15,23,31,47,63,95,127]⟩ (.node 1 ⟨1,314145665991,0,2512621388193,[(0,36262649)],[1,3,5,7,11,15,23,31,47,63,95,127]⟩ (.node 0 ⟨0,314181928640,0,2512693913491,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127]⟩ .empty .empty) (.node 2 ⟨2,314145665991,0,2512621388193,[(0,8440351455849)],[2,3,7,11,15,23,31,47,63,95,127]⟩ .empty .empty)) (.node 7 ⟨5,314073140693,0,2512367549650,[(5,108787947),(3,108787947)],[7,15,23,31,47,63,95,127]⟩ (.node 5 ⟨4,314109403342,0,2512512600246,[(1,72525298)],[5,7,15,23,31,47,63,95,127]⟩ .empty .empty) (.node 11 ⟨6,314073140693,0,2512367549650,[(3,108787947)],[11,15,31,47,63,95,127]⟩ .empty .empty))) (.node 63 ⟨11,313964352746,0,2511714821968,[(47,217575894),(31,217575894)],[63,127]⟩ (.node 31 ⟨9,314000615395,0,2511968660511,[(23,181313245),(15,181313245)],[31,63,95,127]⟩ (.node 23 ⟨8,314036878044,0,2512186236405,[(7,145050596)],[23,31,63,95,127]⟩ .empty .empty) (.node 47 ⟨10,314000615395,0,2511968660511,[(15,181313245)],[47,63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(95,253838543),(63,2197750469222)],[127]⟩ (.node 95 ⟨12,36262649,0,290101192,[(31,3129542833179)],[95,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127],14,127,-5697938288187,#[],[1,2,3,5,7,11,15,23,31,47,63,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,33554432),(5,256),(7,2),(23,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,15,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07372

namespace NOTTKernel.R07373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,15,47],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003544112670,[],[[719211323104200000,0,0,1],[206413104741800000,0,4,5],[3718778607700000,7,0,1],[18593893038500000000,25,6,20,157],[5063018100000000,1,0],[5063018100000000,1,1],[5063018100000000,1,2],[5063018100000000,1,3],[5063018100000000,1,4],[5063018100000000,1,5],[5063018100000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,373396766200,0,2985655224170,[(11,2025207240),(7,2025207240)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,374409369820,0,2990211940460,[(2,929628809748),(1,-742743117920)],[3,7,11,15,23,31,47,63,111,127]⟩ (.node 1 ⟨1,3037810860,0,1504219402810,[(0,464814404874)],[1,3,5,7,11,15,23,31,47,63,111,127]⟩ (.node 0 ⟨0,467852215734,0,2433848212558,[],[0,1,2,3,5,7,11,15,23,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,839223774694,0,4384655155082,[(0,6820741672082)],[2,3,7,11,15,23,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,373903068010,0,2988186733220,[(5,-1114114676880),(3,1518905430)],[7,15,23,31,47,63,111,127]⟩ (.node 5 ⟨4,2531509050,0,1502700497380,[(1,1012603620)],[5,7,15,23,31,47,63,111,127]⟩ .empty .empty) (.node 11 ⟨6,373903068010,0,2988186733220,[(3,1518905430)],[11,15,31,47,63,111,127]⟩ .empty .empty))) (.node 63 ⟨11,372384162580,0,2979073300640,[(47,3037810860),(31,3037810860)],[63,127]⟩ (.node 31 ⟨9,372890464390,0,2982617413310,[(23,2531509050),(15,2531509050)],[31,63,127]⟩ (.node 23 ⟨8,373396766200,0,2985655224170,[(7,2025207240)],[23,31,63,127]⟩ .empty .empty) (.node 47 ⟨10,372890464390,0,2610739552540,[(15,2066662556468)],[47,63,111,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(111,3544112670),(63,2606689138060)],[127]⟩ (.node 111 ⟨12,506301810,0,4050414480,[(47,2234304975480)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,111,127],14,127,-5903155267366,#[],[1,2,3,5,7,11,15,23,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2147483648),(5,512),(7,2),(15,3),(23,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,15,47],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07373

namespace NOTTKernel.R07374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,15,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002291578108,[],[[730850242364600000,0,0,1],[188573626193300000,0,4,5],[4028806572110000,7,0,1],[20144032860550000000,25,6,20,157],[3273683010000000,1,0],[3273683010000000,1,1],[3273683010000000,1,2],[3273683010000000,1,3],[3273683010000000,1,4],[3273683010000000,1,5],[3273683010000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,404190130415,0,3231556833514,[(3,982104903)],[11,15,31,47,63,127]⟩ (.node 3 ⟨3,404517498716,0,3232866306718,[(2,1006688025722),(1,-805106577820)],[3,7,11,15,23,31,47,63,127]⟩ (.node 1 ⟨1,1964209806,0,1622325782777,[(0,503344012861)],[1,3,5,7,11,15,23,31,47,63,127]⟩ (.node 0 ⟨0,505308222667,0,2629013808499,[],[0,1,2,3,5,7,11,15,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,907861511577,0,4742898345301,[(0,6905949134736)],[2,3,7,11,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,404190130415,0,3231556833514,[(5,-1207659866730),(3,982104903)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,1636841505,0,1621343677874,[(1,654736602)],[5,7,15,23,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨10,403535393813,0,3227955782203,[(15,1887373103438)],[47,63,127]⟩ (.node 23 ⟨8,403862762114,0,3229919992009,[(7,1309473204)],[23,31,63,127]⟩ (.node 15 ⟨7,403862762114,0,3229919992009,[(11,1309473204),(7,1309473204)],[15,31,47,63,127]⟩ .empty .empty) (.node 31 ⟨9,403535393813,0,3227955782203,[(23,1636841505),(15,1636841505)],[31,63,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(63,2822456178584)],[127]⟩ (.node 63 ⟨11,403208025512,0,3225664204096,[(47,1964209806),(31,1964209806)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,127],13,127,-6108793786191,#[],[1,2,3,5,7,11,15,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,33554432),(5,256),(7,2),(23,2),(31,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,15,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07374

namespace NOTTKernel.R07375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001276179864,[],[[683518593744200000,0,0,1],[283799254034500000,0,3,4],[3270342188570000000,1,5],[2126966440000000,1,0],[2126966440000000,1,1],[2126966440000000,1,2],[2126966440000000,1,3],[2126966440000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,327459612145,0,2291579195083,[(3,638089932)],[11,15,31,63]⟩ (.node 3 ⟨3,327672308789,0,2292429981659,[(2,425393288),(1,425393288)],[3,7,11,15,23,31,55,63]⟩ (.node 1 ⟨1,327885005433,0,2293068071591,[(0,212696644)],[1,3,5,7,11,15,23,31,55,63]⟩ (.node 0 ⟨0,328097702077,0,2293493464879,[],[0,1,2,3,5,7,11,15,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,327885005433,0,2293068071591,[(0,6835398634086)],[2,3,7,11,15,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,327459612145,0,2291579195083,[(5,638089932),(3,638089932)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,327672308789,0,2292429981659,[(1,425393288)],[5,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,327034218857,0,2289239531999,[(23,1063483220),(15,1063483220)],[31,63]⟩ (.node 23 ⟨8,327246915501,0,1963694189650,[(7,2838843326921)],[23,31,55,63]⟩ (.node 15 ⟨7,327246915501,0,2290515711863,[(11,850786576),(7,850786576)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(55,1276179864),(31,1962205313142)],[63]⟩ (.node 55 ⟨10,212696644,0,1488876508,[(23,1635171094285)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,55,63],12,63,-5639548305666,#[],[1,2,3,5,7,11,15,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2686976),(5,16),(7,4),(15,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07375

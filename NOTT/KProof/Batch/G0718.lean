module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10042
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,3,19],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053890495530,[],[[50000000000000000,7,3,4],[27069624657300000000,1,5],[2302019283525000000000,5,4,5],[89817492550000000,1,0],[89817492550000000,1,1],[89817492550000000,1,2],[89817492550000000,1,3],[89817492550000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,17963498510,0,512724173265,[(7,25006926997020)],[15,31,63]⟩ (.node 3 ⟨3,6278676997020,0,31807309916560,[(2,-7071575068540),(1,-7071575068540)],[3,7,15,19,23,31,51,55,63]⟩ (.node 1 ⟨1,2742889462750,0,17655178030225,[(0,8981749255)],[1,3,5,7,15,19,23,31,51,55,63]⟩ (.node 0 ⟨0,2751871212005,0,17673141528735,[],[0,1,2,3,5,7,15,19,23,31,51,55,63]⟩ .empty .empty) (.node 2 ⟨2,2742889462750,0,21199947313750,[(0,8981749255)],[2,3,7,15,19,23,31,51,55,63]⟩ .empty .empty)) (.node 7 ⟨5,6269695247765,0,31771382919540,[(5,-10607362602810),(3,26945247765)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2733907713495,0,17628232782460,[(1,17963498510)],[5,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 51 ⟨10,6260713498510,0,43816012740315,[(19,1619772728820)],[51,55,63]⟩ (.node 23 ⟨8,6656674931460,0,40344992770965,[(19,35926997020),(7,-1547918734780)],[23,31,55,63]⟩ (.node 19 ⟨7,6665656680715,0,40389901517240,[(3,-1160939051085)],[19,23,31,51,55,63]⟩ .empty .empty) (.node 31 ⟨9,404943182205,0,2834602275435,[(23,31258658746275),(15,-1934898418475)],[31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(55,37510390495530),(31,2429659093230)],[63]⟩ (.node 55 ⟨11,6251731749255,0,43762122244785,[(51,44908746275),(23,2024715911025)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,51,55,63],13,63,-18453295891586,#[],[3,5,7,15,19,23,31,51,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(5,3),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,3,19],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10042

namespace NOTTKernel.R10043
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,3,23],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048983027232,[],[[50000000000000000,7,3,4],[25978596112530000000,1,5],[2410304226619000000000,5,4,5],[81638378720000000,1,0],[81638378720000000,1,1],[81638378720000000,1,2],[81638378720000000,1,3],[81638378720000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,16327675744,0,285521439098,[(7,25003655351488)],[15,31,63]⟩ (.node 3 ⟨3,6275405351488,0,31572745979946,[(2,-7289780777494),(1,-7289780777494)],[3,7,15,19,23,31,55,63]⟩ (.node 1 ⟨1,2630514962741,0,16985020587086,[(0,8163837872)],[1,3,5,7,15,19,23,31,55,63]⟩ (.node 0 ⟨0,2638678800613,0,17001348262830,[],[0,1,2,3,5,7,15,19,23,31,55,63]⟩ .empty .empty) (.node 2 ⟨2,2630514962741,0,20638074813705,[(0,8163837872)],[2,3,7,15,19,23,31,55,63]⟩ .empty .empty)) (.node 7 ⟨5,6267241513616,0,31540090628458,[(5,-10934671166241),(3,24491513616)],[7,15,23,31,55,63]⟩ (.node 5 ⟨4,2622351124869,0,16960529073470,[(1,16327675744)],[5,7,15,23,31,55,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,187555384634,0,1312887692438,[(23,31254569189360),(15,-856138544450)],[31,63]⟩ (.node 23 ⟨8,6438469222506,0,38818370719670,[(19,32655351488),(7,-684910835560)],[23,31,55,63]⟩ (.node 19 ⟨7,6446633060378,0,38859189909030,[(3,-513683126670)],[19,23,31,55,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(55,37505483027232),(31,1125332307804)],[63]⟩ (.node 55 ⟨10,6250913837872,0,43756396865104,[(23,937776923170)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,55,63],12,63,-17632468414481,#[],[3,5,7,15,19,23,31,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(5,3),(15,6)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,3,23],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10043

namespace NOTTKernel.R10044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,3,31],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033020932974,[],[[50000000000000000,7,3,4],[25687794263290000000,1,5],[2436724062500000000000,5,4,5],[55034888290000000,1,0],[55034888290000000,1,1],[55034888290000000,1,2],[55034888290000000,1,3],[55034888290000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,6259260466487,0,31439364673922,[(5,-11021911721013),(3,16510466487)],[7,15,23,31,63]⟩ (.node 2 ⟨2,2590793381645,0,20439466908225,[(0,5503488829)],[2,3,7,15,19,23,31,63]⟩ (.node 1 ⟨1,2590793381645,0,16759992845725,[(0,5503488829)],[1,3,5,7,15,19,23,31,63]⟩ (.node 0 ⟨0,2596296870474,0,16770999823383,[],[0,1,2,3,5,7,15,19,23,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,2585289892816,0,16743482379238,[(1,11006977658)],[5,7,15,23,31,63]⟩ (.node 3 ⟨3,6264763955316,0,31461378629238,[(2,-7347941147342),(1,-7347941147342)],[3,7,15,19,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨8,6380308852658,0,38413908479777,[(19,22013955316),(7,-484193544684)],[23,31,63]⟩ (.node 19 ⟨7,6385812341487,0,38441425923922,[(3,-363145158513)],[19,23,31,63]⟩ (.node 15 ⟨6,11006977658,0,198097229777,[(7,24993013955316)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,792332182974)],[63]⟩ (.node 31 ⟨9,132055363829,0,924387546803,[(23,31241267444145),(15,-605241930855)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,63],11,63,-17360442644287,#[],[3,5,7,15,19,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(5,3),(15,14)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,3,31],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10044

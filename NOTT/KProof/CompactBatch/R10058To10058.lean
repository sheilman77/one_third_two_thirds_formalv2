module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,7],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000176363819,[],[[399856033251700000,0,1,2],[222358964832600000,0,3,4],[347923511859800000,0,4,5],[2986442945280000000,1,5],[293939700000000,1,0],[293939700000000,1,1],[293939700000000,1,2],[293939700000000,1,3],[293939700000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 21 ⟨7,298703082468,0,1792218494808,[(5,2223677830236)],[21,23,31,55,63]⟩ (.node 3 ⟨3,298732476438,0,2090950971246,[(2,58787940),(1,58787940)],[3,7,15,23,31,39,47,55,63]⟩ (.node 1 ⟨1,298761870408,0,2091039153156,[(0,29393970)],[1,3,5,7,15,21,23,31,39,47,55,63]⟩ (.node 0 ⟨0,298791264378,0,2091097941096,[],[0,1,2,3,5,7,15,21,23,31,39,47,55,63]⟩ .empty .empty) (.node 2 ⟨2,298761870408,0,2091039153156,[(0,29393970)],[2,3,7,15,23,31,39,47,55,63]⟩ .empty .empty)) (.node 7 ⟨5,298703082468,0,2090833395366,[(5,88181910),(3,88181910)],[7,15,23,31,39,47,55,63]⟩ (.node 5 ⟨4,298732476438,0,2090950971246,[(1,3998619120457)],[5,7,15,21,23,31,39,47,55,63]⟩ .empty .empty) (.node 15 ⟨6,298673688498,0,2090686425516,[(7,117575880)],[15,31,47,63]⟩ .empty .empty))) (.node 47 ⟨11,29393970,0,205757790,[(39,146969850),(15,4972456591238)],[47,63]⟩ (.node 31 ⟨9,298644294528,0,2090510061696,[(23,146969850),(15,146969850)],[31,63]⟩ (.node 23 ⟨8,298673688498,0,1792071524958,[(21,117575880),(7,2223707224206)],[23,31,55,63]⟩ .empty .empty) (.node 39 ⟨10,58787940,0,382121610,[(7,4673812296710)],[39,47,55,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,176363820),(47,176363820),(31,1791865767168)],[63]⟩ (.node 55 ⟨12,29393970,0,205757790,[(39,2223736618176),(23,1493221472640)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,39,47,55,63],14,63,-5436015013956,#[],[3,5,7,15,21,23,31,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,2088161),(7,12),(15,251),(31,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,7],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10058

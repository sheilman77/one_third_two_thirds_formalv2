module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R09968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,5,7,13,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005916333983,[],[[717402860954100000,0,1,2],[115614584669800000,4,1,2],[59865641679600000,4,4,5],[10720143175340000000,1,6],[8451905690000000,1,0],[8451905690000000,1,1],[8451905690000000,1,2],[8451905690000000,1,3],[8451905690000000,1,4],[8451905690000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,1160869072956,0,8555014033719,[(13,4790305071052),(7,-170947986296)],[15,31,47,63,127]⟩ (.node 3 ⟨3,3416650749,0,3196646557236,[(2,-166644454142),(1,2482316909812)],[3,7,15,23,31,47,63,127]⟩ (.node 1 ⟨1,1244575105655,0,6920121921954,[(0,-83322227071)],[1,3,5,7,13,15,23,31,45,47,63,127]⟩ (.node 0 ⟨0,1161252878584,0,5428996785835,[],[0,1,2,3,5,7,13,15,23,31,45,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,-79905576322,0,3026585452345,[(0,1241158454906)],[2,3,7,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,1118132076382,0,7655508259768,[(5,3592728803289),(3,-3344146276899)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,2315708344145,0,12445813330820,[(1,5031762132561)],[5,7,13,15,23,31,45,47,63,127]⟩ .empty .empty) (.node 13 ⟨6,2358445340719,0,14542895372534,[(5,-128210989722)],[13,15,31,45,47,63,127]⟩ .empty .empty))) (.node 47 ⟨11,1715098112041,0,13077701101821,[(45,5987881338815),(15,-2771145195425)],[47,63,127]⟩ (.node 31 ⟨9,517785278449,0,4696511266677,[(23,-213684982870),(15,3215418972535)],[31,63,127]⟩ (.node 23 ⟨8,475048281875,0,4440089287233,[(7,2572335178028)],[23,31,63,127]⟩ .empty .empty) (.node 45 ⟨10,2912674379804,0,20263158708399,[(13,-2216916156340)],[45,47,63,127]⟩ .empty .empty)) (.node 127 ⟨13,0,0,0,[(63,7504100222738)],[127]⟩ (.node 63 ⟨12,1072014317534,0,8576114540272,[(47,3858502767042),(31,-3325374234510)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,45,47,63,127],14,127,-10698216208314,#[],[3,5,7,13,15,23,31,45,47,63],false,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,131073),(5,3),(7,9),(13,3),(15,3),(23,9),(31,3),(45,3),(47,3),(63,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,5,7,13,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R09968

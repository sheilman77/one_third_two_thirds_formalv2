module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00248
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,1,7,11],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215573288292352512521956,[],[[13936347417667118388936200000,4,1,2],[5376741474966644080553190000,7,2,3],[180945980225312877768163000000000,5,3,5],[293673097046800000,24,5,1214711769170000,7714446721778647],[1435865203920854203260000000,1,0],[1435865203920854203260000000,1,1],[1435865203920854203260000000,1,2],[1435865203920854203260000000,1,3],[1435865203920854203260000000,1,4],[1435865203920854203260000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,5913404384798,0,31017678376653,[(9,3696005721243),(3,-4337784608253)],[11,15,31,43,47,63]⟩ (.node 3 ⟨3,4467476182047,0,19324107368285,[(2,-5344263095552),(1,2464003814162)],[3,7,11,15,23,31,43,47,63]⟩ (.node 1 ⟨1,5699478089128,0,19788185001996,[(0,-2672131547776)],[1,3,5,7,9,11,13,15,23,31,43,47,63]⟩ (.node 0 ⟨0,3027346541352,0,13771716539119,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63]⟩ .empty .empty) (.node 2 ⟨2,1795344634271,0,11307712724957,[(0,1232001907081)],[2,3,7,11,15,23,31,43,47,63]⟩ .empty .empty)) (.node 7 ⟨5,3546187434,0,1468387389833,[(5,3696005721243),(3,13391789983839)],[7,15,23,31,47,63]⟩ (.node 5 ⟨4,1235548094515,0,6396395018157,[(1,8927859989226)],[5,7,13,15,23,31,47,63]⟩ .empty .empty) (.node 9 ⟨6,7145406291879,0,32713757917445,[(1,-2891856405502)],[9,11,13,15,31,43,47,63]⟩ .empty .empty))) (.node 31 ⟨11,1448292327707,0,10138046293949,[(23,-7229641013755),(15,5910312390)],[31,63]⟩ (.node 15 ⟨9,1449474390185,0,8698028403588,[(13,4928007628324),(11,17855719978452),(7,-5783712811004)],[15,31,47,63]⟩ (.node 13 ⟨8,2681476297266,0,14858037938993,[(9,13391789983839),(5,-4337784608253)],[13,15,31,47,63]⟩ .empty .empty) (.node 23 ⟨10,2364124956,0,1462477077443,[(7,4728249912)],[23,31,63]⟩ .empty .empty)) (.node 47 ⟨13,1182062478,0,8274437346,[(43,22319649973065),(15,7241461638535)],[47,63]⟩ (.node 43 ⟨12,4465112057091,0,26791854405024,[(11,5793169310828)],[43,47,63]⟩ .empty .empty) (.node 63 ⟨14,0,0,0,[(47,7092374868),(31,8689753966242)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63],15,63,-16764370769069,#[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,16),(2,16),(5,1057),(7,67),(23,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,1,7,11],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00248

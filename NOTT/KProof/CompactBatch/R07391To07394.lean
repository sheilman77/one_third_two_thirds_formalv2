module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,11,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003003907451,[],[[951821907187900000,0,0,1],[3449463262890000000,1,4],[1378359043150000000,1,5],[5006512420000000,1,0],[5006512420000000,1,1],[5006512420000000,1,2],[5006512420000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,482782230604,0,3034529287939,[(11,2002604968),(7,2002604968)],[15,31,47,63]⟩ (.node 3 ⟨3,483783533088,0,2557254220997,[(2,1001302484),(1,1001302484)],[3,7,11,15,27,31,43,47,59,63]⟩ (.node 1 ⟨1,484284184330,0,2558756174723,[(0,500651242)],[1,3,5,7,11,15,27,31,43,47,59,63]⟩ (.node 0 ⟨0,484784835572,0,2559757477207,[],[0,1,2,3,5,7,11,15,27,31,43,47,59,63]⟩ .empty .empty) (.node 2 ⟨2,484284184330,0,2558756174723,[(0,9518719723121)],[2,3,7,11,15,27,31,43,47,59,63]⟩ .empty .empty)) (.node 7 ⟨5,483282881846,0,3037032544149,[(5,1501953726),(3,1501953726)],[7,15,31,47,63]⟩ (.node 5 ⟨4,483783533088,0,3039035149117,[(1,1001302484)],[5,7,15,31,47,63]⟩ .empty .empty) (.node 11 ⟨6,483282881846,0,2555251616029,[(3,1501953726)],[11,15,27,31,43,47,59,63]⟩ .empty .empty))) (.node 47 ⟨11,344946326289,0,2414624284023,[(43,2503256210),(15,689179521575)],[47,63]⟩ (.node 31 ⟨9,137835904315,0,964851330205,[(27,2503256210),(15,1724731631445)],[31,63]⟩ (.node 27 ⟨8,138336555557,0,830519984584,[(11,1379785305156)],[27,31,59,63]⟩ .empty .empty) (.node 43 ⟨10,345446977531,0,2073182516428,[(11,551343617260)],[43,47,59,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(59,3003907452),(47,2069677957734),(31,827015425890)],[63]⟩ (.node 59 ⟨12,500651242,0,3504558694,[(43,1724731631445),(27,689179521575)],[59,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,43,47,59,63],14,63,-6392290660422,#[],[1,2,3,5,7,11,15,27,31,43,47,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,612),(5,4),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,11,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07391

namespace NOTTKernel.R07392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,11,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002013938809,[],[[927058467735600000,0,0,1],[25009104411000000,0,2,3],[4003882245450000000,1,4],[796073669260000000,1,5],[3356564680000000,1,0],[3356564680000000,1,1],[3356564680000000,1,2],[3356564680000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,480331247939,0,2561206630015,[(3,251098013514)],[11,15,27,31,47,63]⟩ (.node 3 ⟨3,480666904407,0,2812640299997,[(2,671312936),(1,671312936)],[3,7,11,15,27,31,47,63]⟩ (.node 1 ⟨1,481002560875,0,2813647269401,[(0,335656468)],[1,3,5,7,11,15,27,31,47,63]⟩ (.node 0 ⟨0,481338217343,0,2814318582337,[],[0,1,2,3,5,7,11,15,27,31,47,63]⟩ .empty .empty) (.node 2 ⟨2,481002560875,0,2813647269401,[(0,9270920333824)],[2,3,7,11,15,27,31,47,63]⟩ .empty .empty)) (.node 7 ⟨5,480331247939,0,2961259198092,[(5,1006969404),(3,1006969404)],[7,15,31,47,63]⟩ (.node 5 ⟨4,480666904407,0,2962601823964,[(1,671312936)],[5,7,15,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,79607366926,0,557251568482,[(27,1678282340),(15,2001941122725)],[31,63]⟩ (.node 27 ⟨8,79943023394,0,559265507290,[(11,1601552898180)],[27,31,63]⟩ (.node 15 ⟨7,479995591471,0,2959580915752,[(11,1342625872),(7,1342625872)],[15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,2402329347270),(31,477644201556)],[63]⟩ (.node 47 ⟨10,400388224545,0,2802717571815,[(15,398036834630)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,47,63],12,63,-6314611362803,#[],[1,2,3,5,7,11,15,27,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,128),(5,28),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,11,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07392

namespace NOTTKernel.R07393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,11,27],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003705245664,[],[[962962962963000000,0,0,1],[3709879113140000000,1,5],[6175409440000000,1,0],[6175409440000000,1,1],[6175409440000000,1,2],[6175409440000000,1,3],[6175409440000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,372222993202,0,2233337959212,[(3,1852622832)],[11,15,27,31,59,63]⟩ (.node 3 ⟨3,372840534146,0,2235808122988,[(2,1235081888),(1,1235081888)],[3,7,11,15,27,31,59,63]⟩ (.node 1 ⟨1,373458075090,0,2237660745820,[(0,617540944)],[1,3,5,7,11,15,27,31,59,63]⟩ (.node 0 ⟨0,374075616034,0,2238895827708,[],[0,1,2,3,5,7,11,15,27,31,59,63]⟩ .empty .empty) (.node 2 ⟨2,373458075090,0,2237660745820,[(0,9630247170574)],[2,3,7,11,15,27,31,59,63]⟩ .empty .empty)) (.node 7 ⟨5,372222993202,0,2603708329582,[(5,1852622832),(3,1852622832)],[7,15,31,63]⟩ (.node 5 ⟨4,372840534146,0,2606178493358,[(1,1235081888)],[5,7,15,31,63]⟩ .empty .empty) .empty)) (.node 31 ⟨9,370987911314,0,2596915379198,[(27,3087704720),(15,3087704720)],[31,63]⟩ (.node 27 ⟨8,371605452258,0,2230250254492,[(11,2470163776)],[27,31,59,63]⟩ (.node 15 ⟨7,371605452258,0,2600620624862,[(11,2470163776),(7,2470163776)],[15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(59,3705245664),(31,2225927467884)],[63]⟩ (.node 59 ⟨10,617540944,0,4322786608,[(27,1854939556570)],[59,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,59,63],12,63,-5957340837262,#[],[1,2,3,5,7,11,15,27,31,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2112),(5,16),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,11,27],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07393

namespace NOTTKernel.R07394
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,11,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003536023057,[],[[949404761904800000,0,0,1],[7440476190500000,0,2,3],[4321369562240000000,1,5],[5893371760000000,1,0],[5893371760000000,1,1],[5893371760000000,1,2],[5893371760000000,1,3],[5893371760000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,433315630576,0,3031441402504,[(5,1768011528),(3,1768011528)],[7,15,31,63]⟩ (.node 2 ⟨2,434494304928,0,3035566762736,[(0,9494636956224)],[2,3,7,11,15,27,31,63]⟩ (.node 1 ⟨1,434494304928,0,3035566762736,[(0,589337176)],[1,3,5,7,11,15,27,31,63]⟩ (.node 0 ⟨0,435083642104,0,3036745437088,[],[0,1,2,3,5,7,11,15,27,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,433904967752,0,3033798751208,[(1,1178674352)],[5,7,15,31,63]⟩ (.node 3 ⟨3,433904967752,0,3033798751208,[(2,1178674352),(1,1178674352)],[3,7,11,15,27,31,63]⟩ .empty .empty) .empty)) (.node 27 ⟨8,432726293400,0,3028494716624,[(11,2357348704)],[27,31,63]⟩ (.node 15 ⟨7,432726293400,0,3028494716624,[(11,2357348704),(7,2357348704)],[15,31,63]⟩ (.node 11 ⟨6,433315630576,0,3031441402504,[(3,76172773433)],[11,15,27,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(31,2592821737344)],[63]⟩ (.node 31 ⟨9,432136956224,0,3024958693568,[(27,2946685880),(15,2946685880)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,63],11,63,-6386368117773,#[],[1,2,3,5,7,11,15,27,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,128),(5,8),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,11,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07394

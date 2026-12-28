module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,15,15,47],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221656618731910907663947,[],[[6073558845850000000000000000,7,4,5],[500000000000000000,24,6,1214711769170000,8602688867880647],[9921213659872725234210000000,1,0],[9921213659872725234210000000,1,1],[9921213659872725234210000000,1,2],[9921213659872725234210000000,1,3],[9921213659872725234210000000,1,4],[9921213659872725234210000000,1,5],[9921213659872725234210000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,6267252636539,0,42628018455773,[(11,-4938329817948),(7,-4938329817948)],[15,31,47,63,111,127]⟩ (.node 5 ⟨3,5040837727565,0,36487776365390,[(1,16335091026)],[5,7,15,31,47,63,111,127]⟩ (.node 1 ⟨1,5049005273078,0,36512279001929,[(0,8167545513)],[1,3,5,7,11,15,31,47,63,111,127]⟩ (.node 0 ⟨0,5057172818591,0,36528614092955,[],[0,1,3,5,7,11,15,31,47,63,111,127]⟩ .empty .empty) (.node 3 ⟨2,5040837727565,0,36487776365390,[(1,16335091026)],[3,7,11,15,31,47,63,111,127]⟩ .empty .empty)) (.node 11 ⟨5,5032670182052,0,36455106183338,[(3,24502636539)],[11,15,31,47,63,111,127]⟩ (.node 7 ⟨4,5032670182052,0,36455106183338,[(5,24502636539),(3,24502636539)],[7,15,31,47,63,111,127]⟩ .empty .empty) .empty)) (.node 63 ⟨9,5008167545513,0,40065340364104,[(47,37505505273078),(31,-29950994726922)],[63,127]⟩ (.node 47 ⟨8,11259085091026,0,83821763182695,[(15,-24959162272435)],[47,63,111,127]⟩ (.node 31 ⟨7,16335091026,0,5122513182695,[(15,31254587727565)],[31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(111,43756422818591),(63,35057172818591)],[127]⟩ (.node 111 ⟨10,6250917545513,0,50007340364104,[(47,30049005273078)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,111,127],12,127,-34051108426245,#[],[0,1,3,5,7,11,15,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,15,15,47],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10970

namespace NOTTKernel.R10971
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,15,15,63],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219232478531150075919973,[],[[6073558845850000000000000000,7,4,5],[177155588935408573725639000000000,5,5,6],[354158333333300000,24,6,1214711769170000,8602688867880647],[6458156230214394171390000000,1,0],[6458156230214394171390000000,1,1],[6458156230214394171390000000,1,2],[6458156230214394171390000000,1,3],[6458156230214394171390000000,1,4],[6458156230214394171390000000,1,5],[6458156230214394171390000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨5,3562849798001,0,26172065353673,[(3,15949848501)],[11,15,31,47,63,127]⟩ (.node 3 ⟨2,3568166414168,0,26193331818341,[(1,10633232334)],[3,7,11,15,31,47,63,127]⟩ (.node 1 ⟨1,3573483030335,0,26209281666842,[(0,5316616167)],[1,3,5,7,11,15,31,47,63,127]⟩ (.node 0 ⟨0,3578799646502,0,26219914899176,[],[0,1,3,5,7,11,15,31,47,63,127]⟩ .empty .empty) .empty) (.node 7 ⟨4,3562849798001,0,26172065353673,[(5,15949848501),(3,15949848501)],[7,15,31,47,63,127]⟩ (.node 5 ⟨3,3568166414168,0,26193331818341,[(1,10633232334)],[5,7,15,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨8,8336549899000,0,60444332575833,[(15,-10389250252495)],[47,63,127]⟩ (.node 31 ⟨7,10633232334,0,2162915909171,[(15,31240333080835)],[31,63,127]⟩ (.node 15 ⟨6,6258699848501,0,39651315606173,[(11,-10783400202000),(7,-10783400202000)],[15,31,47,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨10,0,0,0,[(63,14619382979831)],[127]⟩ (.node 63 ⟨9,2088483282833,0,16707866262664,[(47,37488399697002),(31,-12467100302994)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,127],11,127,-23615514518635,#[],[0,1,3,5,7,11,15,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,15,15,63],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10971

module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,15,47],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018336179442,[],[[50000000000000000,7,4,5],[937625000000000000000,5,5,6],[203118750000000000000,25,6,20,157],[26194542060000000,1,0],[26194542060000000,1,1],[26194542060000000,1,2],[26194542060000000,1,3],[26194542060000000,1,4],[26194542060000000,1,5],[26194542060000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,6250608362618,0,40636258538326,[(7,-8711022183176)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,4075472271030,0,29757958626180,[(2,5238908412),(1,5238908412)],[3,7,15,31,47,63,111,127]⟩ (.node 1 ⟨1,4078091725236,0,29765816988798,[(0,2619454206)],[1,3,5,7,15,31,47,63,111,127]⟩ (.node 0 ⟨0,4080711179442,0,29771055897210,[],[0,1,2,3,5,7,15,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,4078091725236,0,29765816988798,[(0,2619454206)],[2,3,7,15,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,4072852816824,0,29747480809356,[(5,7858362618),(3,7858362618)],[7,15,31,47,63,111,127]⟩ (.node 5 ⟨4,4075472271030,0,29757958626180,[(1,5238908412)],[5,7,15,31,47,63,111,127]⟩ .empty .empty) .empty)) (.node 63 ⟨9,3127369454206,0,25018955633648,[(47,37472216725236),(31,-18732783274764)],[63,127]⟩ (.node 47 ⟨8,9372738908412,0,68736541813090,[(15,-15610652728970)],[47,63,111,127]⟩ (.node 31 ⟨7,5238908412,0,3164041813090,[(15,31226847271030)],[31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(111,43717586179442),(63,21891586179442)],[127]⟩ (.node 111 ⟨10,6245369454206,0,49962955633648,[(47,18764216725236)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,111,127],12,127,-30322175681828,#[],[1,2,3,5,7,15,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,2),(2,2),(3,2),(5,2),(7,2),(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,15,47],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07966

namespace NOTTKernel.R07967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,15,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006928361986,[],[[50000000000000000,7,4,5],[1830410714286000000000,5,5,6],[158479464285700000000,25,6,20,157],[9897659980000000,1,0],[9897659980000000,1,1],[9897659980000000,1,2],[9897659980000000,1,3],[9897659980000000,1,4],[9897659980000000,1,5],[9897659980000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,3173548349706,0,23455608915946,[(5,2969297994),(3,2969297994)],[7,15,31,47,63,127]⟩ (.node 2 ⟨2,3175527881702,0,23462537277932,[(0,989765998)],[2,3,7,15,31,47,63,127]⟩ (.node 1 ⟨1,3175527881702,0,23462537277932,[(0,989765998)],[1,3,5,7,15,31,47,63,127]⟩ (.node 0 ⟨0,3176517647700,0,23464516809928,[],[0,1,2,3,5,7,15,31,47,63,127]⟩ .empty .empty) .empty) (.node 5 ⟨4,3174538115704,0,23459567979938,[(1,1979531996)],[5,7,15,31,47,63,127]⟩ (.node 3 ⟨3,3174538115704,0,23459567979938,[(2,1979531996),(1,1979531996)],[3,7,15,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨8,7583908103424,0,54427525061394,[(15,-6690944027150)],[47,63,127]⟩ (.node 31 ⟨7,1979531996,0,1354025061398,[(15,31218698829990)],[31,63,127]⟩ (.node 15 ⟨6,6245719297994,0,38816463657386,[(7,-12288683793152)],[15,31,47,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨10,0,0,0,[(63,9381178361982)],[127]⟩ (.node 63 ⟨9,1340168337426,0,10721346699408,[(47,37462438595988),(31,-8029132832580)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,127],11,127,-23252661923107,#[],[1,2,3,5,7,15,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(31,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,15,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07967

module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,15,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002355806466,[],[[942833432086300000,0,0,1],[9489675555500000,0,2,3],[3814664298660000000,1,4],[960877625380000000,1,5],[3926344110000000,1,0],[3926344110000000,1,1],[3926344110000000,1,2],[3926344110000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,477946826815,0,2963376089017,[(3,96074658788)],[11,15,31,43,47,63]⟩ (.node 3 ⟨3,478339461226,0,2964946626661,[(2,785268822),(1,785268822)],[3,7,11,15,31,43,47,63]⟩ (.node 1 ⟨1,478732095637,0,2966124529894,[(0,392634411)],[1,3,5,7,11,15,31,43,47,63]⟩ (.node 0 ⟨0,479124730048,0,2966909798716,[],[0,1,2,3,5,7,11,15,31,43,47,63]⟩ .empty .empty) (.node 2 ⟨2,478732095637,0,2966124529894,[(0,9428726955274)],[2,3,7,11,15,31,43,47,63]⟩ .empty .empty)) (.node 7 ⟨5,477946826815,0,2963376089017,[(5,1177903233),(3,1177903233)],[7,15,31,47,63]⟩ (.node 5 ⟨4,478339461226,0,2964946626661,[(1,785268822)],[5,7,15,31,47,63]⟩ .empty .empty) .empty)) (.node 43 ⟨9,381859064277,0,2672620815528,[(11,384351050152)],[43,47,63]⟩ (.node 31 ⟨8,96087762538,0,672614337766,[(15,1907332149330)],[31,63]⟩ (.node 15 ⟨7,477554192404,0,2961412916962,[(11,1570537644),(7,1570537644)],[15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨11,0,0,0,[(47,2288798579196),(31,576526575228)],[63]⟩ (.node 47 ⟨10,381466429866,0,2670265009062,[(43,1963172055),(15,480438812690)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,31,43,47,63],12,63,-6317296921737,#[],[1,2,3,5,7,11,15,31,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,192),(5,12),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,15,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07411

namespace NOTTKernel.R07412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,15,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001125771689,[],[[912576310493000000,0,0,1],[43884427460000000,0,2,3],[3580114125640000000,1,4],[777564651350000000,1,5],[1876286150000000,1,0],[1876286150000000,1,1],[1876286150000000,1,2],[1876286150000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,435955506314,0,2693301874404,[(5,562885845),(3,562885845)],[7,15,31,47,63]⟩ (.node 2 ⟨2,436330763544,0,2694615274709,[(0,9125950733545)],[2,3,7,11,15,31,47,63]⟩ (.node 1 ⟨1,436330763544,0,2694615274709,[(0,187628615)],[1,3,5,7,11,15,31,47,63]⟩ (.node 0 ⟨0,436518392159,0,2694990531939,[],[0,1,2,3,5,7,11,15,31,47,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,436143134929,0,2694052388864,[(1,375257230)],[5,7,15,31,47,63]⟩ (.node 3 ⟨3,436143134929,0,2694052388864,[(2,375257230),(1,375257230)],[3,7,11,15,31,47,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,77756465135,0,544295255945,[(15,1790057062820)],[31,63]⟩ (.node 15 ⟨7,435767877699,0,2692363731329,[(11,750514460),(7,750514460)],[15,31,47,63]⟩ (.node 11 ⟨6,435955506314,0,2693301874404,[(3,439407160445)],[11,15,31,47,63]⟩ .empty .empty) .empty) (.node 63 ⟨10,0,0,0,[(47,2148068475384),(31,466538790810)],[63]⟩ (.node 47 ⟨9,358011412564,0,2506079887948,[(15,388782325675)],[47,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,31,47,63],11,63,-6043846645667,#[],[1,2,3,5,7,11,15,31,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,840),(5,476),(7,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,15,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07412

namespace NOTTKernel.R07413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,15,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000787734600,[],[[886792452830200000,0,0,1],[75471698113200000,0,2,3],[3774897796660000000,1,5],[1312891000000000,1,0],[1312891000000000,1,1],[1312891000000000,1,2],[1312891000000000,1,3],[1312891000000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,377752357866,0,2643872637762,[(5,393867300),(3,393867300)],[7,15,31,63]⟩ (.node 2 ⟨2,378014936066,0,2644791661462,[(0,8868055817402)],[2,3,7,11,15,31,63]⟩ (.node 1 ⟨1,378014936066,0,2644791661462,[(0,131289100)],[1,3,5,7,11,15,31,63]⟩ (.node 0 ⟨0,378146225166,0,2645054239662,[],[0,1,2,3,5,7,11,15,31,63]⟩ .empty .empty) .empty) (.node 5 ⟨4,377883646966,0,2644397794162,[(1,262578200)],[5,7,15,31,63]⟩ (.node 3 ⟨3,377883646966,0,2644397794162,[(2,262578200),(1,262578200)],[3,7,11,15,31,63]⟩ .empty .empty) .empty)) (.node 31 ⟨8,377489779666,0,2642428457662,[(15,656445500)],[31,63]⟩ (.node 15 ⟨7,377621068766,0,2643216192262,[(11,525156400),(7,525156400)],[15,31,63]⟩ (.node 11 ⟨6,377752357866,0,2643872637762,[(3,755110848432)],[11,15,31,63]⟩ .empty .empty) .empty) (.node 63 ⟨9,0,0,0,[(31,2264938677996)],[63]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,31,63],10,63,-5992262362421,#[],[1,2,3,5,7,11,15,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,256),(5,8),(7,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,15,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07413

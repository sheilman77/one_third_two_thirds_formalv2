module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07671
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,7,7,23],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004613674744,[],[[903185548470300000,0,3,4],[5608977168000000,4,5,6],[45602737180850000000,25,6,20,157],[6590963920000000,1,0],[6590963920000000,1,1],[6590963920000000,1,2],[6590963920000000,1,3],[6590963920000000,1,4],[6590963920000000,1,5],[6590963920000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨8,921539607157,0,6511609453549,[(23,3295481960),(15,-17121194935)],[31,63,95,127]⟩ (.node 5 ⟨4,915350225575,0,6480662545639,[(1,1318192784)],[5,7,15,23,31,39,47,55,63,87,95,119,127]⟩ (.node 2 ⟨2,916009321967,0,6482639834815,[(0,659096392)],[2,3,7,15,23,31,39,47,55,63,87,95,119,127]⟩ (.node 1 ⟨1,916009321967,0,6482639834815,[(0,659096392)],[1,3,5,7,15,23,31,39,47,55,63,87,95,119,127]⟩ (.node 0 ⟨0,916668418359,0,6483958027599,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,87,95,119,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,915350225575,0,6480662545639,[(2,1318192784),(1,1318192784)],[3,7,15,23,31,39,47,55,63,87,95,119,127]⟩ .empty .empty)) (.node 15 ⟨6,918115368170,0,6491064019627,[(7,2636385568)],[15,31,47,63,95,127]⟩ (.node 7 ⟨5,918774464562,0,6494359501587,[(5,-10272716961),(3,-10272716961)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩ .empty .empty) (.node 23 ⟨7,922198703549,0,5595342617528,[(7,9018158528755)],[23,31,55,63,87,95,119,127]⟩ .empty .empty))) (.node 87 ⟨13,61491299842,0,431098195286,[(23,4303537018535)],[87,95,119,127]⟩ (.node 55 ⟨11,861366500099,0,6030224597085,[(39,9014734289768),(23,304161017250)],[55,63,119,127]⟩ (.node 47 ⟨10,857283164720,0,6861689556747,[(39,3295481960),(15,304161017250)],[47,63,127]⟩ (.node 39 ⟨9,857942261112,0,6865644135099,[(7,243328813800)],[39,47,55,63,119,127]⟩ .empty .empty) .empty) (.node 63 ⟨12,860707403707,0,6885659229656,[(55,3954578352),(47,-20545433922),(31,364993220700)],[63,127]⟩ .empty .empty)) (.node 119 ⟨15,659096392,0,5272771136,[(87,364993220700),(55,5164244422242)],[119,127]⟩ (.node 95 ⟨14,60832203450,0,486657627600,[(87,3954578352),(31,5164244422242)],[95,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(119,4613674744),(95,425825424150),(63,6024951825949)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,87,95,119,127],17,127,-10176475907065,#[],[1,2,3,5,7,15,23,31,39,47,55,63,87,95,119],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4096),(2,64),(3,32),(5,32),(7,32),(15,35),(39,4),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,7,7,23],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07671

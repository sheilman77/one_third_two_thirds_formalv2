module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R09727
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031877772997,[],[[21276967969060000,7,4,5],[28768571706650000000,1,6],[2127696796906000000000,5,5,6],[2872303203094000,28,3,5,5],[45539675710000000,1,0],[45539675710000000,1,1],[45539675710000000,1,2],[45539675710000000,1,3],[45539675710000000,1,4],[45539675710000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09727

namespace NOTTKernel.R09728
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030131869313,[],[[21231841999290000,7,4,5],[28811203528300000000,1,6],[2123184199929000000000,5,5,6],[2876815800071000,28,3,5,5],[43045527590000000,1,0],[43045527590000000,1,1],[43045527590000000,1,2],[43045527590000000,1,3],[43045527590000000,1,4],[43045527590000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09728

namespace NOTTKernel.R09729
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022432506138,[],[[36186110088570000,7,4,5],[28571833848670000000,1,6],[2146021258867000000000,5,5,6],[1381388991143000,28,3,5,5],[32046437340000000,1,0],[32046437340000000,1,1],[32046437340000000,1,2],[32046437340000000,1,3],[32046437340000000,1,4],[32046437340000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,6,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09729

namespace NOTTKernel.R09730
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020881279188,[],[[22141465699630000,7,4,5],[27888364699210000000,1,6],[2214146569963000000000,5,5,6],[2785853430037000,28,3,5,5],[29830398840000000,1,0],[29830398840000000,1,1],[29830398840000000,1,2],[29830398840000000,1,3],[29830398840000000,1,4],[29830398840000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09730

namespace NOTTKernel.R09731
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,3,7,5,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016703450891,[],[[216101571483500000,4,3,4],[39194921425830000,7,4,5],[21634019221050000000,1,6],[1758476427748000000000,5,5,6],[23862072700000000,1,0],[23862072700000000,1,1],[23862072700000000,1,2],[23862072700000000,1,3],[23862072700000000,1,4],[23862072700000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,8,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,3,7,5,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09731

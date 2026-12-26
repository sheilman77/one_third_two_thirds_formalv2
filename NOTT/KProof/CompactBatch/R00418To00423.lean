module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00418
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049501926215,[],[[23061704102040000,7,2,3],[33726660713370000,7,3,4],[16945833567040000000,1,5],[1686333035668000000000,5,4,5],[948497447122000,13,1,3,4],[82503210360000000,1,0],[82503210360000000,1,1],[82503210360000000,1,2],[82503210360000000,1,3],[82503210360000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00418

namespace NOTTKernel.R00419
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044976742008,[],[[16107444544410000,7,2,3],[33557022182230000,7,3,4],[16853472327800000000,1,5],[1677851109112000000000,5,4,5],[1677851109112000,13,1,3,4],[74961236680000000,1,0],[74961236680000000,1,1],[74961236680000000,1,2],[74961236680000000,1,3],[74961236680000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00419

namespace NOTTKernel.R00420
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042133816285,[],[[24894983414880000,7,2,3],[33508974229930000,7,3,4],[16824710142110000000,1,5],[1675448711497000000000,5,4,5],[808706812526000,13,1,3,4],[70223027140000000,1,0],[70223027140000000,1,1],[70223027140000000,1,2],[70223027140000000,1,3],[70223027140000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00420

namespace NOTTKernel.R00421
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,25],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047330969070,[],[[25032458986610000,7,2,3],[33711289170140000,7,3,4],[16934529533520000000,1,5],[1685564458507000000000,5,4,5],[754496267311000,13,1,3,4],[78884948450000000,1,0],[78884948450000000,1,1],[78884948450000000,1,2],[78884948450000000,1,3],[78884948450000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,25],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00421

namespace NOTTKernel.R00422
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,27],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044277632118,[],[[24167381413500000,7,2,3],[33481279419520000,7,3,4],[16814435763290000000,1,5],[1674063970976000000000,5,4,5],[887005974746000,13,1,3,4],[73796053530000000,1,0],[73796053530000000,1,1],[73796053530000000,1,2],[73796053530000000,1,3],[73796053530000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨59,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,27],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00422

namespace NOTTKernel.R00423
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,1,1,29],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041124508032,[],[[14025733349600000,7,2,3],[34389706660160000,7,3,4],[17263394176800000000,1,5],[1719485333008000000000,5,4,5],[1719485333008000,13,1,3,4],[68540846720000000,1,0],[68540846720000000,1,1],[68540846720000000,1,2],[68540846720000000,1,3],[68540846720000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨61,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,1,1,29],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00423

module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R06658
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002428878018,[],[[649114063854500000,0,0,1],[308132064697300000,0,3,4],[18147074048200000,0,5,6],[12303398700000000000,25,6,20,157],[3469825740000000,1,0],[3469825740000000,1,1],[3469825740000000,1,2],[3469825740000000,1,3],[3469825740000000,1,4],[3469825740000000,1,5],[3469825740000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,85,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,21,[]⟩,⟨7,5,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,1,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06658

namespace NOTTKernel.R06659
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002746894752,[],[[793655748928300000,0,0,1],[167908143024800000,0,5,6],[19218054023450000000,25,6,20,157],[3924135360000000,1,0],[3924135360000000,1,1],[3924135360000000,1,2],[3924135360000000,1,3],[3924135360000000,1,4],[3924135360000000,1,5],[3924135360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,57,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,23,[]⟩,⟨7,4,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,9,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06659

namespace NOTTKernel.R06660
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006637236311,[],[[821495146890700000,0,0,1],[45328223259200000,0,4,5],[6658831492500000,7,0,1],[33294157462500000000,25,6,20,157],[9481766160000000,1,0],[9481766160000000,1,1],[9481766160000000,1,2],[9481766160000000,1,3],[9481766160000000,1,4],[9481766160000000,1,5],[9481766160000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,45,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,19,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06660

namespace NOTTKernel.R06661
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006025022655,[],[[876152399465700000,0,0,1],[6192380026720000,7,0,1],[30961900133600000000,25,6,20,157],[8607175220000000,1,0],[8607175220000000,1,1],[8607175220000000,1,2],[8607175220000000,1,3],[8607175220000000,1,4],[8607175220000000,1,5],[8607175220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,45,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,19,[]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06661

namespace NOTTKernel.R06662
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004238658125,[],[[595840860746100000,0,0,1],[372490139221700000,0,3,4],[2088886724300000,4,3,4],[2965075760990000000,1,5],[7064430210000000,1,0],[7064430210000000,1,1],[7064430210000000,1,2],[7064430210000000,1,3],[7064430210000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,49,[48]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,15,[12]⟩,⟨7,4,[]⟩,⟨10,0,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨21,6,[2,3]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨53,8,[1,2,3,4,5]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06662

namespace NOTTKernel.R06663
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,2,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004525626918,[],[[594422860085600000,0,0,1],[376323008142100000,0,3,4],[2932955888760000000,1,5],[7542711530000000,1,0],[7542711530000000,1,1],[7542711530000000,1,2],[7542711530000000,1,3],[7542711530000000,1,4]]⟩
def row : Evidence := ⟨key, packet, [⟨1,46,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨10,0,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,2,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06663

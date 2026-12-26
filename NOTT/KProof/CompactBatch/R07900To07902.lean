module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R07900
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007710969167,[],[[33496721302840000,7,4,5],[33555826807200000,7,5,6],[329474518899500000,6,6],[11015670240000000,1,0],[11015670240000000,1,1],[11015670240000000,1,2],[11015670240000000,1,3],[11015670240000000,1,4],[11015670240000000,1,5],[11015670240000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,9,[4,5,6,7,8]⟩,⟨47,0,[]⟩,⟨63,5,[1,2,3,4]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07900

namespace NOTTKernel.R07901
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011249571375,[],[[25959033273570000,7,0,1],[24447645090710000,7,4,5],[23634288362150000,7,5,6],[129795166367850000000,25,6,20,157],[16070816250000000,1,0],[16070816250000000,1,1],[16070816250000000,1,2],[16070816250000000,1,3],[16070816250000000,1,4],[16070816250000000,1,5],[16070816250000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,5,[2,3,4]⟩,⟨47,0,[]⟩,⟨63,3,[1,2]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07901

namespace NOTTKernel.R07902
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004568723754,[],[[389609538979700000,0,4,5],[384874563018700000,0,5,6],[8766423302570000,7,0,1],[5018743195020000,7,5,6],[43832116512850000000,25,6,20,157],[6526748220000000,1,0],[6526748220000000,1,1],[6526748220000000,1,2],[6526748220000000,1,3],[6526748220000000,1,4],[6526748220000000,1,5],[6526748220000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,37,[29,31,32,35,36]⟩,⟨2,8,[7]⟩,⟨3,16,[15]⟩,⟨5,19,[17,18]⟩,⟨7,11,[10]⟩,⟨15,6,[4,5]⟩,⟨31,5,[2,3,4]⟩,⟨47,3,[2]⟩,⟨63,3,[1,2]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07902

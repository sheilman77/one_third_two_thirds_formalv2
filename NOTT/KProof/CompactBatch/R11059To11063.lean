module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11059
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,15,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227050614083012696905835,[],[[10701148445400821656389900000,3,4,5,4],[5538501423579351561295920000,7,5,6],[455951902677600000,24,6,1214711769170000,8602688867880647],[17626921304477382975360000000,1,0],[17626921304477382975360000000,1,1],[17626921304477382975360000000,1,2],[17626921304477382975360000000,1,3],[17626921304477382975360000000,1,4],[17626921304477382975360000000,1,5],[17626921304477382975360000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,15,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11059

namespace NOTTKernel.R11060
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044267283459,[],[[132326948087800000,3,4,5,4],[45327193818970000,7,5,6],[414401113722500000,6,6],[63238976370000000,1,0],[63238976370000000,1,1],[63238976370000000,1,2],[63238976370000000,1,3],[63238976370000000,1,4],[63238976370000000,1,5],[63238976370000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11060

namespace NOTTKernel.R11061
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,15,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223875950525382657408293,[],[[15472481990543506159793500000,3,4,5,4],[5299934746323432047894910000,7,5,6],[436312126122300000,24,6,1214711769170000,8602688867880647],[13091687650373123187680000000,1,0],[13091687650373123187680000000,1,1],[13091687650373123187680000000,1,2],[13091687650373123187680000000,1,3],[13091687650373123187680000000,1,4],[13091687650373123187680000000,1,5],[13091687650373123187680000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,15,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11061

namespace NOTTKernel.R11062
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220724866884713358054148,[],[[15472481990543506159793500000,3,4,5,4],[5299934746323432047894910000,7,5,6],[436312126122300000,24,6,1214711769170000,8602688867880647],[8590139592274124110330000000,1,0],[8590139592274124110330000000,1,1],[8590139592274124110330000000,1,2],[8590139592274124110330000000,1,3],[8590139592274124110330000000,1,4],[8590139592274124110330000000,1,5],[8590139592274124110330000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11062

namespace NOTTKernel.R11063
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,7,15,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217353735069579884610810,[],[[15638261376890636310636000000,4,4,5],[5234544846433956901601710000,7,5,6],[440330524765700000,24,6,1214711769170000,8602688867880647],[3774236999399835158300000000,1,0],[3774236999399835158300000000,1,1],[3774236999399835158300000000,1,2],[3774236999399835158300000000,1,3],[3774236999399835158300000000,1,4],[3774236999399835158300000000,1,5],[3774236999399835158300000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,11,[2,3,4,5,6,7,8,9,10]⟩,⟨63,10,[1,2,3,4,5,6,7,8,9]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,7,15,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11063

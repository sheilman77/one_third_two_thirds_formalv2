module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R00376
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨21886676656905060000000000,221298619530926508147038121660,[1,1,1,2,1,3,3,3,3,1,2,2,6,3,12,15,18,21],[[945530736033144605000877019800000,8,5,6],[16607074208799894840230490000000000,9,64,1],[94519909522860822000000,24,6,1214711769170000,8602688867880647],[3474075659822725924340173800000000,1,0],[3474075659822725924340173800000000,1,1],[3474075659822725924340173800000000,1,2],[3474075659822725924340173800000000,1,3],[3474075659822725924340173800000000,1,4],[3474075659822725924340173800000000,1,5],[3474075659822725924340173800000000,1,6],[1,34,64,0,1660707420879989484023049000000000000],[1,34,66,1,4749623223716769924305920140000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00376

namespace NOTTKernel.R00377
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097960123380,[],[[52239946508740000,8,5,6],[477600534912600000,6,6],[139943033400000000,1,0],[139943033400000000,1,1],[139943033400000000,1,2],[139943033400000000,1,3],[139943033400000000,1,4],[139943033400000000,1,5],[139943033400000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00377

namespace NOTTKernel.R00378
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1227118224958305375643385,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[17723508269007679490550000000,1,0],[17723508269007679490550000000,1,1],[17723508269007679490550000000,1,2],[17723508269007679490550000000,1,3],[17723508269007679490550000000,1,4],[17723508269007679490550000000,1,5],[17723508269007679490550000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00378

namespace NOTTKernel.R00379
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224385639038396420351070,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[13819814097709171930100000000,1,0],[13819814097709171930100000000,1,1],[13819814097709171930100000000,1,2],[13819814097709171930100000000,1,3],[13819814097709171930100000000,1,4],[13819814097709171930100000000,1,5],[13819814097709171930100000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00379

namespace NOTTKernel.R00380
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223538353478061190895266,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[12609406154373129850380000000,1,0],[12609406154373129850380000000,1,1],[12609406154373129850380000000,1,2],[12609406154373129850380000000,1,3],[12609406154373129850380000000,1,4],[12609406154373129850380000000,1,5],[12609406154373129850380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00380

namespace NOTTKernel.R00381
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222779398368048283147494,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[11525184568640404496420000000,1,0],[11525184568640404496420000000,1,1],[11525184568640404496420000000,1,2],[11525184568640404496420000000,1,3],[11525184568640404496420000000,1,4],[11525184568640404496420000000,1,5],[11525184568640404496420000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00381

namespace NOTTKernel.R00382
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222218332946835385519201,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[10723662538336265027430000000,1,0],[10723662538336265027430000000,1,1],[10723662538336265027430000000,1,2],[10723662538336265027430000000,1,3],[10723662538336265027430000000,1,4],[10723662538336265027430000000,1,5],[10723662538336265027430000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00382

namespace NOTTKernel.R00383
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218169968556234957545692,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[4940284837478510779560000000,1,0],[4940284837478510779560000000,1,1],[4940284837478510779560000000,1,2],[4940284837478510779560000000,1,3],[4940284837478510779560000000,1,4],[4940284837478510779560000000,1,5],[4940284837478510779560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00383

namespace NOTTKernel.R00384
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51031287747833731448216652,[1,1,1,2,1,3,3,3,3,3,6],[[1576789315749491198959173000000000,10,0],[2423076923076600000,24,5,2429423538340000,15590661381003613],[807692307693600000,24,6,1214711769170000,8602688867880647],[19133489562473497452360000000,1,0],[19133489562473497452360000000,1,1],[19133489562473497452360000000,1,2],[19133489562473497452360000000,1,3],[19133489562473497452360000000,1,4],[19133489562473497452360000000,1,5],[19133489562473497452360000000,1,6],[1,33,0,1,1576789315749491198959173000000000],[1,34,0,1,42573311525236262371897671000000000],[1,33,1,1,1576789315749491198959173000000000],[1,34,1,0,1576789315749491198959173000000000],[1,33,2,1,1576789315749491198959173000000000],[1,34,2,0,1576789315749491198959173000000000],[1,33,3,1,3153578631498982397918346000000000],[1,34,3,0,1576789315749491198959173000000000],[1,33,5,1,1576789315749491198959173000000000],[1,34,5,0,1576789315749491198959173000000000],[1,33,7,1,4730367947248473596877519000000000],[1,34,7,0,1576789315749491198959173000000000],[1,33,15,1,4730367947248473596877519000000000],[1,34,15,0,1576789315749491198959173000000000],[1,33,31,1,4730367947248473596877519000000000],[1,34,31,0,1576789315749491198959173000000000],[1,33,63,1,4730367947248473596877519000000000],[1,34,63,0,1576789315749491198959173000000000],[1,33,95,1,4730367947248473596877519000000000],[1,34,95,0,1576789315749491198959173000000000],[1,33,127,1,9460735894496947193755038000000000],[1,34,127,0,1576789315749491198959173000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,17,[16]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00384

namespace NOTTKernel.R00385
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,0,1,7,15,31,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51031778777995830986216808,[1,1,1,2,1,3,3,3,3,3],[[1594309197035625000000000000000000,10,0],[5250000000000000000,24,6,1214711769170000,8602688867880647],[19834961222615694595440000000,1,0],[19834961222615694595440000000,1,1],[19834961222615694595440000000,1,2],[19834961222615694595440000000,1,3],[19834961222615694595440000000,1,4],[19834961222615694595440000000,1,5],[19834961222615694595440000000,1,6],[1,33,0,1,1594309197035625000000000000000000],[1,34,0,1,43046348319961875000000000000000000],[1,33,1,1,1594309197035625000000000000000000],[1,34,1,0,1594309197035625000000000000000000],[1,33,2,1,1594309197035625000000000000000000],[1,34,2,0,1594309197035625000000000000000000],[1,33,3,1,3188618394071250000000000000000000],[1,34,3,0,1594309197035625000000000000000000],[1,33,5,1,1594309197035625000000000000000000],[1,34,5,0,1594309197035625000000000000000000],[1,33,7,1,4782927591106875000000000000000000],[1,34,7,0,1594309197035625000000000000000000],[1,33,15,1,4782927591106875000000000000000000],[1,34,15,0,1594309197035625000000000000000000],[1,33,31,1,4782927591106875000000000000000000],[1,34,31,0,1594309197035625000000000000000000],[1,33,63,1,4782927591106875000000000000000000],[1,34,63,0,1594309197035625000000000000000000],[1,33,127,1,4782927591106875000000000000000000],[1,34,127,0,1594309197035625000000000000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,15,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,0,1,7,15,31,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00385

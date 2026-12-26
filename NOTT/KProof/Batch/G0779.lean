module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10972
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨59078721605352120000000000,597351518454109315697599405320,[1,1,1,1,2,1,3,3,3,1,2,3,3,8,4,15,18,21],[[2552271776984572150561807899600000,8,5,6],[33214148417599789680460980000000000,9,67,3],[255137657872897044000000,24,6,1214711769170000,8602688867880647],[9377574857983022425142007600000000,1,0],[9377574857983022425142007600000000,1,1],[9377574857983022425142007600000000,1,2],[9377574857983022425142007600000000,1,3],[9377574857983022425142007600000000,1,4],[9377574857983022425142007600000000,1,5],[9377574857983022425142007600000000,1,6],[1,34,67,0,1107138280586659656015366000000000000],[1,34,75,1,6410330644596759408328969140000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10972

namespace NOTTKernel.R10973
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097960123380,[],[[52239946508740000,8,5,6],[477600534912600000,6,6],[139943033400000000,1,0],[139943033400000000,1,1],[139943033400000000,1,2],[139943033400000000,1,3],[139943033400000000,1,4],[139943033400000000,1,5],[139943033400000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10973

namespace NOTTKernel.R10974
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228208566605208725424787,[],[[5804099418702123046228840000,8,5,6],[522182993034800000,24,6,1214711769170000,8602688867880647],[19281139193155322035410000000,1,0],[19281139193155322035410000000,1,1],[19281139193155322035410000000,1,2],[19281139193155322035410000000,1,3],[19281139193155322035410000000,1,4],[19281139193155322035410000000,1,5],[19281139193155322035410000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10974

namespace NOTTKernel.R10975
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223538353478061190895266,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[12609406154373129850380000000,1,0],[12609406154373129850380000000,1,1],[12609406154373129850380000000,1,2],[12609406154373129850380000000,1,3],[12609406154373129850380000000,1,4],[12609406154373129850380000000,1,5],[12609406154373129850380000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10975

namespace NOTTKernel.R10976
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220717803997064721640296,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[8580049752949602343280000000,1,0],[8580049752949602343280000000,1,1],[8580049752949602343280000000,1,2],[8580049752949602343280000000,1,3],[8580049752949602343280000000,1,4],[8580049752949602343280000000,1,5],[8580049752949602343280000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10976

namespace NOTTKernel.R10977
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219786333107840533974817,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[7249377054057905678310000000,1,0],[7249377054057905678310000000,1,1],[7249377054057905678310000000,1,2],[7249377054057905678310000000,1,3],[7249377054057905678310000000,1,4],[7249377054057905678310000000,1,5],[7249377054057905678310000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10977

namespace NOTTKernel.R10978
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218949231462369270841219,[],[[6073558845850000000000000000,7,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[6053517560527529773170000000,1,0],[6053517560527529773170000000,1,1],[6053517560527529773170000000,1,2],[6053517560527529773170000000,1,3],[6053517560527529773170000000,1,4],[6053517560527529773170000000,1,5],[6053517560527529773170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10978

namespace NOTTKernel.R10979
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218169968556234957545692,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[4940284837478510779560000000,1,0],[4940284837478510779560000000,1,1],[4940284837478510779560000000,1,2],[4940284837478510779560000000,1,3],[4940284837478510779560000000,1,4],[4940284837478510779560000000,1,5],[4940284837478510779560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10979

namespace NOTTKernel.R10980
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51031287747833731448216652,[1,1,1,1,2,1,3,3,3,3,6],[[1576789315749491198959173000000000,10,0],[2423076923076600000,24,5,2429423538340000,15590661381003613],[807692307693600000,24,6,1214711769170000,8602688867880647],[19133489562473497452360000000,1,0],[19133489562473497452360000000,1,1],[19133489562473497452360000000,1,2],[19133489562473497452360000000,1,3],[19133489562473497452360000000,1,4],[19133489562473497452360000000,1,5],[19133489562473497452360000000,1,6],[1,33,0,1,1576789315749491198959173000000000],[1,34,0,1,42573311525236262371897671000000000],[1,33,1,1,1576789315749491198959173000000000],[1,34,1,0,1576789315749491198959173000000000],[1,33,3,1,1576789315749491198959173000000000],[1,34,3,0,1576789315749491198959173000000000],[1,33,5,1,1576789315749491198959173000000000],[1,34,5,0,1576789315749491198959173000000000],[1,33,7,1,3153578631498982397918346000000000],[1,34,7,0,1576789315749491198959173000000000],[1,33,11,1,1576789315749491198959173000000000],[1,34,11,0,1576789315749491198959173000000000],[1,33,15,1,4730367947248473596877519000000000],[1,34,15,0,1576789315749491198959173000000000],[1,33,31,1,4730367947248473596877519000000000],[1,34,31,0,1576789315749491198959173000000000],[1,33,63,1,4730367947248473596877519000000000],[1,34,63,0,1576789315749491198959173000000000],[1,33,95,1,4730367947248473596877519000000000],[1,34,95,0,1576789315749491198959173000000000],[1,33,127,1,9460735894496947193755038000000000],[1,34,127,0,1576789315749491198959173000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,17,[16]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10980

namespace NOTTKernel.R10981
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,15,31,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51031778777995830986216808,[1,1,1,1,2,1,3,3,3,3],[[1594309197035625000000000000000000,10,0],[5250000000000000000,24,6,1214711769170000,8602688867880647],[19834961222615694595440000000,1,0],[19834961222615694595440000000,1,1],[19834961222615694595440000000,1,2],[19834961222615694595440000000,1,3],[19834961222615694595440000000,1,4],[19834961222615694595440000000,1,5],[19834961222615694595440000000,1,6],[1,33,0,1,1594309197035625000000000000000000],[1,34,0,1,43046348319961875000000000000000000],[1,33,1,1,1594309197035625000000000000000000],[1,34,1,0,1594309197035625000000000000000000],[1,33,3,1,1594309197035625000000000000000000],[1,34,3,0,1594309197035625000000000000000000],[1,33,5,1,1594309197035625000000000000000000],[1,34,5,0,1594309197035625000000000000000000],[1,33,7,1,3188618394071250000000000000000000],[1,34,7,0,1594309197035625000000000000000000],[1,33,11,1,1594309197035625000000000000000000],[1,34,11,0,1594309197035625000000000000000000],[1,33,15,1,4782927591106875000000000000000000],[1,34,15,0,1594309197035625000000000000000000],[1,33,31,1,4782927591106875000000000000000000],[1,34,31,0,1594309197035625000000000000000000],[1,33,63,1,4782927591106875000000000000000000],[1,34,63,0,1594309197035625000000000000000000],[1,33,127,1,4782927591106875000000000000000000],[1,34,127,0,1594309197035625000000000000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,15,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,15,31,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10981

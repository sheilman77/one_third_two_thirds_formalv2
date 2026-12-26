module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R11095
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨4744664170378020000000000,47973826611599452815092180220,[1,1,1,1,1,1,1,1,2,3,4,5,6,7],[[204975194524667711573616696600000,8,5,6],[5535691402933298280076830000000000,9,64,0],[20490330036424374000000,24,6,1214711769170000,8602688867880647],[753121296884646878703114600000000,1,0],[753121296884646878703114600000000,1,1],[753121296884646878703114600000000,1,2],[753121296884646878703114600000000,1,3],[753121296884646878703114600000000,1,4],[753121296884646878703114600000000,1,5],[753121296884646878703114600000000,1,6],[1,34,64,0,553569140293329828007683000000000000],[1,34,65,1,1029638600945593480094290380000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11095

namespace NOTTKernel.R11096
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097960123380,[],[[52239946508740000,8,5,6],[477600534912600000,6,6],[139943033400000000,1,0],[139943033400000000,1,1],[139943033400000000,1,2],[139943033400000000,1,3],[139943033400000000,1,4],[139943033400000000,1,5],[139943033400000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11096

namespace NOTTKernel.R11097
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1228208566605208725424787,[],[[5804099418702123046228840000,8,5,6],[522182993034800000,24,6,1214711769170000,8602688867880647],[19281139193155322035410000000,1,0],[19281139193155322035410000000,1,1],[19281139193155322035410000000,1,2],[19281139193155322035410000000,1,3],[19281139193155322035410000000,1,4],[19281139193155322035410000000,1,5],[19281139193155322035410000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11097

namespace NOTTKernel.R11098
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226073885945176288094680,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[16231595393108982992400000000,1,0],[16231595393108982992400000000,1,1],[16231595393108982992400000000,1,2],[16231595393108982992400000000,1,3],[16231595393108982992400000000,1,4],[16231595393108982992400000000,1,5],[16231595393108982992400000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11098

namespace NOTTKernel.R11099
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222218332946835385519201,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[10723662538336265027430000000,1,0],[10723662538336265027430000000,1,1],[10723662538336265027430000000,1,2],[10723662538336265027430000000,1,3],[10723662538336265027430000000,1,4],[10723662538336265027430000000,1,5],[10723662538336265027430000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11099

namespace NOTTKernel.R11100
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218169968556234957545692,[],[[6073558845850000000000000000,8,5,6],[500000000000000000,24,6,1214711769170000,8602688867880647],[4940284837478510779560000000,1,0],[4940284837478510779560000000,1,1],[4940284837478510779560000000,1,2],[4940284837478510779560000000,1,3],[4940284837478510779560000000,1,4],[4940284837478510779560000000,1,5],[4940284837478510779560000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11100

namespace NOTTKernel.R11101
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨1700596476838000000000,17010429249277910482738884,[1,1,1,1,1,1,1,1,2],[[525596438583163732986391000000000,10,0],[807692307692200000,24,5,2429423538340000,15590661381003613],[269230769231200000,24,6,1214711769170000,8602688867880647],[6377829854157832484120000000,1,0],[6377829854157832484120000000,1,1],[6377829854157832484120000000,1,2],[6377829854157832484120000000,1,3],[6377829854157832484120000000,1,4],[6377829854157832484120000000,1,5],[6377829854157832484120000000,1,6],[1,33,0,1,525596438583163732986391000000000],[1,34,0,1,14191103841745420790632557000000000],[1,33,1,1,525596438583163732986391000000000],[1,34,1,0,525596438583163732986391000000000],[1,33,3,1,525596438583163732986391000000000],[1,34,3,0,525596438583163732986391000000000],[1,33,7,1,525596438583163732986391000000000],[1,34,7,0,525596438583163732986391000000000],[1,33,15,1,525596438583163732986391000000000],[1,34,15,0,525596438583163732986391000000000],[1,33,31,1,525596438583163732986391000000000],[1,34,31,0,525596438583163732986391000000000],[1,33,63,1,525596438583163732986391000000000],[1,34,63,0,525596438583163732986391000000000],[1,33,95,1,525596438583163732986391000000000],[1,34,95,0,525596438583163732986391000000000],[1,33,127,1,1051192877166327465972782000000000],[1,34,127,0,525596438583163732986391000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,13,[12]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11101

namespace NOTTKernel.R11102
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,3,7,15,31,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨850298238419000000000,8505296462999305164369468,[1,1,1,1,1,1,1,1],[[265718199505937500000000000000000,10,0],[875000000000000000,24,6,1214711769170000,8602688867880647],[3305826870435949099240000000,1,0],[3305826870435949099240000000,1,1],[3305826870435949099240000000,1,2],[3305826870435949099240000000,1,3],[3305826870435949099240000000,1,4],[3305826870435949099240000000,1,5],[3305826870435949099240000000,1,6],[1,33,0,1,265718199505937500000000000000000],[1,34,0,1,7174391386660312500000000000000000],[1,33,1,1,265718199505937500000000000000000],[1,34,1,0,265718199505937500000000000000000],[1,33,3,1,265718199505937500000000000000000],[1,34,3,0,265718199505937500000000000000000],[1,33,7,1,265718199505937500000000000000000],[1,34,7,0,265718199505937500000000000000000],[1,33,15,1,265718199505937500000000000000000],[1,34,15,0,265718199505937500000000000000000],[1,33,31,1,265718199505937500000000000000000],[1,34,31,0,265718199505937500000000000000000],[1,33,63,1,265718199505937500000000000000000],[1,34,63,0,265718199505937500000000000000000],[1,33,127,1,265718199505937500000000000000000],[1,34,127,0,265718199505937500000000000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,11,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,3,7,15,31,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11102

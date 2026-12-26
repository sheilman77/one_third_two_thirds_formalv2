module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10892
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,19],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217630079455524624976419,[],[[2363923695534523938205240000,7,3,4],[160410739313826596574990000000000,5,4,6],[351880261302303289913368000,12,2,4],[15710108532400000,24,5,2429423538340000,15590661381003613],[352233264220600000,24,6,1214711769170000,8602688867880647],[4169014693606607109170000000,1,0],[4169014693606607109170000000,1,1],[4169014693606607109170000000,1,2],[4169014693606607109170000000,1,3],[4169014693606607109170000000,1,4],[4169014693606607109170000000,1,5],[4169014693606607109170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,20,[]⟩,⟨1,19,[]⟩,⟨3,11,[]⟩,⟨5,24,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,19],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10892

namespace NOTTKernel.R10893
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216422317577384473181693,[],[[2001984104211476277177860000,7,3,4],[200406600620621364418759000000000,5,4,6],[376631798683559799586631000,12,2,4],[25129974249900000,24,5,2429423538340000,15590661381003613],[309887183147400000,24,6,1214711769170000,8602688867880647],[2443640581977818830990000000,1,0],[2443640581977818830990000000,1,1],[2443640581977818830990000000,1,2],[2443640581977818830990000000,1,3],[2443640581977818830990000000,1,4],[2443640581977818830990000000,1,5],[2443640581977818830990000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,25,[]⟩,⟨1,19,[]⟩,⟨3,11,[]⟩,⟨5,24,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10893

namespace NOTTKernel.R10894
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,27],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217138034710764619518111,[],[[1510732086670961784092200000,4,2,3],[424357040752016637829284000,12,2,4],[144433591451500000,24,5,2429423538340000,15590661381003613],[349347928885200000,24,6,1214711769170000,8602688867880647],[3466093629663742168730000000,1,0],[3466093629663742168730000000,1,1],[3466093629663742168730000000,1,2],[3466093629663742168730000000,1,3],[3466093629663742168730000000,1,4],[3466093629663742168730000000,1,5],[3466093629663742168730000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,18,[]⟩,⟨1,17,[]⟩,⟨3,11,[]⟩,⟨5,15,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,27],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10894

namespace NOTTKernel.R10895
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216188084979516743083441,[],[[29248897031814016291606400000,4,2,3],[4454113831658104198089160000,7,3,4],[124276700803577256612374000000000,5,4,6],[12924890215600000,24,5,2429423538340000,15590661381003613],[264371096512600000,24,6,1214711769170000,8602688867880647],[2109022585023918690630000000,1,0],[2109022585023918690630000000,1,1],[2109022585023918690630000000,1,2],[2109022585023918690630000000,1,3],[2109022585023918690630000000,1,4],[2109022585023918690630000000,1,5],[2109022585023918690630000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,25,[]⟩,⟨1,21,[]⟩,⟨3,11,[]⟩,⟨5,24,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10895

namespace NOTTKernel.R10896
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,43],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219901052791872117244141,[],[[38192144418089584983432800000,4,2,3],[23948914954991116849162700000,3,4,5,4],[488429593338500000,24,6,1214711769170000,8602688867880647],[7413262316960167491630000000,1,0],[7413262316960167491630000000,1,1],[7413262316960167491630000000,1,2],[7413262316960167491630000000,1,3],[7413262316960167491630000000,1,4],[7413262316960167491630000000,1,5],[7413262316960167491630000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,12,[]⟩,⟨1,11,[]⟩,⟨3,6,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,43],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10896

namespace NOTTKernel.R10897
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,3,11,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218450123737399592158305,[],[[42399984181159475999226200000,4,2,3],[19895923695205676757257400000,3,4,5,4],[123733356000572904777770000000000,5,3,5],[385292500068200000,24,6,1214711769170000,8602688867880647],[5340506524856560226150000000,1,0],[5340506524856560226150000000,1,1],[5340506524856560226150000000,1,2],[5340506524856560226150000000,1,3],[5340506524856560226150000000,1,4],[5340506524856560226150000000,1,5],[5340506524856560226150000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,19,[]⟩,⟨1,15,[]⟩,⟨3,6,[]⟩,⟨5,23,[]⟩,⟨7,10,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,3,11,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10897

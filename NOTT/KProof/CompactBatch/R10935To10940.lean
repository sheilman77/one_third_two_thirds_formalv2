module

public import NOTT.KProof.CaseTools

@[expose] public section

namespace NOTTKernel.R10935
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,43],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218833084109739119064096,[],[[29312542692327310077791750000,2,4,5],[517374517374500000,24,6,1214711769170000,8602688867880647],[5887592771055884377280000000,1,0],[5887592771055884377280000000,1,1],[5887592771055884377280000000,1,2],[5887592771055884377280000000,1,3],[5887592771055884377280000000,1,4],[5887592771055884377280000000,1,5],[5887592771055884377280000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,8,[]⟩,⟨1,10,[]⟩,⟨3,8,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,43],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10935

namespace NOTTKernel.R10936
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218761196420643978147224,[],[[25652298230918952866641200000,2,4,5],[577639751552800000,24,6,1214711769170000,8602688867880647],[5784896072348540210320000000,1,0],[5784896072348540210320000000,1,1],[5784896072348540210320000000,1,2],[5784896072348540210320000000,1,3],[5784896072348540210320000000,1,4],[5784896072348540210320000000,1,5],[5784896072348540210320000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,6,[]⟩,⟨1,5,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10936

namespace NOTTKernel.R10937
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,11,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217300028541598144355419,[],[[29951797048026981263092750000,2,4,5],[506849315068500000,24,6,1214711769170000,8602688867880647],[3697513387997349079170000000,1,0],[3697513387997349079170000000,1,1],[3697513387997349079170000000,1,2],[3697513387997349079170000000,1,3],[3697513387997349079170000000,1,4],[3697513387997349079170000000,1,5],[3697513387997349079170000000,1,6]]⟩
def row : Evidence := ⟨key, packet, [⟨0,11,[]⟩,⟨1,10,[]⟩,⟨3,8,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,11,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10937

namespace NOTTKernel.R10938
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨102035788610280000000000,1020574438787678935003866960,[1,1,1,1,2,1,3,2,5,3,8],[[56806393940887514984469864000000,0,1,2],[18551961565507309741611096000000,0,4,5],[8089518124494720699096060000000000,10,0],[33150105708216000000,24,5,1214711769170000,7714446721778647],[360921141464891673111600000000,1,0],[360921141464891673111600000000,1,1],[360921141464891673111600000000,1,2],[360921141464891673111600000000,1,3],[360921141464891673111600000000,1,4],[360921141464891673111600000000,1,5],[1,33,0,1,8089518124494720699096060000000000],[1,34,0,1,218416989361357458875593620000000000],[1,33,1,1,8089518124494720699096060000000000],[1,34,1,0,8089518124494720699096060000000000],[1,33,3,1,8089518124494720699096060000000000],[1,34,3,0,8089518124494720699096060000000000],[1,33,5,1,8089518124494720699096060000000000],[1,34,5,0,8089518124494720699096060000000000],[1,33,7,1,16179036248989441398192120000000000],[1,34,7,0,8089518124494720699096060000000000],[1,33,11,1,8089518124494720699096060000000000],[1,34,11,0,8089518124494720699096060000000000],[1,33,15,1,24268554373484162097288180000000000],[1,34,15,0,8089518124494720699096060000000000],[1,33,23,1,16179036248989441398192120000000000],[1,34,23,0,8089518124494720699096060000000000],[1,33,31,1,40447590622473603495480300000000000],[1,34,31,0,8089518124494720699096060000000000],[1,33,47,1,24268554373484162097288180000000000],[1,34,47,0,8089518124494720699096060000000000],[1,33,63,1,64716144995957765592768480000000000],[1,34,63,0,8089518124494720699096060000000000]]⟩
def row : Evidence := ⟨key, packet, [⟨0,57,[]⟩,⟨1,15,[]⟩,⟨3,14,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10938

namespace NOTTKernel.R10939
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216574247733420570643000,[],[[1835160211032105213220720000,7,1,2],[21191993174089473933896400000,2,3,4],[500000000000000000,24,5,1214711769170000,7714446721778647],[3104130939034284405000000000,1,0],[3104130939034284405000000000,1,1],[3104130939034284405000000000,1,2],[3104130939034284405000000000,1,3],[3104130939034284405000000000,1,4],[3104130939034284405000000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,9,[]⟩,⟨1,8,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10939

namespace NOTTKernel.R10940
open Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000

noncomputable section
def key : Node := ([0,1,1,3,7,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215963618000919042641452,[],[[5493638190387187121474840000,7,1,2],[332673975065640643926258000000000,5,2,4],[115984131092441104528115000000000,5,4,5],[178387869017900000,24,5,1214711769170000,7714446721778647],[2086414718198404402420000000,1,0],[2086414718198404402420000000,1,1],[2086414718198404402420000000,1,2],[2086414718198404402420000000,1,3],[2086414718198404402420000000,1,4],[2086414718198404402420000000,1,5]]⟩
def row : Evidence := ⟨key, packet, [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,18,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,4,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]⟩
theorem checked : Direct.single row = true := by decide +kernel

theorem excluded : Impossible ([0,1,1,3,7,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10940

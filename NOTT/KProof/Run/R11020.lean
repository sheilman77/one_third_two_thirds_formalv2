import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219804258767209234480000,[],[[6678783157587212084600900000,3,5,6,5],[5374357037082184198870740000,7,6,7],[502578677000100000,24,7,1214711769170000,9492800247880647],[6365611996511543100000000000,1,0],[6365611996511543100000000000,1,1],[6365611996511543100000000000,1,2],[6365611996511543100000000000,1,3],[6365611996511543100000000000,1,4],[6365611996511543100000000000,1,5],[6365611996511543100000000000,1,6],[6365611996511543100000000000,1,7]]⟩
def wire : List Int := (([8,0,-36883094618653,24,0,0,1,5067710209999,0,0,1,1,1,5062469779999,0,1,0,5240430000,3,2,1,5057229349999,0,1,1,10480860000,7,3,1,6202804414187,0,1,3,-3436725192564,11,3,1,5051988919999,0,1,3,15721290000,15,4,1,6197563984187,0,2] ++ [11,-4582300256752,7,20961720000,23,4,1,6197563984187,0,1,7,20961720000,31,5,1,6192323554187,0,2,23,26202150000,15,26202150000,39,4,1,5596605783525,0,1,7,2424794522648,47,5,1,5591365353525,0,2,39,26202150000,15,3030993153310,55,5,1,5591365353525,0,2,39,26202150000]) ++ ([23,3030993153310,63,6,1,5586124923525,0,3,55,31442580000,47,31442580000,31,3637191783972,95,6,1,1212837120941,0,1,31,29876918599476,127,7,1,606638490279,0,2,95,4243390414634,63,34856405032722,135,4,1,5596165923908,0,1,7,2426553961116,143,5,1,5590925493908,0,2,135,26202150000] ++ ([15,3033192451395,151,5,1,5590925493908,0,2,135,26202150000,23,3033192451395,159,6,1,5585685063908,0,3,151,31442580000,143,31442580000,31,3639830941674,167,5,1,4989967293246,0,2,135,3030993153310,39,3033192451395,175,6,1,4984726863246,0,3,167,31442580000,143,3637191783972,47,3639830941674,183,6] ++ [1,4984726863246,0,3,167,31442580000,151,3637191783972,55,3639830941674,191,7,1,4979486433246,0,4,183,36683010000,175,36683010000,159,4243390414634,63,4246469431953,223,7,1,606198630662,0,2,159,34856405032722,95,4246469431953,255,8,1,0,0,3,223,4849589045296,191,39835891465968,127,4853107922232])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255],24,255,-36883094618653,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5067710209999,0,34448321549973,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] [⟨1,5062469779999,0,34443081119973,[(0, 5240430000)],[1,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,5057229349999,0,34432600259973,[(1, 10480860000)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,6202804414187,0,39020140946725,[(3, -3436725192564)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨4,5051988919999,0,34416878969973,[(3, 15721290000)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,6197563984187,0,38999179226725,[(11, -4582300256752),(7, 20961720000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6197563984187,0,38999179226725,[(7, 20961720000)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6192323554187,0,38972977076725,[(23, 26202150000),(15, 26202150000)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5596605783525,0,39767157684954,[(7, 2424794522648)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5591365353525,0,39740955534954,[(39, 26202150000),(15, 3030993153310)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5591365353525,0,39740955534954,[(39, 26202150000),(23, 3030993153310)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5586124923525,0,39709512954954,[(55, 31442580000),(47, 31442580000),(31, 3637191783972)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1212837120941,0,9096058477249,[(31, 29876918599476)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,606638490279,0,4853107922232,[(95, 4243390414634),(63, 34856405032722)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5596165923908,0,39763638808018,[(7, 2426553961116)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5590925493908,0,39737436658018,[(135, 26202150000),(15, 3033192451395)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5590925493908,0,39737436658018,[(135, 26202150000),(23, 3033192451395)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5585685063908,0,39705994078018,[(151, 31442580000),(143, 31442580000),(31, 3639830941674)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4989967293246,0,39904017055968,[(135, 3030993153310),(39, 3033192451395)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨19,4984726863246,0,39872574475968,[(167, 31442580000),(143, 3637191783972),(47, 3639830941674)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4984726863246,0,39872574475968,[(167, 31442580000),(151, 3637191783972),(55, 3639830941674)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,4979486433246,0,39835891465968,[(183, 36683010000),(175, 36683010000),(159, 4243390414634),(63, 4246469431953)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,606198630662,0,4849589045296,[(159, 34856405032722),(95, 4246469431953)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 4849589045296),(191, 39835891465968),(127, 4853107922232)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(23, 52, 210908902005146),(22, 11, -40148462178449),(21, 30, -1010573312963550),(20, 6, -205282264599072),(19, 8, -274808960859531),(18, 2, -69692662953965),(17, 8, -299448247086673),(16, 2, -75101286759923),(15, 3, -113502046603933),(14, 1, -37877544560101),(13, 11, -40175733474703),(12, 3, -32290863649411),(11, 8, -299466281330970),(10, 2, -75105245496476),(9, 3, -113508204638571),(8, 1, -37879303998569),(7, 3, -121921619447839),(6, 1, -40283136801217),(5, 2, -81717089096622),(4, 1, -36851652038653),(3, 1, -40304098521217),(2, 1, -36867373328653),(1, 1, -36877854188653),(0, 1, -36883094618653)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11020

namespace NOTTKernel.R11020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11020

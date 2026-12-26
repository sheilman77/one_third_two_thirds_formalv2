import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059455210696,[],[[48794815234580000,7,4,5],[2484688544220000000,1,6],[26216937357650000000,1,7],[2265219689029000000000,5,5,7],[74319013370000000,1,0],[74319013370000000,1,1],[74319013370000000,1,2],[74319013370000000,1,3],[74319013370000000,1,4],[74319013370000000,1,5]]⟩
def wire : List Int := (([8,2,-25207367973235,27,0,0,0,2914753998208,0,0,1,1,0,2907322096871,0,1,0,7431901337,2,1,1,6385336918556,0,1,0,-3470582920348,3,2,1,6377905017219,0,2,2,14863802674,1,-6941165840696,5,2,1,2899890195534,0,1,1,14863802674,7,3,1,6370473115882] ++ ([0,2,5,-10411748761044,3,22295704011,9,2,1,2899890195534,0,1,1,14863802674,11,3,1,6370473115882,0,2,9,-10411748761044,3,22295704011,13,3,1,2892458294197,0,2,9,22295704011,5,22295704011,15,4,1,6363041214545,0,3,13,-13882331681392,11,29727605348,7,29727605348,23,4] ++ [1,270764558432,0,1,7,24398834229800,31,5,1,263332657095,0,2,23,37159506685,15,30498542787250,34,2,1,6726947162619,0,1,2,-683220488126,35,3,1,6719515261282,0,2,34,22295704011,3,-1024830732189,39,4,1,6712083359945,0,2,35,29727605348,7,-1366440976252,43,4,1,6712083359945])) ++ ([0,2,35,29727605348,11,-1366440976252,47,5,1,6704651458608,0,3,43,37159506685,39,37159506685,15,-1708051220315,55,5,1,612374802495,0,2,39,30498542787250,23,-1708051220315,63,6,1,604942901158,0,3,55,44591408022,47,36598251344700,31,-2049661464378,75,4,1,6122004261460,0,1,11,993875417688] ++ ([79,5,1,6114572360123,0,2,75,37159506685,15,1242344272110,95,6,1,14863802673,0,2,79,36598251344700,31,1490813126532,107,5,1,6463614505523,0,2,75,-1708051220315,43,1242344272110,111,6,1,6456182604186,0,3,107,44591408022,79,-2049661464378,47,1490813126532,127,7,1,356474046736,0,3] ++ [111,42697959902150,95,-2391271708441,63,1739281980954,191,7,1,248468854422,0,1,63,2495318327152,255,8,1,0,0,2,191,1987750835376,127,2851792373888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,191,255],27,255,-25207367973235,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2914753998208,0,15997874471431,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend [⟨1,2907322096871,0,15990442570094,[(0, 7431901337)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] [⟨2,6385336918556,0,26424487035149,[(0, -3470582920348)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,6377905017219,0,26409623232475,[(2, 14863802674),(1, -6941165840696)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2899890195534,0,15975578767420,[(1, 14863802674)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6370473115882,0,26387327528464,[(5, -10411748761044),(3, 22295704011)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2899890195534,0,18589840601848,[(1, 14863802674)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6370473115882,0,32479604184577,[(9, -10411748761044),(3, 22295704011)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2892458294197,0,18567544897837,[(9, 22295704011),(5, 22295704011)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6363041214545,0,32449876579229,[(13, -13882331681392),(11, 29727605348),(7, 29727605348)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,270764558432,0,1988493298664,[(7, 24398834229800)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,263332657095,0,1951333791979,[(23, 37159506685),(15, 30498542787250)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,6726947162619,0,35078226667159,[(2, -683220488126)],[34,35,39,43,47,55,63,107,111,127,191,255]⟩] (HAppend.hAppend [⟨13,6719515261282,0,35055930963148,[(34, 22295704011),(3, -1024830732189)],[35,39,43,47,55,63,107,111,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6712083359945,0,35026203357800,[(35, 29727605348),(7, -1366440976252)],[39,47,55,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6712083359945,0,41118480013913,[(35, 29727605348),(11, -1366440976252)],[43,47,63,107,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6704651458608,0,41081320507228,[(43, 37159506685),(39, 37159506685),(15, -1708051220315)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,612374802495,0,4527660570550,[(39, 30498542787250),(23, -1708051220315)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,604942901158,0,4483069162528,[(55, 44591408022),(47, 36598251344700),(31, -2049661464378)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,6122004261460,0,37095931516832,[(11, 993875417688)],[75,79,95,107,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6114572360123,0,37058772010147,[(75, 37159506685),(15, 1242344272110)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,14863802673,0,460520665447,[(79, 36598251344700),(31, 1490813126532)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,6463614505523,0,45594343684060,[(75, -1708051220315),(43, 1242344272110)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6456182604186,0,45549752276038,[(107, 44591408022),(79, -2049661464378),(47, 1490813126532)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,356474046736,0,2851792373888,[(111, 42697959902150),(95, -2391271708441),(63, 1739281980954)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,248468854422,0,1987750835376,[(63, 2495318327152)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 1987750835376),(127, 2851792373888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,191]⟩
def initial : Sparse.Cells := [(26, 142, 818231984811306),(25, 40, 53134171992372),(24, 102, 394704957267318),(23, 40, -1298843857541700),(22, 9, -283604165285010),(21, 22, 15345678164268),(20, 11, -353949247788370),(19, 3, -93374792372685),(18, 40, -46678561093708),(17, 9, -37852097757834),(16, 20, -668961753563000),(15, 6, -192559284884040),(14, 6, -192559284884040),(13, 3, -92192726145579),(12, 1, -29361171381709),(11, 11, -49684783230914),(10, 3, -23159915936349),(9, 8, -270624688112620),(8, 2, -50325553130426),(7, 3, -96356418625749),(6, 1, -25185072269224),(5, 3, -96356418625749),(4, 1, -25185072269224),(3, 2, -60804189003503),(2, 1, -28677950893583),(1, 1, -25199936071898),(0, 1, -25207367973235)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,12,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,22,[1]⟩,⟨31,3,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03681

namespace NOTTKernel.R03681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03681

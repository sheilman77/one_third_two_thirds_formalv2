import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086688721592,[],[[50000000000000000,7,5,6],[2245094684294000000000,5,6,7],[137745265785300000000,25,7,20,173],[108360901990000000,1,0],[108360901990000000,1,1],[108360901990000000,1,2],[108360901990000000,1,3],[108360901990000000,1,4],[108360901990000000,1,5],[108360901990000000,1,6],[108360901990000000,1,7]]⟩
def wire : List Int := (([8,1,-22672176899473,22,0,0,0,2841594037298,0,0,1,1,1,2830757947099,0,1,0,10836090199,2,1,1,2830757947099,0,1,0,10836090199,3,2,1,2819921856900,0,2,2,21672180398,1,21672180398,5,2,1,6307766541194,0,1,1,-6954017188190,7,3,1,6296930450995] ++ [0,2,5,32508270597,3,-10431025782285,11,3,1,2809085766701,0,1,3,32508270597,15,4,1,6286094360796,0,2,11,-13908034376380,7,43344360796,21,3,1,6296930450995,0,1,5,32508270597,23,4,1,6286094360796,0,2,21,43344360796,7,43344360796,31,5,1,6275258270597,0,2]) ++ ([23,54180450995,15,54180450995,47,5,1,32508270597,0,1,15,31267930450995,63,6,1,21672180398,0,2,47,65016541194,31,37521516541194,69,3,1,6806741082407,0,1,5,-1496923623639,71,4,1,6795904992208,0,2,69,43344360796,7,-1995898164852,79,5,1,6785068902009,0,2,71,54180450995] ++ ([15,-2494872706065,85,4,1,6795904992208,0,2,69,43344360796,21,-1995898164852,87,5,1,6785068902009,0,3,85,54180450995,71,54180450995,23,-2494872706065,95,6,1,6774232811810,0,3,87,65016541194,79,65016541194,31,-2993847247278,111,6,1,531482811810,0,2,79,37521516541194,47,-2993847247278,127,7] ++ [1,520646721611,0,3,111,75852631393,95,43775102631393,63,-3492821788491,255,8,1,0,0,1,127,4165173772888])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255],22,255,-22672176899473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2841594037298,0,18162281141400,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] [⟨1,2830757947099,0,18151445051201,[(0, 10836090199)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2830757947099,0,18151445051201,[(0, 10836090199)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend [⟨3,2819921856900,0,18129772870803,[(2, 21672180398),(1, 21672180398)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6307766541194,0,32081151607979,[(1, -6954017188190)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6296930450995,0,32048643337382,[(5, 32508270597),(3, -10431025782285)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2809085766701,0,18097264600206,[(3, 32508270597)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6286094360796,0,32005298976586,[(11, -13908034376380),(7, 43344360796)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6296930450995,0,38291393337382,[(5, 32508270597)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6286094360796,0,38248048976586,[(21, 43344360796),(7, 43344360796)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6275258270597,0,38193868525591,[(23, 54180450995),(15, 54180450995)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,32508270597,0,737368525591,[(15, 31267930450995)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,21672180398,0,672351984397,[(47, 65016541194),(31, 37521516541194)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,6806741082407,0,41860067757266,[(5, -1496923623639)],[69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6795904992208,0,41816723396470,[(69, 43344360796),(7, -1995898164852)],[71,79,87,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,6785068902009,0,41762542945475,[(71, 54180450995),(15, -2494872706065)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,6795904992208,0,48059473396470,[(69, 43344360796),(21, -1995898164852)],[85,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6785068902009,0,48005292945475,[(85, 54180450995),(71, 54180450995),(23, -2494872706065)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6774232811810,0,47940276404281,[(87, 65016541194),(79, 65016541194),(31, -2993847247278)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,531482811810,0,4241026404281,[(79, 37521516541194),(47, -2993847247278)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,520646721611,0,4165173772888,[(111, 75852631393),(95, 43775102631393),(63, -3492821788491)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 4165173772888)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩
def initial : Sparse.Cells := [(21, 56, 477494732906984),(20, 56, 244245001625256),(19, 14, -3223637013304),(18, 28, -962859774026608),(17, 10, -330216674407240),(16, 2, -62647685152026),(15, 9, -313663106966516),(14, 4, -132780870304052),(13, 1, -31112281621103),(12, 14, 32463107185536),(11, 5, -12284942681144),(10, 9, -293270681710036),(9, 4, -125133710832872),(8, 1, -29582849726867),(7, 5, -168624594936119),(6, 2, -45214320716558),(5, 3, -95724238549189),(4, 1, -29615357997464),(3, 2, -45279337257752),(2, 1, -22661340809274),(1, 1, -22661340809274),(0, 1, -22672176899473)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07102

namespace NOTTKernel.R07102
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07102

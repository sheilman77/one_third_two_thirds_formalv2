import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223994668708577621803456,[],[[5320319073341003191139370000,7,6,7],[620097533939000000,24,5,242942353834000,1567040913534253],[437990246606100000,24,7,1214711769170000,9492800247880647],[11603624423222027254320000000,1,0],[11603624423222027254320000000,1,1],[11603624423222027254320000000,1,2],[11603624423222027254320000000,1,3],[11603624423222027254320000000,1,4],[11603624423222027254320000000,1,5],[11603624423222027254320000000,1,6],[11603624423222027254320000000,1,7]]⟩
def wire : List Int := (([8,0,-39391888010451,21,0,0,1,5696518128306,0,0,1,1,1,5686965554010,0,1,0,9552574296,3,2,1,6766037737654,0,1,1,-2158144367288,5,2,1,5677412979714,0,1,1,19105148592,7,3,1,6756485163358,0,2,5,-3237216550932,3,28657722888,11,3,1,6756485163358] ++ [0,1,3,28657722888,15,4,1,6746932589062,0,2,11,38210297184,7,38210297184,31,5,1,6737380014766,0,1,15,47762871480,47,5,1,5497184946888,0,1,15,6248738210870,63,6,1,5487632372592,0,2,47,57315445776,31,7498485853044,95,6,1,1259300216470,0,1,31,32868478789776]) ++ ([127,7,1,9552574296,0,2,95,8748233495218,63,38346558588072,131,3,1,6756485163358,0,1,3,28657722888,135,4,1,6746932589062,0,2,131,38210297184,7,38210297184,139,4,1,6746932589062,0,2,131,38210297184,11,38210297184,143,5,1,6737380014766,0,3,139,47762871480,135,47762871480] ++ ([15,47762871480,159,6,1,6727827440470,0,2,143,57315445776,31,57315445776,175,6,1,5487632372592,0,2,143,7498485853044,47,57315445776,191,7,1,5478079798296,0,3,175,66868020072,159,8748233495218,63,66868020072,223,7,1,1249747642174,0,2,159,38346558588072,95,66868020072,255,8,1,0] ++ [0,3,223,9997981137392,191,43824638386368,127,76420594368])))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255],21,255,-39391888010451,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5696518128306,0,38570547219982,[],[0,1,3,5,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩] [⟨1,5686965554010,0,38560994645686,[(0, 9552574296)],[1,3,5,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,6766037737654,0,41807763770914,[(1, -2158144367288)],[3,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,5677412979714,0,38541889497094,[(1, 19105148592)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6756485163358,0,41779106048026,[(5, -3237216550932),(3, 28657722888)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,6756485163358,0,41779106048026,[(3, 28657722888)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6746932589062,0,41740895750842,[(11, 38210297184),(7, 38210297184)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨7,6737380014766,0,41693132879362,[(15, 47762871480)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨8,5497184946888,0,38480294628216,[(15, 6248738210870)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,5487632372592,0,38422979182440,[(47, 57315445776),(31, 7498485853044)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1259300216470,0,8824654089586,[(31, 32868478789776)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,9552574296,0,76420594368,[(95, 8748233495218),(63, 38346558588072)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,6756485163358,0,48487828339904,[(3, 28657722888)],[131,135,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨13,6746932589062,0,48449618042720,[(131, 38210297184),(7, 38210297184)],[135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6746932589062,0,48449618042720,[(131, 38210297184),(11, 38210297184)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6737380014766,0,48401855171240,[(139, 47762871480),(135, 47762871480),(15, 47762871480)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6727827440470,0,48344539725464,[(143, 57315445776),(31, 57315445776)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5487632372592,0,43891506406440,[(143, 7498485853044),(47, 57315445776)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5478079798296,0,43824638386368,[(175, 66868020072),(159, 8748233495218),(63, 66868020072)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1249747642174,0,9997981137392,[(159, 38346558588072),(95, 66868020072)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 9997981137392),(191, 43824638386368),(127, 76420594368)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(20, 51, 374181087102117),(19, 14, -63067728996362),(18, 28, -950601883809830),(17, 11, -380187453124771),(16, 11, -458319742401085),(15, 8, -333584040811008),(14, 2, -82947223566742),(13, 3, -125509460108053),(12, 1, -41511822080555),(11, 9, 20101303817205),(10, 3, -26760735124285),(9, 6, -209462013072596),(8, 3, -106763245475443),(7, 3, -125366171493613),(6, 3, -125509460108053),(5, 1, -41511822080555),(4, 2, -84112268919050),(3, 1, -39363230287563),(2, 1, -41540479803443),(1, 1, -39382335436155),(0, 1, -39391888010451)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10960

namespace NOTTKernel.R10960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10960

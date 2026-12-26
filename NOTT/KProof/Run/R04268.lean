import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030530540008,[],[[43690876005210000,7,4,5],[12656411164590000000,1,6],[33869661033370000000,1,7],[985937814685000000000,5,5,7],[38163175010000000,1,0],[38163175010000000,1,1],[38163175010000000,1,2],[38163175010000000,1,3],[38163175010000000,1,4],[38163175010000000,1,5]]⟩
def wire : List Int := (([8,2,-40938484755078,32,0,0,0,4675505124801,0,0,1,1,0,4671688807300,0,1,0,3816317501,2,1,1,4671688807300,0,1,0,3816317501,3,2,1,6739747027594,0,2,2,-4136116440588,1,-4136116440588,5,2,1,4667872489799,0,1,1,7632635002,7,3,1,6735930710093] ++ ([0,2,5,-6204174660882,3,11448952503,9,2,1,4667872489799,0,1,1,7632635002,11,3,1,6735930710093,0,2,9,-6204174660882,3,11448952503,13,3,1,4664056172298,0,2,9,11448952503,5,11448952503,15,4,1,6732114392592,0,3,13,-8272232881176,11,15265270004,7,15265270004,23,4] ++ [1,1277090068962,0,1,7,21835362564524,31,5,1,1273273751461,0,2,23,19081587505,15,27294203205655,35,3,1,9133142681244,0,1,3,-7180186960950,39,4,1,9129326363743,0,2,35,15265270004,7,-9573582614600,43,4,1,9129326363743,0,2,35,15265270004,11,-9573582614600,47,5,1,9125510046242])) ++ (([0,3,43,19081587505,39,19081587505,15,-11966978268250,55,5,1,3670485722612,0,2,39,27294203205655,23,-11966978268250,63,6,1,3666669405111,0,3,55,22897905006,47,32753043846786,31,-14360373921900,73,3,1,3402231373340,0,1,9,3796923349377,75,4,1,5470289593634,0,2,73,-8272232881176,11,5062564465836] ++ [77,4,1,3398415055839,0,2,73,15265270004,13,5062564465836,79,5,1,5466473276133,0,3,77,-10340291101470,75,19081587505,15,6328205582295,95,6,1,7632635002,0,2,79,32753043846786,31,7593846698754,107,5,1,7863685247284,0,2,75,-11966978268250,43,6328205582295,111,6,1,7859868929783,0,3]) ++ ([107,22897905006,79,-14360373921900,47,7593846698754,127,7,1,2401028288652,0,3,111,38211884487917,95,-16753769575550,63,8859487815213,167,5,1,6728298075091,0,1,39,12005141443260,175,6,1,6724481757590,0,2,167,22897905006,47,14406169731912,183,6,1,1269457433960,0,2,167,32753043846786,55,14406169731912,191,7] ++ [1,1265641116459,0,3,183,26714222507,175,38211884487917,63,16807198020564,239,7,1,5458840641131,0,2,175,8859487815213,111,16807198020564,255,8,1,0,0,3,239,43670725129048,191,10125128931672,127,19208226309216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,167,175,183,191,239,255],32,255,-40938484755078,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4675505124801,0,25710021876070,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,4671688807300,0,25706205558569,[(0, 3816317501)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,167,175,183,191,239,255]⟩] [⟨2,4671688807300,0,27778080096364,[(0, 3816317501)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6739747027594,0,31914196536952,[(2, -4136116440588),(1, -4136116440588)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4667872489799,0,25698572923567,[(1, 7632635002)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6735930710093,0,31902747584449,[(5, -6204174660882),(3, 11448952503)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4667872489799,0,28679398098363,[(1, 7632635002)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6735930710093,0,37357771908079,[(9, -6204174660882),(3, 11448952503)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4664056172298,0,29070273756899,[(9, 11448952503),(5, 11448952503)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6732114392592,0,37342506638075,[(13, -8272232881176),(11, 15265270004),(7, 15265270004)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1277090068962,0,10067385019925,[(7, 21835362564524)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1273273751461,0,10048303432420,[(23, 19081587505),(15, 27294203205655)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,9133142681244,0,51867481361750,[(3, -7180186960950)],[35,39,43,47,55,63,107,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9129326363743,0,51852216091746,[(35, 15265270004),(7, -9573582614600)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,9129326363743,0,59704452386527,[(35, 15265270004),(11, -9573582614600)],[43,47,63,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9125510046242,0,59685370799022,[(43, 19081587505),(39, 19081587505),(15, -11966978268250)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3670485722612,0,24558012886091,[(39, 27294203205655),(23, -11966978268250)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3666669405111,0,26932326952236,[(55, 22897905006),(47, 32753043846786),(31, -14360373921900)],[63,127,191,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3402231373340,0,24882474748986,[(9, 3796923349377)],[73,75,77,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5470289593634,0,35226582167957,[(73, -8272232881176),(11, 5062564465836)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3398415055839,0,24867209478982,[(73, 15265270004),(13, 5062564465836)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,5466473276133,0,35207500580452,[(77, -10340291101470),(75, 19081587505),(15, 6328205582295)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,7632635002,0,2454456733666,[(79, 32753043846786),(31, 7593846698754)],[95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨23,7863685247284,0,57443008702139,[(75, -11966978268250),(43, 6328205582295)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7859868929783,0,57420110797133,[(107, 22897905006),(79, -14360373921900),(47, 7593846698754)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2401028288652,0,19208226309216,[(111, 38211884487917),(95, -16753769575550),(63, 8859487815213)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨26,6728298075091,0,42904887000965,[(39, 12005141443260)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6724481757590,0,48337013419589,[(167, 22897905006),(47, 14406169731912)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1269457433960,0,10151843154179,[(167, 32753043846786),(55, 14406169731912)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1265641116459,0,10125128931672,[(183, 26714222507),(175, 38211884487917),(63, 16807198020564)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,5458840641131,0,43670725129048,[(175, 8859487815213),(111, 16807198020564)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 43670725129048),(191, 10125128931672),(127, 19208226309216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(31, 243, 695520477660079),(30, 65, -2221777964227876),(29, 73, -677305804903130),(28, 13, -173017515685764),(27, 23, -960203700717647),(26, 5, -210416336080503),(25, 105, -1999991061076771),(24, 42, -2171244800123816),(23, 9, -454133462709975),(22, 26, -280676906268781),(21, 15, -629388140971377),(20, 3, -108820891951666),(19, 4, -167464534251647),(18, 1, -37130112453198),(17, 37, -1045171543375269),(16, 8, -241615756694487),(15, 18, -1009212909336590),(14, 5, -270442043296803),(13, 5, -270442043296803),(12, 2, -104501943678230),(11, 11, -226116736685488),(10, 3, -71743794621209),(9, 8, -372783812472034),(8, 2, -81831173700144),(7, 3, -137249882314781),(6, 1, -40927035802575),(5, 3, -137249882314781),(4, 1, -40927035802575),(3, 2, -90141569756330),(2, 1, -40934668437577),(1, 1, -40934668437577),(0, 1, -40938484755078)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,24,[]⟩,⟨7,18,[]⟩,⟨9,12,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,19,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04268

namespace NOTTKernel.R04268
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04268

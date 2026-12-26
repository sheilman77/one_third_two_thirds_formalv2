import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024674211224,[],[[406553936071800000,0,7,8],[10699562172030000,7,5,6],[166370945670600000,4,6,7],[15882759821380000,7,7,8],[161251898323400000,6,8],[27415790250000000,1,0],[27415790250000000,1,1],[27415790250000000,1,2],[27415790250000000,1,3],[27415790250000000,1,4],[27415790250000000,1,5],[27415790250000000,1,6],[27415790250000000,1,7],[27415790250000000,1,8]]⟩
def wire : List Int := ((([9,3,-16925443305548,38,0,0,0,1637193194454,0,0,1,1,1,2179181876231,0,1,0,-541988681777,2,1,1,1634451615429,0,1,0,2741579025,3,2,1,2176440297206,0,2,2,-1083977363554,1,5483158050,5,2,1,2176440297206,0,1,1,5483158050,7,3,1,2173698718181] ++ [0,2,5,8224737075,3,8224737075,15,4,1,2558012805391,0,1,7,-1537256348840,23,4,1,2292075187605,0,1,7,-473505877696,31,5,1,2676389274815,0,2,23,-1921570436050,15,-591882347120,47,5,1,1219377391378,0,1,15,6693177070065,63,6,1,1337753860802,0,2,47,-710258816544]) ++ ([31,8031812484078,79,5,1,1840399938415,0,1,15,3588064334880,95,6,1,1958776407839,0,2,79,-710258816544,31,4305677201856,111,6,1,501764524402,0,2,79,8031812484078,47,4305677201856,127,7,1,620140993826,0,3,111,-828635285968,95,9370447898091,63,5023290068832,151,5,1,1848883039340,0,1] ++ [23,2215960741325,159,6,1,2233197126550,0,2,151,-2305884523260,31,2659152889590,191,7,1,894561712537,0,2,159,9370447898091,63,3102345037855,223,7,1,1515584259574,0,2,159,5023290068832,95,3102345037855,255,8,1,176948845561,0,3,223,10709083312104,191,5740902935808,127,3545537186120,257,2,1,2002233030670])) ++ (([0,1,1,4419437051840,259,3,1,1999491451645,0,2,257,8224737075,3,4596385897401,261,3,1,1999491451645,0,2,257,8224737075,5,4596385897401,263,4,1,1996749872620,0,3,261,10966316100,259,10966316100,7,4773334742962,271,5,1,2381063959830,0,2,263,-1921570436050,15,4950283588523,279,5] ++ [1,2115126342044,0,2,263,-591882347120,23,4950283588523,287,6,1,2499440429254,0,3,279,-2305884523260,271,-710258816544,31,5127232434084,303,6,1,1042428545817,0,2,271,8031812484078,47,5127232434084,319,7,1,1160805015241,0,3,303,-828635285968,287,9370447898091,63,5304181279645,335,6,1,1663451092854,0,2]) ++ ([271,4305677201856,79,5127232434084,351,7,1,1781827562278,0,3,335,-828635285968,287,5023290068832,95,5304181279645,367,7,1,324815678841,0,3,335,9370447898091,303,5023290068832,111,5304181279645,383,8,1,443192148265,0,4,367,-947011755392,351,10709083312104,319,5740902935808,127,5481130125206,407,6,1,1671934193779,0,2] ++ ([279,2659152889590,151,1061693073366,415,7,1,2056248280989,0,3,407,-2690198610470,287,3102345037855,159,1238641918927,447,8,1,717612866976,0,3,415,10709083312104,319,3545537186120,191,1415590764488,479,8,1,1338635414013,0,3,415,5740902935808,351,3545537186120,223,1415590764488,511,9,1,0,0,4,479,12047718726117] ++ [447,6458515802784,383,3988729334385,255,1592539610049]))))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,257,259,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511],38,511,-16925443305548,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1637193194454,0,12698028385828,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,257,259,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩] [⟨1,2179181876231,0,13784747328407,[(0, -541988681777)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,257,259,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,1634451615429,0,12695286806803,[(0, 2741579025)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩] [⟨3,2176440297206,0,13779264170357,[(2, -1083977363554),(1, 5483158050)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2176440297206,0,13779264170357,[(1, 5483158050)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2173698718181,0,13771039433282,[(5, 8224737075),(3, 8224737075)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2558012805391,0,15308295782122,[(7, -1537256348840)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2292075187605,0,16271608913029,[(7, -473505877696)],[23,31,63,95,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2676389274815,0,18193179349079,[(23, -1921570436050),(15, -591882347120)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,1219377391378,0,8615118712057,[(15, 6693177070065)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1337753860802,0,10161366865001,[(47, -710258816544),(31, 8031812484078)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1840399938415,0,12341253994279,[(15, 3588064334880)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1958776407839,0,14508524694260,[(79, -710258816544),(31, 4305677201856)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,501764524402,0,4309441510201,[(79, 8031812484078),(47, 4305677201856)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,620140993826,0,5138076796169,[(111, -828635285968),(95, 9370447898091),(63, 5023290068832)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1848883039340,0,14398005920688,[(23, 2215960741325)],[151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2233197126550,0,16703890443948,[(151, -2305884523260),(31, 2659152889590)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,894561712537,0,7333442545857,[(159, 9370447898091),(63, 3102345037855)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1515584259574,0,12301622922153,[(159, 5023290068832),(95, 3102345037855)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,176948845561,0,1592539610049,[(223, 10709083312104),(191, 5740902935808),(127, 3545537186120)],[255,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,2002233030670,0,14194440749028,[(1, 4419437051840)],[257,259,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1999491451645,0,14186216011953,[(257, 8224737075),(3, 4596385897401)],[259,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,1999491451645,0,14186216011953,[(257, 8224737075),(5, 4596385897401)],[261,263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1996749872620,0,14175249695853,[(261, 10966316100),(259, 10966316100),(7, 4773334742962)],[263,271,279,287,303,319,335,351,367,383,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2381063959830,0,16096820131903,[(263, -1921570436050),(15, 4950283588523)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,2115126342044,0,16794195645024,[(263, -591882347120),(23, 4950283588523)],[279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,2499440429254,0,19100080168284,[(279, -2305884523260),(271, -710258816544),(31, 5127232434084)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,1042428545817,0,8065007647825,[(271, 8031812484078),(47, 5127232434084)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1160805015241,0,9729632270193,[(303, -828635285968),(287, 9370447898091),(63, 5304181279645)],[319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1663451092854,0,12412165477084,[(271, 4305677201856),(79, 5127232434084)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1781827562278,0,14697812646489,[(335, -828635285968),(287, 5023290068832),(95, 5304181279645)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,324815678841,0,3041717578993,[(335, 9370447898091),(303, 5023290068832),(111, 5304181279645)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨32,443192148265,0,3988729334385,[(367, -947011755392),(351, 10709083312104),(319, 5740902935808),(127, 5481130125206)],[383,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1671934193779,0,14477400504418,[(279, 2659152889590),(151, 1061693073366)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,2056248280989,0,17167599114888,[(407, -2690198610470),(287, 3102345037855),(159, 1238641918927)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,717612866976,0,6458515802784,[(415, 10709083312104),(319, 3545537186120),(191, 1415590764488)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨36,1338635414013,0,12047718726117,[(415, 5740902935808),(351, 3545537186120),(223, 1415590764488)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(479, 12047718726117),(447, 6458515802784),(383, 3988729334385),(255, 1592539610049)],[511]⟩])))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,257,259,261,263,271,279,287,303,319,335,351,367,383,407,415,447,479]⟩
def initial : Sparse.Cells := [(37, 460, 1201595994814530),(36, 120, -963672987270734),(35, 120, -435803822289284),(34, 51, -692433194891458),(33, 14, -163205431304068),(32, 160, -174949870148017),(31, 34, -55140389459672),(30, 51, -542999222114194),(29, 14, -145800742544627),(28, 51, -339303826686058),(27, 14, -95497916234630),(26, 28, -431552697088416),(25, 11, -147962654363141),(24, 11, -161791410488013),(23, 8, -103752026181260),(22, 2, -25905333130284),(21, 3, -39315626322960),(20, 1, -13047994935485),(19, 60, -178474539050095),(18, 18, -227329650244194),(17, 18, -156533079881976),(16, 9, -158025724282677),(15, 3, -47678537946515),(14, 24, -175804453853221),(13, 6, -47179149895207),(12, 9, -142434641921700),(11, 3, -46753478579282),(10, 9, -110762492022813),(9, 3, -37438140373727),(8, 6, -119384450103922),(7, 3, -54326420170490),(6, 3, -57517671583922),(5, 3, -52905902537402),(4, 1, -17461948829275),(3, 2, -35468627919352),(2, 1, -16922701726523),(1, 1, -17467431987325),(0, 1, -16925443305548)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,56,[1,10,11,12,13,20,21,24,25,26,27,28,33,34,35,36,37,38,40,42,43,44,45,46,47,50,51,52,53,54,55]⟩,⟨63,12,[6,7,8,9,10,11]⟩,⟨79,17,[3,6,7,8,14,15,16]⟩,⟨95,7,[4,5,6]⟩]
def batchB012 : List Choice := [⟨111,47,[1,2,5,6,7,8,9,10,12,14,15,16,17,18,19,21,22,23,24,25,26,27,29,31,32,33,34,35,36,37,39,40,41,42,43,44,45,46]⟩,⟨127,17,[1,3,4,5,6,7,8,10,11,12,13,14,15,16]⟩,⟨151,6,[5]⟩,⟨159,5,[4]⟩,⟨191,7,[2,3,4,5,6]⟩,⟨223,5,[2,3,4]⟩]
def batchB018 : List Choice := [⟨255,7,[1,2,3,4,5,6]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB008) (HAppend.hAppend batchB012 batchB018))⟩
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB008) (Sparse.both passB012 passB018))
end NOTTKernel.R07703

namespace NOTTKernel.R07703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07703

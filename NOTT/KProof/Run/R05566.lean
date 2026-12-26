import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013034533192,[],[[285708559219200000,4,1,2],[35714572039040000,7,4,5],[714371611712000000000,5,5,7],[2857085592192000000,27,8688],[16293166490000000,1,0],[16293166490000000,1,1],[16293166490000000,1,2],[16293166490000000,1,3],[16293166490000000,1,4],[16293166490000000,1,5],[16293166490000000,1,6],[16293166490000000,1,7]]⟩
def wire : List Int := (([8,6,-22597790445199,21,0,0,0,3078115956493,-17142513553152,0,1,1,0,3284482470956,-17142513553152,1,0,-206366514463,2,1,1,11405216541,0,1,0,3066710739952,3,2,1,217771731004,0,2,2,-412733028926,1,6133421479904,5,2,1,7534000215131,-17142513553152,1,1,-8499035488350,7,3,1,4467289475179] ++ [0,2,5,9200132219856,3,-12748553232525,9,2,1,3282853154307,-17142513553152,1,1,3258633298,11,3,1,216142414355,0,2,9,9200132219856,3,4887949947,13,3,1,7532370898482,-17142513553152,2,9,-12748553232525,5,4887949947,15,4,1,4465660158530,0,3,13,12266842959808,11,-16998070976700,7,6517266596,23,4]) ++ ([1,6517266596,0,1,7,17843088834332,31,5,1,4887949947,0,2,23,8146583245,15,22303861042915,37,3,1,9675084878962,-17142513553152,1,5,-6423253991493,39,4,1,6608374139010,0,2,37,12266842959808,7,-8564338655324,45,4,1,9673455562313,-17142513553152,2,37,6517266596,13,-8564338655324,47,5,1,6606744822361] ++ ([0,3,45,15333553699760,39,8146583245,15,-10705423319155,55,5,1,2147601930427,0,2,39,22303861042915,23,-10705423319155,63,6,1,2145972613778,0,3,55,9775899894,47,26764633251498,31,-12846507982986,95,6,1,3258633298,0,1,31,9775899894,127,7,1,2144343297129,0,2,95,-14987592646817,63,11405216543] ++ [255,8,1,0,0,1,127,17154746377032])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255],21,255,-22597790445199,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3078115956493,-17142513553152,9933589526187,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩] [⟨1,3284482470956,-17142513553152,13413033295065,[(0, -206366514463)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,11405216541,0,6866878786235,[(0, 3066710739952)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,217771731004,0,7279611815161,[(2, -412733028926),(1, 6133421479904)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7534000215131,-17142513553152,29228297267542,[(1, -8499035488350)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4467289475179,0,20028165047686,[(5, 9200132219856),(3, -12748553232525)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3282853154307,-17142513553152,16682851916180,[(1, 3258633298)],[9,11,13,15,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,216142414355,0,7482719696324,[(9, 9200132219856),(3, 4887949947)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7532370898482,-17142513553152,36747633632832,[(9, -12748553232525),(5, 4887949947)],[13,15,31,45,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4465660158530,0,24480790673024,[(13, 12266842959808),(11, -16998070976700),(7, 6517266596)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6517266596,0,2185076213354,[(7, 17843088834332)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4887949947,0,2176929630109,[(23, 8146583245),(15, 22303861042915)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,9675084878962,-17142513553152,51746631496192,[(5, -6423253991493)],[37,39,45,47,55,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6608374139010,0,39479788536384,[(37, 12266842959808),(7, -8564338655324)],[39,47,55,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,9673455562313,-17142513553152,59264338544833,[(37, 6517266596),(13, -8564338655324)],[45,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6606744822361,0,43930784845073,[(45, 15333553699760),(39, 8146583245),(15, -10705423319155)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2147601930427,0,17175927493469,[(39, 22303861042915),(23, -10705423319155)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2145972613778,0,17166151593575,[(55, 9775899894),(47, 26764633251498),(31, -12846507982986)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3258633298,0,2167153730215,[(31, 9775899894)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,2144343297129,0,17154746377032,[(95, -14987592646817),(63, 11405216543)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 17154746377032)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(20, 44, 57440931812839),(19, 44, -697367908776569),(18, 11, -79831570007584),(17, 33, -453049191799917),(16, 7, -108953608542752),(15, 15, -524382820609629),(14, 3, -173123903199967),(13, 4, -135367334352806),(12, 1, -54868959992657),(11, 11, -79939104906418),(10, 3, -30685448404141),(9, 8, -227708984595332),(8, 2, -101132783163258),(7, 3, -50205538420545),(6, 1, -39943411879516),(5, 3, -84214714907137),(4, 1, -48445706001164),(3, 2, -36614548213931),(2, 1, -19531079705247),(1, 1, -39946670512814),(0, 1, -39740303998351)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,150,[]⟩]
def batchB001 : List Choice := [⟨3,77,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,23,[]⟩]
def batchB004 : List Choice := [⟨9,57,[]⟩,⟨11,15,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 14, 52971917517952373899576764412236295425891608173469909698019701744042685763942618840867743095354472558429282114481947018835944347513804787917969697993947976665522008131081330070644616274619838421451161965569049360048335952711978401210794075908261976446298314683019406852550392261696271016595919016096519743317771048602998814116266527505580383994327488645182264066186829999061172562626897101763316557468414162061715985915877792838087998367341292344833552090456685168713883585881046280999907348)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 7, 511157565125906377293160555188524580170849628751651823273429294536051717867537272050533715946960832611905241663497466938495228392619956948185791526521042723908329807968737929601745950720404682470635782538717925240146462736726697399493000457708027924)] 1 95),(Sparse.frame 126 [(18014398509481984, 13, 358043900726701520054703193521380089239288959506526095908488263978976041986559288096913180735099108178896735387270432306036156801778206439260381060562177828402370181382508985215177587936011689968880598626744396884043805371495110743413687632663879284531129082968078964763184567757431022687814591698208110570950332677965767861895762199303858347016763918163461744814526816816022733579062286217205666421091196646373340321048802119198101328259721686434255703932760084)] 3 398522391),(Sparse.frame 127 [(9007199254740992, 14, 52971917517952373899576764412236295425891608173469909698019701744042685763942618840867743095354472558429282114481947018835944347513804787917969697993947976665522008131081330070644616274619838421451161965569049360048335952711978401210794075908261976446298314683019406852550392261696271016595919016096519743317771048602998814116266527505580383994327488645182264066186829999061172562626897101763316557468414162061715985915877792838087998367341292344833552090456685168713883585881046280999907348)] 6 3423281272200386567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 150 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R05566

namespace NOTTKernel.R05566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05566

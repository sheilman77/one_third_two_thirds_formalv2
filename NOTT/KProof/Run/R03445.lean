import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,11,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003998288192,[],[[568608777232400000,0,1,2],[387733549263800000,0,4,5],[436576735038000000,27,8688],[4997860240000000,1,0],[4997860240000000,1,1],[4997860240000000,1,2],[4997860240000000,1,3],[4997860240000000,1,4],[4997860240000000,1,5],[4997860240000000,1,6],[4997860240000000,1,7]]⟩
def wire : List Int := (([8,6,-7007722996338,25,0,0,0,440575023230,-2619460410228,0,1,1,0,440075237206,-2619460410228,1,0,499786024,2,1,1,440075237206,0,1,0,499786024,3,2,1,439575451182,0,2,2,999572048,1,999572048,5,2,1,439575451182,-2619460410228,1,1,5687087344372,7,3,1,439075665158] ++ ([0,2,5,1499358072,3,1499358072,9,2,1,439575451182,-2619460410228,1,1,999572048,11,3,1,439075665158,0,2,9,1499358072,3,1499358072,13,3,1,439075665158,-2619460410228,2,9,5687587130396,5,1499358072,15,4,1,438575879134,0,3,13,1999144096,11,1999144096,7,1999144096,21,3] ++ [1,439075665158,-2619460410228,1,5,1499358072,23,4,1,438575879134,0,2,21,1999144096,7,1999144096,29,4,1,438575879134,-2619460410228,2,21,1999144096,13,1999144096,31,5,1,438076093110,0,3,29,2498930120,23,2498930120,15,2498930120,39,4,1,438575879134,0,1,7,3879334636734,47,5])) ++ ([1,438076093110,0,2,39,2498930120,15,3879834422758,55,5,1,438076093110,0,2,39,2498930120,23,2498930120,63,6,1,437576307086,0,3,55,2998716144,47,2998716144,31,2998716144,75,4,1,438575879134,0,1,11,1999144096,79,5,1,438076093110,0,2,75,2498930120,15,2498930120] ++ ([95,6,1,437576307086,0,2,79,2998716144,31,2998716144,111,6,1,437576307086,0,2,79,3880334208782,47,2998716144,127,7,1,437076521062,0,3,111,3498502168,95,3498502168,63,3498502168,191,7,1,499786024,0,1,63,3059535647434,255,8,1,0,0,2,191,3998288192] ++ [127,3496612168496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,191,255],25,255,-7007722996338,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,440575023230,-2619460410228,3074029442130,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,191,255]⟩] [⟨1,440075237206,-2619460410228,3073529656106,[(0, 499786024)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,440075237206,0,3073529656106,[(0, 499786024)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,439575451182,0,3072530084058,[(2, 999572048),(1, 999572048)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,439575451182,-2619460410228,3072530084058,[(1, 5687087344372)],[5,7,13,15,21,23,29,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,439075665158,0,3071030725986,[(5, 1499358072),(3, 1499358072)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,439575451182,-2619460410228,3072530084058,[(1, 999572048)],[9,11,13,15,29,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,439075665158,0,3071030725986,[(9, 1499358072),(3, 1499358072)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,439075665158,-2619460410228,3071030725986,[(9, 5687587130396),(5, 1499358072)],[13,15,29,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,438575879134,0,3069031581890,[(13, 1999144096),(11, 1999144096),(7, 1999144096)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,439075665158,-2619460410228,3071030725986,[(5, 1499358072)],[21,23,29,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,438575879134,0,3069031581890,[(21, 1999144096),(7, 1999144096)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,438575879134,-2619460410228,3069031581890,[(21, 1999144096),(13, 1999144096)],[29,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,438076093110,0,3066532651770,[(29, 2498930120),(23, 2498930120),(15, 2498930120)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,438575879134,0,3069031581890,[(7, 3879334636734)],[39,47,55,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,438076093110,0,3066532651770,[(39, 2498930120),(15, 3879834422758)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,438076093110,0,3066532651770,[(39, 2498930120),(23, 2498930120)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,437576307086,0,3063533935626,[(55, 2998716144),(47, 2998716144),(31, 2998716144)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,438575879134,0,3505608316928,[(11, 1999144096)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,438076093110,0,3503109386808,[(75, 2498930120),(15, 2498930120)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,437576307086,0,3500110670664,[(79, 2998716144),(31, 2998716144)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,437576307086,0,3500110670664,[(79, 3880334208782),(47, 2998716144)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,437076521062,0,3496612168496,[(111, 3498502168),(95, 3498502168),(63, 3498502168)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,499786024,0,3998288192,[(63, 3059535647434)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 3998288192),(127, 3496612168496)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(24, 114, 53720638061818),(23, 33, 9630182682592),(22, 81, -239267073779286),(21, 22, -28835009532044),(20, 26, -119380949240120),(19, 11, -59944224948786),(18, 3, -21008175408294),(17, 33, -91334493682730),(16, 7, -20311313646960),(15, 11, -11607446757444),(14, 3, -3690081158056),(13, 15, -59514690911078),(12, 3, -11808293322006),(11, 4, -16638724999744),(10, 1, -3938096918098),(9, 8, -38963537771812),(8, 2, -7876193836196),(7, 3, -21014172840582),(6, 1, -9625684048494),(5, 3, -15328085068258),(4, 1, -3939596276170),(3, 2, -14012447276532),(2, 1, -7007223210314),(1, 1, -9626683620542),(0, 1, -9627183406566)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,130,[]⟩]
def batchB001 : List Choice := [⟨3,64,[]⟩,⟨5,22,[]⟩]
def batchB003 : List Choice := [⟨7,12,[]⟩,⟨9,57,[]⟩,⟨11,21,[]⟩]
def batchB006 : List Choice := [⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,5,[]⟩,⟨23,3,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 395310224812688032537966663369815819553271723991328311911417622151083580814648507773954725350515151649690613233335798128481369144538482980424844565255345765003896332162690265148018842937493160578341375510491566190301052154531749879835519434061539550283318478520849229595384875516910632287069668600560337094391166545857173746961247519760972141843483602220500457920897279062928597706132743583476466345062962320000855841309253005266796740066554253609802701900317484560744035456270298983509023235679214419685716779349245767512781417088055824800959680026768618938303350867365920477571200178024788465317033051143776217171071000)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 12, 4448233927038410207088674587662362246535643173713051040543021887906448451155029180389131826786201227003452084425163295855356981304295657173762158125283714520002893546376027739536174567404893165096375924001627611510797335541053968887756250453386741390507922865081613526771601185482597823566433874966571878446219379290162655679780760541937038320690221840970606556705958385815666659352)] 6 3424126143874234379),(Sparse.frame 126 [(4503599627370496, 12, 30871295563573054586707464518745667554035682839294176421674342004698730494436231744355473206500023760979196523891475287514123801135799528296869197561804730714710839064564958910379442635932041532948321106678463464365177282032650915582025304362654363298021993081937989051618721410122415759874556562441671250255410923628013607829537243363146555042464476987450833739199323835053204864916535429802375117883339077947416)] 5 1671936593688591),(Sparse.frame 127 [(4503599627370496, 18, 395310224812688032537966663369815819553271723991328311911417622151083580814648507773954725350515151649690613233335798128481369144538482980424844565255345765003896332162690265148018842937493160578341375510491566190301052154531749879835519434061539550283318478520849229595384875516910632287069668600560337094391166545857173746961247519760972141843483602220500457920897279062928597706132743583476466345062962320000855841309253005266796740066554253609802701900317484560744035456270298983509023235679214419685716779349245767512781417088055824800959680026768618938303350867365920477571200178024788465317033051143776217171071000)] 6 3424126143874250767)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 130 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R03445

namespace NOTTKernel.R03445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,11,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03445

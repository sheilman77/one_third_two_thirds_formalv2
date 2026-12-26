import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006106707522,[],[[29268749820820000,7,6,7],[313003974225600000,4,7,8],[197154263783100000000,26,8,20,177],[6785230580000000,1,0],[6785230580000000,1,1],[6785230580000000,1,2],[6785230580000000,1,3],[6785230580000000,1,4],[6785230580000000,1,5],[6785230580000000,1,6],[6785230580000000,1,7],[6785230580000000,1,8]]⟩
def wire : List Int := (([9,4,-32742782503411,32,0,0,0,3949191983182,0,0,1,1,1,3948513460124,0,1,0,678523058,2,1,1,3948513460124,0,1,0,678523058,3,2,1,3947834937066,0,2,2,1357046116,1,1357046116,5,2,1,3947834937066,0,1,1,1357046116,7,3,1,3947156414008] ++ ([0,2,5,2035569174,3,2035569174,9,2,1,3947834937066,0,1,1,1357046116,11,3,1,3947156414008,0,2,9,2035569174,3,2035569174,13,3,1,3947156414008,0,2,9,2035569174,5,2035569174,15,4,1,3946477890950,0,3,13,2714092232,11,2714092232,7,2714092232,23,4] ++ [1,4901819560983,0,1,7,-3818652587900,31,5,1,4901141037925,0,2,23,3392615290,15,-4773315734875,39,4,1,4174344784187,0,1,7,-908753480716,47,5,1,4173666261129,0,2,39,3392615290,15,-1135941850895,55,5,1,5129007931162,0,2,39,-4773315734875,23,-1135941850895,63,6,1,5128329408104])) ++ (([0,3,55,4071138348,47,-5727978881850,31,-1363130221074,95,6,1,1246112755989,0,1,31,21930169691616,127,7,1,1473301126168,0,2,95,-1590318591253,63,25585197973552,151,5,1,4470109384515,0,1,23,2158550882340,159,6,1,4469430861457,0,2,151,4071138348,31,2590261058808,183,6,1,4697297754694] ++ [0,2,151,-1363130221074,55,2590261058808,191,7,1,4696619231636,0,3,183,4749661406,159,-1590318591253,63,3021971235276,223,7,1,814402579521,0,2,159,25585197973552,95,3021971235276,255,8,1,1041590949700,0,3,223,-1817506961432,191,29240226255488,127,3453681411744,295,5,1,3132753834487,0,1,39,5207954748500]) ++ ([303,6,1,3132075311429,0,2,295,4071138348,47,6249545698200,311,6,1,4087416981462,0,2,295,-5727978881850,55,6249545698200,319,7,1,4086738458404,0,3,311,4749661406,303,-6682642028825,63,7291136647900,383,8,1,431710176468,0,2,319,29240226255488,127,8332727597600,439,7,1,3655706804994,0,2] ++ [311,3021971235276,183,7291136647900,447,8,1,3655028281936,0,3,439,5428184464,319,3453681411744,191,8332727597600,511,9,1,0,0,3,447,32895254537424,383,3885391588212,255,9374318547300])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511],32,511,-32742782503411,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3949191983182,0,27742422008465,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩] (HAppend.hAppend [⟨1,3948513460124,0,27741743485407,[(0, 678523058)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩] [⟨2,3948513460124,0,27741743485407,[(0, 678523058)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3947834937066,0,27740386439291,[(2, 1357046116),(1, 1357046116)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3947834937066,0,27740386439291,[(1, 1357046116)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3947156414008,0,27738350870117,[(5, 2035569174),(3, 2035569174)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3947834937066,0,27740386439291,[(1, 1357046116)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3947156414008,0,27738350870117,[(9, 2035569174),(3, 2035569174)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3947156414008,0,27738350870117,[(9, 2035569174),(5, 2035569174)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3946477890950,0,27735636777885,[(13, 2714092232),(11, 2714092232),(7, 2714092232)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4901819560983,0,32512345128050,[(7, -3818652587900)],[23,31,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4901141037925,0,32508952512760,[(23, 3392615290),(15, -4773315734875)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4174344784187,0,31655001701723,[(7, -908753480716)],[39,47,55,63,127,183,191,255,295,303,311,319,383,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4173666261129,0,32075338277514,[(39, 3392615290),(15, -1135941850895)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5129007931162,0,37807388297712,[(39, -4773315734875),(23, -1135941850895)],[55,63,127,183,191,255,311,319,383,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5128329408104,0,37803317159364,[(55, 4071138348),(47, -5727978881850),(31, -1363130221074)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1246112755989,0,10578782821144,[(31, 21930169691616)],[95,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1473301126168,0,12218119185812,[(95, -1590318591253),(63, 25585197973552)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4470109384515,0,33146080697768,[(23, 2158550882340)],[151,159,183,191,223,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,4469430861457,0,33142009559420,[(151, 4071138348),(31, 2590261058808)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4697297754694,0,38619294464194,[(151, -1363130221074),(55, 2590261058808)],[183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4696619231636,0,38614544802788,[(183, 4749661406),(159, -1590318591253),(63, 3021971235276)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,814402579521,0,7556811585868,[(159, 25585197973552),(95, 3021971235276)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,1041590949700,0,9374318547300,[(223, -1817506961432),(191, 29240226255488),(127, 3453681411744)],[255,511]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3132753834487,0,26447046953223,[(39, 5207954748500)],[295,303,311,319,383,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3132075311429,0,26442975814875,[(295, 4071138348),(47, 6249545698200)],[303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4087416981462,0,33130367505106,[(295, -5727978881850),(55, 6249545698200)],[311,319,383,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4086738458404,0,33125617843700,[(311, 4749661406),(303, -6682642028825),(63, 7291136647900)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,431710176468,0,3885391588212,[(319, 29240226255488),(127, 8332727597600)],[383,511]⟩]) (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨29,3655706804994,0,32900682721888,[(311, 3021971235276),(183, 7291136647900)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,3655028281936,0,32895254537424,[(439, 5428184464),(319, 3453681411744),(191, 8332727597600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 32895254537424),(383, 3885391588212),(255, 9374318547300)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,295,303,311,319,383,439,447]⟩
def initial : Sparse.Cells := [(31, 325, 497378914306679),(30, 120, -3408639521981960),(29, 18, -520616003628918),(28, 90, -400491868887325),(27, 51, -1659143091300841),(26, 9, -293347451901723),(25, 14, -388469043877868),(24, 3, -85318530291837),(23, 115, -1068652115193496),(22, 25, -261497868473731),(21, 51, -1830084993849097),(20, 9, -320086522675779),(19, 14, -484427772224604),(18, 3, -103196439211869),(17, 39, -557576692922772),(16, 11, -168504551466891),(15, 28, -1087964180211554),(14, 6, -228342259153536),(13, 11, -371907729681275),(12, 3, -100942394537337),(11, 11, -409736418074667),(10, 3, -109672091858889),(9, 8, -261887978182648),(8, 2, -65477422730126),(7, 3, -98216134095189),(6, 1, -32740746934237),(5, 3, -98216134095189),(4, 1, -32740746934237),(3, 2, -65481493868474),(2, 1, -32742103980353),(1, 1, -32742103980353),(0, 1, -32742782503411)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,5,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,5,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[4]⟩,⟨127,2,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨183,0,[]⟩]
def batchB020 : List Choice := [⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,1,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB020)⟩
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB020)
end NOTTKernel.R01184

namespace NOTTKernel.R01184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01184

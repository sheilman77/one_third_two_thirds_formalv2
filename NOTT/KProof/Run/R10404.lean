import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨5670000000000,56703637230252390,[1,1,1,2,1,3,3,3,6,3,9,6,15,6,21],[[2895613927917102000000,0,3,4],[10390959071608500000,2,1,2],[13166428028361300000000,1,7],[291331704337191000000,31],[4546537808400000000,1,0],[4546537808400000000,1,1],[4546537808400000000,1,2],[4546537808400000000,1,3],[4546537808400000000,1,4],[4546537808400000000,1,5],[4546537808400000000,1,6],[1,34,3,1,13109926695173595000000000],[1,34,5,1,26219853390347190000000000]]⟩
def wire : List Int := ([8,7,-3755259699682,15,0,0,0,232773435503,0,0,1,1,0,232693249651,0,1,0,80185852,2,1,0,196040836700,0,1,0,36732598803,3,2,1,195960650848,-2312156383629,2,2,160371704,1,73465197606,5,2,1,269265476750,-4624312767257,1,1,-73144454198,7,3,1,232532877947] ++ ([0,2,5,110197796409,3,-109716681297,15,4,1,232452692095,0,1,7,320743408,23,4,1,232452692095,0,1,7,5107223614514,31,5,1,232372506243,0,2,23,400929260,15,400929260,47,5,1,232372506243,0,1,15,400929260,63,6,1,232292320391,0,2,47,481115112] ++ [31,481115112,95,6,1,232292320391,0,1,31,481115112,127,7,1,232212134539,0,2,95,561300964,63,561300964,223,7,1,80185852,0,1,95,1625484941773,255,8,1,0,0,2,223,641486816,127,1857697076312]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,223,255],15,255,-3755259699682,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,232773435503,0,1554505505579,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,232693249651,0,1591077732678,[(0, 80185852)],[1,3,5,7,15,23,31,47,63,95,127,223,255]⟩] [⟨2,196040836700,0,1517772906776,[(0, 36732598803)],[2,3,7,15,23,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,195960650848,-2312156383629,1517612535072,[(2, 160371704),(1, 73465197606)],[3,7,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,269265476750,-4624312767257,1737527012778,[(1, -73144454198)],[5,7,15,23,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,232532877947,0,1627329216369,[(5, 110197796409),(3, -109716681297)],[7,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,232452692095,0,1627008472961,[(7, 320743408)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,232452692095,0,1627008472961,[(7, 5107223614514)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,232372506243,0,1626607543701,[(23, 400929260),(15, 400929260)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,232372506243,0,1858739492388,[(15, 400929260)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,232292320391,0,1858258377276,[(47, 481115112),(31, 481115112)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,232292320391,0,1626126428589,[(31, 481115112)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,232212134539,0,1857697076312,[(95, 561300964),(63, 561300964)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,80185852,0,641486816,[(95, 1625484941773)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 641486816),(127, 1857697076312)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(14, 21, 4254534556724),(13, 6, 2405553831412),(12, 15, -26020324340264),(11, 6, -7347355819226),(10, 9, -18681388035498),(9, 3, -11335475561608),(8, 6, -7350242509898),(7, 3, 3984030263930),(6, 3, -11336678349388),(5, 3, -11337640579612),(4, 1, -8452636735285),(3, 2, -12024393812657),(2, 1, -3718527100879),(1, 1, -3755179513830),(0, 1, -3755259699682)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [67,68,69,92]
def batchB000 : List Choice := [⟨3,97,(HAppend.hAppend hB000P00000_1 [])⟩]
def hB001P00000_1 : List Nat := [1,59,60]
def hB001P00000_2 : List Nat := [99,100,101,123]
def batchB001 : List Choice := [⟨5,128,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨15,18,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 355792708996008388912178322106726931323831811190082323389708032689772278968686541884063037740499253212988132243616194392373691007534714881335112520710884365804646761512295879062380624121076326043285946123748859379047353916035097708503783549078109635348059477551005900575132612128180144533224260405083660759533169593225722737731010302699574994363662723965304846)] 7 4650273405590097115139)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 355792708996008388912178322106726931323831811190082323389708032689772278968686541884063037740499253212988132243616194392373691007534714881335112520710884365804646761512295879062380624121076326043285946123748859379047353916035097708503783549078109635348059477551005900575132612128180144533224260405083660759533169593225722737731010302699574994363662723965304846)] 1 63)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 250297933311312258975942942174130472467804496178044028362252299969509252088323284259031817749866617662068451065136363879440142718197307174530109759342400021503872157191846967772843595521817444199758302732903872616962405675936919924119236252899037748423528083493530135042040726420955333670232203188861814735293762170511014607002544904211573597599179327102537742)] 7 4650273405590097115141)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 4, 12589421529930301106663311830941156638454363664454456661395536973411246809276653370864915504693812880192480225182938313184460814)] 1 63),(Sparse.frame 126 [(1125899906842624, 10, 22981044172122381396571239590591123623414594640372230422002469569486468673298582361484030146416551859463088504483349550119519498160643656046285063828042667600295965200360307120304624947172990703218352281857996261443435216269184169143774273344488032804216112519836699559301839463117197827087278717010322812387721862878833629411532814)] 1 63),(Sparse.frame 127 [(562949953421312, 11, 250297933311312258975942942174130472467804496178044028362252299969509252088323284259031817749866617662068451065136363879440142718197307174530109759342400021503872157191846967772843595521817444199758302732903872616962405675936919924119236252899037748423528083493530135042040726420955333670232203188861814735293762170511014607002544904211573597599179327102537742)] 5 1108711577794575)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 128 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10404

namespace NOTTKernel.R10404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10404

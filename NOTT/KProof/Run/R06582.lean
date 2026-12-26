import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,13],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000707091227,[],[[331880222166400000,0,1,2],[586152424496700000,0,2,3],[42288467093300000,0,6,7],[1577971722710000,7,7,8],[23899169016400000,6,8],[785656920000000,1,0],[785656920000000,1,1],[785656920000000,1,2],[785656920000000,1,3],[785656920000000,1,4],[785656920000000,1,5],[785656920000000,1,6],[785656920000000,1,7],[785656920000000,1,8]]⟩
def wire : List Int := (([9,6,-5733056257777,25,0,0,0,239698781390,0,0,1,1,0,239620215698,0,1,0,78565692,2,1,1,239620215698,0,1,0,78565692,3,2,1,239541650006,0,2,2,157131384,1,157131384,5,2,1,239541650006,0,1,1,3318959353048,7,3,1,239463084314] ++ [0,2,5,235697076,3,235697076,9,2,1,239541650006,0,1,1,5861681376351,11,3,1,239463084314,0,2,9,235697076,3,5861759942043,13,3,1,300909798668,0,2,9,3134697775678,5,-184104445986,15,4,1,300831232976,0,3,13,314262768,11,-245472594648,7,-245472594648,23,4]) ++ ([1,239384518622,0,1,7,314262768,31,5,1,300752667284,0,2,23,-306840743310,15,392828460,63,6,1,300674101592,0,1,31,471394152,95,6,1,300674101592,0,1,31,471394152,127,7,1,300595535900,0,2,95,549959844,63,549959844,191,7,1,103577876462,0,1] ++ ([63,1802558246843,255,8,1,103499310770,0,2,191,628525536,127,1576769801040,269,4,1,197410487898,0,1,13,413997243080,271,5,1,197331922206,0,2,269,392828460,15,517496553850,287,6,1,197253356514,0,2,271,471394152,31,620995864620,319,7,1,197174790822,0,2,287,549959844] ++ [63,724495175390,351,7,1,197174790822,0,2,287,549959844,95,724495175390,383,8,1,197096225130,0,3,351,628525536,319,628525536,127,827994486160,447,8,1,78565692,0,2,319,1999654471973,191,827994486160,511,9,1,0,0,3,447,707091228,383,1773866026170,255,931493796930])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447,511],25,511,-5733056257777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,239698781390,0,2048011259056,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] [⟨1,239620215698,0,2047932693364,[(0, 78565692)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,239620215698,0,2047932693364,[(0, 78565692)],[2,3,7,11,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,239541650006,0,2047775561980,[(2, 157131384),(1, 157131384)],[3,7,11,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,239541650006,0,2005801531256,[(1, 3318959353048)],[5,7,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,239463084314,0,2047539864904,[(5, 235697076),(3, 235697076)],[7,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,239541650006,0,2047775561980,[(1, 5861681376351)],[9,11,13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,239463084314,0,2047539864904,[(9, 235697076),(3, 5861759942043)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,300909798668,0,2189905977242,[(9, 3134697775678),(5, -184104445986)],[13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,300831232976,0,2293012459552,[(13, 314262768),(11, -245472594648),(7, -245472594648)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,239384518622,0,2089199632860,[(7, 314262768)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,300752667284,0,2396040376170,[(23, -306840743310),(15, 392828460)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,300674101592,0,2498989727096,[(31, 471394152)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,300674101592,0,2498989727096,[(31, 471394152)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,300595535900,0,2508263597970,[(95, 549959844),(63, 549959844)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,103577876462,0,828701577388,[(63, 1802558246843)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,103499310770,0,931493796930,[(191, 628525536),(127, 1576769801040)],[255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨17,197410487898,0,1775908734162,[(13, 413997243080)],[269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,197331922206,0,1775515905702,[(269, 392828460),(15, 517496553850)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,197253356514,0,1775044511550,[(271, 471394152),(31, 620995864620)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,197174790822,0,1774494551706,[(287, 549959844),(63, 724495175390)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,197174790822,0,1774494551706,[(287, 549959844),(95, 724495175390)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,197096225130,0,1773866026170,[(351, 628525536),(319, 628525536),(127, 827994486160)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,78565692,0,707091228,[(319, 1999654471973),(191, 827994486160)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 707091228),(383, 1773866026170),(255, 931493796930)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 162, 18419640615681),(23, 43, 11803671704733),(22, 86, -143974499476480),(21, 32, -52032085021335),(20, 32, -52032085021335),(19, 21, -30923814667248),(18, 10, -8665031343815),(17, 2, 1493273161081),(16, 33, -32731710084686),(15, 11, -9261125724828),(14, 22, -58166433763634),(13, 11, -29089266440101),(12, 11, -29089266440101),(11, 11, -29094451775773),(10, 3, -13878009580907),(9, 8, -14299062592616),(8, 2, 665278674921),(7, 3, 386818144026),(6, 1, 128703684266),(5, 3, -13878952369211),(4, 1, -2414018339037),(3, 2, -11465641121402),(2, 1, -5732977692085),(1, 1, -5732977692085),(0, 1, -5733056257777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,97,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩,⟨5,17,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,8,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 99939867361449247400778311188761193966429737152811101255364277819996885916694200081054641859850476689460678970125946624100135201732925648459741081032745486605438952297108562589368117933293685901307649624683850471250230537761043216861922236155390175543669845756634372064763407912051686365691325257286137493716913279603644319588757602606412581358172892994824391805250628799781983327919096218780749561708563863400995364895004883310855520908994735028089821956668700674876922677930098029209965265404006932614292181783846018889043139776638742944551561054204862307075955528036302470447211400923043895381674806920911015447609299967062841663054980849688)] 12 678154290550525846204853365165684430850)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 99939867361449247400778311188761193966429737152811101255364277819996885916694200081054641859850476689460678970125946624100135201732925648459741081032745486605438952297108562589368117933293685901307649624683850471250230537761043216861922236155390175543669845756634372064763407912051686365691325257286137493716913279603644319588757602606412581358172892994824391805250628799781983327919096218780749561708563863400995364895004883310855520908994735028089821956668700674876922677930098029209965265404006932614292181783846018889043139776638742944551561054204862307075955528036302470447211400923043895381674806920911015447609299967062841663054980849688)] 1 255)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R06582

namespace NOTTKernel.R06582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,13],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06582

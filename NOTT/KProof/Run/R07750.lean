import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031203330300,[],[[30280700770950000,7,5,6],[1802245025732000000000,5,6,8],[1971929922905000,12,4,6],[159887748713400000000,26,8,20,177],[34670367000000000,1,0],[34670367000000000,1,1],[34670367000000000,1,2],[34670367000000000,1,3],[34670367000000000,1,4],[34670367000000000,1,5],[34670367000000000,1,6],[34670367000000000,1,7],[34670367000000000,1,8]]⟩
def wire : List Int := (([9,1,-24798887594031,25,0,0,0,3228958304567,0,0,1,1,1,3225491267867,0,1,0,3467036700,2,1,1,3225491267867,0,1,0,3467036700,3,2,1,3222024231167,0,2,2,6934073400,1,6934073400,5,2,1,3222024231167,0,1,1,6934073400,7,3,1,3218557194467] ++ [0,2,5,10401110100,3,10401110100,15,4,1,5769962001161,0,1,7,-10205619226776,23,4,1,1243160234862,0,1,7,7901587838420,31,5,1,3794565041556,0,2,23,-12757024033470,15,9876984798025,47,5,1,1985798069705,0,1,15,18920819657280,63,6,1,10401110100,0,2,47,11852381757630]) ++ ([31,22704983588736,79,5,1,7162004912997,0,1,15,-6960214559180,95,6,1,5186607953392,0,2,79,11852381757630,31,-8352257471016,111,6,1,3377840981541,0,2,79,22704983588736,47,-8352257471016,127,7,1,1402444021936,0,3,111,13827778717235,95,26489147520192,63,-9744300382852,175,6,1,1982331033005,0,1] ++ ([47,20802220200,191,7,1,6934073400,0,2,175,13827778717235,63,24269256900,239,7,1,3374373944841,0,2,175,-9744300382852,111,24269256900,255,8,1,1398976985236,0,3,239,15803175676840,191,-11136343294688,127,27736293600,335,6,1,5763027927761,0,1,79,8393861911416,351,7,1,3787630968156,0,2] ++ [335,13827778717235,95,9792838896652,367,7,1,1978863996305,0,2,335,26489147520192,111,9792838896652,383,8,1,3467036700,0,3,367,15803175676840,351,30273311451648,127,11191815881888,495,8,1,1975396959605,0,2,367,27736293600,239,11191815881888,511,9,1,0,0,3,495,17778572636445,383,31203330300,255,12590792867124])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511],25,511,-24798887594031,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3228958304567,0,19349068443222,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] [⟨1,3225491267867,0,19345601406522,[(0, 3467036700)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend [⟨2,3225491267867,0,19345601406522,[(0, 3467036700)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend [⟨3,3222024231167,0,19338667333122,[(2, 6934073400),(1, 6934073400)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3222024231167,0,19338667333122,[(1, 6934073400)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3218557194467,0,19328266223022,[(5, 10401110100),(3, 10401110100)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5769962001161,0,32251920244246,[(7, -10205619226776)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1243160234862,0,11426678384602,[(7, 7901587838420)],[23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3794565041556,0,24183702418072,[(23, -12757024033470),(15, 9876984798025)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1985798069705,0,13331100586966,[(15, 18920819657280)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,10401110100,0,1478718829336,[(47, 11852381757630),(31, 22704983588736)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7162004912997,0,47755781518159,[(15, -6960214559180)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5186607953392,0,37712166732380,[(79, 11852381757630),(31, -8352257471016)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3377840981541,0,25050797929423,[(79, 22704983588736),(47, -8352257471016)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1402444021936,0,11223019212188,[(111, 13827778717235),(95, 26489147520192),(63, -9744300382852)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,1982331033005,0,15282228289671,[(47, 20802220200)],[175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6934073400,0,1454449572436,[(175, 13827778717235),(63, 24269256900)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨17,3374373944841,0,28393968543964,[(175, -9744300382852),(111, 24269256900)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1398976985236,0,12590792867124,[(239, 15803175676840),(191, -11136343294688),(127, 27736293600)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨19,5763027927761,0,42323526527332,[(79, 8393861911416)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3787630968156,0,30304514781948,[(335, 13827778717235),(95, 9792838896652)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1978863996305,0,15834379007140,[(335, 26489147520192),(111, 9792838896652)],[367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3467036700,0,31203330300,[(367, 15803175676840),(351, 30273311451648),(127, 11191815881888)],[383,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,1975396959605,0,17778572636445,[(367, 27736293600),(239, 11191815881888)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(495, 17778572636445),(383, 31203330300),(255, 12590792867124)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495]⟩
def initial : Sparse.Cells := [(24, 108, 361489454290182),(23, 18, -200587727914134),(22, 45, 162560652542613),(21, 9, -93387929760807),(20, 12, -275640166670496),(19, 3, -100650171745113),(18, 45, -488487606678387),(17, 9, -208175767732719),(16, 12, -47046820844640),(15, 3, -48126248169381),(14, 24, -242523150702732),(13, 6, -130962233956182),(12, 9, -304608881146956),(11, 3, -125831757479361),(10, 9, -40622332139064),(9, 3, -48188654829981),(8, 6, -164220724114389),(7, 3, -50629492606233),(6, 3, -104951113801821),(5, 3, -74334256121493),(4, 1, -24788486483931),(3, 2, -49576972967862),(2, 1, -24795420557331),(1, 1, -24795420557331),(0, 1, -24798887594031)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,13,[]⟩,⟨31,5,[]⟩,⟨47,6,[]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R07750

namespace NOTTKernel.R07750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07750

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055835385768,[],[[49234973883050000,7,5,6],[1592091551410000000,1,7],[28008131507090000000,1,8],[2128888169349000000000,5,6,8],[62039317520000000,1,0],[62039317520000000,1,1],[62039317520000000,1,2],[62039317520000000,1,3],[62039317520000000,1,4],[62039317520000000,1,5],[62039317520000000,1,6]]⟩
def wire : List Int := (([9,7,-29099130307943,30,0,0,0,3003449828113,0,0,1,1,0,2997245896361,0,1,0,6203931752,2,1,0,2997245896361,0,1,0,6203931752,3,2,1,2991041964609,0,2,2,12407863504,1,12407863504,5,2,1,6343665409822,0,1,1,-6692839026922,7,3,1,6337461478070] ++ ([0,2,5,18611795256,3,-10039258540383,11,3,1,2984838032857,0,1,3,18611795256,15,4,1,6331257546318,0,2,11,-13385678053844,7,24815727008,21,3,1,6337461478070,0,1,5,18611795256,23,4,1,6331257546318,0,2,21,24815727008,7,24815727008,31,5,1,6325053614566,0,2] ++ [23,31019658760,15,31019658760,47,5,1,177820950398,0,1,15,30767182979600,63,6,1,171617018646,0,2,47,37223590512,31,36920619575520,69,3,1,7003182527677,0,1,5,-1978551353565,71,4,1,6996978595925,0,2,69,24815727008,7,-2638068471420,79,5,1,6990774664173,0,2,71,31019658760])) ++ (([15,-3297585589275,85,4,1,6996978595925,0,2,69,24815727008,21,-2638068471420,87,5,1,6990774664173,0,3,85,31019658760,71,31019658760,23,-3297585589275,95,6,1,6984570732421,0,3,87,37223590512,79,37223590512,31,-3957102707130,111,6,1,837338068253,0,2,79,36920619575520,47,-3957102707130,127,7] ++ [1,831134136501,0,3,111,43427522264,95,43074056171440,63,-4616619824985,191,7,1,12407863505,0,1,63,1114464085987,255,8,1,671924981360,0,2,191,-5276136942840,127,1273673241128,327,5,1,6325053614565,0,1,71,3359624906800,335,6,1,6318849682813,0,2,327,37223590512,79,4031549888160,343,6]) ++ ([1,6318849682813,0,2,327,37223590512,87,4031549888160,351,7,1,6312645751061,0,3,343,43427522264,335,43427522264,95,4703474869520,367,7,1,165413086893,0,2,335,43074056171440,111,4703474869520,383,8,1,159209155141,0,3,367,49631454016,351,49227492767360,127,5375399850880,511,9,1,0,0,2] ++ [383,1432882396269,255,6047324832240])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,327,335,343,351,367,383,511],30,511,-29099130307943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3003449828113,0,19341604082167,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (HAppend.hAppend [⟨1,2997245896361,0,19335400150415,[(0, 6203931752)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] [⟨2,2997245896361,0,19335400150415,[(0, 6203931752)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2991041964609,0,19322992286911,[(2, 12407863504),(1, 12407863504)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6343665409822,0,32733486067763,[(1, -6692839026922)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6337461478070,0,32714874272507,[(5, 18611795256),(3, -10039258540383)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2984838032857,0,19304380491655,[(3, 18611795256)],[11,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6331257546318,0,32690058545499,[(11, -13385678053844),(7, 24815727008)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6337461478070,0,38862106936675,[(5, 18611795256)],[21,23,31,63,85,87,95,127,191,255,343,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6331257546318,0,38837291209667,[(21, 24815727008),(7, 24815727008)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6325053614566,0,38806271550907,[(23, 31019658760),(15, 31019658760)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,177820950398,0,1922875565899,[(15, 30767182979600)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,171617018646,0,1885651975387,[(47, 37223590512),(31, 36920619575520)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7003182527677,0,43162443681093,[(5, -1978551353565)],[69,71,79,85,87,95,111,127,255,327,335,343,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6996978595925,0,43137627954085,[(69, 24815727008),(7, -2638068471420)],[71,79,87,95,111,127,255,327,335,343,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6990774664173,0,43106608295325,[(71, 31019658760),(15, -3297585589275)],[79,95,111,127,255,335,351,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6996978595925,0,49950581667861,[(69, 24815727008),(21, -2638068471420)],[85,87,95,127,255,343,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6990774664173,0,49919562009101,[(85, 31019658760),(71, 31019658760),(23, -3297585589275)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6984570732421,0,49882338418589,[(87, 37223590512),(79, 37223590512),(31, -3957102707130)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,837338068253,0,6185988719805,[(79, 36920619575520),(47, -3957102707130)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,831134136501,0,6808282247149,[(111, 43427522264),(95, 43074056171440),(63, -4616619824985)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,12407863505,0,771187889400,[(63, 1114464085987)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,671924981360,0,6047324832240,[(191, -5276136942840),(127, 1273673241128)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) (HAppend.hAppend [⟨23,6325053614565,0,44593793612237,[(71, 3359624906800)],[327,335,343,351,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6318849682813,0,44556570021725,[(327, 37223590512),(79, 4031549888160)],[335,351,367,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6318849682813,0,50703802685893,[(327, 37223590512),(87, 4031549888160)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6312645751061,0,50660375163629,[(343, 43427522264),(335, 43427522264),(95, 4703474869520)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,165413086893,0,1482513850285,[(335, 43074056171440),(111, 4703474869520)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,159209155141,0,1432882396269,[(367, 49631454016),(351, 49227492767360),(127, 5375399850880)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(383, 1432882396269),(255, 6047324832240)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,327,335,343,351,367,383]⟩
def initial : Sparse.Cells := [(29, 208, 1239590301666335),(28, 138, 848722303279783),(27, 27, 33827467603698),(26, 55, -2012477587979619),(25, 14, -504241481372315),(24, 13, -484640764720024),(23, 4, -146221914530727),(22, 70, -230182510555370),(21, 14, -45140175401970),(20, 56, -182502119456808),(19, 14, -107343146078278),(18, 28, -1156465181334968),(17, 10, -398483960085236),(16, 2, -76144723108947),(15, 9, -374851693544785),(14, 4, -159660414157927),(13, 1, -37764316756678),(12, 14, -60742672605788),(11, 5, -44991515177523),(10, 9, -348222851560505),(9, 4, -149674598413822),(8, 1, -35767153607857),(7, 5, -198827430075523),(6, 2, -58123813434862),(5, 3, -114006707713997),(4, 1, -35785765403113),(3, 2, -58161037025374),(2, 1, -29092926376191),(1, 1, -29092926376191),(0, 1, -29099130307943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩]
def batchB008 : List Choice := [⟨47,37,[1,2]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09118

namespace NOTTKernel.R09118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09118

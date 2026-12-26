import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013678628561,[],[[146317547702900000,4,4,5],[41898031930110000,7,5,6],[7860906847400000,4,7,8],[1787548375891000000000,5,6,8],[24808638855940000000,32,8,100,997,9970,5],[15198476180000000,1,0],[15198476180000000,1,1],[15198476180000000,1,2],[15198476180000000,1,3],[15198476180000000,1,4],[15198476180000000,1,5],[15198476180000000,1,6],[15198476180000000,1,7],[15198476180000000,1,8]]⟩
def wire : List Int := (([9,7,-22825776083543,29,0,0,0,2494542514152,0,0,1,1,0,2493022666534,0,1,0,1519847618,2,1,0,2493022666534,0,1,0,1519847618,3,2,1,2491502818916,0,2,2,3039695236,1,3039695236,5,2,1,2598021993644,0,1,1,-209998654220,7,3,1,2596502146026] ++ ([0,2,5,4559542854,3,-314997981330,11,3,1,5318906930812,0,1,3,-8482212335688,15,4,1,5530425432650,0,2,11,-846074007352,7,-11735693146496,21,3,1,1026807494270,0,1,5,4713643498122,23,4,1,1031010386837,0,2,21,-16811570268,7,6261967036756,31,5,1,3964933673461,0,2] ++ [23,-14669616433120,15,7827458795945,47,5,1,1654383110700,0,1,15,19380211609750,63,6,1,88891351511,0,2,47,9392950555134,31,23256253931700,75,4,1,5932093524423,0,1,11,-2452746374444,79,5,1,6149334766446,0,2,75,-1086206210115,15,-3094546668980,95,6,1,4583843007257,0,2,79,9392950555134])) ++ ([31,-3713456002776,111,6,1,2273292444496,0,2,79,23256253931700,47,-3713456002776,127,7,1,707800685307,0,3,111,10958442314323,95,27132296253650,63,-4332365336572,151,5,1,945158730561,0,1,23,429258281380,159,6,1,3879082017185,0,2,151,-17603539719744,31,515109937656,191,7,1,3039695235,0,2] ++ ([159,27132296253650,63,600961593932,223,7,1,4497991350981,0,2,159,-4332365336572,95,600961593932,255,8,1,621949029031,0,3,223,31008338575600,191,-4951274670368,127,686813250208,335,6,1,5527385737415,0,1,79,3731694174186,351,7,1,3961893978226,0,2,335,10958442314323,95,4353643203217,367,7,1,1651343415465] ++ [0,2,335,27132296253650,111,4353643203217,383,8,1,85851656276,0,3,367,12523934073512,351,31008338575600,127,4975592232248,479,8,1,3876042321950,0,2,351,686813250208,223,4975592232248,511,9,1,0,0,3,479,34884380897550,383,772664906484,255,5597541261279])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511],29,511,-22825776083543,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2494542514152,0,14322218804675,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,2493022666534,0,14320698957057,[(0, 1519847618)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] [⟨2,2493022666534,0,15783874434085,[(0, 1519847618)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend [⟨3,2491502818916,0,15780834738849,[(2, 3039695236),(1, 3039695236)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2598021993644,0,14530697611277,[(1, -209998654220)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2596502146026,0,16095832720179,[(5, 4559542854),(3, -314997981330)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5318906930812,0,29174316342375,[(3, -8482212335688)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5530425432650,0,30020390349727,[(11, -846074007352),(7, -11735693146496)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1026807494270,0,9817054113155,[(5, 4713643498122)],[21,23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1031010386837,0,9833865683423,[(21, -16811570268),(7, 6261967036756)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3964933673461,0,24503482116543,[(23, -14669616433120),(15, 7827458795945)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1654383110700,0,10640178739977,[(15, 19380211609750)],[47,63,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,88891351511,0,1247228184843,[(47, 9392950555134),(31, 23256253931700)],[63,127,191,255,383,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5932093524423,0,38876747174640,[(11, -2452746374444)],[75,79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6149334766446,0,39962953384755,[(75, -1086206210115),(15, -3094546668980)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4583843007257,0,32880553392382,[(79, 9392950555134),(31, -3713456002776)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2273292444496,0,16706699453055,[(79, 23256253931700),(47, -3713456002776)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,707800685307,0,5748257138732,[(111, 10958442314323),(95, 27132296253650),(63, -4332365336572)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,945158730561,0,10175023124817,[(23, 429258281380)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3879082017185,0,27778562844561,[(151, -17603539719744),(31, 515109937656)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3039695235,0,646266590911,[(159, 27132296253650),(63, 600961593932)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4497991350981,0,36605879836879,[(159, -4332365336572),(95, 600961593932)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,621949029031,0,5597541261279,[(223, 31008338575600),(191, -4951274670368),(127, 686813250208)],[255,511]⟩] (List.replicate 79 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5527385737415,0,40428895233646,[(79, 3731694174186)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3961893978226,0,31781003482084,[(335, 10958442314323),(95, 4353643203217)],[351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1651343415465,0,13296598979996,[(335, 27132296253650),(111, 4353643203217)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,85851656276,0,772664906484,[(367, 12523934073512),(351, 31008338575600),(127, 4975592232248)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,3876042321950,0,34884380897550,[(351, 686813250208),(223, 4975592232248)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 34884380897550),(383, 772664906484),(255, 5597541261279)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(28, 234, 864244993971914),(27, 52, -1315889120925796),(26, 84, 204125599889618),(25, 19, -167320414338143),(24, 23, -560315642792487),(23, 7, -227843846645745),(22, 98, -451442187414506),(21, 29, -915662357623285),(20, 27, -101823637522725),(19, 13, -390117810152286),(18, 4, -67136613117832),(17, 42, -228359751369696),(16, 12, -181646359906552),(15, 16, -478839183598475),(14, 7, -253965705865047),(13, 2, -67512350501642),(12, 14, -72839140982937),(11, 5, -71907151549525),(10, 9, -257203027594382),(9, 4, -68853646243352),(8, 1, -18320611392023),(7, 5, -168808209598275),(6, 2, -62606857752754),(5, 3, -69302124391329),(4, 1, -23034254890145),(3, 2, -45642433081378),(2, 1, -22824256235925),(1, 1, -22824256235925),(0, 1, -22825776083543)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,29,[]⟩,⟨7,19,[]⟩,⟨11,7,[]⟩,⟨15,11,[]⟩]
def batchB005 : List Choice := [⟨21,23,[]⟩,⟨23,11,[]⟩,⟨31,6,[]⟩,⟨47,11,[]⟩,⟨63,16,[1,9]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,3,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09188

namespace NOTTKernel.R09188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09188

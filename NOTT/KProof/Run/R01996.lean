import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026404067248,[],[[36181290913400000,4,4,5],[39898767693320000,7,5,6],[20235469697420000000,1,7],[1969630307995000000000,5,6,7],[1658433552203000,13,3,5,6],[33005084060000000,1,0],[33005084060000000,1,1],[33005084060000000,1,2],[33005084060000000,1,3],[33005084060000000,1,4],[33005084060000000,1,5],[33005084060000000,1,6]]⟩
def wire : List Int := (([8,2,-15331199810804,31,0,0,0,2046650528582,0,0,1,1,0,2043350020176,0,1,0,3300508406,2,1,1,2069689999961,0,1,0,-23039471379,3,2,1,2066389491555,0,2,2,6601016812,1,-46078942758,5,2,1,5001363690783,0,1,1,-5916027341214,7,3,1,5050743141947] ++ ([0,2,5,-148138353492,3,-8953060951176,9,2,1,381615959567,0,1,1,3323468121218,11,3,1,404655430946,0,2,9,-69118414137,3,4985202181827,13,3,1,3339629630174,0,2,9,-8874041011821,5,4985202181827,15,4,1,3389009081338,0,3,13,-197517804656,11,-11937414601568,7,6646936242436,18,2] ++ [1,1678236602637,0,1,2,782906794648,19,3,1,1674936094231,0,2,18,9901525218,3,1174360191972,23,4,1,4659289744623,0,2,19,-11937414601568,7,1565813589296,27,4,1,13202033622,0,2,19,6646936242436,11,1565813589296,31,5,1,2997555684014,0,3,27,-14921768251960,23,8308670303045,15,1957266986620])) ++ (([39,4,1,2059788474744,0,1,7,11963818668812,47,5,1,398054414135,0,2,39,8308670303045,15,14954773336015,55,5,1,1668335077420,0,2,39,1957266986620,23,14954773336015,63,6,1,6601016811,0,3,55,9970404363654,47,2348720383944,31,17945728003218,69,3,1,5048679335719,0,1,5,-141946934808] ++ [71,4,1,5098058786883,0,2,69,-197517804656,7,-189262579744,77,4,1,3386945275110,0,2,69,6646936242436,13,-189262579744,79,5,1,3436324726274,0,3,77,-246897255820,71,8308670303045,15,-236578224680,87,5,1,4706605389559,0,2,71,1957266986620,23,-236578224680,95,6,1,3044871328950,0,3]) ++ ([87,9970404363654,79,2348720383944,31,-283893869616,103,5,1,2107104119680,0,2,71,14954773336015,39,-236578224680,111,6,1,445370059071,0,3,103,9970404363654,79,17945728003218,47,-283893869616,119,6,1,1715650722356,0,3,103,2348720383944,87,17945728003218,55,-283893869616,127,7,1,53916661747,0,4,119,11632138424263] ++ [111,2740173781268,95,20936682670421,63,-331209514552,239,7,1,391453397324,0,1,111,377416632229,255,8,1,0,0,2,239,3131627178592,127,431333293976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255],31,255,-15331199810804,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2046650528582,0,7947547335465,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2043350020176,0,7944246827059,[(0, 3300508406)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] [⟨2,2069689999961,0,9681700318617,[(0, -23039471379)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2066389491555,0,9675099301805,[(2, 6601016812),(1, -46078942758)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5001363690783,0,22191301876554,[(1, -5916027341214)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5050743141947,0,22721333135225,[(5, -148138353492),(3, -8953060951176)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,381615959567,0,4620778705841,[(1, 3323468121218)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,404655430946,0,4689897119978,[(9, -69118414137),(3, 4985202181827)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3339629630174,0,17206099694727,[(9, -8874041011821),(5, 4985202181827)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3389009081338,0,17403617499383,[(13, -197517804656),(11, -11937414601568),(7, 6646936242436)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1678236602637,0,9780921298336,[(2, 782906794648)],[18,19,23,27,31,55,63,87,95,119,127,255]⟩] [⟨11,1674936094231,0,9771019773118,[(18, 9901525218),(3, 1174360191972)],[19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4659289744623,0,25025301479093,[(19, -11937414601568),(7, 1565813589296)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,13202033622,0,3124083530682,[(19, 6646936242436),(11, 1565813589296)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2997555684014,0,18045851782642,[(27, -14921768251960),(23, 8308670303045),(15, 1957266986620)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2059788474744,0,10757514466413,[(7, 11963818668812)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,398054414135,0,2448844163368,[(39, 8308670303045),(15, 14954773336015)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1668335077420,0,10070528143078,[(39, 1957266986620),(23, 14954773336015)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6601016811,0,100123779424,[(55, 9970404363654),(47, 2348720383944),(31, 17945728003218)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5048679335719,0,27517274065078,[(5, -141946934808)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,5098058786883,0,28096684774913,[(69, -197517804656),(7, -189262579744)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3386945275110,0,20870337822642,[(69, 6646936242436),(13, -189262579744)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,3436324726274,0,21117235078462,[(77, -246897255820),(71, 8308670303045),(15, -236578224680)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4706605389559,0,30009199721457,[(71, 1957266986620),(23, -236578224680)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3044871328950,0,21368015964397,[(87, 9970404363654),(79, 2348720383944),(31, -283893869616)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2107104119680,0,13141911438898,[(71, 14954773336015),(39, -236578224680)],[103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,445370059071,0,3171507075244,[(103, 9970404363654),(79, 17945728003218),(47, -283893869616)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1715650722356,0,12063471718239,[(103, 2348720383944),(87, 17945728003218),(55, -283893869616)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,53916661747,0,431333293976,[(119, 11632138424263),(111, 2740173781268),(95, 20936682670421),(63, -331209514552)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨29,391453397324,0,3131627178592,[(111, 377416632229)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 3131627178592),(127, 431333293976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(30, 177, 443474501521091),(29, 33, -34764197203084),(28, 144, 312783007498095),(27, 26, -186273850805460),(26, 33, -47218946066641),(25, 7, -67189971265818),(24, 45, -746104313160936),(23, 10, -229830317469590),(22, 15, -270072510528936),(21, 3, -52254659150258),(20, 4, -92170982532291),(19, 1, -21385873578420),(18, 40, -29383555868415),(17, 9, -82596839963296),(16, 11, -45812382299959),(15, 3, -34128347403547),(14, 20, -375458457165790),(13, 6, -51120839335894),(12, 6, -144068933535699),(11, 3, -42934327088900),(10, 1, -14571332487535),(9, 8, -156248232493667),(8, 2, -37137196654786),(7, 3, -32824761742190),(6, 1, -12004431181180),(5, 3, -70019803409983),(4, 1, -21243926643612),(3, 2, -30721616510527),(2, 1, -15354239282183),(1, 1, -15327899302398),(0, 1, -15331199810804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,14,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,25,[22]⟩,⟨11,12,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,24,[1,5,6,7,8,9,10,11,12,14,15,16,17,18,19,20,21]⟩,⟨55,2,[]⟩,⟨63,9,[1,2,3,4,5,6]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R01996

namespace NOTTKernel.R01996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01996

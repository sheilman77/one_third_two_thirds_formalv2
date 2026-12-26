import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004455854320,[],[[922150396155800000,0,4,5],[21909278221300000,3,3,4,3],[5599602380190000000,1,7],[5569817900000000,1,0],[5569817900000000,1,1],[5569817900000000,1,2],[5569817900000000,1,3],[5569817900000000,1,4],[5569817900000000,1,5],[5569817900000000,1,6]]⟩
def wire : List Int := (([8,2,-8242590293970,22,0,0,0,563859110548,0,0,1,1,0,583677757504,0,1,0,-19818646956,2,1,1,563302128758,0,1,0,556981790,3,2,1,583120775714,0,2,2,-39637293912,1,1113963580,5,2,1,583120775714,0,1,1,1113963580,7,3,1,582563793924] ++ [0,2,5,1670945370,3,1670945370,9,2,1,343652364756,0,1,1,480050785496,11,3,1,343095382966,0,2,9,1670945370,3,720076178244,13,3,1,343095382966,0,2,9,1670945370,5,720076178244,15,4,1,342538401176,0,3,13,2227927160,11,2227927160,7,960101570992,23,4]) ++ ([1,801099594347,0,1,7,-874143201692,31,5,1,561074201599,0,2,23,1200126963740,15,-1092679002115,35,3,1,582563793924,0,1,3,9223174906928,39,4,1,582006812134,0,2,35,2227927160,7,9223731888718,43,4,1,342538401176,0,2,35,960101570992,11,9223731888718,47,5,1,341981419386] ++ ([0,3,43,2784908950,39,1200126963740,15,9224288870508,55,5,1,800542612557,0,2,39,-1092679002115,23,2784908950,63,6,1,560517219809,0,3,55,1440152356488,47,-1311214802538,31,3341890740,95,6,1,560517219809,0,1,31,3341890740,127,7,1,559960238019,0,2,95,3898872530,63,3898872530] ++ [191,7,1,556981790,0,1,63,3919721666133,255,8,1,0,0,2,191,4455854320,127,4479681904152])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255],22,255,-8242590293970,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,563859110548,0,3298971420148,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] [⟨1,583677757504,0,3318790067104,[(0, -19818646956)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,563302128758,0,3517507220570,[(0, 556981790)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,583120775714,0,3557144514482,[(2, -39637293912),(1, 1113963580)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,583120775714,0,3557144514482,[(1, 1113963580)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,582563793924,0,3794941980070,[(5, 1670945370),(3, 1670945370)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,343652364756,0,2838739281608,[(1, 480050785496)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,343095382966,0,2837068336238,[(9, 1670945370),(3, 720076178244)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,343095382966,0,2837068336238,[(9, 1670945370),(5, 720076178244)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,342538401176,0,2834840409078,[(13, 2227927160),(11, 2227927160),(7, 960101570992)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,801099594347,0,5127646374933,[(7, -874143201692)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,561074201599,0,3927519411193,[(23, 1200126963740),(15, -1092679002115)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,582563793924,0,3575849197857,[(3, 9223174906928)],[35,39,43,47,55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,582006812134,0,3813089681655,[(35, 2227927160),(7, 9223731888718)],[39,47,55,63,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,342538401176,0,2615747626865,[(35, 960101570992),(11, 9223731888718)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,341981419386,0,2612962717915,[(43, 2784908950),(39, 1200126963740),(15, 9224288870508)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,800542612557,0,5364329876941,[(39, -1092679002115),(23, 2784908950)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,560517219809,0,3924177520453,[(55, 1440152356488),(47, -1311214802538),(31, 3341890740)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,560517219809,0,4483580776682,[(31, 3341890740)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,559960238019,0,4479681904152,[(95, 3898872530),(63, 3898872530)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,556981790,0,4455854320,[(63, 3919721666133)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 4455854320),(127, 4479681904152)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 85, 68307221003699),(20, 37, 45299678119712),(19, 48, -192182055125149),(18, 11, -92639177479380),(17, 37, -99730023527209),(16, 8, -28096929587257),(15, 18, 33086731133208),(14, 5, 8611282601546),(13, 5, 4779788026218),(12, 2, 1903384230418),(11, 11, -92675938277520),(10, 3, -27421677329750),(9, 8, -60113209822070),(8, 2, -15321906009162),(7, 3, -22883500437010),(6, 1, -7782358155430),(5, 3, -24799247724674),(4, 1, -8261294977346),(3, 2, -16542965583438),(2, 1, -8242033312180),(1, 1, -8262408940926),(0, 1, -8242590293970)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [115]
def batchB000 : List Choice := [⟨2,120,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,79,[74]⟩]
def batchB002 : List Choice := [⟨5,79,[74]⟩]
def batchB003 : List Choice := [⟨7,33,[28]⟩]
def batchB004 : List Choice := [⟨9,72,[64]⟩]
def batchB005 : List Choice := [⟨11,27,[21]⟩,⟨13,27,[19]⟩,⟨15,11,[5]⟩,⟨23,12,[7]⟩,⟨31,6,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩]
def batchB017 : List Choice := [⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB017)))⟩
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1295422247737889325861147881853969396488393593469927054499582708672319418466325414776921380427224305011461409709604652754836753841314960010678886679640140109292022541047647430990440558227440350294865301246984858409829022998979827732762685335589762167308694087195600460741702043893665784834726874395348871164438547380755109519244918689741142799726846559102670672742782522480399795610158698824260152344240327044631719993856296672362813993325283943188144241704637485893984877623598198243759709966978609814398884676040891402389732155182027629004025866217451705568775976005073653781)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 10, 675678566466899676383716092165042649585190199011522815379525688020096109882653978323571232335883093041836892059505818534585094238290103758246622478354584883213045007762864754804170948218007328341960161242885476300756622730050670914444895583411531896870788877838200778686144679705544351799638296589565203811377725927445)] 2 194591),(Sparse.frame 126 [(9007199254740992, 10, 7329954461222492132630814407993056257071285008259138276234301244331200914484368533599593194013685309195903158639021481019660508244831036326033631733193463659109445752447110650521561605896094686204046056152359342661796898980014205866849913775331070479894895625910787789526634695735284181261405088667738575148599379693006085534365765181589155730411541)] 3 398522383),(Sparse.frame 127 [(2251799813685248, 17, 1295422247737889325861147881853969396488393593469927054499582708672319418466325414776921380427224305011461409709604652754836753841314960010678886679640140109292022541047647430990440558227440350294865301246984858409829022998979827732762685335589762167308694087195600460741702043893665784834726874395348871164438547380755109519244918689741142799726846559102670672742782522480399795610158698824260152344240327044631719993856296672362813993325283943188144241704637485893984877623598198243759709966978609814398884676040891402389732155182027629004025866217451705568775976005073653781)] 4 816173856783)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 120 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB017)))
end NOTTKernel.R05448

namespace NOTTKernel.R05448
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05448

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030212866953,[],[[92524407390900000,4,1,2],[184694932268600000,4,3,4],[36139033017030000,7,4,5],[909715344540000000000,5,5,7],[135209397858150000000,25,7,20,173],[37766083690000000,1,0],[37766083690000000,1,1],[37766083690000000,1,2],[37766083690000000,1,3],[37766083690000000,1,4],[37766083690000000,1,5],[37766083690000000,1,6],[37766083690000000,1,7]]⟩
def wire : List Int := (([8,1,-21286195342931,29,0,0,0,2801758592691,0,0,1,1,1,2865339752903,0,1,0,-63581160212,2,1,1,1805380141833,0,1,0,996378450858,3,2,1,2003419212737,0,2,2,-396078141808,1,1723841080332,5,2,1,5661858370734,0,1,1,-5593037235662,7,3,1,4799937830568] ++ ([0,2,5,2585761620498,3,-8389555853493,11,3,1,18235370991,0,1,3,5955551525238,15,4,1,2814753988822,0,2,11,-11186074471324,7,7940735366984,21,3,1,2858434207019,0,1,5,8410272491145,23,4,1,1996513666853,0,2,21,3447682160664,7,11213696654860,31,5,1,11329825107,0,2] ++ [23,9925919208730,15,14017120818575,37,3,1,7452554374988,0,1,5,-5372088012762,39,4,1,6590633834822,0,2,37,3447682160664,7,-7162784017016,47,5,1,4605449993076,0,2,39,9925919208730,15,-8953480021270,53,4,1,4649130211273,0,2,37,11213696654860,21,-7162784017016,55,5,1,3787209671107,0,3])) ++ ([53,4309602700830,39,14017120818575,23,-8953480021270,63,6,1,1802025829361,0,3,55,11911103050476,47,16820544982290,31,-10744176025524,79,5,1,2810977380453,0,1,15,18883041845,95,6,1,7553216738,0,2,79,16820544982290,31,22659650214,111,6,1,4601673384707,0,2,79,-10744176025524,47,22659650214,127,7] ++ ([1,1798249220992,0,3,111,19623969146005,95,-12534872029778,63,26436258583,165,4,1,5654305153996,0,1,37,7192996883968,167,5,1,4792384613830,0,2,165,4309602700830,39,8991246104960,175,6,1,2807200772084,0,2,167,11911103050476,47,10789495325952,181,5,1,2850880990281,0,2,165,14017120818575,53,8991246104960] ++ [183,6,1,1988960450115,0,3,181,5171523240996,167,16820544982290,55,10789495325952,191,7,1,3776608369,0,3,183,13896286892222,175,19623969146005,63,12587744546944,239,7,1,2803424163715,0,2,175,26436258583,111,12587744546944,255,8,1,0,0,3,239,22427393309720,191,30212866952,127,14385993767936])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255],29,255,-21286195342931,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2801758592691,0,11260679569911,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2865339752903,0,12384220341193,[(0, -63581160212)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩] [⟨2,1805380141833,0,10264301119053,[(0, 996378450858)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,2003419212737,0,10660379260861,[(2, -396078141808),(1, 1723841080332)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5661858370734,0,23657655248911,[(1, -5593037235662)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4799937830568,0,23013397251962,[(5, 2585761620498),(3, -8389555853493)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,18235370991,0,4704827735623,[(3, 5955551525238)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2814753988822,0,15890902206947,[(11, -11186074471324),(7, 7940735366984)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2858434207019,0,15247382757766,[(5, 8410272491145)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1996513666853,0,11799700597102,[(21, 3447682160664),(7, 11213696654860)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,11329825107,0,1873781388372,[(23, 9925919208730),(15, 14017120818575)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,7452554374988,0,39302965759990,[(5, -5372088012762)],[37,39,47,53,55,63,111,127,165,167,175,181,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,6590633834822,0,38546181282947,[(37, 3447682160664),(7, -7162784017016)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4605449993076,0,29438502396186,[(39, 9925919208730),(15, -8953480021270)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,4649130211273,0,28089269105130,[(37, 11213696654860),(21, -7162784017016)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3787209671107,0,24529060464372,[(53, 4309602700830),(39, 14017120818575),(23, -8953480021270)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1802025829361,0,12617957413896,[(55, 11911103050476),(47, 16820544982290),(31, -10744176025524)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2810977380453,0,18671666720448,[(15, 18883041845)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7553216738,0,1851121738158,[(79, 16820544982290),(31, 22659650214)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4601673384707,0,34009962913941,[(79, -10744176025524),(47, 22659650214)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1798249220992,0,14385993767936,[(111, 19623969146005),(95, -12534872029778),(63, 26436258583)],[127,255]⟩]) (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨21,5654305153996,0,33115143818745,[(37, 7192996883968)],[165,167,175,181,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,4792384613830,0,30747044741464,[(165, 4309602700830),(39, 8991246104960)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2807200772084,0,19654182012957,[(167, 11911103050476),(47, 10789495325952)],[175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,2850880990281,0,19098023000170,[(165, 14017120818575),(53, 8991246104960)],[181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1988960450115,0,13926499759174,[(181, 5171523240996),(167, 16820544982290),(55, 10789495325952)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3776608369,0,30212866952,[(183, 13896286892222),(175, 19623969146005),(63, 12587744546944)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,2803424163715,0,22427393309720,[(175, 26436258583),(111, 12587744546944)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 22427393309720),(191, 30212866952),(127, 14385993767936)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,165,167,175,181,183,191,239]⟩
def initial : Sparse.Cells := [(28, 144, 426273135123519),(27, 28, -435744479254431),(26, 60, 164807325417132),(25, 18, -161675549076234),(24, 3, -39918822200487),(23, 14, -205255864210180),(22, 5, -116650883670865),(21, 1, -25121904867599),(20, 56, -738185146732878),(19, 14, -407087146321629),(18, 14, -85498734563799),(17, 5, -108304249320672),(16, 28, -345586840714952),(15, 10, -212618091098840),(14, 2, -46796530361383),(13, 9, -245265953725263),(12, 4, -131803565923936),(11, 1, -32314901751567),(10, 9, -61501147006503),(9, 4, -62891763404401),(8, 1, -18532541247660),(7, 5, -108398664529897),(6, 2, -28400727406216),(5, 3, -81447994281985),(4, 1, -26942813738805),(3, 2, -40311830456692),(2, 1, -20289816892073),(1, 1, -21349776503143),(0, 1, -21286195342931)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩,⟨2,48,[]⟩]
def batchB002 : List Choice := [⟨3,36,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,20,[]⟩]
def batchB006 : List Choice := [⟨15,12,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R06870

namespace NOTTKernel.R06870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06870

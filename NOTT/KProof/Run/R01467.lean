import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,79],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1580040000000000,15811396148007666360,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,8,19,19,66,8,27,27,120],[[104362659187406928000000,0,5,6],[6813064955679166800000,7,4,5],[63465905502297144000000,4,5,6],[6360335735241272400000000,1,7],[1280614880251049112000000,23],[13745185011558000000000,1,0],[13745185011558000000000,1,1],[13745185011558000000000,1,2],[13745185011558000000000,1,3],[13745185011558000000000,1,4],[13745185011558000000000,1,5],[13745185011558000000000,1,6],[1,33,11,0,38418446407531473360000000000],[1,34,11,1,12806148802510491120000000000],[1,33,13,1,51224595210041964480000000000],[1,34,13,0,25612297605020982240000000000],[1,33,15,1,12806148802510491120000000000],[1,34,15,0,1600768600313811390000000000],[1,33,31,1,12806148802510491120000000000],[1,34,31,0,1164195345682771920000000000],[1,33,47,1,12806148802510491120000000000],[1,34,47,0,1164195345682771920000000000],[1,33,63,1,25612297605020982240000000000],[1,34,63,0,914724914465035080000000000],[1,33,79,1,12806148802510491120000000000],[1,34,79,0,1600768600313811390000000000],[1,33,95,1,25612297605020982240000000000],[1,34,95,0,1348015663422156960000000000],[1,33,111,1,25612297605020982240000000000],[1,34,111,0,1348015663422156960000000000],[1,33,127,1,76836892815062946720000000000],[1,34,127,0,1164195345682771920000000000],[1,33,207,1,12806148802510491120000000000],[1,34,207,0,1600768600313811390000000000],[1,33,223,1,38418446407531473360000000000],[1,34,223,0,1422905422501165680000000000],[1,33,239,1,38418446407531473360000000000],[1,34,239,0,1422905422501165680000000000],[1,33,255,1,153673785630125893440000000000],[1,34,255,0,1280614880251049112000000000]]⟩
def wire : List Int := (([8,5,-3729902401240,24,0,0,0,408632188443,0,0,1,1,0,407762262048,0,1,0,869926395,2,1,0,407762262048,0,1,0,869926395,3,2,0,406892335653,0,2,2,1739852790,1,1739852790,5,2,1,406892335653,0,1,1,1739852790,7,3,1,542437885246] ++ [0,2,5,-406636648779,3,-406636648779,9,2,1,406892335653,0,1,1,1739852790,11,3,1,406022409258,-8104952281278,2,9,2609779185,3,2609779185,13,3,1,406022409258,16209904562556,2,9,2609779185,5,2609779185,15,4,1,570809737038,1013119035159,3,13,-659149311120,11,-659149311120,7,-113487407168,23,4]) ++ ([1,3198534634,0,1,7,2156957402448,31,5,1,31570386426,736813843752,2,23,-141859258960,15,2696196753060,39,4,1,541849129796,0,1,7,2355021800,47,5,1,570220981588,736813843752,2,39,-141859258960,15,2943777250,55,5,1,2609779184,0,2,39,2696196753060,23,2943777250,63,6,1,30981630976] ++ ([578925162948,3,55,-170231110752,47,3235436103672,31,3532532700,79,5,1,942370809743,1013119035159,1,15,-1197298925793,95,6,1,403131459131,853152871713,2,79,3235436103672,31,-1568859998498,111,6,1,941782054293,853152871713,2,79,3532532700,47,-2229366436230,127,7,1,402542703681,736813843752,3,111,3774675454284,95,4121288150,63,-2600927508935] ++ [207,6,1,539828106062,1013119035159,1,79,2415256222086,223,7,1,588755450,900550253475,2,207,3774675454284,95,2817798925767,239,7,1,539239350612,900550253475,2,207,4121288150,111,2817798925767,255,8,1,0,810495228127,3,239,4313914804896,223,4710043600,127,3220341629448])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255],24,255,-3729902401240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,408632188443,0,2205057319865,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,407762262048,0,2204187393470,[(0, 869926395)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,407762262048,0,2204187393470,[(0, 869926395)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,406892335653,0,2202447540680,[(2, 1739852790),(1, 1739852790)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,406892335653,0,2202447540680,[(1, 1739852790)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,542437885246,0,2609084189459,[(5, -406636648779),(3, -406636648779)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,406892335653,0,2662603874338,[(1, 1739852790)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,406022409258,-8104952281278,2659994095153,[(9, 2609779185),(3, 2609779185)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,406022409258,16209904562556,2659994095153,[(9, 2609779185),(5, 2609779185)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,570809737038,1013119035159,3319143406273,[(13, -659149311120),(11, -659149311120),(7, -113487407168)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3198534634,0,452126787011,[(7, 2156957402448)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,31570386426,736813843752,622946653213,[(23, -141859258960),(15, 2696196753060)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,541849129796,0,3145379762821,[(7, 2355021800)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,570220981588,736813843752,3854850224185,[(39, -141859258960),(15, 2943777250)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2609779184,0,449183009761,[(39, 2696196753060),(23, 2943777250)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,30981630976,578925162948,619414120513,[(55, -170231110752),(47, 3235436103672),(31, 3532532700)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,942370809743,1013119035159,6057945073039,[(15, -1197298925793)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,403131459131,853152871713,2822508969367,[(79, 3235436103672),(31, -1568859998498)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,941782054293,853152871713,6995017083732,[(79, 3532532700),(47, -2229366436230)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,402542703681,736813843752,3220341629448,[(111, 3774675454284),(95, 4121288150),(63, -2600927508935)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,539828106062,1013119035159,3779385497884,[(79, 2415256222086)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,588755450,900550253475,4710043600,[(207, 3774675454284),(95, 2817798925767)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,539239350612,900550253475,4313914804896,[(207, 4121288150),(111, 2817798925767)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,810495228127,0,[(239, 4313914804896),(223, 4710043600),(127, 3220341629448)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 120, 127810127472290),(22, 27, -63224479552182),(21, 27, 28070584108142),(20, 8, -16812800152340),(19, 66, -166181395536588),(18, 19, -99982829294621),(17, 19, -38852198963369),(16, 8, -36134849929028),(15, 28, -26317535134658),(14, 6, -10228216761330),(13, 11, -39353208828666),(12, 3, -12394722747102),(11, 11, -11343377880242),(10, 3, -5930915605158),(9, 8, -26556458522684),(8, 2, 24970443439372),(7, 3, -35488905372444),(6, 1, -3727292622055),(5, 3, -12401787812502),(4, 1, -3727292622055),(3, 2, -7454585244110),(2, 1, -3729032474845),(1, 1, -3729032474845),(0, 1, -3729902401240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,48,[]⟩,⟨7,38,[]⟩]
def batchB002 : List Choice := [⟨9,33,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,40]
def batchB003 : List Choice := [⟨11,99,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 497151292768663047403275541052944347272417553131811011784283142553780969381526161953317780111902017834276889652267960823578557859897310867944242785168399610222530893135296266537868877692447470320863735606108179710091076313987091234047262974483478957571182334533090718031881178904777713565136948350332341418021346850567197206730681685438308689800992467970549560971750212884276956639344144931041734013773855102461665297663461133873650917040151)] 5 1108711577778187)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 6, 377754723259000513934141351815266971990650641032265098337678282859065865063478520714955849256929777929295722691516848005676078496920961612734998229801327137807399867802292986587035489302299854462999)] 1 63),(Sparse.frame 127 [(2251799813685248, 13, 497151292768663047403275541052944347272417553131811011784283142553780969381526161953317780111902017834276889652267960823578557859897310867944242785168399610222530893135296266537868877692447470320863735606108179710091076313987091234047262974483478957571182334533090718031881178904777713565136948350332341418021346850567197206730681685438308689800992467970549560971750212884276956639344144931041734013773855102461665297663461133873650917040151)] 2 129071)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R01467

namespace NOTTKernel.R01467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,79],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01467

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30272727272724,[],[[136500104223780000,7,5,6],[94305240685980000000,1,8],[4249789384083000000000,5,6,8],[89999305174700000,17],[303030303030000000,1,0],[303030303030000000,1,1],[303030303030000000,1,2],[303030303030000000,1,3],[303030303030000000,1,4],[303030303030000000,1,5],[303030303030000000,1,6],[303030303030000000,1,7]]⟩
def wire : List Int := (([9,7,-34531021611316,31,0,0,0,4124309155420,0,0,1,1,0,4114208145319,0,1,0,10101010101,2,1,0,4114208145319,0,1,0,10101010101,3,2,1,4104107135218,0,2,2,20202020202,1,20202020202,5,2,1,5751613908327,0,1,1,-3274811526016,7,3,1,5741512898226] ++ ([0,2,5,30303030303,3,-4912217289024,11,3,1,4094006125117,0,1,3,30303030303,15,4,1,5731411888125,0,2,11,-6549623052032,7,40404040404,21,3,1,5741512898226,0,1,5,30303030303,23,4,1,5731411888125,0,2,21,40404040404,7,40404040404,31,5,1,5721310878024,0,2] ++ [23,50505050505,15,50505050505,47,5,1,40404040404,0,1,15,28455039238605,63,6,1,30303030303,0,2,47,60606060606,31,34146047086326,69,3,1,7458323449630,0,1,5,-5120128623909,71,4,1,7448222439529,0,2,69,40404040404,7,-6826838165212,79,5,1,7438121429428,0,2,71,50505050505])) ++ (([15,-8533547706515,85,4,1,7448222439529,0,2,69,40404040404,21,-6826838165212,87,5,1,7438121429428,0,3,85,50505050505,71,50505050505,23,-8533547706515,95,6,1,7428020419327,0,3,87,60606060606,79,60606060606,31,-10240257247818,111,6,1,1747113581707,0,2,79,34146047086326,47,-10240257247818,127,7] ++ [1,1737012571606,0,3,111,70707070707,95,39837054934047,63,-11946966789121,149,4,1,5731411888125,0,1,21,40404040404,151,5,1,5721310878024,0,2,149,50505050505,23,50505050505,159,6,1,5711209867923,0,2,151,60606060606,31,60606060606,191,7,1,20202020202,0,2,159,39837054934047,63,70707070707]) ++ ([213,5,1,7438121429428,0,2,149,-8533547706515,85,50505050505,215,6,1,7428020419327,0,3,213,60606060606,151,-10240257247818,87,60606060606,223,7,1,7417919409226,0,3,215,70707070707,159,-11946966789121,95,70707070707,255,8,1,1726911561505,0,3,223,45528062781768,191,-13653676330424,127,80808080808,479,8] ++ [1,5691007847721,0,1,223,13815292492040,511,9,1,0,0,2,479,51219070629489,255,15542204053545])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,479,511],31,511,-34531021611316,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4124309155420,0,23985863101613,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,479,511]⟩] (HAppend.hAppend [⟨1,4114208145319,0,23975762091512,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,479,511]⟩] [⟨2,4114208145319,0,23975762091512,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4104107135218,0,23955560071310,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5751613908327,0,30545587163746,[(1, -3274811526016)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5741512898226,0,30515284133443,[(5, 30303030303),(3, -4912217289024)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4094006125117,0,23925257041007,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5731411888125,0,30474880093039,[(11, -6549623052032),(7, 40404040404)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5741512898226,0,36196190971063,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5731411888125,0,36155786930659,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5721310878024,0,36105281880154,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,2019840854434,[(15, 28455039238605)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,1959234793828,[(47, 60606060606),(31, 34146047086326)],[63,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7458323449630,0,49930675382295,[(5, -5120128623909)],[69,71,79,85,87,95,111,127,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7448222439529,0,49890271341891,[(69, 40404040404),(7, -6826838165212)],[71,79,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,7438121429428,0,49839766291386,[(71, 50505050505),(15, -8533547706515)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7448222439529,0,55571178179511,[(69, 40404040404),(21, -6826838165212)],[85,87,95,127,213,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7438121429428,0,55520673129006,[(85, 50505050505),(71, 50505050505),(23, -8533547706515)],[87,95,127,215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7428020419327,0,55460067068400,[(87, 60606060606),(79, 60606060606),(31, -10240257247818)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1747113581707,0,15693719205060,[(79, 34146047086326),(47, -10240257247818)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1737012571606,0,15623012134353,[(111, 70707070707),(95, 39837054934047),(63, -11946966789121)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5731411888125,0,41836693768279,[(21, 40404040404)],[149,151,159,191,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,5721310878024,0,41786188717774,[(149, 50505050505),(23, 50505050505)],[151,159,191,215,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5711209867923,0,41725582657168,[(151, 60606060606),(31, 60606060606)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,20202020202,0,1888527723121,[(159, 39837054934047),(63, 70707070707)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,7438121429428,0,61201579966626,[(149, -8533547706515),(85, 50505050505)],[213,215,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,7428020419327,0,61140973906020,[(213, 60606060606),(151, -10240257247818),(87, 60606060606)],[215,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,7417919409226,0,61070266835313,[(215, 70707070707),(159, -11946966789121),(95, 70707070707)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1726911561505,0,15542204053545,[(223, 45528062781768),(191, -13653676330424),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨29,5691007847721,0,51219070629489,[(223, 13815292492040)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 51219070629489),(255, 15542204053545)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,479]⟩
def initial : Sparse.Cells := [(30, 204, 2000749687870416),(29, 60, -2028930862138356),(28, 144, -1281541071471048),(27, 60, -2857848411660756),(26, 18, -831147577974024),(25, 3, -133625286634905),(24, 28, -85229444787644),(23, 14, -543069862966872),(22, 5, -191667613576313),(21, 1, -37725025056524),(20, 56, -692369297202104),(19, 14, -221044988485608),(18, 28, -1319625960924688),(17, 10, -455441270311594),(16, 2, -87467723972876),(15, 9, -420923156295203),(14, 4, -179947272043374),(13, 1, -42915860751140),(12, 14, -100868249887328),(11, 5, -56234969728249),(10, 9, -352250734239043),(9, 4, -154195113772314),(8, 1, -37765429096928),(7, 5, -198510165921274),(6, 2, -68940831101420),(5, 3, -116591300837002),(4, 1, -37795732127231),(3, 2, -69001437162026),(2, 1, -34520920601215),(1, 1, -34520920601215),(0, 1, -34531021611316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩]
def batchB006 : List Choice := [⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R09014

namespace NOTTKernel.R09014
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09014

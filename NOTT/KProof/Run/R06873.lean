import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,53],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019579071769,[],[[224680385887700000,4,3,4],[38765980705620000,7,4,5],[1629794211685000000000,5,5,7],[112340192943850000000,25,7,20,173],[24473839710000000,1,0],[24473839710000000,1,1],[24473839710000000,1,2],[24473839710000000,1,3],[24473839710000000,1,4],[24473839710000000,1,5],[24473839710000000,1,6],[24473839710000000,1,7]]⟩
def wire : List Int := (([8,1,-17384316081942,25,0,0,0,2266382930642,0,0,1,1,1,2263935546671,0,1,0,2447383971,2,1,1,2263935546671,0,1,0,2447383971,3,2,1,2425055483627,0,2,2,-322239873912,1,-322239873912,5,2,1,5018378145751,0,1,1,-5508885198160,7,3,1,5179498082707] ++ [0,2,5,-483359810868,3,-8263327797240,11,3,1,12236919853,0,1,3,7238455691322,15,4,1,2766679518933,0,2,11,-11017770396320,7,9651274255096,21,3,1,2259040778731,0,1,5,8278012101060,23,4,1,2420160715687,0,2,21,-644479747824,7,11037349468080,31,5,1,7342151913,0,2]) ++ ([23,12064092818870,15,13796686835100,37,3,1,5632940408972,0,1,5,-1843686789663,39,4,1,5794060345928,0,2,37,-644479747824,7,-2458249052884,47,5,1,3381241782154,0,2,39,12064092818870,15,-3072811316105,53,4,1,2873603041952,0,2,37,11037349468080,21,-2458249052884,55,5,1,3034722978908,0,3] ++ ([53,-805599684780,39,13796686835100,23,-3072811316105,63,6,1,621904415134,0,3,55,14476911382644,47,16556024202120,31,-3687373579326,79,5,1,2764232134962,0,1,15,12236919855,95,6,1,4894767942,0,2,79,16556024202120,31,14684303826,111,6,1,3378794398183,0,2,79,-3687373579326,47,14684303826,127,7] ++ [1,619457031163,0,3,111,19315361569140,95,-4301935842547,63,17131687797,181,5,1,2254146010789,0,1,53,3097285155815,183,6,1,2415265947745,0,2,181,-966719621736,55,3716742186978,191,7,1,2447383971,0,2,183,16889729946418,63,4336199218141,255,8,1,0,0,2,191,19579071768,127,4955656249304])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255],25,255,-17384316081942,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2266382930642,0,10365984350744,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩] [⟨1,2263935546671,0,10363536966773,[(0, 2447383971)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩]) (HAppend.hAppend [⟨2,2263935546671,0,10363536966773,[(0, 2447383971)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,2425055483627,0,10685776840685,[(2, -322239873912),(1, -322239873912)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5018378145751,0,20366029882689,[(1, -5508885198160)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5179498082707,0,23769846997533,[(5, -483359810868),(3, -8263327797240)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,12236919853,0,3447321149363,[(3, 7238455691322)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2766679518933,0,14465091545683,[(11, -11017770396320),(7, 9651274255096)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2259040778731,0,12088017781629,[(5, 8278012101060)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2420160715687,0,12732497529453,[(21, -644479747824),(7, 11037349468080)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,7342151913,0,668404710583,[(23, 12064092818870),(15, 13796686835100)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5632940408972,0,29064439455853,[(5, -1843686789663)],[37,39,47,53,55,63,111,127,181,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,5794060345928,0,32629376507653,[(37, -644479747824),(7, -2458249052884)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3381241782154,0,20911802492029,[(39, 12064092818870),(15, -3072811316105)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2873603041952,0,18027089987773,[(37, 11037349468080),(21, -2458249052884)],[53,55,63,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3034722978908,0,18832689672553,[(53, -805599684780),(39, 13796686835100),(23, -3072811316105)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,621904415134,0,4355778289909,[(55, 14476911382644),(47, 16556024202120),(31, -3687373579326)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,2764232134962,0,17209744608877,[(15, 12236919855)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4894767942,0,653720406757,[(79, 16556024202120),(31, 14684303826)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3378794398183,0,24271017818444,[(79, -3687373579326),(47, 14684303826)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,619457031163,0,4955656249304,[(111, 19315361569140),(95, -4301935842547),(63, 17131687797)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨21,2254146010789,0,15942589396450,[(53, 3097285155815)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,2415265947745,0,16909309018186,[(181, -966719621736),(55, 3716742186978)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,2447383971,0,19579071768,[(183, 16889729946418),(63, 4336199218141)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 19579071768),(127, 4955656249304)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191]⟩
def initial : Sparse.Cells := [(24, 96, 183890306005971),(23, 40, 91307877864573),(22, 12, -144340122108395),(21, 2, -24573511754039),(20, 56, -185717484690346),(19, 14, -272057884372919),(18, 14, -35884910256049),(17, 5, -89260825634444),(16, 28, -88442337491996),(15, 10, -155000592980664),(14, 2, -30768082065669),(13, 9, -164492349576279),(12, 4, -108062654037515),(11, 1, -24734440685794),(10, 9, -29536364366639),(9, 4, -57454159583900),(8, 1, -14612741795071),(7, 5, -89322010233719),(6, 2, -20931305761122),(5, 3, -75308986445245),(4, 1, -22890753896131),(3, 2, -35408217143766),(2, 1, -17381868697971),(1, 1, -17381868697971),(0, 1, -17384316081942)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,19,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩]
def batchB009 : List Choice := [⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R06873

namespace NOTTKernel.R06873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,53],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06873

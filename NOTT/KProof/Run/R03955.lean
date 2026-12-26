import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038401629656,[],[[129565731058000000,4,3,4],[43521713447100000,7,4,5],[26216988209010000000,1,7],[1735272727516000000000,5,5,7],[48002037070000000,1,0],[48002037070000000,1,1],[48002037070000000,1,2],[48002037070000000,1,3],[48002037070000000,1,4],[48002037070000000,1,5],[48002037070000000,1,6]]⟩
def wire : List Int := (([8,2,-22765397605184,29,0,0,0,2655300246847,0,0,1,1,0,2744823895351,0,1,0,-89523648504,2,1,1,5467504958384,0,1,0,-2812204711537,3,2,1,5557028606888,0,2,2,-179047297008,1,-5624409423074,5,2,1,2740023691644,0,1,1,9600407414,7,3,1,5646552255392] ++ ([0,2,5,-8719585691244,3,-268570945512,9,2,1,1350042528854,0,1,1,2789562732994,11,3,1,4162247240391,0,2,9,-8436614134611,3,4184344099491,13,3,1,1345242325147,0,2,9,14400611121,5,4184344099491,15,4,1,4251770888895,0,3,13,-11626114254992,11,-358094594016,7,5579125465988,23,4] ++ [1,1409181977618,0,1,7,16949481111096,31,5,1,14400611121,0,2,23,6973906832485,15,21186851388870,34,2,1,6344330644355,0,1,2,-1753651371942,35,3,1,6433854292859,0,2,34,-268570945512,3,-2630477057913,39,4,1,6523377941363,0,2,35,-358094594016,7,-3507302743884,43,4,1,5039072926362])) ++ ([0,2,35,5579125465988,11,-3507302743884,47,5,1,5128596574866,0,3,43,-447618242520,39,6973906832485,15,-4384128429855,55,5,1,2286007663589,0,2,39,21186851388870,23,-4384128429855,63,6,1,891226297092,0,3,55,8368688198982,47,25424221666644,31,-5260954115826,87,5,1,1404381773911,0,1,23,24001018535] ++ ([95,6,1,9600407414,0,2,87,8368688198982,31,28801222242,119,6,1,2281207459882,0,2,87,-5260954115826,55,28801222242,127,7,1,886426093385,0,3,119,9763469565479,95,-6137779801797,63,33601425949,167,5,1,5636951847978,0,1,39,4432130466925,175,6,1,4242170481481,0,2,167,8368688198982] ++ [47,5318556560310,183,6,1,1399581570204,0,2,167,25424221666644,55,5318556560310,191,7,1,4800203707,0,3,183,9763469565479,175,29661591944418,63,6204982653695,247,7,1,1394781366497,0,2,183,33601425949,119,6204982653695,255,8,1,0,0,3,247,11158250931976,191,38401629656,127,7091408747080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255],29,255,-22765397605184,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2655300246847,0,13257606997014,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2744823895351,0,13347130645518,[(0, -89523648504)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] [⟨2,5467504958384,0,24458199868586,[(0, -2812204711537)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,5557028606888,0,24637247165594,[(2, -179047297008),(1, -5624409423074)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2740023691644,0,14727511400894,[(1, 9600407414)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5646552255392,0,24905818111106,[(5, -8719585691244),(3, -268570945512)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1350042528854,0,10557567912524,[(1, 2789562732994)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4162247240391,0,21811186962379,[(9, -8436614134611),(3, 4184344099491)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1345242325147,0,10543167301403,[(9, 14400611121),(5, 4184344099491)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4251770888895,0,22169281556395,[(13, -11626114254992),(11, -358094594016),(7, 5579125465988)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1409181977618,0,7956337000010,[(7, 16949481111096)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,14400611121,0,982430167525,[(23, 6973906832485),(15, 21186851388870)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6344330644355,0,35172258331675,[(2, -1753651371942)],[34,35,39,43,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6433854292859,0,35440829277187,[(34, -268570945512),(3, -2630477057913)],[35,39,43,47,55,63,119,127,167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6523377941363,0,35798923871203,[(35, -358094594016),(7, -3507302743884)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5039072926362,0,31219987707475,[(35, 5579125465988),(11, -3507302743884)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5128596574866,0,31667605949995,[(43, -447618242520),(39, 6973906832485),(15, -4384128429855)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2286007663589,0,14612072482333,[(39, 21186851388870),(23, -4384128429855)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,891226297092,0,6243384283351,[(55, 8368688198982),(47, 25424221666644),(31, -5260954115826)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,1404381773911,0,9322317144265,[(23, 24001018535)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,9600407414,0,953628945283,[(87, 8368688198982),(31, 28801222242)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2281207459882,0,16854878312559,[(87, -5260954115826),(55, 28801222242)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,886426093385,0,7091408747080,[(119, 9763469565479),(95, -6137779801797),(63, 33601425949)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5636951847978,0,35226092861779,[(39, 4432130466925)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4242170481481,0,29699993574074,[(167, 8368688198982),(47, 5318556560310)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1399581570204,0,9801871195135,[(167, 25424221666644),(55, 5318556560310)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4800203707,0,38401629656,[(183, 9763469565479),(175, 29661591944418),(63, 6204982653695)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,1394781366497,0,11158250931976,[(183, 33601425949),(119, 6204982653695)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 11158250931976),(191, 38401629656),(127, 7091408747080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(28, 174, 642719160114660),(27, 27, -147106962603516),(26, 81, 380308584890570),(25, 15, -64577700044336),(24, 26, -545060131881123),(23, 6, -158438196971675),(22, 66, -362898746645162),(21, 12, -157493075792755),(20, 14, -62076122082133),(19, 3, -35417582330140),(18, 40, -175906323368824),(17, 9, -106551842115315),(16, 20, -543205195309540),(15, 6, -155250555620994),(14, 6, -185030979773225),(13, 3, -87096759040492),(12, 1, -27331253688663),(11, 11, -52081417793601),(10, 3, -35489585385745),(9, 8, -207008364016271),(8, 2, -38711934656356),(7, 3, -74369264746814),(6, 1, -20065358520694),(5, 3, -86338028719033),(4, 1, -22845320846274),(3, 2, -54235980290491),(2, 1, -25577602316721),(1, 1, -22854921253688),(0, 1, -22765397605184)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,18,[]⟩,⟨7,8,[]⟩,⟨9,25,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,5,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R03955

namespace NOTTKernel.R03955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03955

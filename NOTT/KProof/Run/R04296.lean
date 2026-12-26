import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018766112887,[],[[45702589844560000,7,4,5],[8618277951980000000,1,6],[31346091273880000000,1,7],[1437995621179000000000,5,5,7],[23457641110000000,1,0],[23457641110000000,1,1],[23457641110000000,1,2],[23457641110000000,1,3],[23457641110000000,1,4],[23457641110000000,1,5]]⟩
def wire : List Int := (([8,2,-35090642511031,26,0,0,0,4010511507251,0,0,1,1,0,4008165743140,0,1,0,2345764111,2,1,1,4008165743140,0,1,0,2345764111,3,2,1,6579753470795,0,2,2,-5143175455310,1,-5143175455310,5,2,1,4005819979029,0,1,1,4691528222,7,3,1,6577407706684] ++ ([0,2,5,-7714763182965,3,7037292333,9,2,1,4005819979029,0,1,1,4691528222,11,3,1,6577407706684,0,2,9,-7714763182965,3,7037292333,13,3,1,4003474214918,0,2,9,7037292333,5,7037292333,15,4,1,6575061942573,0,3,13,-10286350910620,11,9383056444,7,9383056444,23,4] ++ [1,868865087531,0,1,7,22834170476612,31,5,1,866519323420,0,2,23,11728820555,15,28542713095765,35,3,1,8271675448782,0,1,3,-5075765933961,39,4,1,8269329684671,0,2,35,9383056444,7,-6767687911948,43,4,1,8269329684671,0,2,35,9383056444,11,-6767687911948,47,5,1,8266983920560])) ++ ([0,3,43,11728820555,39,11728820555,15,-8459609889935,55,5,1,2560787065518,0,2,39,28542713095765,23,-8459609889935,63,6,1,2558441301407,0,3,55,14074584666,47,34251255714918,31,-10151531867922,75,4,1,5715579911486,0,1,11,3447311180792,79,5,1,5713234147375,0,2,75,11728820555,15,4309138975990] ++ ([95,6,1,4691528222,0,2,79,34251255714918,31,5170966771188,107,5,1,7407501889473,0,2,75,-8459609889935,43,4309138975990,111,6,1,7405156125362,0,3,107,14074584666,79,-10151531867922,47,5170966771188,127,7,1,1696613506209,0,3,111,39959798334071,95,-11843453845909,63,6032794566386,191,7,1,861827795198] ++ [0,1,63,11876294543463,255,8,1,0,0,2,191,6894622361584,127,13572908049672])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255],26,255,-35090642511031,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4010511507251,0,22038594381486,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend [⟨1,4008165743140,0,22036248617375,[(0, 2345764111)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] [⟨2,4008165743140,0,24610182109141,[(0, 2345764111)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,6579753470795,0,29753357564451,[(2, -5143175455310),(1, -5143175455310)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4005819979029,0,22031557089153,[(1, 4691528222)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6577407706684,0,29746320272118,[(5, -7714763182965),(3, 7037292333)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4005819979029,0,25163820452429,[(1, 4691528222)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6577407706684,0,35452517127160,[(9, -7714763182965),(3, 7037292333)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4003474214918,0,25156783160096,[(9, 7037292333),(5, 7037292333)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6575061942573,0,35443134070716,[(13, -10286350910620),(11, 9383056444),(7, 9383056444)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,868865087531,0,6912149795506,[(7, 22834170476612)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,866519323420,0,6900420974951,[(23, 11728820555),(15, 28542713095765)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,8271675448782,0,47337087641922,[(3, -5075765933961)],[35,39,43,47,55,63,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,8269329684671,0,47327704585478,[(35, 9383056444),(7, -6767687911948)],[39,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,8269329684671,0,53033901440520,[(35, 9383056444),(11, -6767687911948)],[43,47,63,107,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,8266983920560,0,53022172619965,[(43, 11728820555),(39, 11728820555),(15, -8459609889935)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2560787065518,0,18784991489713,[(39, 28542713095765),(23, -8459609889935)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2558441301407,0,18770916905047,[(55, 14074584666),(47, 34251255714918),(31, -10151531867922)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,5715579911486,0,35992438739236,[(11, 3447311180792)],[75,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5713234147375,0,35980709918681,[(75, 11728820555),(15, 4309138975990)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4691528222,0,1729454203763,[(79, 34251255714918),(31, 5170966771188)],[95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,7407501889473,0,53546780968409,[(75, -8459609889935),(43, 4309138975990)],[107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7405156125362,0,53532706383743,[(107, 14074584666),(79, -10151531867922),(47, 5170966771188)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1696613506209,0,13572908049672,[(111, 39959798334071),(95, -11843453845909),(63, 6032794566386)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,861827795198,0,6894622361584,[(63, 11876294543463)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 6894622361584),(127, 13572908049672)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191]⟩
def initial : Sparse.Cells := [(25, 133, 229036395354975),(24, 37, -263712238260351),(23, 96, -1065351566531794),(22, 37, -1657937956687617),(21, 8, -350884451585731),(20, 22, -145448426182606),(19, 11, -415561022187716),(18, 3, -112905304679081),(17, 37, -703135136368482),(16, 8, -171556003099396),(15, 18, -873015630925740),(14, 5, -234146012116795),(13, 5, -234146012116795),(12, 2, -90614476272382),(11, 11, -163531851342056),(10, 3, -54744726791621),(9, 8, -337164015778220),(8, 2, -70153135852730),(7, 3, -123247238221457),(6, 1, -35083605218698),(5, 3, -123247238221457),(4, 1, -35083605218698),(3, 2, -80462944404460),(2, 1, -35088296746920),(1, 1, -35088296746920),(0, 1, -35090642511031)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,19,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04296

namespace NOTTKernel.R04296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04296

import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001582864470,[],[[605519788427200000,0,1,2],[330827049730800000,0,5,6],[15913290460500000,2,1,2],[3182658092100000000,32,8,100,997,9970,3],[1758738300000000,1,0],[1758738300000000,1,1],[1758738300000000,1,2],[1758738300000000,1,3],[1758738300000000,1,4],[1758738300000000,1,5],[1758738300000000,1,6],[1758738300000000,1,7],[1758738300000000,1,8]]⟩
def wire : List Int := (([9,7,-6096231174697,19,0,0,0,319848673680,0,0,1,1,0,319672799850,0,1,0,175873830,2,1,0,1406990640,0,1,0,318441683040,3,2,1,1231116810,0,2,2,351747660,1,636883366080,5,2,1,637762735230,0,1,1,5419018013512,7,3,1,319321052190] ++ [0,2,5,955325049120,3,-954269806140,15,4,1,319145178360,0,1,7,703495320,21,3,1,637586861400,0,1,5,527621490,23,4,1,319145178360,0,2,21,1273766732160,7,703495320,31,5,1,318969304530,0,2,23,879369150,15,879369150,47,5,1,318969304530,0,1]) ++ ([15,879369150,63,6,1,318793430700,0,2,47,1055242980,31,1055242980,79,5,1,318969304530,0,1,15,3309149866458,95,6,1,318793430700,0,2,79,1055242980,31,3309325740288,111,6,1,318793430700,0,2,79,1055242980,47,1055242980,127,7,1,318617556870,0,3,111,1231116810] ++ [95,1231116810,63,1231116810,191,7,1,318617556870,0,1,63,1231116810,255,8,1,318441683040,0,2,191,1406990640,127,1406990640,511,9,1,0,0,1,255,2865975147360]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,511],19,511,-6096231174697,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,319848673680,0,2235774986820,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,511]⟩] [⟨1,319672799850,0,2553864922200,[(0, 175873830)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,1406990640,0,1917333303780,[(0, 318441683040)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,511]⟩] [⟨3,1231116810,0,1916981556120,[(2, 351747660),(1, 636883366080)],[3,7,15,23,31,47,63,79,95,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,637762735230,0,3826576411380,[(1, 5419018013512)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,319321052190,0,2871251362260,[(5, 955325049120),(3, -954269806140)],[7,15,23,31,47,63,79,95,111,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,319145178360,0,2870547866940,[(7, 703495320)],[15,31,47,63,79,95,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,637586861400,0,4144314599100,[(5, 527621490)],[21,23,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,319145178360,0,2870547866940,[(21, 1273766732160),(7, 703495320)],[23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,318969304530,0,2869668497790,[(23, 879369150),(15, 879369150)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,318969304530,0,2869668497790,[(15, 879369150)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,318793430700,0,2868613254810,[(47, 1055242980),(31, 1055242980)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,318969304530,0,2869668497790,[(15, 3309149866458)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,318793430700,0,2868613254810,[(79, 1055242980),(31, 3309325740288)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,318793430700,0,2868613254810,[(79, 1055242980),(47, 1055242980)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,318617556870,0,2867382138000,[(111, 1231116810),(95, 1231116810),(63, 1231116810)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,318617556870,0,2867382138000,[(63, 1231116810)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,318441683040,0,2865975147360,[(191, 1406990640),(127, 1406990640)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 2865975147360)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255]⟩
def initial : Sparse.Cells := [(18, 36, 6626749397000),(17, 36, -96548355907960),(16, 10, -37965338774322),(15, 26, -58633668796678),(14, 6, -15793082921974),(13, 10, -4894944969342),(12, 3, -2937301443965),(11, 10, -37977649942422),(10, 3, -12862112935889),(9, 7, -25126089436333),(8, 4, -12267493977044),(7, 1, -676509665865),(6, 3, -12864751043339),(5, 3, -12866861529299),(4, 1, -677037287355),(3, 2, -11236609678784),(2, 1, -5777789491657),(1, 1, -6096055300867),(0, 1, -6096231174697)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,158,[]⟩]
def batchB001 : List Choice := [⟨5,9,[]⟩,⟨7,31,[]⟩,⟨15,16,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 1692362824558797097097540123611842683188810396109195427633548579737011684977240430366767983749910796534791489265191091867978991121016885388966808976201253266520374857928368915638279016735376193125038395211227858402713100859247158924871327658244108620766033133671608661030635897758889023284047738600577970210082869977121259735521875209283713524234905506168751002613550990496616116399789107901720189956920121755600132770050812812075170996781126792008227691886053470434780835858)] 8 28867754216704861643225091)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 5, 1418117153343071553366945415006789243187597104674135654293086939936258731211515038194980384970618012439948227954929044865898049232679234326853696735974115243199033653579794)] 1 191),(Sparse.frame 126 [(4503599627370496, 14, 49784310556944054299122183040094128323786200369250091268085431387327820271384207419057011159605991704015653992546479150233009877765119450962725268618554232473419514003746226403126538408079858817831834470501780150875949724189165813569617352649943512502541215295303584716878194521398693037343113656166143041405704108529157076242456766520925391237462501469924111462232125564395916710640991482309337543657088821419642812098040608190068985384075231800077281245139733465020021199061010)] 1 191),(Sparse.frame 127 [(2251799813685248, 14, 1692362824558797097097540123611842683188810396109195427633548579737011684977240430366767983749910796534791489265191091867978991121016885388966808976201253266520374857928368915638279016735376193125038395211227858402713100859247158924871327658244108620766033133671608661030635897758889023284047738600577970210082869977121259735521875209283713524234905506168751002613550990496616116399789107901720189956920121755600132770050812812075170996781126792008227691886053470434780835858)] 7 14095583113625420724231)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 158 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 62 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10116

namespace NOTTKernel.R10116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10116

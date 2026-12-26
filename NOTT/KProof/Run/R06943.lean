import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003071607537,[],[[417127536818000000,0,3,4],[535233239415100000,0,4,5],[23819611883500000000,25,7,20,173],[3839509420000000,1,0],[3839509420000000,1,1],[3839509420000000,1,2],[3839509420000000,1,3],[3839509420000000,1,4],[3839509420000000,1,5],[3839509420000000,1,6],[3839509420000000,1,7]]⟩
def wire : List Int := (([8,1,-7316820396300,21,0,0,0,479463845206,0,0,1,1,1,479079894264,0,1,0,383950942,2,1,1,479079894264,0,1,0,383950942,3,2,1,478695943322,0,2,2,767901884,1,767901884,5,2,1,478695943322,0,1,1,767901884,7,3,1,478311992380] ++ [0,2,5,1151852826,3,1151852826,11,3,1,478311992380,0,1,3,1151852826,15,4,1,477928041438,0,2,11,1535803768,7,1535803768,21,3,1,478311992380,0,1,5,4172427221006,23,4,1,477928041438,0,2,21,1535803768,7,4172811171948,31,5,1,477544090496,0,2]) ++ ([23,1919754710,15,1919754710,39,4,1,477928041438,0,1,7,5353868197919,47,5,1,477544090496,0,2,39,1919754710,15,5354252148861,55,5,1,477544090496,0,2,39,4173195122890,23,1919754710,63,6,1,477160139554,0,3,55,2303705652,47,2303705652,31,2303705652,79,5,1,477544090496] ++ ([0,1,15,1919754710,95,6,1,477160139554,0,2,79,2303705652,31,2303705652,111,6,1,477160139554,0,2,79,5354636099803,47,2303705652,127,7,1,476776188612,0,3,111,2687656594,95,2687656594,63,2687656594,191,7,1,383950942,0,1,63,3337433320284,255,8,1,0] ++ [0,2,191,3071607536,127,3814209508896])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,191,255],21,255,-7316820396300,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,479463845206,0,3348567897602,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,191,255]⟩] [⟨1,479079894264,0,3348183946660,[(0, 383950942)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,479079894264,0,3348183946660,[(0, 383950942)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] [⟨3,478695943322,0,3347416044776,[(2, 767901884),(1, 767901884)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,478695943322,0,3347416044776,[(1, 767901884)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,478311992380,0,3346264191950,[(5, 1151852826),(3, 1151852826)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,478311992380,0,3346264191950,[(3, 1151852826)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,477928041438,0,3344728388182,[(11, 1535803768),(7, 1535803768)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,478311992380,0,3346264191950,[(5, 4172427221006)],[21,23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,477928041438,0,3344728388182,[(21, 1535803768),(7, 4172811171948)],[23,31,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,477544090496,0,3342808633472,[(23, 1919754710),(15, 1919754710)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,477928041438,0,3344728388182,[(7, 5353868197919)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,477544090496,0,3342808633472,[(39, 1919754710),(15, 5354252148861)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,477544090496,0,3342808633472,[(39, 4173195122890),(23, 1919754710)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,477160139554,0,3340504927820,[(55, 2303705652),(47, 2303705652),(31, 2303705652)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,477544090496,0,3819200871142,[(15, 1919754710)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,477160139554,0,3816897165490,[(79, 2303705652),(31, 2303705652)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,477160139554,0,3816897165490,[(79, 5354636099803),(47, 2303705652)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,476776188612,0,3814209508896,[(111, 2687656594),(95, 2687656594),(63, 2687656594)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,383950942,0,3071607536,[(63, 3337433320284)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 3071607536),(127, 3814209508896)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(20, 75, 22461860086785),(19, 24, 9447906836025),(18, 51, -181584450283800),(17, 13, -25433525420771),(16, 14, -85637502498532),(15, 5, -36555305660850),(14, 24, -70650492850791),(13, 7, -5921503165477),(12, 8, -15669829904152),(11, 3, -5881945478187),(10, 9, -49114448716810),(9, 4, -12566822074800),(8, 1, -3143241322468),(7, 5, -36564904434400),(6, 2, -14629033381296),(5, 3, -21943550071944),(4, 1, -7315668543474),(3, 2, -14631337086948),(2, 1, -7316436445358),(1, 1, -7316436445358),(0, 1, -7316820396300)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,125,[]⟩]
def batchB001 : List Choice := [⟨2,107,[]⟩]
def batchB002 : List Choice := [⟨3,65,[]⟩,⟨5,28,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨11,28,[]⟩,⟨15,13,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 124391050419807657385516040199308727021841335030333242140689382758458687799009396885919829885893351181448614471228159620862223209847727195905022663037709824687533922975217796531968193589903675788179847690010526203660329520000751471370830081287421089875096608101451009156980563189147769449970719937546762222194123046196472598804952886790473780021587270642867300326363225180609891917952270180231366256097980731323280465286919245117949600053239237006709581430200366998330846910570882827926391144245530718051227673657171546424204601790739081492685091270806686538564235292982551345156996030630713190605531340227842173849783213286611020539323761287188)] 11 123367132186423687499175318024886273)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 14, 77368556999092809255063411418738289208931793480528922299172531254604257657033982460094575262276400283627884774972421993507078353909079039489693106083386772329781115040370057925233423478813207528497479773359223385138922488981639186371465471777861087700662772331865944292747639012203678872756716322784375456497896947281554206826303246760115114104006922705533847143486590282750443008748629927413900786744070341539599737161509796411889645353960890221004392597279434810057852382490501140)] 2 194639),(Sparse.frame 127 [(2251799813685248, 19, 124391050419807657385516040199308727021841335030333242140689382758458687799009396885919829885893351181448614471228159620862223209847727195905022663037709824687533922975217796531968193589903675788179847690010526203660329520000751471370830081287421089875096608101451009156980563189147769449970719937546762222194123046196472598804952886790473780021587270642867300326363225180609891917952270180231366256097980731323280465286919245117949600053239237006709581430200366998330846910570882827926391144245530718051227673657171546424204601790739081492685091270806686538564235292982551345156996030630713190605531340227842173849783213286611020539323761287188)] 7 7012609568529551751179)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 125 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 29 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1153480123269049282109148365794027394221191599575520118449876463742341777224857367600264587371521558101767189541666204324658131667773276953356141648307848547228123406633985294716115095287400444478798325806669110369861555205029669382299945716315733006410268363238129740633260508330907145487288934499957995629268092386765323538982059196357157626168186891208346360034774246153001233961317947387147601903980179804629504091306398038399435126760040326045764418871511127421327289039694752508092711582932700291695965639258162435491109715553970138209877744079524970358784383594738528276)] 9 29413016363721667440684308482)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1153480123269049282109148365794027394221191599575520118449876463742341777224857367600264587371521558101767189541666204324658131667773276953356141648307848547228123406633985294716115095287400444478798325806669110369861555205029669382299945716315733006410268363238129740633260508330907145487288934499957995629268092386765323538982059196357157626168186891208346360034774246153001233961317947387147601903980179804629504091306398038399435126760040326045764418871511127421327289039694752508092711582932700291695965639258162435491109715553970138209877744079524970358784383594738528276)] 5 1671936409122831)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R06943

namespace NOTTKernel.R06943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06943

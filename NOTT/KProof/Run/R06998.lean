import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008360035424,[],[[520553623605300000,0,4,5],[13350080406520000,7,0,1],[91781248075500000,4,5,6],[12066352018880000,7,6,7],[66750402032600000000,25,7,20,173],[10450044280000000,1,0],[10450044280000000,1,1],[10450044280000000,1,2],[10450044280000000,1,3],[10450044280000000,1,4],[10450044280000000,1,5],[10450044280000000,1,6],[10450044280000000,1,7]]⟩
def wire : List Int := (([8,1,-11878868978633,31,0,0,0,1675184324578,0,0,1,1,1,7315030994,0,1,0,1667869293584,2,1,1,3009147360802,0,1,0,-1333963036224,3,2,1,1641187246648,0,2,2,2735920228308,1,-3267744431308,5,2,1,6270026566,0,1,1,2090008856,7,3,1,1640142242220] ++ ([0,2,5,-4901616646962,3,3135013284,11,3,1,1706958990819,0,1,3,-197315232513,15,4,1,1772730734990,0,2,11,-263086976684,7,-530353971080,21,3,1,5225022138,0,1,5,3135013284,23,4,1,1639097237792,0,2,21,-6535488862616,7,4180017712,31,5,1,1771685730562,0,2] ++ [23,-662942463850,15,5225022140,43,4,1,721284757038,0,1,11,9148233171177,47,5,1,787056501209,0,2,43,-328858720855,15,10133907404958,63,6,1,786011496781,0,2,47,6270026568,31,5914045402686,79,5,1,1116137081401,0,1,15,3282968267945,95,6,1,1115092076973,0,2,79,6270026568])) ++ (([31,3939561921534,111,6,1,130462847620,0,2,79,11119581638739,47,3939561921534,127,7,1,129417843192,0,3,111,7315030996,95,6899719636467,63,4596155575123,131,3,1,1511769403456,0,1,3,388253529576,135,4,1,1510724399028,0,2,131,4180017712,7,517671372768,139,4,1,1577541147627,0,2] ++ [131,-263086976684,11,517671372768,143,5,1,1643312891798,0,3,139,-328858720855,135,-662942463850,15,647089215960,151,5,1,1509679394600,0,2,135,5225022140,23,647089215960,159,6,1,1642267887370,0,3,151,-795530956620,143,6270026568,31,776507059152,171,5,1,591866913846,0,2,139,10133907404958,43,647089215960]) ++ ([175,6,1,657638658017,0,3,171,-394630465026,143,11119581638739,47,776507059152,191,7,1,656593653589,0,3,175,7315030996,159,6899719636467,63,905924902344,207,6,1,986719238209,0,2,143,3939561921534,79,776507059152,223,7,1,985674233781,0,3,207,7315030996,159,4596155575123,95,905924902344,239,7] ++ [1,1045004428,0,3,207,12105255872520,175,4596155575123,111,905924902344,255,8,1,0,0,4,239,8360035424,223,7885393870248,191,5252749228712,127,1035342745536])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255],31,255,-11878868978633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1675184324578,0,6020206712603,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,7315030994,0,4352337419019,[(0, 1667869293584)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] [⟨2,3009147360802,0,13433001947028,[(0, -1333963036224)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1641187246648,0,10697081718720,[(2, 2735920228308),(1, -3267744431308)],[3,7,11,15,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6270026566,0,4350247410163,[(1, 2090008856)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1640142242220,0,10693946705436,[(5, -4901616646962),(3, 3135013284)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1706958990819,0,10961213699832,[(3, -197315232513)],[11,15,31,43,47,63,79,95,111,127,139,143,159,171,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1772730734990,0,11224300676516,[(11, -263086976684),(7, -530353971080)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5225022138,0,4347112396879,[(5, 3135013284)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1639097237792,0,10882601259495,[(21, -6535488862616),(7, 4180017712)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1771685730562,0,11545543723345,[(23, -662942463850),(15, 5225022140)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,721284757038,0,4524988138447,[(11, 9148233171177)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,787056501209,0,4853846859302,[(43, -328858720855),(15, 10133907404958)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,786011496781,0,5631498320659,[(47, 6270026568),(31, 5914045402686)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,1116137081401,0,7941332408571,[(15, 3282968267945)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1115092076973,0,7935062382003,[(79, 6270026568),(31, 3939561921534)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,130462847620,0,914284937768,[(79, 11119581638739),(47, 3939561921534)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,129417843192,0,1035342745536,[(111, 7315030996),(95, 6899719636467),(63, 4596155575123)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1511769403456,0,11173508376640,[(3, 388253529576)],[131,135,139,143,151,159,171,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,1510724399028,0,11169328358928,[(131, 4180017712),(7, 517671372768)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,1577541147627,0,11503412101923,[(131, -263086976684),(11, 517671372768)],[139,143,159,171,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1643312891798,0,11832270822778,[(139, -328858720855),(135, -662942463850),(15, 647089215960)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,1509679394600,0,11356937908559,[(135, 5225022140),(23, 647089215960)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1642267887370,0,12152468865179,[(151, -795530956620),(143, 6270026568),(31, 776507059152)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨24,591866913846,0,4209885145521,[(139, 10133907404958),(43, 647089215960)],[171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,657638658017,0,4604515610547,[(171, -394630465026),(143, 11119581638739),(47, 776507059152)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,656593653589,0,5252749228712,[(175, 7315030996),(159, 6899719636467),(63, 905924902344)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,986719238209,0,7892708901244,[(143, 3939561921534),(79, 776507059152)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,985674233781,0,7885393870248,[(207, 7315030996),(159, 4596155575123),(95, 905924902344)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1045004428,0,8360035424,[(207, 12105255872520),(175, 4596155575123),(111, 905924902344)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 8360035424),(223, 7885393870248),(191, 5252749228712),(127, 1035342745536)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(30, 240, 194647443566571),(29, 58, 164071802275350),(28, 65, -554861346664289),(27, 19, -164696279763012),(26, 75, -317946489853893),(25, 27, -48691892569561),(24, 6, -11244278393344),(23, 32, -412497079008676),(22, 9, -113851840586861),(21, 14, -174620088865940),(20, 4, -47020266419518),(19, 5, -60677686889519),(18, 2, -23179148843754),(17, 42, -47092593277221),(16, 12, 12492813673594),(15, 14, -137566900518277),(14, 5, -49112593094308),(13, 16, -92240850916996),(12, 7, -21569434876531),(11, 2, -6053820025578),(10, 9, -123941714850615),(9, 4, -55788635671882),(8, 1, -10205774662909),(7, 5, -65527434434033),(6, 2, -24350286367932),(5, 3, -39059912199493),(4, 1, -10208909676193),(3, 2, -23955655902906),(2, 1, -13212832014857),(1, 1, -10210999685049),(0, 1, -11878868978633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,29,[]⟩,⟨2,4,[]⟩,⟨3,8,[]⟩,⟨5,14,[]⟩,⟨7,6,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,8,[6]⟩,⟨23,6,[5]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,3,[2]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R06998

namespace NOTTKernel.R06998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06998

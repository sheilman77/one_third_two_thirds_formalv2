import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009485783203,[],[[120458570278400000,4,1,2],[43977071486080000,7,2,3],[24067132314830000000,1,6],[1992349029012000000000,5,3,6],[13551118860000000,1,0],[13551118860000000,1,1],[13551118860000000,1,2],[13551118860000000,1,3],[13551118860000000,1,4],[13551118860000000,1,5]]⟩
def wire : List Int := (([7,3,-17310035772377,23,0,0,0,5587936882759,0,0,1,1,1,5674275610036,0,1,0,-86338727277,2,1,1,4294302228927,0,1,0,1293634653832,3,2,1,4380640956204,0,2,2,-172677454554,1,2587269307664,5,2,1,1299055101377,0,1,1,8750441017318,7,3,1,5420447545] ++ [0,2,5,3880903961496,3,13125661525977,8,1,1,5999590861457,0,1,0,-411653978698,9,2,1,6085929588734,0,2,8,-172677454554,1,-823307957396,10,2,1,4705956207625,0,2,8,2587269307664,2,-823307957396,11,3,1,4792294934902,0,3,10,-259016181831,9,3880903961496,3,-1234961936094,13,3]) ++ ([1,1710709080075,0,2,9,13125661525977,5,-1234961936094,15,4,1,417074426243,0,3,13,5174538615328,11,17500882034636,7,-1646615914792,23,4,1,4065335659,0,1,7,5420447544,31,5,1,415719314357,0,2,23,-2058269893490,15,6775559430,39,4,1,4065335659,0,1,7,5420447544,47,5] ++ ([1,415719314357,0,2,39,-2058269893490,15,6775559430,55,5,1,2710223773,0,2,39,6775559430,23,6775559430,63,6,1,414364202471,0,3,55,-2469923872188,47,8130671316,31,8130671316,77,4,1,1296344877604,0,1,13,1657456809884,79,5,1,2710223772,0,2,77,6468173269160,15,2071821012355] ++ [95,6,1,1355111886,0,2,79,8130671316,31,2486185214826,111,6,1,1355111886,0,2,79,8130671316,47,2486185214826,127,7,1,0,0,3,111,9485783202,95,9485783202,63,2900549417297])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,77,79,95,111,127],23,127,-17310035772377,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5587936882759,0,12987827803618,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] [⟨1,5674275610036,0,13074166530895,[(0, -86338727277)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,4294302228927,0,13395805623504,[(0, 1293634653832)],[2,3,7,10,11,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,4380640956204,0,13568483078058,[(2, -172677454554),(1, 2587269307664)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1299055101377,0,4323725513577,[(1, 8750441017318)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5420447545,0,442821552081,[(5, 3880903961496),(3, 13125661525977)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨6,5999590861457,0,20216960153624,[(0, -411653978698)],[8,9,10,11,13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6085929588734,0,20389637608178,[(8, -172677454554),(1, -823307957396)],[9,11,13,15,31,47,63,77,79,95,111,127]⟩] [⟨8,4705956207625,0,19331303319678,[(8, 2587269307664),(2, -823307957396)],[10,11,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨9,4792294934902,0,19590319501509,[(10, -259016181831),(9, 3880903961496),(3, -1234961936094)],[11,15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1710709080075,0,7263976082201,[(9, 13125661525977),(5, -1234961936094)],[13,15,31,47,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,417074426243,0,2089437466873,[(13, 5174538615328),(11, 17500882034636),(7, -1646615914792)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4065335659,0,437401104538,[(7, 5420447544)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,415719314357,0,2495670998028,[(23, -2058269893490),(15, 6775559430)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4065335659,0,437401104538,[(7, 5420447544)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,415719314357,0,2495670998028,[(39, -2058269893490),(15, 6775559430)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2710223773,0,430625545109,[(39, 6775559430),(23, 6775559430)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,414364202471,0,2900549417297,[(55, -2469923872188),(47, 8130671316),(31, 8130671316)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,1296344877604,0,6485789723678,[(13, 1657456809884)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2710223772,0,17616454518,[(77, 6468173269160),(15, 2071821012355)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,1355111886,0,9485783202,[(79, 8130671316),(31, 2486185214826)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,1355111886,0,9485783202,[(79, 8130671316),(47, 2486185214826)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 9485783202),(95, 9485783202),(63, 2900549417297)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(22, 96, 95052109075076),(21, 30, 35362800362346),(20, 30, 35362800362346),(19, 15, 21516157142553),(18, 3, -14771251599503),(17, 36, -80662417664428),(16, 6, -18950604426106),(15, 15, -23568095072337),(14, 3, -9495628891343),(13, 15, -23568095072337),(12, 3, -9495628891343),(11, 12, -7978963213684),(10, 3, -19743622029155),(9, 6, -94312511259978),(8, 2, -31974129519352),(7, 2, -36114049662679),(6, 1, -17721689751075),(5, 3, -9511890233975),(4, 1, -8645933482336),(3, 2, -30998183765089),(2, 1, -16016401118545),(1, 1, -17396374499654),(0, 1, -17310035772377)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,22,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,62,[32]⟩,⟨7,31,[1]⟩,⟨8,0,[]⟩]
def batchB006 : List Choice := [⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,5,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R00135

namespace NOTTKernel.R00135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00135

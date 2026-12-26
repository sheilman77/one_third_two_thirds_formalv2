import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022581234600,[],[[34470595610570000,7,5,6],[2276704201256000000000,5,6,7],[1552940438943000,12,4,6],[136164789937200000000,25,7,20,173],[28226543250000000,1,0],[28226543250000000,1,1],[28226543250000000,1,2],[28226543250000000,1,3],[28226543250000000,1,4],[28226543250000000,1,5],[28226543250000000,1,6],[28226543250000000,1,7]]⟩
def wire : List Int := (([8,1,-20421304288167,18,0,0,0,2745877033343,0,0,1,1,1,2743054379018,0,1,0,2822654325,2,1,1,2743054379018,0,1,0,2822654325,3,2,1,2740231724693,0,2,2,5645308650,1,5645308650,5,2,1,2740231724693,0,1,1,5645308650,7,3,1,2737409070368] ++ [0,2,5,8467962975,3,8467962975,11,3,1,2737409070368,0,1,3,8467962975,15,4,1,5868057271200,0,2,11,-12522592803328,7,-12522592803328,21,3,1,1184468631425,0,1,5,4667289279804,23,4,1,1181645977100,0,2,21,11290617300,7,6223052373072,31,5,1,4312294177932,0,2]) ++ ([23,-15653241004160,15,7778815466340,47,5,1,1561408401918,0,1,15,21533244346410,63,6,1,5645308650,0,2,47,9334578559608,31,25839893215692,79,5,1,6311826214363,0,1,15,-2218844715815,95,6,1,4756063121095,0,2,79,9334578559608,31,-2662613658978,111,6,1,2005177345081,0,2,79,25839893215692] ++ [47,-2662613658978,127,7,1,449414251813,0,3,111,10890341652876,95,30146542084974,63,-3106382602141,255,8,1,0,0,1,127,3595314014504]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,255],18,255,-20421304288167,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2745877033343,0,15362631483974,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,255]⟩] [⟨1,2743054379018,0,15359808829649,[(0, 2822654325)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2743054379018,0,16912749268592,[(0, 2822654325)],[2,3,7,11,15,23,31,47,63,79,95,111,127,255]⟩] [⟨3,2740231724693,0,16907103959942,[(2, 5645308650),(1, 5645308650)],[3,7,11,15,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2740231724693,0,15354163520999,[(1, 5645308650)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2737409070368,0,16898635996967,[(5, 8467962975),(3, 8467962975)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2737409070368,0,18834161515053,[(3, 8467962975)],[11,15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5868057271200,0,31356754318381,[(11, -12522592803328),(7, -12522592803328)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1184468631425,0,10686874241195,[(5, 4667289279804)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1181645977100,0,10675583623895,[(21, 11290617300),(7, 6223052373072)],[23,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4312294177932,0,26328824628055,[(23, -15653241004160),(15, 7778815466340)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1561408401918,0,9823509971971,[(15, 21533244346410)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5645308650,0,488931412363,[(47, 9334578559608),(31, 25839893215692)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6311826214363,0,40325548883072,[(15, -2218844715815)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4756063121095,0,33741856099478,[(79, 9334578559608),(31, -2662613658978)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2005177345081,0,14485655667380,[(79, 25839893215692),(47, -2662613658978)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,449414251813,0,3595314014504,[(111, 10890341652876),(95, 30146542084974),(63, -3106382602141)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 3595314014504)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(17, 38, 83256260408324),(16, 38, -53365672142828),(15, 10, -116811215718905),(14, 14, -399651556447750),(13, 5, -175729029406800),(12, 14, -24368549264595),(11, 5, -56968584095675),(10, 9, -246631896908188),(9, 4, -58278204395523),(8, 1, -15745547045388),(7, 5, -164634805827725),(6, 2, -40808736724434),(5, 3, -61213105086651),(4, 1, -20412836325192),(3, 2, -40825672650384),(2, 1, -20418481633842),(1, 1, -20418481633842),(0, 1, -20421304288167)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07170

namespace NOTTKernel.R07170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07170

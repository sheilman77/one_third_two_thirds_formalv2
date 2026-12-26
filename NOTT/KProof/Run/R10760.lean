import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014009885595,[],[[35108635627450000,7,6,7],[333555498541000000,4,7,8],[15767907259225000000,32,8,200,1849,9245,3],[15566539550000000,1,0],[15566539550000000,1,1],[15566539550000000,1,2],[15566539550000000,1,3],[15566539550000000,1,4],[15566539550000000,1,5],[15566539550000000,1,6],[15566539550000000,1,7],[15566539550000000,1,8]]⟩
def wire : List Int := (([9,7,-26045808994832,17,0,0,0,3167591337437,0,0,1,1,0,3166034683482,0,1,0,1556653955,2,1,0,3166034683482,0,1,0,1556653955,3,2,1,3164478029527,0,2,2,3113307910,1,3113307910,5,2,1,3164478029527,0,1,1,3113307910,7,3,1,3162921375572] ++ [0,2,5,4669961865,3,4669961865,15,4,1,3161364721617,0,1,7,6226615820,31,5,1,4275261609121,0,1,15,-5569484437520,63,6,1,4516533358104,0,1,31,-1447630493898,127,7,1,131488002884,0,1,63,30695317486540,159,6,1,4206185129564,0,1,31,414458877342,191,7]) ++ ([1,4447456878547,0,2,159,-1688902242881,63,483535356899,255,8,1,62411523327,0,2,191,35080362841760,127,552611836456,319,7,1,4454121834777,0,1,63,436880663289,383,8,1,69076479557,0,2,319,35080362841760,127,499292186616,447,8,1,4385045355220,0,2,319,552611836456,191,499292186616,511,9] ++ [1,0,0,3,447,39465408196980,383,621688316013,255,561703709943]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,319,383,447,511],17,511,-26045808994832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3167591337437,0,24808084641071,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3166034683482,0,24806527987116,[(0, 1556653955)],[1,3,5,7,15,31,63,127,159,191,255,319,383,447,511]⟩] [⟨2,3166034683482,0,24806527987116,[(0, 1556653955)],[2,3,7,15,31,63,127,159,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3164478029527,0,24803414679206,[(2, 3113307910),(1, 3113307910)],[3,7,15,31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3164478029527,0,24803414679206,[(1, 3113307910)],[5,7,15,31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3162921375572,0,24798744717341,[(5, 4669961865),(3, 4669961865)],[7,15,31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3161364721617,0,24792518101521,[(7, 6226615820)],[15,31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4275261609121,0,30362002539041,[(15, -5569484437520)],[31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,4516533358104,0,31809633032939,[(31, -1447630493898)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,131488002884,0,1114315546399,[(63, 30695317486540)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,4206185129564,0,33953164308822,[(31, 414458877342)],[159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4447456878547,0,35642066551703,[(159, -1688902242881),(63, 483535356899)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,62411523327,0,561703709943,[(191, 35080362841760),(127, 552611836456)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,4454121834777,0,35702051157773,[(63, 436880663289)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,69076479557,0,621688316013,[(319, 35080362841760),(127, 499292186616)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,4385045355220,0,39465408196980,[(319, 552611836456),(191, 499292186616)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 39465408196980),(383, 621688316013),(255, 561703709943)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,159,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(16, 24, 85103649862227),(15, 9, -289491818405595),(14, 6, 1851415214415),(13, 3, -97831430170233),(12, 9, 8769915995022),(11, 6, -196313976864426),(10, 3, -93555804046380),(9, 3, -7056119700480),(8, 3, -99142072160100),(7, 3, -94799180678406),(6, 3, -78090727365846),(5, 3, -78109407213306),(4, 1, -26041139032967),(3, 2, -52082278065934),(2, 1, -26044252340877),(1, 1, -26044252340877),(0, 1, -26045808994832)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,11,[1,2,3,4,6,8,10]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10760

namespace NOTTKernel.R10760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10760

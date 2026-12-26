import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003858012513,[],[[793048066995500000,0,3,4],[121601468395100000,0,5,6],[42675232304700000000,26,8,20,177],[4286680570000000,1,0],[4286680570000000,1,1],[4286680570000000,1,2],[4286680570000000,1,3],[4286680570000000,1,4],[4286680570000000,1,5],[4286680570000000,1,6],[4286680570000000,1,7],[4286680570000000,1,8]]⟩
def wire : List Int := (([9,1,-10630238587117,22,0,0,0,857362658607,0,0,1,1,1,856933990550,0,1,0,428668057,2,1,1,856933990550,0,1,0,428668057,3,2,1,856505322493,0,2,2,857336114,1,857336114,5,2,1,856505322493,0,1,1,857336114,7,3,1,856076654436] ++ [0,2,5,1286004171,3,1286004171,11,3,1,856076654436,0,1,3,1286004171,15,4,1,855647986379,0,2,11,1714672228,7,1714672228,21,3,1,856076654436,0,1,5,7931766674126,23,4,1,855647986379,0,2,21,1714672228,7,7932195342183,31,5,1,855219318322,0,2]) ++ ([23,2143340285,15,2143340285,47,5,1,855219318322,0,1,15,2143340285,63,6,1,854790650265,0,2,47,2572008342,31,2572008342,87,5,1,855219318322,0,1,23,1218158024236,95,6,1,854790650265,0,2,87,2572008342,31,1218586692293,127,7,1,854361982208,0,2,95,3000676399] ++ ([63,3000676399,175,6,1,854790650265,0,1,47,2572008342,191,7,1,854361982208,0,2,175,3000676399,63,3000676399,255,8,1,853933314151,0,2,191,3429344456,127,3429344456,351,7,1,857336114,0,1,95,5977533199057,383,8,1,428668057,0,2,351,3429344456,127,6831466513208] ++ [511,9,1,0,0,2,383,3858012513,255,7685399827359])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,351,383,511],22,511,-10630238587117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,857362658607,0,6847327231317,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] [⟨1,856933990550,0,6846898563260,[(0, 428668057)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,856933990550,0,6846898563260,[(0, 428668057)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (HAppend.hAppend [⟨3,856505322493,0,6846041227146,[(2, 857336114),(1, 857336114)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,856505322493,0,6846041227146,[(1, 857336114)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,856076654436,0,6844755222975,[(5, 1286004171),(3, 1286004171)],[7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,856076654436,0,6844755222975,[(3, 1286004171)],[11,15,31,47,63,95,127,175,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,855647986379,0,6843040550747,[(11, 1714672228),(7, 1714672228)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,856076654436,0,6844755222975,[(5, 7931766674126)],[21,23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,855647986379,0,6843040550747,[(21, 1714672228),(7, 7932195342183)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,855219318322,0,6840897210462,[(23, 2143340285),(15, 2143340285)],[31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,855219318322,0,6840897210462,[(15, 2143340285)],[47,63,127,175,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,854790650265,0,6838325202120,[(47, 2572008342),(31, 2572008342)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,855219318322,0,5987392564368,[(23, 1218158024236)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,854790650265,0,5984820556026,[(87, 2572008342),(31, 1218586692293)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,854361982208,0,6835324525721,[(95, 3000676399),(63, 3000676399)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,854790650265,0,7691829848214,[(47, 2572008342)],[175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,854361982208,0,7688829171815,[(175, 3000676399),(63, 3000676399)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,853933314151,0,7685399827359,[(191, 3429344456),(127, 3429344456)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,857336114,0,7287356969,[(95, 5977533199057)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,428668057,0,3858012513,[(351, 3429344456),(127, 6831466513208)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 3858012513),(255, 7685399827359)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(21, 86, 35757153514771),(20, 40, 27659660050084),(19, 13, 18883892585784),(18, 46, -345585219094347),(17, 19, -170024559069079),(16, 5, -53106182789600),(15, 27, -175718409870244),(14, 13, -58824039001957),(13, 4, -5909252849424),(12, 14, -116975389131060),(11, 5, -53119042831310),(10, 9, -63892354416538),(9, 4, -10781884946368),(8, 1, -2697185908820),(7, 5, -53129759532735),(6, 2, -21255333157550),(5, 3, -31882999736325),(4, 1, -10628952582946),(3, 2, -21257905165892),(2, 1, -10629809919060),(1, 1, -10629809919060),(0, 1, -10630238587117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,48,[]⟩,⟨2,41,[]⟩]
def batchB002 : List Choice := [⟨3,33,[]⟩,⟨5,24,[]⟩,⟨7,17,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R07228

namespace NOTTKernel.R07228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07228

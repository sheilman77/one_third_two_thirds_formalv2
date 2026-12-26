import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,9],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013150540039,[],[[775971225147300000,0,2,3],[38514519157200000,4,1,2],[6007829183010000,7,2,3],[1670732578480000000,1,4],[6026615668780000000,1,6],[4883821110820000,7,5,6],[18786485770000000,1,0],[18786485770000000,1,1],[18786485770000000,1,2],[18786485770000000,1,3],[18786485770000000,1,5]]⟩
def wire : List Int := (([7,2,-8220447500358,26,0,0,0,807166637555,0,0,1,1,0,982651153269,0,1,0,-175484515714,2,1,1,392104227460,0,1,0,415062410095,3,2,1,567588743174,0,2,2,-350969031428,1,830124820190,5,2,1,587771613673,0,1,1,789759079192,7,3,1,172709203578] ++ ([0,2,5,1245187230285,3,1184638618788,9,2,1,1702942796703,0,1,1,6319128964605,11,3,1,1287880386608,0,2,9,1245187230285,3,5598837321171,13,3,1,1308063257107,0,2,9,1184638618788,5,-2160874930302,15,4,1,893000847012,0,3,13,1660249640380,11,1579518158384,7,-2881166573736,19,3] ++ [1,400515485326,0,1,3,501219773544,23,4,1,5635945730,0,2,19,1579518158384,7,668293031392,27,4,1,1120807128760,0,2,19,4878545677737,11,668293031392,31,5,1,725927589164,0,3,27,1974397697980,23,-3601458217170,15,835366289240,45,4,1,696415123739,0,1,13,2446592533472,47,5])) ++ ([1,281352713644,0,2,45,2075312050475,15,3058240666840,63,6,1,114279455796,0,2,47,1002439547088,31,3669888800208,73,3,1,1588663340907,0,1,9,342838367388,75,4,1,1173600930812,0,2,73,1660249640380,11,457117823184,77,4,1,1193783801311,0,2,73,1579518158384,13,457117823184,79,5] ++ ([1,778721391216,0,3,77,2075312050475,75,1974397697980,15,571397278980,91,5,1,1006527672964,0,2,75,835366289240,27,571397278980,95,6,1,611648133368,0,3,91,2369277237576,79,1002439547088,31,685676734776,109,5,1,582135667943,0,2,77,3058240666840,45,571397278980,111,6,1,167073257848,0,3] ++ [109,2490374460570,79,3669888800208,47,685676734776,127,7,1,0,0,3,111,1169512804936,95,4281536933576,63,799956190572])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127],26,127,-8220447500358,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,807166637555,0,2785411802457,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend [⟨1,982651153269,0,3551443243980,[(0, -175484515714)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] [⟨2,392104227460,0,2370349392362,[(0, 415062410095)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,567588743174,0,2721318423790,[(2, -350969031428),(1, 830124820190)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,587771613673,0,2781867035287,[(1, 789759079192)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,172709203578,0,1536679805002,[(5, 1245187230285),(3, 1184638618788)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1702942796703,0,7508938940395,[(1, 6319128964605)],[9,11,13,15,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1287880386608,0,6440154562884,[(9, 1245187230285),(3, 5598837321171)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1308063257107,0,6324300321607,[(9, 1184638618788),(5, -2160874930302)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,893000847012,0,4860636404500,[(13, 1660249640380),(11, 1579518158384),(7, -2881166573736)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,400515485326,0,2447904931994,[(3, 501219773544)],[19,23,27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,5635945730,0,868386773610,[(19, 1579518158384),(7, 668293031392)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1120807128760,0,6444242688760,[(19, 4878545677737),(11, 668293031392)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,725927589164,0,4469844990780,[(27, 1974397697980),(23, -3601458217170),(15, 835366289240)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,696415123739,0,3877707788135,[(13, 2446592533472)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,281352713644,0,1802395737660,[(45, 2075312050475),(15, 3058240666840)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,114279455796,0,799956190572,[(47, 1002439547088),(31, 3669888800208)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨17,1588663340907,0,8297646090730,[(9, 342838367388)],[73,75,77,79,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1173600930812,0,6813799303124,[(73, 1660249640380),(11, 457117823184)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1193783801311,0,6718127932346,[(73, 1579518158384),(13, 457117823184)],[77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,778721391216,0,4839401605144,[(77, 2075312050475),(75, 1974397697980),(15, 571397278980)],[79,95,111,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,1006527672964,0,6650814171152,[(75, 835366289240),(27, 571397278980)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,611648133368,0,4281536933576,[(91, 2369277237576),(79, 1002439547088),(31, 685676734776)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,582135667943,0,3659887265506,[(77, 3058240666840),(45, 571397278980)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,167073257848,0,1169512804936,[(109, 2490374460570),(79, 3669888800208),(47, 685676734776)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 1169512804936),(95, 4281536933576),(63, 799956190572)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111]⟩
def initial : Sparse.Cells := [(25, 100, 184149636080127),(24, 30, 23969116831971),(23, 5, -5347933853625),(22, 42, -64397942181774),(21, 9, -6173866335948),(20, 15, -31576812622725),(19, 3, -9899423179188),(18, 4, -4058464070560),(17, 1, -1733964684079),(16, 28, -12730247264358),(15, 10, -13463108345409),(14, 2, -5766027232917),(13, 18, -75349532793573),(12, 5, -8313853817248),(11, 5, -29269676146133),(10, 2, -14719721770485),(9, 8, -36313630548162),(8, 2, -10659212299861),(7, 3, -5356102496413),(6, 1, -2076803051467),(5, 3, -19713869786592),(4, 1, -7606172936880),(3, 2, -15722161317573),(2, 1, -7805385090263),(1, 1, -8395932016072),(0, 1, -8220447500358)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[45,57]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,95,[1,23,24,27,30,36,37,44,47,51,54,55,61,62,65,66,70,74,75,76,82,83,86,87,90]⟩]
def batchB003 : List Choice := [⟨7,65,[1,2,11,17,18,22,23,26,27,33,34,37,38,42,45,46,47,53,54,57,58,61]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,7,[4]⟩,⟨23,16,[1,2,3,9,12]⟩,⟨27,0,[]⟩]
def batchB011 : List Choice := [⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB011))
end NOTTKernel.R03000

namespace NOTTKernel.R03000
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,9],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03000

import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060861083940,[],[[19556600056800000,4,6,7],[47731050829170000,7,7,8],[50313289165150000000,25,8,100,943],[67623426600000000,1,0],[67623426600000000,1,1],[67623426600000000,1,2],[67623426600000000,1,3],[67623426600000000,1,4],[67623426600000000,1,5],[67623426600000000,1,6],[67623426600000000,1,7],[67623426600000000,1,8]]⟩
def wire : List Int := (([9,1,-43183579244347,27,0,0,0,5092190000452,0,0,1,1,1,5085427657792,0,1,0,6762342660,2,1,1,6271782926152,0,1,0,-1179592925700,3,2,1,6265020583492,0,2,2,13524685320,1,-2359185851400,5,2,1,5078665315132,0,1,1,13524685320,7,3,1,6258258240832] ++ ([0,2,5,-3538778777100,3,20287027980,15,4,1,6251495898172,0,1,7,27049370640,23,4,1,6251495898172,0,1,7,27049370640,31,5,1,6258970760354,0,2,23,-37374310910,15,-37374310910,47,5,1,6244733555512,0,1,15,33811713300,63,6,1,6266445622536,0,2,47,-130272402144] ++ [31,-44849173092,95,6,1,6042405212285,0,1,31,1299393288414,127,7,1,6049880074467,0,2,95,-52324035274,63,1515958836483,191,7,1,481551724327,0,1,63,40494257287463,255,8,1,264986176258,0,2,191,1732524384552,127,46279151185672,258,2,1,6006796749894,0,1,2,529972352516,259,3])) ++ ([1,6000034407234,0,2,258,20287027980,3,794958528774,263,4,1,5993272064574,0,2,259,27049370640,7,1059944705032,271,5,1,5986509721914,0,2,263,33811713300,15,1324930881290,279,5,1,5986509721914,0,2,263,33811713300,23,1324930881290,287,6,1,5993984584096,0,3,279,-44849173092,271,-44849173092] ++ ([31,1589917057548,303,6,1,5979747379254,0,2,271,40574055960,47,1589917057548,319,7,1,6001459446278,0,3,303,-151984469168,287,-52324035274,63,1854903233806,351,7,1,5777419036027,0,2,287,1515958836483,95,1854903233806,383,8,1,5784893898209,0,3,351,-59798897456,319,1732524384552,127,2119889410064,447,8] ++ [1,216565548069,0,2,319,46279151185672,191,2119889410064,511,9,1,0,0,3,447,1949089932621,383,52064045083881,255,2384875586322])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,258,259,263,271,279,287,303,319,351,383,447,511],27,511,-43183579244347,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5092190000452,0,40975333562824,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,258,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5085427657792,0,40968571220164,[(0, 6762342660)],[1,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,6271782926152,0,44527637025244,[(0, -1179592925700)],[2,3,7,15,23,31,47,63,95,127,191,255,258,259,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6265020583492,0,44514112339924,[(2, 13524685320),(1, -2359185851400)],[3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5078665315132,0,40955046534844,[(1, 13524685320)],[5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6258258240832,0,44493825311944,[(5, -3538778777100),(3, 20287027980)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6251495898172,0,44466775941304,[(7, 27049370640)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6251495898172,0,44481013146146,[(7, 27049370640)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6258970760354,0,44518387457056,[(23, -37374310910),(15, -37374310910)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6244733555512,0,44432964228004,[(15, 33811713300)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6266445622536,0,44563236630148,[(47, -130272402144),(31, -44849173092)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6042405212285,0,48611702736720,[(31, 1299393288414)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,6049880074467,0,48664026771994,[(95, -52324035274),(63, 1515958836483)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,481551724327,0,4068979342685,[(63, 40494257287463)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,264986176258,0,2384875586322,[(191, 1732524384552),(127, 46279151185672)],[255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,6006796749894,0,48197978817005,[(2, 529972352516)],[258,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨16,6000034407234,0,48177691789025,[(258, 20287027980),(3, 794958528774)],[259,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5993272064574,0,48150642418385,[(259, 27049370640),(7, 1059944705032)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5986509721914,0,48116830705085,[(263, 33811713300),(15, 1324930881290)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5986509721914,0,48131067909927,[(263, 33811713300),(23, 1324930881290)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5993984584096,0,48175917083019,[(279, -44849173092),(271, -44849173092),(31, 1589917057548)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5979747379254,0,48076256649125,[(271, 40574055960),(47, 1589917057548)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6001459446278,0,48228241118293,[(303, -151984469168),(287, -52324035274),(63, 1854903233806)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5777419036027,0,52004246186425,[(287, 1515958836483),(95, 1854903233806)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,5784893898209,0,52064045083881,[(351, -59798897456),(319, 1732524384552),(127, 2119889410064)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,216565548069,0,1949089932621,[(319, 46279151185672),(191, 2119889410064)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 1949089932621),(383, 52064045083881),(255, 2384875586322)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,258,259,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(26, 168, 1103577682353064),(25, 54, 70639107755745),(24, 90, -3817150016951879),(23, 30, -1277637773661686),(22, 45, -1985269295716491),(21, 12, -528912793305070),(20, 24, -1059790320878336),(19, 9, -397683147057853),(18, 9, -397683147057853),(17, 6, -265394810918122),(16, 3, -132108645969817),(15, 1, -43833199817531),(14, 24, 1836663566646),(13, 9, -45732404573580),(12, 15, -662210919105822),(11, 6, -265359884261778),(10, 9, -410180720160747),(9, 3, -136364563923501),(8, 6, -273156243992262),(7, 3, -136465999063401),(6, 3, -136465999063401),(5, 3, -136547147175321),(4, 1, -43163292216367),(3, 2, -89885650237814),(2, 1, -44363172170047),(1, 1, -43176816901687),(0, 1, -43183579244347)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07803

namespace NOTTKernel.R07803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07803

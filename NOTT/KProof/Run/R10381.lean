import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037233418949,[],[[288069358003500000,4,6,7],[35596532099820000,7,7,8],[7119306419964000000,32,8,500,4721,9442,3],[41370465500000000,1,0],[41370465500000000,1,1],[41370465500000000,1,2],[41370465500000000,1,3],[41370465500000000,1,4],[41370465500000000,1,5],[41370465500000000,1,6],[41370465500000000,1,7],[41370465500000000,1,8]]⟩
def wire : List Int := (([9,7,-30057898435750,27,0,0,0,3596886628929,0,0,1,1,0,3592749582379,0,1,0,4137046550,2,1,0,3592749582379,0,1,0,4137046550,3,2,1,3588612535829,0,2,2,8274093100,1,8274093100,5,2,1,3588612535829,0,1,1,8274093100,7,3,1,4469227294621] ++ ([0,2,5,-2641844276376,3,-2641844276376,15,4,1,4465090248071,0,1,7,16548186200,23,4,1,4465090248071,0,1,7,16548186200,31,5,1,4670667694148,0,2,23,-1027887230385,15,-1027887230385,47,5,1,4670667694148,0,1,15,-1027887230385,63,6,1,4876245140225,0,2,47,-1233464676462] ++ [31,-1233464676462,95,6,1,1576122574937,0,1,31,18567270715266,127,7,1,1781700021014,0,2,95,-1439042122539,63,21661815834477,175,6,1,2893104719684,0,1,47,10665377846784,191,7,1,3098682165761,0,2,175,-1439042122539,63,12442940821248,255,8,1,4137046550,0,2,191,24756360953688,127,14220503795712])) ++ ([263,4,1,4465090248071,0,1,7,16548186200,271,5,1,4460953201521,0,2,263,20685232750,15,20685232750,279,5,1,4460953201521,0,2,263,20685232750,23,20685232750,287,6,1,4666530647598,0,3,279,-1233464676462,271,-1233464676462,31,24822279300,303,6,1,4666530647598,0,2,271,-1233464676462] ++ ([47,24822279300,319,7,1,4872108093675,0,3,303,-1439042122539,287,-1439042122539,63,28959325850,351,7,1,1571985528387,0,2,287,21661815834477,95,28959325850,383,8,1,1777562974464,0,3,351,-1644619568616,319,24756360953688,127,33096372400,431,7,1,2888967673134,0,2,303,12442940821248,175,28959325850,447,8] ++ [1,3094545119211,0,3,431,-1644619568616,319,14220503795712,191,33096372400,511,9,1,0,0,3,447,27850906072899,383,15998066770176,255,37233418950])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511],27,511,-30057898435750,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3596886628929,0,27745193626478,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3592749582379,0,27741056579928,[(0, 4137046550)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,3592749582379,0,27741056579928,[(0, 4137046550)],[2,3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3588612535829,0,27732782486828,[(2, 8274093100),(1, 8274093100)],[3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3588612535829,0,27732782486828,[(1, 8274093100)],[5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4469227294621,0,30374626763204,[(5, -2641844276376),(3, -2641844276376)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4465090248071,0,30358078577004,[(7, 16548186200)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4465090248071,0,30358078577004,[(7, 16548186200)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4670667694148,0,31385965807389,[(23, -1027887230385),(15, -1027887230385)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4670667694148,0,34019930096883,[(15, -1027887230385)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4876245140225,0,35919553049139,[(47, -1233464676462),(31, -1233464676462)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1576122574937,0,12818695092123,[(31, 18567270715266)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1781700021014,0,14257737214662,[(95, -1439042122539),(63, 21661815834477)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,2893104719684,0,23354552250099,[(47, 10665377846784)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3098682165761,0,24793594372638,[(175, -1439042122539),(63, 12442940821248)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,4137046550,0,37233418950,[(191, 24756360953688),(127, 14220503795712)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4465090248071,0,34802483592325,[(7, 16548186200)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4460953201521,0,34781798359575,[(263, 20685232750),(15, 20685232750)],[271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4460953201521,0,34781798359575,[(263, 20685232750),(23, 20685232750)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4666530647598,0,36015263036037,[(279, -1233464676462),(271, -1233464676462),(31, 24822279300)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4666530647598,0,38649227325531,[(271, -1233464676462),(47, 24822279300)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4872108093675,0,40754427723864,[(303, -1439042122539),(287, -1439042122539),(63, 28959325850)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1571985528387,0,14353447201560,[(287, 21661815834477),(95, 28959325850)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1777562974464,0,15998066770176,[(351, -1644619568616),(319, 24756360953688),(127, 33096372400)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨24,2888967673134,0,26206286504283,[(303, 12442940821248),(175, 28959325850)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3094545119211,0,27850906072899,[(431, -1644619568616),(319, 14220503795712),(191, 33096372400)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 27850906072899),(383, 15998066770176),(255, 37233418950)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(26, 162, 635202195671016),(25, 60, -1310520838555986),(24, 12, -261349454932860),(23, 75, -941900246406183),(22, 24, -309347802416706),(21, 36, -1265951486990043),(20, 9, -304322921992011),(19, 18, -608645843984022),(18, 6, -195900588921156),(17, 6, -195900588921156),(16, 3, -98012350158828),(15, 27, 15708606184395),(14, 12, -275819754924123),(13, 3, -69099878309631),(12, 15, -218855527271418),(11, 6, -90788399408370),(10, 9, -314389217638107),(9, 3, -101096011849983),(8, 6, -202192023699966),(7, 3, -98012350158828),(6, 3, -98012350158828),(5, 3, -98061994717428),(4, 1, -30045487296100),(3, 2, -60090974592200),(2, 1, -30053761389200),(1, 1, -30053761389200),(0, 1, -30057898435750)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10381

namespace NOTTKernel.R10381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10381

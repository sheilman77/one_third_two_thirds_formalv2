import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063652549968,[],[[31164206261480000,7,4,5],[27969937584150000,7,5,6],[1665758861060000000000,5,6,7],[644795928511000,12,3,6],[1776030825866000000,27,8688],[79565687460000000,1,0],[79565687460000000,1,1],[79565687460000000,1,2],[79565687460000000,1,3],[79565687460000000,1,4],[79565687460000000,1,5],[79565687460000000,1,6],[79565687460000000,1,7]]⟩
def wire : List Int := (([8,6,-12378897508212,27,0,0,0,1839683375832,-10656184955196,0,1,1,0,1831726807086,-10656184955196,1,0,7956568746,2,1,1,1831726807086,0,1,0,7956568746,3,2,1,1823770238340,0,2,2,15913137492,1,15913137492,5,2,1,4184721898055,-10656184955196,1,1,-4705990181938,7,3,1,4951351675939] ++ ([0,2,5,-2299889333652,3,-9382744312797,9,2,1,1178974309829,-10656184955196,1,1,1305504994514,11,3,1,1171017741083,0,2,9,23869706238,3,1958257491771,13,3,1,3531969400798,-10656184955196,2,9,-7058985272907,5,1958257491771,15,4,1,4298599178682,0,3,13,-3066519111536,11,-12510325750396,7,2611009989028,23,4] ++ [1,1052388134416,0,1,7,15595854166092,31,5,1,399635637159,0,2,23,3263762486285,15,19494817707615,39,4,1,4567629176272,0,1,7,1534889998668,47,5,1,3914876679015,0,2,39,3263762486285,15,1918612498335,55,5,1,668665634749,0,2,39,19494817707615,23,1918612498335,63,6,1,15913137492])) ++ ([0,3,55,3916514983542,47,23393781249138,31,2302334998002,69,3,1,4287037294115,-10656184955196,1,5,-306946188180,71,4,1,5053667071999,0,2,69,-3066519111536,7,-409261584240,77,4,1,3634284796858,-10656184955196,2,69,2611009989028,13,-409261584240,79,5,1,4400914574742,0,3,77,-3833148889420,71,3263762486285,15,-511576980300] ++ ([87,5,1,1154703530476,0,2,71,19494817707615,23,-511576980300,95,6,1,501951033219,0,3,87,3916514983542,79,23393781249138,31,-613892376360,103,5,1,4669944572332,0,2,71,1918612498335,39,-511576980300,111,6,1,4017192075075,0,3,103,3916514983542,79,2302334998002,47,-613892376360,119,6,1,770981030809] ++ [0,3,103,23393781249138,87,2302334998002,55,-613892376360,127,7,1,118228533552,0,4,119,4569267480799,111,27292744790661,95,2686057497669,63,-716207772420,255,8,1,0,0,1,127,945828268416])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255],27,255,-12378897508212,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1839683375832,-10656184955196,10853778720715,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1831726807086,-10656184955196,10845822151969,[(0, 7956568746)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] [⟨2,1831726807086,0,11490618080480,[(0, 7956568746)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,1823770238340,0,11474704942988,[(2, 15913137492),(1, 15913137492)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4184721898055,-10656184955196,19091682812723,[(1, -4705990181938)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4951351675939,0,21391572146375,[(5, -2299889333652),(3, -9382744312797)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1178974309829,-10656184955196,9540317157455,[(1, 1305504994514)],[9,11,13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1171017741083,0,9516447451217,[(9, 23869706238),(3, 1958257491771)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3531969400798,-10656184955196,18960254090077,[(9, -7058985272907),(5, 1958257491771)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4298599178682,0,22026773201613,[(13, -3066519111536),(11, -12510325750396),(7, 2611009989028)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1052388134416,0,5795717980283,[(7, 15595854166092)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,399635637159,0,2531955493998,[(23, 3263762486285),(15, 19494817707615)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4567629176272,0,23640953187153,[(7, 1534889998668)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3914876679015,0,23623401745134,[(39, 3263762486285),(15, 1918612498335)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,668665634749,0,4146135479538,[(39, 19494817707615),(23, 1918612498335)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,15913137492,0,229620495996,[(55, 3916514983542),(47, 23393781249138),(31, 2302334998002)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,4287037294115,-10656184955196,23976699345706,[(5, -306946188180)],[69,71,77,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5053667071999,0,27043218457242,[(69, -3066519111536),(7, -409261584240)],[71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,3634284796858,-10656184955196,23192518125803,[(69, 2611009989028),(13, -409261584240)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4400914574742,0,27025667015223,[(77, -3833148889420),(71, 3263762486285),(15, -511576980300)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1154703530476,0,7548400749627,[(71, 19494817707615),(23, -511576980300)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,501951033219,0,3631885766085,[(87, 3916514983542),(79, 23393781249138),(31, -613892376360)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,4669944572332,0,28908876998353,[(71, 1918612498335),(39, -511576980300)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4017192075075,0,28238573059077,[(103, 3916514983542),(79, 2302334998002),(47, -613892376360)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,770981030809,0,5515095749215,[(103, 23393781249138),(87, 2302334998002),(55, -613892376360)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,118228533552,0,945828268416,[(119, 4569267480799),(111, 27292744790661),(95, 2686057497669),(63, -716207772420)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 945828268416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(26, 114, 714628148046698),(25, 114, 606803725447274),(24, 20, 5327923564962),(23, 33, -577973362580045),(22, 7, -136638521494592),(21, 33, 33678578702899),(20, 7, -24150808155200),(19, 15, -299663595658872),(18, 3, -80803040202116),(17, 4, -84530545858438),(16, 1, -28040062264780),(15, 28, 85138578256348),(14, 6, -10072206257066),(13, 11, -196869059141445),(12, 3, -58247694688594),(11, 11, -14076524964933),(10, 3, -16064802186322),(9, 8, -163761551898386),(8, 2, -54555464757884),(7, 3, -31835106859120),(6, 1, -21721620900148),(5, 3, -62852364684598),(4, 1, -27733116076600),(3, 2, -24710055603948),(2, 1, -12370940939466),(1, 1, -23027125894662),(0, 1, -23035082463408)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05645

namespace NOTTKernel.R05645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05645

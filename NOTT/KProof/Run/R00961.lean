import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,223],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034467290469,[],[[48972994891980000,7,6,7],[2011455125928000000000,5,7,8],[102700510802000,12,5,7],[149427243703600000000,26,8,20,177],[38296989410000000,1,0],[38296989410000000,1,1],[38296989410000000,1,2],[38296989410000000,1,3],[38296989410000000,1,4],[38296989410000000,1,5],[38296989410000000,1,6],[38296989410000000,1,7],[38296989410000000,1,8]]⟩
def wire : List Int := (([9,4,-24896153671088,26,0,0,0,3023012164540,0,0,1,1,1,3019182465599,0,1,0,3829698941,2,1,1,3019182465599,0,1,0,3829698941,3,2,1,3015352766658,0,2,2,7659397882,1,7659397882,5,2,1,3015352766658,0,1,1,7659397882,7,3,1,3011523067717] ++ ([0,2,5,11489096823,3,11489096823,9,2,1,3015352766658,0,1,1,7659397882,11,3,1,3011523067717,0,2,9,11489096823,3,11489096823,13,3,1,3011523067717,0,2,9,11489096823,5,11489096823,15,4,1,3007693368776,0,3,13,15318795764,11,15318795764,7,15318795764,23,4] ++ [1,3007693368776,0,1,7,15318795764,31,5,1,6232542583804,0,2,23,-16124246075140,15,-16124246075140,35,3,1,2908822556915,0,1,3,319590629229,39,4,1,2904992857974,0,2,35,15318795764,7,426120838972,43,4,1,2904992857974,0,2,35,15318795764,11,426120838972,47,5,1,2901163159033])) ++ ([0,3,43,19148494705,39,19148494705,15,532651048715,55,5,1,2901163159033,0,2,39,19148494705,23,532651048715,63,6,1,6126012374061,0,3,55,-19349095290168,47,-19349095290168,31,639181258458,95,6,1,114189607625,0,1,31,36710117857074,127,7,1,7659397882,0,2,95,745711468201,63,42828470833253] ++ ([159,6,1,7205802633007,0,1,31,-5839560295218,191,7,1,7099272423264,0,2,159,745711468201,63,-6812820344421,223,7,1,1087449656828,0,2,159,42828470833253,95,-6812820344421,255,8,1,980919447085,0,3,223,852241677944,191,48946823809432,127,-7786080393624,479,8,1,106530209743,0,1,223,7847355576680] ++ [511,9,1,0,0,2,479,958771887687,255,8828275023765])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479,511],26,511,-24896153671088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3023012164540,0,22412074869686,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,3019182465599,0,22408245170745,[(0, 3829698941)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479,511]⟩] [⟨2,3019182465599,0,22408245170745,[(0, 3829698941)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,3015352766658,0,22400585772863,[(2, 7659397882),(1, 7659397882)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3015352766658,0,22400585772863,[(1, 7659397882)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3011523067717,0,22389096676040,[(5, 11489096823),(3, 11489096823)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3015352766658,0,22400585772863,[(1, 7659397882)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3011523067717,0,22389096676040,[(9, 11489096823),(3, 11489096823)],[11,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3011523067717,0,22389096676040,[(9, 11489096823),(5, 11489096823)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3007693368776,0,22373777880276,[(13, 15318795764),(11, 15318795764),(7, 15318795764)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3007693368776,0,22373777880276,[(7, 15318795764)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6232542583804,0,38498023955416,[(23, -16124246075140),(15, -16124246075140)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2908822556915,0,24556037463695,[(3, 319590629229)],[35,39,43,47,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2904992857974,0,24540718667931,[(35, 15318795764),(7, 426120838972)],[39,47,55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2904992857974,0,24540718667931,[(35, 15318795764),(11, 426120838972)],[43,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2901163159033,0,24521570173226,[(43, 19148494705),(39, 19148494705),(15, 532651048715)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2901163159033,0,24521570173226,[(39, 19148494705),(23, 532651048715)],[55,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6126012374061,0,43870665463394,[(55, -19349095290168),(47, -19349095290168),(31, 639181258458)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,114189607625,0,1787906098342,[(31, 36710117857074)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7659397882,0,1042194630141,[(95, 745711468201),(63, 42828470833253)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,7205802633007,0,51634598297620,[(31, -5839560295218)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,7099272423264,0,57775098833197,[(159, 745711468201),(63, -6812820344421)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1087449656828,0,8806127464367,[(159, 42828470833253),(95, -6812820344421)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,980919447085,0,8828275023765,[(223, 852241677944),(191, 48946823809432),(127, -7786080393624)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,106530209743,0,958771887687,[(223, 7847355576680)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 958771887687),(255, 8828275023765)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 140, 522253564206250),(24, 22, 6783850594532),(23, 118, -547359720721666),(22, 22, -165857972092428),(21, 48, -2340370491375970),(20, 11, -515038293572396),(19, 48, -35596258126820),(18, 11, -46991833897184),(17, 37, -1581460671210208),(16, 8, -195320548639318),(15, 18, -439291508544562),(14, 5, -122440674213954),(13, 5, -122440674213954),(12, 2, -49130147890072),(11, 11, -450803130324998),(10, 3, -74573570045034),(9, 8, -198862853453424),(8, 2, -49746350954884),(7, 3, -74619526432326),(6, 1, -24884664574265),(5, 3, -74619526432326),(4, 1, -24884664574265),(3, 2, -49769329148530),(2, 1, -24892323972147),(1, 1, -24892323972147),(0, 1, -24896153671088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00961

namespace NOTTKernel.R00961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,223],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00961

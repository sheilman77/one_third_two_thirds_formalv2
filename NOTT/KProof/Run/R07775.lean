import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029213235280,[],[[23386048931700000,7,5,6],[2060681053574000000000,5,6,7],[2661395106830000,12,4,6],[146965947321300000000,25,7,20,173],[36516544100000000,1,0],[36516544100000000,1,1],[36516544100000000,1,2],[36516544100000000,1,3],[36516544100000000,1,4],[36516544100000000,1,5],[36516544100000000,1,6],[36516544100000000,1,7]]⟩
def wire : List Int := (([8,1,-21185452472416,17,0,0,0,2968532181705,0,0,1,1,1,2964880527295,0,1,0,3651654410,2,1,1,2964880527295,0,1,0,3651654410,3,2,1,2961228872885,0,2,2,7303308820,1,7303308820,5,2,1,2961228872885,0,1,1,7303308820,7,3,1,2957577218475] ++ [0,2,5,10954963230,3,10954963230,15,4,1,5595866863837,0,1,7,-10553158581448,23,4,1,292530457235,0,1,7,10660187044960,31,5,1,2930820102597,0,2,23,-13191448226810,15,13325233806200,47,5,1,2672350070060,0,1,15,14617583968885,63,6,1,7303308820,0,2,47,15990280567440]) ++ ([31,17541100762662,79,5,1,6470853102279,0,1,15,-4374931192210,95,6,1,3805806341039,0,2,79,15990280567440,31,-5249917430652,111,6,1,3547336308502,0,2,79,17541100762662,47,-5249917430652,127,7,1,882289547262,0,3,111,18655327328680,95,20464617556439,63,-6124903669094,223,7,1,2923516793777,0,1] ++ [95,6176026830834,255,8,1,0,0,2,223,23388134350216,127,7058316378096]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,223,255],17,255,-21185452472416,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2968532181705,0,15965162216274,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2964880527295,0,15961510561864,[(0, 3651654410)],[1,3,5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨2,2964880527295,0,15961510561864,[(0, 3651654410)],[2,3,7,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2961228872885,0,15954207253044,[(2, 7303308820),(1, 7303308820)],[3,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2961228872885,0,15954207253044,[(1, 7303308820)],[5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2957577218475,0,15943252289814,[(5, 10954963230),(3, 10954963230)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5595866863837,0,31541277245327,[(7, -10553158581448)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,292530457235,0,5283065244854,[(7, 10660187044960)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,2930820102597,0,18474513471664,[(23, -13191448226810),(15, 13325233806200)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2672350070060,0,16923693276442,[(15, 14617583968885)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,7303308820,0,933412709002,[(47, 15990280567440),(31, 17541100762662)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6470853102279,0,43254744469438,[(15, -4374931192210)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3805806341039,0,27522933934535,[(79, 15990280567440),(31, -5249917430652)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3547336308502,0,25713643706776,[(79, 17541100762662),(47, -5249917430652)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,882289547262,0,7058316378096,[(111, 18655327328680),(95, 20464617556439),(63, -6124903669094)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,2923516793777,0,23388134350216,[(95, 6176026830834)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 23388134350216),(127, 7058316378096)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(16, 33, 93304269904347),(15, 9, -162478131509958),(14, 24, -124110400811943),(13, 6, -122698698438369),(12, 9, -218062372987464),(11, 3, -108274896958842),(10, 9, -24338718344295),(9, 3, -51297351475557),(8, 6, -126258813147030),(7, 3, -31510066502988),(6, 3, -95150103382212),(5, 3, -63490627637868),(4, 1, -21174497509186),(3, 2, -42348995018372),(2, 1, -21181800818006),(1, 1, -21181800818006),(0, 1, -21185452472416)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07775

namespace NOTTKernel.R07775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07775

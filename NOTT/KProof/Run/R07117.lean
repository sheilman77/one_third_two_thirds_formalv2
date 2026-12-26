import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[176085482274700000,4,5,6],[33039446347300000,7,5,6],[2184791086419000000000,5,6,7],[137520472805200000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-22591536209773,22,0,0,0,2850409456102,0,0,1,1,1,2837909456102,0,1,0,12500000000,2,1,1,2837909456102,0,1,0,12500000000,3,2,1,2825409456102,0,2,2,25000000000,1,25000000000,5,2,1,2825409456102,0,1,1,25000000000,7,3,1,5947086212580] ++ [0,2,5,-9365030269434,3,-9365030269434,11,3,1,2812909456102,0,1,3,37500000000,15,4,1,6062776443676,0,2,11,-12999467950296,7,-462760924384,21,3,1,2812909456102,0,1,5,37500000000,23,4,1,5934586212580,0,2,21,-12486707025912,7,50000000000,31,5,1,6050276443676,0,2]) ++ ([23,-578451155480,15,62500000000,47,5,1,36091316141,0,1,15,30133425637675,63,6,1,23591316141,0,2,47,75000000000,31,36160110765210,71,4,1,6501613266124,0,1,7,-2218108214176,79,5,1,6617303497220,0,2,71,-578451155480,15,-2772635267720,87,5,1,6489113266124,0,2,71,62500000000] ++ ([23,-2772635267720,95,6,1,6604803497220,0,3,87,-694141386576,79,75000000000,31,-3327162321264,111,6,1,590618369685,0,2,79,36160110765210,47,-3327162321264,127,7,1,578118369685,0,3,111,87500000000,95,42186795892745,63,-3881689374808,215,6,1,5910994896439,0,1,87,3468710218110,223,7,1,6026685127535] ++ [0,2,215,-809831617672,95,4046828587795,255,8,1,0,0,2,223,48213481020280,127,4624946957480])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255],22,255,-22591536209773,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2850409456102,0,18027215270051,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨1,2837909456102,0,18014715270051,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2837909456102,0,18014715270051,[(0, 12500000000)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,2825409456102,0,17989715270051,[(2, 25000000000),(1, 25000000000)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2825409456102,0,21123892026529,[(1, 25000000000)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5947086212580,0,30488922295963,[(5, -9365030269434),(3, -9365030269434)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2812909456102,0,17952215270051,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6062776443676,0,30951683220347,[(11, -12999467950296),(7, -462760924384)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2812909456102,0,23838210166490,[(5, 37500000000)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5934586212580,0,36324917192402,[(21, -12486707025912),(7, 50000000000)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6050276443676,0,36903368347882,[(23, -578451155480),(15, 62500000000)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,36091316141,0,818257582672,[(15, 30133425637675)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,23591316141,0,743257582672,[(47, 75000000000),(31, 36160110765210)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,6501613266124,0,40294106567210,[(7, -2218108214176)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6617303497220,0,40872557722690,[(71, -578451155480),(15, -2772635267720)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,6489113266124,0,46117601463649,[(71, 62500000000),(23, -2772635267720)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6604803497220,0,46811742850225,[(87, -694141386576),(79, 75000000000),(31, -3327162321264)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,590618369685,0,4712446957480,[(79, 36160110765210),(47, -3327162321264)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,578118369685,0,4624946957480,[(111, 87500000000),(95, 42186795892745),(63, -3881689374808)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5910994896439,0,47403649402608,[(87, 3468710218110)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6026685127535,0,48213481020280,[(215, -809831617672),(95, 4046828587795)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 48213481020280),(127, 4624946957480)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(21, 82, 807831268271520),(20, 31, -993294212178169),(19, 7, -219644036297565),(18, 51, 70635273989529),(17, 13, -31052832243276),(16, 24, -865105240663980),(15, 7, -243925007824335),(14, 8, -286187544416100),(13, 3, -102411524080149),(12, 14, 7516396718217),(11, 5, -17510362342536),(10, 9, -300789237826137),(9, 4, -130610442673306),(8, 1, -22516536209773),(7, 5, -168177490530911),(6, 2, -45033072419546),(5, 3, -95757199437621),(4, 1, -22554036209773),(3, 2, -45108072419546),(2, 1, -22579036209773),(1, 1, -22579036209773),(0, 1, -22591536209773)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07117

namespace NOTTKernel.R07117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07117

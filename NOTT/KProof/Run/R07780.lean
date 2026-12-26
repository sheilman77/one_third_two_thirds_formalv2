import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023937134696,[],[[32394645859300000,7,3,4],[23867013450250000,2,5,6],[29736817784900000,7,6,7],[165475668328750000000,25,7,20,173],[29921418370000000,1,0],[29921418370000000,1,1],[29921418370000000,1,2],[29921418370000000,1,3],[29921418370000000,1,4],[29921418370000000,1,5],[29921418370000000,1,6],[29921418370000000,1,7]]⟩
def wire : List Int := (([8,1,-25141552490197,23,0,0,0,3333450501269,0,0,1,1,1,3330458359432,0,1,0,2992141837,2,1,1,4069566965476,0,1,0,-736116464207,3,2,1,4066574823639,0,2,2,5984283674,1,-1472232928414,5,2,1,3327466217595,0,1,1,5984283674,7,3,1,4868751604635] ++ [0,2,5,-4623856161120,3,-2406530342988,15,4,1,821125954036,0,1,7,16190502602396,23,4,1,8105224048728,0,1,7,-12945889776372,31,5,1,4057598398129,0,2,23,20238128252995,15,-16182362220465,47,5,1,340793543194,0,1,15,2401662054210,63,6,1,3577265987287,0,2,47,-19418834664558]) ++ ([31,2881994465052,95,6,1,819156140764,0,1,31,19430653544190,127,7,1,338823729922,0,2,95,3362326875894,63,22669095801555,130,2,1,3730743235554,0,1,2,677647459844,131,3,1,3727751093717,0,2,130,8976425511,3,1016471189766,135,4,1,4529927874713,0,2,131,-3208707123984,7,1355294919688] ++ ([143,5,1,482302224114,0,2,135,20238128252995,15,1694118649610,151,5,1,7766400318806,0,2,135,-16182362220465,23,1694118649610,159,6,1,3718774668207,0,3,151,24285753903594,143,-19418834664558,31,2032942379532,175,6,1,1969813272,0,2,143,2881994465052,47,2032942379532,191,7,1,3238442257365,0,3] ++ [175,-22655307108651,159,3362326875894,63,2371766109454,223,7,1,480332410842,0,2,159,22669095801555,95,2371766109454,255,8,1,0,0,3,223,3842659286736,191,25907538058920,127,2710589839376])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,130,131,135,143,151,159,175,191,223,255],23,255,-25141552490197,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3333450501269,0,19262458250798,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,130,131,135,143,151,159,175,191,223,255]⟩] [⟨1,3330458359432,0,19259466108961,[(0, 2992141837)],[1,3,5,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4069566965476,0,21476791927093,[(0, -736116464207)],[2,3,7,15,23,31,47,63,95,127,130,131,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,4066574823639,0,21470807643419,[(2, 5984283674),(1, -1472232928414)],[3,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3327466217595,0,19253481825287,[(1, 5984283674)],[5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4868751604635,0,23877337986407,[(5, -4623856161120),(3, -2406530342988)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,821125954036,0,7686835384011,[(7, 16190502602396)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8105224048728,0,45741698512455,[(7, -12945889776372)],[23,31,63,95,127,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4057598398129,0,25503570259460,[(23, 20238128252995),(15, -16182362220465)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,340793543194,0,5285173329801,[(15, 2401662054210)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3577265987287,0,25379685640931,[(47, -19418834664558),(31, 2881994465052)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,819156140764,0,6072916715270,[(31, 19430653544190)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,338823729922,0,2710589839376,[(95, 3362326875894),(63, 22669095801555)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨13,3730743235554,0,23172622969843,[(2, 677647459844)],[130,131,135,143,151,159,175,191,223,255]⟩] [⟨14,3727751093717,0,23163646544332,[(130, 8976425511),(3, 1016471189766)],[131,135,143,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4529927874713,0,26372353668316,[(131, -3208707123984),(7, 1355294919688)],[135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,482302224114,0,6134225415321,[(135, 20238128252995),(15, 1694118649610)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,7766400318806,0,50797508991885,[(135, -16182362220465),(23, 1694118649610)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,3718774668207,0,26511755088291,[(151, 24285753903594),(143, -19418834664558),(31, 2032942379532)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1969813272,0,3252230950269,[(143, 2881994465052),(47, 2032942379532)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3238442257365,0,25907538058920,[(175, -22655307108651),(159, 3362326875894),(63, 2371766109454)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,480332410842,0,3842659286736,[(159, 22669095801555),(95, 2371766109454)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3842659286736),(191, 25907538058920),(127, 2710589839376)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,130,131,135,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(22, 90, 209697883262448),(21, 30, -39909237064170),(20, 45, -1036304838873351),(19, 12, -79460825259897),(18, 24, -562579249080444),(17, 9, -386154245671557),(16, 9, -80222125694493),(15, 6, -168252788109195),(14, 3, -75640580637021),(13, 1, -25200021494560),(12, 15, -35865879644151),(11, 6, -35618883877770),(10, 9, -224442819235740),(9, 3, -31275476889468),(8, 6, -152202805142910),(7, 3, -125889640188402),(6, 3, -38480463052098),(5, 3, -87051970859286),(4, 1, -25132576064686),(3, 2, -52482477947504),(2, 1, -25877668954404),(1, 1, -25138560348360),(0, 1, -25141552490197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,18,[]⟩,⟨3,16,[]⟩,⟨5,15,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,5,[]⟩,⟨131,4,[]⟩,⟨135,3,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07780

namespace NOTTKernel.R07780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07780

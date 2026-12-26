import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47,303],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033933643650,[],[[34885017461560000,7,7,8],[33984077853460000000,1,9],[1604985579019000000000,5,8,9],[1511498253844000,28,6,8,5],[33933643650000000,1,0],[33933643650000000,1,1],[33933643650000000,1,2],[33933643650000000,1,3],[33933643650000000,1,4],[33933643650000000,1,5],[33933643650000000,1,6],[33933643650000000,1,7],[33933643650000000,1,8]]⟩
def wire : List Int := (([10,7,-35575363753890,27,0,0,0,3428948064630,0,0,1,1,0,3425554700265,0,1,0,3393364365,2,1,0,3425554700265,0,1,0,3393364365,3,2,1,3422161335900,0,2,2,6786728730,1,6786728730,5,2,1,3422161335900,0,1,1,6786728730,7,3,1,3418767971535] ++ ([0,2,5,10180093095,3,10180093095,11,3,1,3418767971535,0,1,3,10180093095,15,4,1,3415374607170,0,2,11,13573457460,7,13573457460,21,3,1,3418767971535,0,1,5,10180093095,23,4,1,3415374607170,0,2,21,13573457460,7,13573457460,31,5,1,3411981242805,0,2] ++ [23,16966821825,15,16966821825,47,5,1,5884033930832,0,1,15,-12343296618310,63,6,1,5880640566467,0,2,47,20360186190,31,-14811955941972,95,6,1,1897089624596,0,1,31,9089349709254,127,7,1,4365748948258,0,2,95,-17280615265634,63,10604241327463,191,7,1,1521678346939,0,1,63,30512735536696])) ++ ([255,8,1,6786728730,0,2,191,12119132945672,127,34871697756224,303,6,1,7670669408429,0,1,47,-10719812865582,319,7,1,7667276044064,0,2,303,23753550555,63,-12506448343179,383,8,1,6152384425855,0,2,319,12119132945672,127,-14293083820776,447,8,1,3308313824536,0,2,319,34871697756224,191,-14293083820776] ++ ([511,9,1,1793422206327,0,3,447,13634024563881,383,39230659975752,255,-16079719298373,815,7,1,5877247202102,0,1,303,12553955444289,831,8,1,5873853837737,0,2,815,27146914920,319,14347377650616,895,9,1,4358962219528,0,2,831,13634024563881,383,16140799856943,959,9,1,1514891618209,0,2,831,39230659975752] ++ [447,16140799856943,1023,10,1,0,0,3,959,15148916182090,895,43589622195280,511,17934222063270])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023],27,1023,-35575363753890,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3428948064630,0,28585835430216,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend [⟨1,3425554700265,0,28582442065851,[(0, 3393364365)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] [⟨2,3425554700265,0,28582442065851,[(0, 3393364365)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩])) (HAppend.hAppend [⟨3,3422161335900,0,28575655337121,[(2, 6786728730),(1, 6786728730)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3422161335900,0,28575655337121,[(1, 6786728730)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3418767971535,0,28565475244026,[(5, 10180093095),(3, 10180093095)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3418767971535,0,28565475244026,[(3, 10180093095)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3415374607170,0,28551901786566,[(11, 13573457460),(7, 13573457460)],[15,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3418767971535,0,28565475244026,[(5, 10180093095)],[21,23,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3415374607170,0,28551901786566,[(21, 13573457460),(7, 13573457460)],[23,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3411981242805,0,28534934964741,[(23, 16966821825),(15, 16966821825)],[31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5884033930832,0,44506731433455,[(15, -12343296618310)],[47,63,127,191,255,303,319,383,447,511,815,831,895,959,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5880640566467,0,44486371247265,[(47, 20360186190),(31, -14811955941972)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1897089624596,0,19445585255487,[(31, 9089349709254)],[95,127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4365748948258,0,36726200521121,[(95, -17280615265634),(63, 10604241327463)],[127,255,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1521678346939,0,13973635710569,[(63, 30512735536696)],[191,255,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,6786728730,0,1854502764897,[(191, 12119132945672),(127, 34871697756224)],[255,511,1023]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7670669408429,0,66185167345812,[(47, -10719812865582)],[303,319,383,447,511,815,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,7667276044064,0,66161413795257,[(303, 23753550555),(63, -12506448343179)],[319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨19,6152384425855,0,57164882039022,[(319, 12119132945672),(127, -14293083820776)],[383,511,895,1023]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3308313824536,0,31289716039033,[(319, 34871697756224),(191, -14293083820776)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,1793422206327,0,17934222063270,[(447, 13634024563881),(383, 39230659975752),(255, -16079719298373)],[511,1023]⟩])) (HAppend.hAppend (List.replicate 303 (default : Site)) (HAppend.hAppend [⟨22,5877247202102,0,54406723072762,[(303, 12553955444289)],[815,831,895,959,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5873853837737,0,54379576157842,[(815, 27146914920),(319, 14347377650616)],[831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,4358962219528,0,43589622195280,[(831, 13634024563881),(383, 16140799856943)],[895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,1514891618209,0,15148916182090,[(831, 39230659975752),(447, 16140799856943)],[959,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(959, 15148916182090),(895, 43589622195280),(511, 17934222063270)],[1023]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,815,831,895,959]⟩
def initial : Sparse.Cells := [(26, 235, 946083581994456),(25, 57, -606734626125239),(24, 66, -2308883641617545),(23, 24, -1117860823620585),(22, 5, -230252920749215),(21, 112, -1887334308616610),(20, 33, -963056037201821),(19, 42, -2196153001521710),(18, 19, -1160343812807674),(17, 5, -293022697970660),(16, 37, -230786185442935),(15, 14, -265171308271539),(14, 23, -937331786803956),(13, 9, -237916022212449),(12, 14, -692349605785283),(11, 5, -239423633642750),(10, 9, -319720169595735),(9, 4, -142165720440960),(8, 1, -35555003567700),(7, 5, -177707150551200),(6, 2, -71110007135400),(5, 3, -106665010703100),(4, 1, -35565183660795),(3, 2, -71130367321590),(2, 1, -35571970389525),(1, 1, -35571970389525),(0, 1, -35575363753890)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,10,[]⟩,⟨23,9,[]⟩,⟨31,8,[]⟩,⟨47,5,[]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨191,4,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨815,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R09565

namespace NOTTKernel.R09565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47,303],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09565

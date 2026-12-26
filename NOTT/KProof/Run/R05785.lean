import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002131891304,[],[[557334350185100000,0,1,2],[334897786033600000,0,4,5],[66707616971800000,0,6,7],[410602468095000000,27,8688],[2664864130000000,1,0],[2664864130000000,1,1],[2664864130000000,1,2],[2664864130000000,1,3],[2664864130000000,1,4],[2664864130000000,1,5],[2664864130000000,1,6],[2664864130000000,1,7]]⟩
def wire : List Int := (([8,6,-6779789092250,22,0,0,0,412734359399,-2463614808570,0,1,1,0,412467872986,-2463614808570,1,0,266486413,2,1,1,412467872986,0,1,0,266486413,3,2,1,412201386573,0,2,2,532972826,1,532972826,5,2,1,412201386573,-2463614808570,1,1,5573876474677,7,3,1,411934900160] ++ [0,2,5,799459239,3,799459239,9,2,1,412201386573,-2463614808570,1,1,532972826,11,3,1,411934900160,0,2,9,799459239,3,799459239,13,3,1,411934900160,-2463614808570,2,9,5574142961090,5,799459239,15,4,1,411668413747,0,3,13,1065945652,11,1065945652,7,1065945652,23,4]) ++ ([1,411668413747,0,1,7,1065945652,31,5,1,411401927334,0,2,23,1332432065,15,1332432065,39,4,1,411668413747,0,1,7,3350043805988,47,5,1,411401927334,0,2,39,1332432065,15,3350310292401,55,5,1,411401927334,0,2,39,1332432065,23,1332432065,63,6,1,411135440921] ++ ([0,3,55,1598918478,47,1598918478,31,1598918478,79,5,1,411401927334,0,1,15,1332432065,95,6,1,411135440921,0,2,79,1598918478,31,1598918478,111,6,1,411135440921,0,2,79,3350576778814,47,1598918478,127,7,1,410868954508,0,3,111,1865404891,95,1865404891,63,1865404891] ++ [191,7,1,266486413,0,1,63,3543158851274,255,8,1,0,0,2,191,2131891304,127,3286951636064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255],22,255,-6779789092250,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,412734359399,-2463614808570,3294413255628,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] [⟨1,412467872986,-2463614808570,3294146769215,[(0, 266486413)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,412467872986,0,3294146769215,[(0, 266486413)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,412201386573,0,3293613796389,[(2, 532972826),(1, 532972826)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,412201386573,-2463614808570,3293613796389,[(1, 5573876474677)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,411934900160,0,3292814337150,[(5, 799459239),(3, 799459239)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,412201386573,-2463614808570,3293613796389,[(1, 532972826)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,411934900160,0,3292814337150,[(9, 799459239),(3, 799459239)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,411934900160,-2463614808570,3292814337150,[(9, 5574142961090),(5, 799459239)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,411668413747,0,3291748391498,[(13, 1065945652),(11, 1065945652),(7, 1065945652)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,411668413747,0,3291748391498,[(7, 1065945652)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,411401927334,0,3290415959433,[(23, 1332432065),(15, 1332432065)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,411668413747,0,3291748391498,[(7, 3350043805988)],[39,47,55,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,411401927334,0,3290415959433,[(39, 1332432065),(15, 3350310292401)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,411401927334,0,3290415959433,[(39, 1332432065),(23, 1332432065)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,411135440921,0,3288817040955,[(55, 1598918478),(47, 1598918478),(31, 1598918478)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,411401927334,0,3290415959433,[(15, 1332432065)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,411135440921,0,3288817040955,[(79, 1598918478),(31, 1598918478)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,411135440921,0,3288817040955,[(79, 3350576778814),(47, 1598918478)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,410868954508,0,3286951636064,[(111, 1865404891),(95, 1865404891),(63, 1865404891)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,266486413,0,2131891304,[(63, 3543158851274)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 2131891304),(127, 3286951636064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(21, 94, 26451573501702),(20, 28, 12150172326730),(19, 66, -202697099761764),(18, 19, -26065680814622),(17, 19, -89696260161006),(16, 8, -37486303862887),(15, 28, -87058275508942),(14, 6, -19461130191620),(13, 11, -15401579285505),(12, 3, -4711095601501),(11, 11, -52240335749201),(10, 3, -14758029182509),(9, 8, -37496963319407),(8, 2, -7336922960982),(7, 3, -20334570521316),(6, 1, -9242604441581),(5, 3, -14761227019465),(4, 1, -3669260939730),(3, 2, -13557979266022),(2, 1, -6779522605837),(1, 1, -9243137414407),(0, 1, -9243403900820)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,123,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩,⟨5,31,[]⟩]
def batchB003 : List Choice := [⟨7,16,[]⟩,⟨9,33,[]⟩,⟨11,14,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩]
def batchB009 : List Choice := [⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 17, 9226783438225943866823962266765284684034132525274050169836632384555738946110596842822449868390373023705264694525412835951377009281965964795396463741662118349649471728852139825221235062485174245466590769479350728066135648144878925080833157393744372690595733190472453430633581623770826163430877097559683664247565136038309365076130124471527745336199449991089275958899918877371856009573718591960949949418517176115628555463462651079075586929062812950036096337352502367987445560781162154144550174193191691268129100971290075588312927273604429008471222005126910491114087704706524814845910917141)] 11 123367139616482513008749953415124994)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 697259715700976050697035139322106095973291372637654203909710107066495709999262384841806066800434149075428012993824334354078589878702560088714851064499111472133490102988862973579210346955601017839494022859337117759891787849863629942794377019594174363000529102907662344991929378097296163346519786778443116339764833855134910133021547175596060361084067535328013769467781054444871701)] 4 816375199759),(Sparse.frame 127 [(4503599627370496, 17, 9226783438225943866823962266765284684034132525274050169836632384555738946110596842822449868390373023705264694525412835951377009281965964795396463741662118349649471728852139825221235062485174245466590769479350728066135648144878925080833157393744372690595733190472453430633581623770826163430877097559683664247565136038309365076130124471527745336199449991089275958899918877371856009573718591960949949418517176115628555463462651079075586929062812950036096337352502367987445560781162154144550174193191691268129100971290075588312927273604429008471222005126910491114087704706524814845910917141)] 7 7012609990879497730063)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 123 :=
  Sparse.segment view sB000P00000_1 96 [] [] 27 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB009))
end NOTTKernel.R05785

namespace NOTTKernel.R05785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05785

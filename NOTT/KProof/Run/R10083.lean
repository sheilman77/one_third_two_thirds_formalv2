import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012505093083,[],[[179177649476600000,2,1,2],[28328940209360000,7,5,6],[35835529895320000000,32,8,100,997,9970,3],[13894547870000000,1,0],[13894547870000000,1,1],[13894547870000000,1,2],[13894547870000000,1,3],[13894547870000000,1,4],[13894547870000000,1,5],[13894547870000000,1,6],[13894547870000000,1,7],[13894547870000000,1,8]]⟩
def wire : List Int := (([9,7,-32481968570088,22,0,0,0,3596058082614,0,0,1,1,0,3594668627827,0,1,0,1389454787,2,1,0,11115638295,0,1,0,3584942444319,3,2,1,9726183508,0,2,2,2778909574,1,7169884888638,5,2,1,7176832162572,0,1,1,-7164327069490,7,3,1,3591889718253] ++ [0,2,5,10754827332957,3,-10746490604235,15,4,1,4294616072370,0,1,7,-2810905416468,21,3,1,7175442707785,0,1,5,4168364361,23,4,1,3590500263466,0,2,21,14339769777276,7,5557819148,31,5,1,4293226617583,0,2,23,-3513631770585,15,6947273935,47,5,1,756216787744,0,1]) ++ ([15,17691996423130,63,6,1,754827332957,0,2,47,8336728722,31,21230395707756,79,5,1,7126120638519,0,1,15,-14157522830745,95,6,1,7124731183732,0,2,79,8336728722,31,-16989027396894,111,6,1,3587721353893,0,2,79,21230395707756,47,-16989027396894,127,7,1,3586331899106,0,3,111,9726183509] ++ ([95,24768794992382,63,-19820531963043,159,6,1,4291837162796,0,1,31,8336728722,191,7,1,753437878170,0,2,159,24768794992382,63,9726183509,223,7,1,7123341728945,0,2,159,-19820531963043,95,9726183509,255,8,1,3584942444319,0,3,223,28307194277008,191,-22652036529192,127,11115638296,479,8,1,3538399284626] ++ [0,1,223,28679539554552,511,9,1,0,0,2,479,31845593561634,255,32264481998871])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511],22,511,-32481968570088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3596058082614,0,17352830138230,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨1,3594668627827,0,20934993672975,[(0, 1389454787)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,11115638295,0,13767887693911,[(0, 3584942444319)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,9726183508,0,13765108784337,[(2, 2778909574),(1, 7169884888638)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7176832162572,0,35266426721529,[(1, -7164327069490)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3591889718253,0,24511599388572,[(5, 10754827332957),(3, -10746490604235)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4294616072370,0,27322504805040,[(7, -2810905416468)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,7175442707785,0,41678705367635,[(5, 4168364361)],[21,23,31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3590500263466,0,27338935590359,[(21, 14339769777276),(7, 5557819148)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4293226617583,0,30852567360944,[(23, -3513631770585),(15, 6947273935)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,756216787744,0,9630508381910,[(15, 17691996423130)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,754827332957,0,9622171653188,[(47, 8336728722),(31, 21230395707756)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7126120638519,0,53515719528432,[(15, -14157522830745)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,7124731183732,0,57044392629549,[(79, 8336728722),(31, -16989027396894)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3587721353893,0,32285323820676,[(79, 21230395707756),(47, -16989027396894)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3586331899106,0,32275597637167,[(111, 9726183509),(95, 24768794992382),(63, -19820531963043)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4291837162796,0,34381240462061,[(31, 8336728722)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,753437878170,0,9612445469679,[(159, 24768794992382),(63, 9726183509)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,7123341728945,0,60525133116186,[(159, -19820531963043),(95, 9726183509)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3584942444319,0,32264481998871,[(223, 28307194277008),(191, -22652036529192),(127, 11115638296)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨20,3538399284626,0,31845593561634,[(223, 28679539554552)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 31845593561634),(255, 32264481998871)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(21, 77, 103209030075648),(20, 17, -439280798418612),(19, 60, -1934754181985778),(18, 17, -926832970845996),(17, 17, -251623162663846),(16, 7, -256868342000919),(15, 26, -852724736784504),(14, 6, -202713909795391),(13, 10, -531318166938866),(12, 3, -155493286244801),(11, 10, -168233647444691),(10, 3, -59944728483176),(9, 7, -256926699101973),(8, 4, -129872296088872),(7, 1, -39640737820430),(6, 3, -113020717752566),(5, 3, -104588001503162),(4, 1, -39644906184791),(3, 2, -54204941442858),(2, 1, -28897026125769),(1, 1, -32480579115301),(0, 1, -32481968570088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,18,[]⟩,⟨7,18,[]⟩,⟨15,13,[]⟩]
def batchB004 : List Choice := [⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10083

namespace NOTTKernel.R10083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10083

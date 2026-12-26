import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018951506955,[],[[17436839176910000,7,6,7],[1743683917691000000000,5,7,8],[3256316082309000,28,5,7,5],[32563160823090000000,32,8,100,997,9970,5],[21057229950000000,1,0],[21057229950000000,1,1],[21057229950000000,1,2],[21057229950000000,1,3],[21057229950000000,1,4],[21057229950000000,1,5],[21057229950000000,1,6],[21057229950000000,1,7],[21057229950000000,1,8]]⟩
def wire : List Int := (([9,7,-27561525711776,22,0,0,0,3275267589263,0,0,1,1,0,3273161866268,0,1,0,2105722995,2,1,0,3273161866268,0,1,0,2105722995,3,2,1,3271056143273,0,2,2,4211445990,1,4211445990,5,2,1,3271056143273,0,1,1,4211445990,7,3,1,3268950420278] ++ [0,2,5,6317168985,3,6317168985,11,3,1,3268950420278,0,1,3,6317168985,15,4,1,3266844697283,0,2,11,8422891980,7,8422891980,21,3,1,3268950420278,0,1,5,6317168985,23,4,1,3266844697283,0,2,21,8422891980,7,8422891980,31,5,1,5441815529722,0,2]) ++ ([23,-10874854162195,15,-10874854162195,43,4,1,10528614974,0,1,11,13033687221216,47,5,1,8422891979,0,2,43,10528614975,15,16292109026520,63,6,1,2183393724418,0,2,47,-13049824994634,31,19550530831824,95,6,1,3262633251294,0,1,31,13075093670568,127,7,1,4211445990,0,2,95,22808952637128] ++ ([63,15254275948996,159,6,1,6952341971345,0,1,31,-9063158649738,191,7,1,3693920166041,0,2,159,22808952637128,63,-10573685091361,223,7,1,4773159692917,0,2,159,15254275948996,95,-10573685091361,255,8,1,1514737887613,0,3,223,26067374442432,191,17433458227424,127,-12084211532984,479,8,1,3258421805304,0,1] ++ [223,12117903100904,511,9,1,0,0,2,479,29325796247736,255,13632640988517])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,479,511],22,511,-27561525711776,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3275267589263,0,16809730584056,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,479,511]⟩] [⟨1,3273161866268,0,16807624861061,[(0, 2105722995)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,3273161866268,0,16807624861061,[(0, 2105722995)],[2,3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,3271056143273,0,16803413415071,[(2, 4211445990),(1, 4211445990)],[3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3271056143273,0,20059729497380,[(1, 4211445990)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3268950420278,0,20053412328395,[(5, 6317168985),(3, 6317168985)],[7,15,23,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3268950420278,0,16797096246086,[(3, 6317168985)],[11,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3266844697283,0,20044989436415,[(11, 8422891980),(7, 8422891980)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3268950420278,0,25486804966138,[(5, 6317168985)],[21,23,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3266844697283,0,25478382074158,[(21, 8422891980),(7, 8422891980)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5441815529722,0,36353236236353,[(23, -10874854162195),(15, -10874854162195)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,10528614974,0,3763409024870,[(11, 13033687221216)],[43,47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8422891979,0,3752880409895,[(43, 10528614975),(15, 16292109026520)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2183393724418,0,16802705404529,[(47, -13049824994634),(31, 19550530831824)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3262633251294,0,24357382092661,[(31, 13075093670568)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,4211445990,0,1548429455533,[(95, 22808952637128),(63, 15254275948996)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6952341971345,0,53875051853069,[(31, -9063158649738)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3693920166041,0,31066099215941,[(159, 22808952637128),(63, -10573685091361)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,4773159692917,0,39700015430949,[(159, 15254275948996),(95, -10573685091361)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1514737887613,0,13632640988517,[(223, 26067374442432),(191, 17433458227424),(127, -12084211532984)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨20,3258421805304,0,29325796247736,[(223, 12117903100904)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 29325796247736),(255, 13632640988517)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(21, 86, 186780042984680),(20, 18, -395120818869921),(19, 68, -872983057823803),(18, 18, -613243074686193),(17, 25, -737587768995426),(16, 9, -427306331643831),(15, 25, -125096121466960),(14, 9, -228062060761077),(13, 16, -346383049623971),(12, 7, -85251148351760),(11, 2, -29030408305180),(10, 9, -345737903796189),(9, 4, -110161873927304),(8, 1, -27548891373806),(7, 5, -137702342409130),(6, 2, -55097782747612),(5, 3, -82646674121418),(4, 1, -27555208542791),(3, 2, -55110417085582),(2, 1, -27559419988781),(1, 1, -27559419988781),(0, 1, -27561525711776)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩,⟨5,22,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,34,[]⟩,⟨15,11,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨43,27,[]⟩]
def batchB009 : List Choice := [⟨47,8,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R08905

namespace NOTTKernel.R08905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08905

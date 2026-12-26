import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063019578711,[],[[333333333333300000,3,4,5,4],[33333333333330000,7,6,7],[166666666666650000000,25,7,20,173],[78774473390000000,1,0],[78774473390000000,1,1],[78774473390000000,1,2],[78774473390000000,1,3],[78774473390000000,1,4],[78774473390000000,1,5],[78774473390000000,1,6],[78774473390000000,1,7]]⟩
def wire : List Int := (([8,1,-25231461407980,26,0,0,0,3396352912043,0,0,1,1,1,3388475464704,0,1,0,7877447339,2,1,1,4216975464704,0,1,0,-820622552661,3,2,1,4209098017365,0,2,2,15754894678,1,-1641245105322,5,2,1,3690598017365,0,1,1,-604245105322,7,3,1,4511220570026] ++ ([0,2,5,-2461867657983,3,-906367657983,11,3,1,4201220570026,0,1,3,23632342017,15,4,1,4503343122687,0,2,11,-1208490210644,7,31509789356,21,3,1,39387236694,0,1,5,10953632342013,23,4,1,860009789355,0,2,21,-3282490210644,7,14604843122684,31,5,1,852132342016,0,2] ++ [23,39387236695,15,18256053903355,47,5,1,7828799008681,0,1,15,-16627279429970,63,6,1,4177588228010,0,2,47,21907264684026,31,-19952735315964,111,6,1,3659088228010,0,1,47,25018264684026,127,7,1,7877447339,0,2,111,25558475464697,63,29187975464697,130,2,1,4209098017365,0,1,2,15754894678])) ++ ([131,3,1,4201220570026,0,2,130,23632342017,3,23632342017,135,4,1,4503343122687,0,2,131,-1208490210644,7,31509789356,139,4,1,4193343122687,0,2,131,31509789356,11,31509789356,143,5,1,4495465675348,0,3,139,-1510612763305,135,39387236695,15,39387236695,151,5,1,852132342016,0,2] ++ ([135,18256053903355,23,39387236695,159,6,1,844254894677,0,3,151,47264684034,143,21907264684026,31,47264684034,175,6,1,7820921561342,0,2,143,-19952735315964,47,47264684034,191,7,1,4169710780671,0,3,175,25558475464697,159,-23278191201958,63,55142131373,239,7,1,3651210780671,0,2,175,29187975464697,111,55142131373] ++ [255,8,1,0,0,3,239,29209686245368,191,33357686245368,127,63019578712])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,130,131,135,139,143,151,159,175,191,239,255],26,255,-25231461407980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3396352912043,0,16412421437526,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,130,131,135,139,143,151,159,175,191,239,255]⟩] [⟨1,3388475464704,0,16404543990187,[(0, 7877447339)],[1,3,5,7,11,15,21,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,4216975464704,0,23051877323519,[(0, -820622552661)],[2,3,7,11,15,23,31,47,63,111,127,130,131,135,139,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,4209098017365,0,23036122428841,[(2, 15754894678),(1, -1641245105322)],[3,7,11,15,23,31,47,63,111,127,131,135,139,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3690598017365,0,17008789095509,[(1, -604245105322)],[5,7,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4511220570026,0,23942490086824,[(5, -2461867657983),(3, -906367657983)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4201220570026,0,26345823420156,[(3, 23632342017)],[11,15,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4503343122687,0,27554313630800,[(11, -1208490210644),(7, 31509789356)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,39387236694,0,6055156753496,[(5, 10953632342013)],[21,23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,860009789355,0,9337646964140,[(21, -3282490210644),(7, 14604843122684)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,852132342016,0,9298259727445,[(23, 39387236695),(15, 18256053903355)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7828799008681,0,50639759727435,[(15, -16627279429970)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4177588228010,0,29250995043409,[(47, 21907264684026),(31, -19952735315964)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3659088228010,0,25621495043409,[(47, 25018264684026)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,7877447339,0,63019578712,[(111, 25558475464697),(63, 29187975464697)],[127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,4209098017365,0,27197955762172,[(2, 15754894678)],[130,131,135,139,143,151,159,175,191,239,255]⟩] [⟨16,4201220570026,0,27174323420155,[(130, 23632342017),(3, 23632342017)],[131,135,139,143,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4503343122687,0,28382813630799,[(131, -1208490210644),(7, 31509789356)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,4193343122687,0,30476146964131,[(131, 31509789356),(11, 31509789356)],[139,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4495465675348,0,31986759727436,[(139, -1510612763305),(135, 39387236695),(15, 39387236695)],[143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,852132342016,0,10126759727444,[(135, 18256053903355),(23, 39387236695)],[151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,844254894677,0,10079495043410,[(151, 47264684034),(143, 21907264684026),(31, 47264684034)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7820921561342,0,58397661710065,[(143, -19952735315964),(47, 47264684034)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4169710780671,0,33357686245368,[(175, 25558475464697),(159, -23278191201958),(63, 55142131373)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,3651210780671,0,29209686245368,[(175, 29187975464697),(111, 55142131373)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 29209686245368),(191, 33357686245368),(127, 63019578712)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,130,131,135,139,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(25, 115, 711597236730557),(24, 26, -465589381611542),(23, 70, -1963257168441209),(22, 21, -982587568624374),(21, 35, -307990392152043),(20, 10, -113052996979010),(19, 16, -442263795166320),(18, 5, -131562934672950),(17, 6, -165401121607540),(16, 3, -78866590171838),(15, 1, -26036329065963),(14, 19, 44756535232452),(13, 5, -96225008402670),(12, 14, -395442490194121),(11, 5, -221316331822800),(10, 9, -104087863947775),(9, 4, -57345747738380),(8, 1, -14874196723950),(7, 5, -138179934672950),(6, 2, -52853893447892),(5, 3, -83003590171838),(4, 1, -25827829065963),(3, 2, -52901158131926),(2, 1, -26052083960641),(1, 1, -25223583960641),(0, 1, -25231461407980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,11,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,13,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07283

namespace NOTTKernel.R07283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07283

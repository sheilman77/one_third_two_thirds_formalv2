import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052196190128,[],[[49623852850110000,7,4,5],[817539537430000000,1,6],[31003305065850000000,1,7],[1868579302193000000000,5,5,7],[65245237660000000,1,0],[65245237660000000,1,1],[65245237660000000,1,2],[65245237660000000,1,3],[65245237660000000,1,4],[65245237660000000,1,5]]⟩
def wire : List Int := (([8,2,-28239593060295,29,0,0,0,3221231602923,0,0,1,1,0,3214707079157,0,1,0,6524523766,2,1,1,6316687243940,0,1,0,-3095455641017,3,2,1,6310162720174,0,2,2,13049047532,1,-6190911282034,5,2,1,3208182555391,0,1,1,13049047532,7,3,1,6303638196408] ++ ([0,2,5,-9286366923051,3,19573571298,9,2,1,3208182555391,0,1,1,13049047532,11,3,1,6303638196408,0,2,9,-9286366923051,3,19573571298,13,3,1,3201658031625,0,2,9,19573571298,5,19573571298,15,4,1,6297113672642,0,3,13,-12381822564068,11,26098095064,7,26098095064,23,4] ++ [1,101327525042,0,1,7,24809242685464,31,5,1,94803001276,0,2,23,32622618830,15,31011553356830,34,2,1,7535389400799,0,1,2,-2437404313718,35,3,1,7528864877033,0,2,34,19573571298,3,-3656106470577,39,4,1,7522340353267,0,2,35,26098095064,7,-4874808627436,43,4,1,7522340353267])) ++ ([0,2,35,26098095064,11,-4874808627436,47,5,1,7515815829501,0,3,43,32622618830,39,32622618830,15,-6093510784295,55,5,1,1320029681901,0,2,39,31011553356830,23,-6093510784295,63,6,1,1313505158135,0,3,55,39147142596,47,37213864028196,31,-7312212941154,95,6,1,13049047533,0,1,31,490523722458] ++ ([127,7,1,1231751204392,0,2,95,-8530915098013,63,572277676201,162,3,1,6303638196407,0,1,34,3695253613176,163,4,1,6297113672641,0,2,162,26098095064,35,4927004817568,167,5,1,6290589148875,0,2,163,32622618830,39,6158756021960,171,5,1,6290589148875,0,2,163,32622618830,43,6158756021960] ++ [175,6,1,6284064625109,0,3,171,39147142596,167,39147142596,47,7390507226352,183,6,1,88278477509,0,2,167,37213864028196,55,7390507226352,191,7,1,81753953743,0,3,183,45671666362,175,43416174699562,63,8622258430744,255,8,1,0,0,2,191,654031629944,127,9854009635136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255],29,255,-28239593060295,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3221231602923,0,17388690212122,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,3214707079157,0,17382165688356,[(0, 6524523766)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,6316687243940,0,26688106182705,[(0, -3095455641017)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,6310162720174,0,26675057135173,[(2, 13049047532),(1, -6190911282034)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3208182555391,0,17369116640824,[(1, 13049047532)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6303638196408,0,26655483563875,[(5, -9286366923051),(3, 19573571298)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3208182555391,0,20462922623641,[(1, 13049047532)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6303638196408,0,32851269711475,[(9, -9286366923051),(3, 19573571298)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3201658031625,0,20443349052343,[(9, 19573571298),(5, 19573571298)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6297113672642,0,32825171616411,[(13, -12381822564068),(11, 26098095064),(7, 26098095064)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,101327525042,0,1846240878411,[(7, 24809242685464)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,94803001276,0,1813618259581,[(23, 32622618830),(15, 31011553356830)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7535389400799,0,39147435545850,[(2, -2437404313718)],[34,35,39,43,47,55,63,127,162,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,7528864877033,0,39127861974552,[(34, 19573571298),(3, -3656106470577)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7522340353267,0,39101763879488,[(35, 26098095064),(7, -4874808627436)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7522340353267,0,46522776707714,[(35, 26098095064),(11, -4874808627436)],[43,47,63,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7515815829501,0,46490154088884,[(43, 32622618830),(39, 32622618830),(15, -6093510784295)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1320029681901,0,8090210522658,[(39, 31011553356830),(23, -6093510784295)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1313505158135,0,9276290060688,[(55, 39147142596),(47, 37213864028196),(31, -7312212941154)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,13049047533,0,1323094537123,[(31, 490523722458)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1231751204392,0,9854009635136,[(95, -8530915098013),(63, 572277676201)],[127,255]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨21,6303638196407,0,37972288038396,[(34, 3695253613176)],[162,163,167,171,175,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,6297113672641,0,37946189943332,[(162, 26098095064),(35, 4927004817568)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,6290589148875,0,37913567324502,[(163, 32622618830),(39, 6158756021960)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,6290589148875,0,44109353472102,[(163, 32622618830),(43, 6158756021960)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6284064625109,0,44070206329506,[(171, 39147142596),(167, 39147142596),(47, 7390507226352)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,88278477509,0,699703296306,[(167, 37213864028196),(55, 7390507226352)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,81753953743,0,654031629944,[(183, 45671666362),(175, 43416174699562),(63, 8622258430744)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(191, 654031629944),(127, 9854009635136)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(28, 150, 755501010146945),(27, 99, 596113456891922),(26, 19, 43517525925305),(25, 40, -1255475866339210),(24, 10, -309568554300375),(23, 10, -309568554300375),(22, 4, -122081158711315),(21, 1, -30077199401854),(20, 51, -407916069501369),(19, 11, -62633820903975),(18, 40, -274333289567291),(17, 9, -85567125093448),(16, 20, -784931845117420),(15, 6, -224570422196140),(14, 6, -224570422196140),(13, 3, -106811071857229),(12, 1, -33772453015030),(11, 11, -68029581851013),(10, 3, -28785490685403),(9, 8, -287434385876740),(8, 2, -56400891835398),(7, 3, -103213218741795),(6, 1, -28220019488997),(5, 3, -103213218741795),(4, 1, -28220019488997),(3, 2, -65745979472343),(2, 1, -31335048701312),(1, 1, -28233068536529),(0, 1, -28239593060295)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,15,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,37,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04189

namespace NOTTKernel.R04189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04189

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040210763283,[],[[130566207224400000,4,5,6],[32090301771330000,7,6,7],[26752632166390000,7,7,8],[14050222669920000000,32,8,200,1849,9245,3],[44678625870000000,1,0],[44678625870000000,1,1],[44678625870000000,1,2],[44678625870000000,1,3],[44678625870000000,1,4],[44678625870000000,1,5],[44678625870000000,1,6],[44678625870000000,1,7],[44678625870000000,1,8]]⟩
def wire : List Int := (([9,7,-23098036871275,30,0,0,0,2850255297263,0,0,1,1,0,2845787434676,0,1,0,4467862587,2,1,0,2845787434676,0,1,0,4467862587,3,2,1,2841319572089,0,2,2,8935725174,1,8935725174,5,2,1,2841319572089,0,1,1,8935725174,7,3,1,2836851709502] ++ ([0,2,5,13403587761,3,13403587761,15,4,1,4389977168798,0,1,7,-6212501837184,31,5,1,4480561505071,0,1,15,-452921681365,47,5,1,2984795035108,0,1,15,7025910668450,63,6,1,3075379371381,0,2,47,-543506017638,31,8431092802140,95,6,1,1680068888210,0,1,31,16802955701166] ++ [127,7,1,274886754520,0,2,95,9836274935830,63,19603448318027,143,5,1,4254339594210,0,1,15,678187872940,159,6,1,4344923930483,0,2,143,-543506017638,31,813825447528,175,6,1,2849157460520,0,2,143,8431092802140,47,813825447528,191,7,1,2939741796793,0,3,175,-634090353911,159,9836274935830])) ++ (([63,949463022116,223,7,1,1544431313622,0,2,159,19603448318027,95,949463022116,255,8,1,139249179932,0,3,223,11241457069520,191,22403940934888,127,1085100596704,271,5,1,4250727988866,0,1,15,696245899660,287,6,1,4341312325139,0,2,271,-543506017638,31,835495079592,303,6,1,2845545855176,0,2] ++ [271,8431092802140,47,835495079592,319,7,1,2936130191449,0,3,303,-634090353911,287,9836274935830,63,974744259524,351,7,1,1540819708278,0,2,287,19603448318027,95,974744259524,383,8,1,135637574588,0,3,351,11241457069520,319,22403940934888,127,1113993439456,399,6,1,4115090414278,0,2,271,813825447528,143,835495079592]) ++ ([415,7,1,4205674750551,0,3,399,-634090353911,287,949463022116,159,974744259524,431,7,1,2709908280588,0,3,399,9836274935830,303,949463022116,175,974744259524,447,8,1,2800492616861,0,4,431,-724674690184,415,11241457069520,319,1085100596704,191,1113993439456,479,8,1,1405182133690,0,3,415,22403940934888,351,1085100596704] ++ [223,1113993439456,511,9,1,0,0,4,479,12646639203210,447,25204433551749,383,1220738171292,255,1253242619388])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511],30,511,-23098036871275,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2850255297263,0,22234889917925,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2845787434676,0,22230422055338,[(0, 4467862587)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨2,2845787434676,0,22230422055338,[(0, 4467862587)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2841319572089,0,22221486330164,[(2, 8935725174),(1, 8935725174)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2841319572089,0,22221486330164,[(1, 8935725174)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2836851709502,0,22208082742403,[(5, 13403587761),(3, 13403587761)],[7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4389977168798,0,28420584579587,[(7, -6212501837184)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4480561505071,0,28973962247744,[(15, -452921681365)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2984795035108,0,21394673911137,[(15, 7025910668450)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3075379371381,0,21938179928775,[(47, -543506017638),(31, 8431092802140)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1680068888210,0,12171006546578,[(31, 16802955701166)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,274886754520,0,2334731610748,[(95, 9836274935830),(63, 19603448318027)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4254339594210,0,31454186002505,[(15, 678187872940)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4344923930483,0,32098148006935,[(143, -543506017638),(31, 813825447528)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2849157460520,0,23023093200365,[(143, 8431092802140),(47, 813825447528)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2939741796793,0,23657183554276,[(175, -634090353911),(159, 9836274935830),(63, 949463022116)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1544431313622,0,12494699688908,[(159, 19603448318027),(95, 949463022116)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,139249179932,0,1253242619388,[(223, 11241457069520),(191, 22403940934888),(127, 1085100596704)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4250727988866,0,31421681554409,[(15, 696245899660)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4341312325139,0,32065643558839,[(271, -543506017638),(31, 835495079592)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2845545855176,0,22990588752269,[(271, 8431092802140),(47, 835495079592)],[303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2936130191449,0,23624679106180,[(303, -634090353911),(287, 9836274935830),(63, 974744259524)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1540819708278,0,12462195240812,[(287, 19603448318027),(95, 974744259524)],[351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,135637574588,0,1220738171292,[(351, 11241457069520),(319, 22403940934888),(127, 1113993439456)],[383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4115090414278,0,34316033797395,[(271, 813825447528),(143, 835495079592)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,4205674750551,0,35050580138098,[(399, -634090353911),(287, 949463022116),(159, 974744259524)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2709908280588,0,24479758861565,[(399, 9836274935830),(303, 949463022116),(175, 974744259524)],[431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2800492616861,0,25204433551749,[(431, -724674690184),(415, 11241457069520),(319, 1085100596704),(191, 1113993439456)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1405182133690,0,12646639203210,[(415, 22403940934888),(351, 1085100596704),(223, 1113993439456)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 12646639203210),(447, 25204433551749),(383, 1220738171292),(255, 1253242619388)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(29, 180, 780693408320940),(28, 36, -269039988376440),(27, 72, -1364549900064948),(26, 18, -345659727666186),(25, 18, -507202506422190),(24, 6, -166631126298462),(23, 36, 28033438453428),(22, 9, -92352619209549),(21, 18, -370091694039174),(20, 6, -124736155848096),(19, 6, -174096449356875),(18, 3, -85762456899831),(17, 36, 27188322802932),(16, 9, -92547645898125),(15, 18, -370481747416326),(14, 6, -124855338824448),(13, 6, -174215632333227),(12, 3, -85816630979991),(11, 9, -23992239706617),(10, 3, -38801092539408),(9, 6, -132320661882861),(8, 3, -66773462593461),(7, 3, -89209959642906),(6, 3, -87851194598811),(5, 3, -69213689087259),(4, 1, -23084633283514),(3, 2, -46169266567028),(2, 1, -23093569008688),(1, 1, -23093569008688),(0, 1, -23098036871275)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10609

namespace NOTTKernel.R10609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10609

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022254458913,[],[[22888967480930000,7,5,6],[2288896748093000000000,5,6,8],[2711103251907000,12,4,6],[135555162595350000000,26,8,20,177],[24727176570000000,1,0],[24727176570000000,1,1],[24727176570000000,1,2],[24727176570000000,1,3],[24727176570000000,1,4],[24727176570000000,1,5],[24727176570000000,1,6],[24727176570000000,1,7],[24727176570000000,1,8]]⟩
def wire : List Int := (([9,1,-19672684698907,22,0,0,0,2733357710819,0,0,1,1,1,2730884993162,0,1,0,2472717657,2,1,1,2730884993162,0,1,0,2472717657,3,2,1,2728412275505,0,2,2,4945435314,1,4945435314,5,2,1,2728412275505,0,1,1,4945435314,7,3,1,2725939557848] ++ [0,2,5,7418152971,3,7418152971,15,4,1,5581268875023,0,1,7,-11421317268700,23,4,1,12363588284,0,1,7,10854303878256,31,5,1,2867692905459,0,2,23,-14276646585875,15,13567879847820,47,5,1,2720994122535,0,1,15,14301373762440,63,6,1,7418152971,0,2,47,16281455817384]) ++ ([31,17161648514928,79,5,1,6001002661180,0,1,15,-2098668930785,95,6,1,3287426691616,0,2,79,16281455817384,31,-2518402716942,111,6,1,3140727908692,0,2,79,17161648514928,47,-2518402716942,127,7,1,427151939128,0,3,111,18995031786948,95,20021923267416,63,-2938136503099,175,6,1,2718521404878,0,1] ++ ([47,14836305942,191,7,1,4945435314,0,2,175,18995031786948,63,17309023599,239,7,1,3138255191035,0,2,175,-2938136503099,111,17309023599,255,8,1,424679221471,0,3,239,21708607756512,191,-3357870289256,127,19781741256,351,7,1,2862747470145,0,1,95,2972754550297,383,8,1,2472717657,0,2] ++ [351,22882198019904,127,3397433771768,511,9,1,0,0,2,383,22254458913,255,3822112993239])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511],22,511,-19672684698907,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2733357710819,0,14235693840833,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] [⟨1,2730884993162,0,14233221123176,[(0, 2472717657)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2730884993162,0,14233221123176,[(0, 2472717657)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend [⟨3,2728412275505,0,14228275687862,[(2, 4945435314),(1, 4945435314)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2728412275505,0,14228275687862,[(1, 4945435314)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2725939557848,0,14220857534891,[(5, 7418152971),(3, 7418152971)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5581268875023,0,31064381307406,[(7, -11421317268700)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,12363588284,0,3366553656635,[(7, 10854303878256)],[23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2867692905459,0,17643200242510,[(23, -14276646585875),(15, 13567879847820)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2720994122535,0,16763007544966,[(15, 14301373762440)],[47,63,111,127,175,191,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,7418152971,0,481551727582,[(47, 16281455817384),(31, 17161648514928)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6001002661180,0,39576368532557,[(15, -2098668930785)],[79,95,111,127,239,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3287426691616,0,23441611498097,[(79, 16281455817384),(31, -2518402716942)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,3140727908692,0,22414720017629,[(79, 17161648514928),(47, -2518402716942)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,427151939128,0,3419688230681,[(111, 18995031786948),(95, 20021923267416),(63, -2938136503099)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,2718521404878,0,19459274490931,[(47, 14836305942)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4945435314,0,464242703983,[(175, 18995031786948),(63, 17309023599)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,3138255191035,0,25530720749751,[(175, -2938136503099),(111, 17309023599)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,424679221471,0,3822112993239,[(239, 21708607756512),(191, -3357870289256),(127, 19781741256)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2862747470145,0,22904452478817,[(95, 2972754550297)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2472717657,0,22254458913,[(351, 22882198019904),(127, 3397433771768)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 22254458913),(255, 3822112993239)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383]⟩
def initial : Sparse.Cells := [(21, 78, 184407364417383),(20, 33, 80578598534199),(19, 9, -160819192417464),(18, 45, -68900715956700),(17, 9, -164936564228619),(16, 12, -13441538105856),(15, 3, -50288866779849),(14, 24, -46080401749905),(13, 6, -105937142081067),(12, 9, -187573983370137),(11, 3, -99533503777350),(10, 9, -20293547899242),(9, 3, -50333375697675),(8, 6, -121774430743287),(7, 3, -26410633544127),(6, 3, -93237496984995),(5, 3, -58973545178895),(4, 1, -19665266545936),(3, 2, -39330533091872),(2, 1, -19670211981250),(1, 1, -19670211981250),(0, 1, -19672684698907)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,5,[]⟩,⟨47,4,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07751

namespace NOTTKernel.R07751
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07751

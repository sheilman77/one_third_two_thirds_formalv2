import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035314806943,[],[[20246956917410000,7,4,5],[188606957777400000,4,5,6],[30446173652430000,7,6,7],[18899934452120000000,1,8],[1158547787469000000000,5,7,8],[39238674380000000,1,0],[39238674380000000,1,1],[39238674380000000,1,2],[39238674380000000,1,3],[39238674380000000,1,4],[39238674380000000,1,5],[39238674380000000,1,6],[39238674380000000,1,7]]⟩
def wire : List Int := (([9,7,-17341948904195,32,0,0,0,1921384384713,0,0,1,1,0,1917460517275,0,1,0,3923867438,2,1,0,1917460517275,0,1,0,3923867438,3,2,1,1913536649837,0,2,2,7847734876,1,7847734876,5,2,1,2554080629282,0,1,1,-1273240224014,7,3,1,2550156761844] ++ ([0,2,5,11771602314,3,-1909860336021,11,3,1,3824900216000,0,1,3,-5734090698489,15,4,1,4598826193269,0,2,11,-3095703909076,7,-8194677725700,21,3,1,22222955921,0,1,5,7595573020083,23,4,1,18299088483,0,2,21,15695469752,7,10127430693444,31,5,1,2066968519908,0,2] ++ [23,-10243347157125,15,12659288366805,37,3,1,2551477010550,0,1,5,7810856196,39,4,1,2547553143112,0,2,37,15695469752,7,10414474928,47,5,1,4596222574537,0,2,39,-10243347157125,15,13018093660,53,4,1,19619337189,0,2,37,10127430693444,21,10414474928,55,5,1,15695469751,0,3])) ++ (([53,19619337190,39,12659288366805,23,13018093660,63,6,1,2064364901176,0,3,55,-12292016588550,47,15191146040166,31,15621712392,79,5,1,2542309026969,0,1,15,10282585831500,95,6,1,10451353608,0,2,79,15191146040166,31,12339102997800,111,6,1,2539705408237,0,2,79,15621712392,47,12339102997800,127,7] ++ [1,7847734876,0,3,111,17723003713527,95,18225331124,63,14395620164100,139,4,1,4548498138867,0,1,11,-2894391691468,143,5,1,5322424116136,0,2,139,-3869629886345,15,-3617989614335,159,6,1,2790566442775,0,2,143,15191146040166,31,-4341587537202,175,6,1,5319820497404,0,2,143,15621712392,47,-4341587537202]) ++ ([191,7,1,2787962824043,0,3,175,17723003713527,159,18225331124,63,-5065185460069,207,6,1,3265906949836,0,2,143,12339102997800,79,-4341587537202,223,7,1,734049276475,0,3,207,17723003713527,159,14395620164100,95,-5065185460069,239,7,1,3263303331104,0,3,207,18225331124,175,14395620164100,111,-5065185460069,255,8] ++ [1,731445657743,0,4,239,20254861386888,223,20828949856,191,16452137330400,127,-5788783382936,447,8,1,2056517166300,0,1,191,5851565261944,511,9,1,0,0,2,447,18508654496700,255,6583010919687])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511],32,511,-17341948904195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1921384384713,0,9250160841809,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511]⟩] (HAppend.hAppend [⟨1,1917460517275,0,9246236974371,[(0, 3923867438)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511]⟩] [⟨2,1917460517275,0,11133626800849,[(0, 3923867438)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1913536649837,0,11125779065973,[(2, 7847734876),(1, 7847734876)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2554080629282,0,10519477198385,[(1, -1273240224014)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2550156761844,0,13035639401994,[(5, 11771602314),(3, -1909860336021)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3824900216000,0,22715140323404,[(3, -5734090698489)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4598826193269,0,25810844232480,[(11, -3095703909076),(7, -8194677725700)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,22222955921,0,2923904178302,[(5, 7595573020083)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,18299088483,0,2908208708550,[(21, 15695469752),(7, 10127430693444)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2066968519908,0,13151555865675,[(23, -10243347157125),(15, 12659288366805)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2551477010550,0,13044881142935,[(5, 7810856196)],[37,39,47,53,55,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2547553143112,0,15557119479106,[(37, 15695469752),(7, 10414474928)],[39,47,55,63,111,127,175,191,239,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4596222574537,0,30380993741017,[(39, -10243347157125),(15, 13018093660)],[47,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,19619337189,0,2917450449491,[(37, 10127430693444),(21, 10414474928)],[53,55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,15695469751,0,2897831112301,[(53, 19619337190),(39, 12659288366805),(23, 13018093660)],[55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2064364901176,0,15189847700851,[(55, -12292016588550),(47, 15191146040166),(31, 15621712392)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2542309026969,0,16003598908041,[(15, 10282585831500)],[79,95,111,127,207,223,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,10451353608,0,812452867875,[(79, 15191146040166),(31, 12339102997800)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2539705408237,0,18517231250278,[(79, 15621712392),(47, 12339102997800)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7847734876,0,794227536751,[(111, 17723003713527),(95, 18225331124),(63, 14395620164100)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨21,4548498138867,0,32320976187464,[(11, -2894391691468)],[139,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5322424116136,0,36190606073809,[(139, -3869629886345),(15, -3617989614335)],[143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,2790566442775,0,20999460033643,[(143, 15191146040166),(31, -4341587537202)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5319820497404,0,40758151963614,[(143, 15621712392),(47, -4341587537202)],[175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2787962824043,0,23035148250087,[(175, 17723003713527),(159, 18225331124),(63, -5065185460069)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3265906949836,0,24326843583070,[(143, 12339102997800),(79, -4341587537202)],[207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,734049276475,0,6603839869543,[(207, 17723003713527),(159, 14395620164100),(95, -5065185460069)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3263303331104,0,26837872306575,[(207, 18225331124),(175, 14395620164100),(111, -5065185460069)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,731445657743,0,6583010919687,[(239, 20254861386888),(223, 20828949856),(191, 16452137330400),(127, -5788783382936)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨30,2056517166300,0,18508654496700,[(191, 5851565261944)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 18508654496700),(255, 6583010919687)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,447]⟩
def initial : Sparse.Cells := [(31, 260, 977720799202684),(30, 60, -769949801080180),(29, 200, -679450853456536),(28, 42, -793190323780802),(27, 42, -196286366888358),(26, 12, -229634906632457),(25, 60, -1121043716796820),(24, 16, -501222937541121),(23, 16, -293824105061543),(22, 7, -211730073158294),(21, 2, -51917319383676),(20, 56, -83465810513388),(19, 14, -221968509765346),(18, 14, -44920725941316),(17, 5, -82570616772753),(16, 28, -468031146026640),(15, 10, -82086195029816),(14, 2, -19481301476891),(13, 9, -250527928534753),(12, 4, -75636084444300),(11, 1, -18603454404575),(10, 9, -149357766349593),(9, 4, -37697273624865),(8, 1, -11015692240688),(7, 5, -133983545930253),(6, 2, -46128536000740),(5, 3, -57079568934261),(4, 1, -18611265260771),(3, 2, -34660354603762),(2, 1, -17338025036757),(1, 1, -17338025036757),(0, 1, -17341948904195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,31,[]⟩]
def batchB001 : List Choice := [⟨5,76,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,76,[]⟩]
def batchB006 : List Choice := [⟨23,25,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB006)))⟩
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB006)))
end NOTTKernel.R08200

namespace NOTTKernel.R08200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08200

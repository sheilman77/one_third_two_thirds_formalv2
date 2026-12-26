import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,13],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001308999636,[],[[618969555470100000,0,2,3],[162000757833000000,0,4,5],[130209273492000000,0,5,6],[386531713500000,4,5,6],[2736705285040000,7,6,7],[3387011073750000000,1,8],[2721126234390000,7,7,8],[1454444040000000,1,0],[1454444040000000,1,1],[1454444040000000,1,2],[1454444040000000,1,3],[1454444040000000,1,4],[1454444040000000,1,5],[1454444040000000,1,6],[1454444040000000,1,7]]⟩
def wire : List Int := ((([9,2,-6373037318298,42,0,0,0,339864662604,0,0,1,1,0,339719218200,0,1,0,145444404,2,1,1,340000613288,0,1,0,-135950684,3,2,1,339855168884,0,2,2,290888808,1,-271901368,5,2,1,339573773796,0,1,1,290888808,7,3,1,339709724480] ++ [0,2,5,-407852052,3,436333212,9,2,1,339573773796,0,1,1,6189986443509,11,3,1,339709724480,0,2,9,-407852052,3,6190131887913,13,3,1,475082731808,0,2,9,-406526874036,5,-406526874036,15,4,1,475218682492,0,3,13,-543802736,11,-542035832048,7,-542035832048,23,4]) ++ ([1,339564280076,0,1,7,581777616,31,5,1,475354633176,0,2,23,-678951765500,15,-679753420,34,2,1,335708456662,0,1,2,1628591891582,35,3,1,335563012258,0,2,34,436333212,3,1632884048208,39,4,1,335417567854,0,2,35,581777616,7,1637176204834,43,4,1,335417567854] ++ [0,2,35,6190277332317,11,1637176204834,47,5,1,470926525866,0,3,43,-677544790060,39,-677544790060,15,1641468361460,55,5,1,335272123450,0,2,39,727222020,23,21460783130,63,6,1,471062476550,0,3,55,-814742118600,47,-815704104,31,25752939756,95,6,1,137101772456,0,1,31,3331609899240])) ++ (([127,7,1,132809615830,0,2,95,30045096382,63,2367770025040,141,4,1,408861599914,0,1,13,264884527576,143,5,1,408997550598,0,2,141,-679753420,15,331105659470,159,6,1,409133501282,0,2,143,-815704104,31,397326791364,175,6,1,404705393972,0,2,143,1645760518086,47,397326791364] ++ [191,7,1,404841344656,0,3,175,-951654788,159,30045096382,63,463547923258,223,7,1,70880640562,0,2,159,3669862759960,95,463547923258,255,8,1,66588483936,0,3,223,34337253008,191,2706022885760,127,529769055152,269,4,1,408494247872,0,1,13,266353935744,271,5,1,408630198556,0,2]) ++ ([269,-679753420,15,332942419680,287,6,1,408766149240,0,2,271,-815704104,31,399530903616,303,6,1,404338041930,0,2,271,1645760518086,47,399530903616,319,7,1,404473992614,0,3,303,-951654788,287,30045096382,63,466119387552,351,7,1,70513288520,0,2,287,3669862759960,95,466119387552,383,8] ++ ([1,66221131894,0,3,351,34337253008,319,2706022885760,127,532707871488,397,5,1,342273115978,0,2,269,331105659470,141,332942419680,399,6,1,342409066662,0,3,397,-815704104,271,397326791364,143,399530903616,415,7,1,342545017346,0,3,399,-951654788,287,463547923258,159,466119387552,431,7,1,338116910036] ++ [0,3,399,1650052674712,303,463547923258,175,466119387552,447,8,1,338252860720,0,4,431,-1087605472,415,34337253008,319,529769055152,191,532707871488,479,8,1,4292156626,0,3,415,4008115620680,351,529769055152,223,532707871488,511,9,1,0,0,4,479,38629409634,447,3044275746480,383,595990187046,255,599296355424]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511],42,511,-6373037318298,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,339864662604,0,2703797006880,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩] [⟨1,339719218200,0,2703651562476,[(0, 145444404)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,340000613288,0,2704495747740,[(0, -135950684)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,339855168884,0,2704204858932,[(2, 290888808),(1, -271901368)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,339573773796,0,2703360673668,[(1, 290888808)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,339709724480,0,2703768525720,[(5, -407852052),(3, 436333212)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,339573773796,0,2979097585810,[(1, 6189986443509)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,339709724480,0,2979505437862,[(9, -407852052),(3, 6190131887913)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,475082731808,0,3520997467174,[(9, -406526874036),(5, -406526874036)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,475218682492,0,3521541269910,[(13, -543802736),(11, -542035832048),(7, -542035832048)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,339564280076,0,2703186748104,[(7, 581777616)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,475354633176,0,3522221023330,[(23, -678951765500),(15, -679753420)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,335708456662,0,2683471297822,[(2, 1628591891582)],[34,35,39,43,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨13,335563012258,0,2683034964610,[(34, 436333212),(3, 1632884048208)],[35,39,43,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,335417567854,0,2682453186994,[(35, 581777616),(7, 1637176204834)],[39,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,335417567854,0,2818107589410,[(35, 6190277332317),(11, 1637176204834)],[43,47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,470926525866,0,3495652379470,[(43, -677544790060),(39, -677544790060),(15, 1641468361460)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,335272123450,0,2681725964974,[(39, 727222020),(23, 21460783130)],[55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,471062476550,0,3496468083574,[(55, -814742118600),(47, -815704104),(31, 25752939756)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,137101772456,0,1034517852338,[(31, 3331609899240)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,132809615830,0,1128698058534,[(95, 30045096382),(63, 2367770025040)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,408861599914,0,3333868880042,[(13, 264884527576)],[141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,408997550598,0,3334548633462,[(141, -679753420),(15, 331105659470)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,409133501282,0,3335364337566,[(143, -815704104),(31, 397326791364)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,404705393972,0,3304367586396,[(143, 1645760518086),(47, 397326791364)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,404841344656,0,3305319241184,[(175, -951654788),(159, 30045096382),(63, 463547923258)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,70880640562,0,571337281122,[(159, 3669862759960),(95, 463547923258)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,66588483936,0,599296355424,[(223, 34337253008),(191, 2706022885760),(127, 529769055152)],[255,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨28,408494247872,0,3330562711664,[(13, 266353935744)],[269,271,287,303,319,351,383,397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,408630198556,0,3331242465084,[(269, -679753420),(15, 332942419680)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,408766149240,0,3332058169188,[(271, -815704104),(31, 399530903616)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,404338041930,0,3301061418018,[(271, 1645760518086),(47, 399530903616)],[303,319,383,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,404473992614,0,3302013072806,[(303, -951654788),(287, 30045096382),(63, 466119387552)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨33,70513288520,0,568398464786,[(287, 3669862759960),(95, 466119387552)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,66221131894,0,595990187046,[(351, 34337253008),(319, 2706022885760),(127, 532707871488)],[383,511]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨35,342273115978,0,3076845640596,[(269, 331105659470),(141, 332942419680)],[397,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨36,342409066662,0,3077661344700,[(397, -815704104),(271, 397326791364),(143, 399530903616)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,342545017346,0,3078612999488,[(399, -951654788),(287, 463547923258),(159, 466119387552)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨38,338116910036,0,3043188141008,[(399, 1650052674712),(303, 463547923258),(175, 466119387552)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,338252860720,0,3044275746480,[(431, -1087605472),(415, 34337253008),(319, 529769055152),(191, 532707871488)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨40,4292156626,0,38629409634,[(415, 4008115620680),(351, 529769055152),(223, 532707871488)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨41,0,0,0,[(479, 38629409634),(447, 3044275746480),(383, 595990187046),(255, 599296355424)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,269,271,287,303,319,351,383,397,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(41, 810, 348423747136218),(40, 130, 53291064326856),(39, 332, -770799027021270),(38, 84, -115940945838606),(37, 66, -216914199427140),(36, 24, -73324492388688),(35, 4, -12346547242146),(34, 174, -78671511961083),(33, 32, -14129732311671),(32, 91, -268298865035520),(31, 30, -55023010912125),(30, 21, -81524001358881),(29, 10, -34462813190955),(28, 2, -6835852292055),(27, 174, -79098007681845),(26, 32, -14199896551693),(25, 91, -268505316883124),(24, 30, -55084726055181),(23, 21, -81565879491669),(22, 10, -34480446088971),(21, 2, -6838791108391),(20, 51, -70757890760196),(19, 11, -14800162175022),(18, 40, -150999025646976),(17, 9, -47477022793800),(16, 20, -45008420974350),(15, 6, 8708841846198),(14, 6, -28429331482008),(13, 3, -14224423103208),(12, 1, -4744581377400),(11, 11, -51447871066662),(10, 3, -19116436993302),(9, 8, -30289140749500),(8, 2, -7368560163543),(7, 3, -549095662047),(6, 1, -182905430385),(5, 3, -19118182326150),(4, 1, -6372600985086),(3, 2, -12746046155436),(2, 1, -6373173268982),(1, 1, -6372891873894),(0, 1, -6373037318298)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,94,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,82,[]⟩]
def batchB003 : List Choice := [⟨7,43,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,20,[]⟩,⟨31,6,[]⟩,⟨34,13,[]⟩]
def batchB011 : List Choice := [⟨35,8,[]⟩,⟨39,7,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB011)))⟩
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB011)))
end NOTTKernel.R03976

namespace NOTTKernel.R03976
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,13],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03976

import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,415],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048489981031,[],[[198449640725700000,4,6,7],[39372809202680000,7,7,8],[21302871575680000000,1,9],[1811842760803000000000,5,8,9],[140941752208000,13,5,7,8],[48489981030000000,1,0],[48489981030000000,1,1],[48489981030000000,1,2],[48489981030000000,1,3],[48489981030000000,1,4],[48489981030000000,1,5],[48489981030000000,1,6],[48489981030000000,1,7],[48489981030000000,1,8]]⟩
def wire : List Int := ((([10,2,-22201813865005,41,0,0,0,2173928140492,0,0,1,1,0,2169079142389,0,1,0,4848998103,2,1,1,2169079142389,0,1,0,4848998103,3,2,1,2164230144286,0,2,2,9697996206,1,9697996206,5,2,1,2164230144286,0,1,1,9697996206,7,3,1,2159381146183] ++ [0,2,5,14546994309,3,14546994309,9,2,1,2164230144286,0,1,1,9697996206,11,3,1,2159381146183,0,2,9,14546994309,3,14546994309,13,3,1,4949835079719,0,2,9,-8356814806299,5,-8356814806299,15,4,1,4944986081616,0,3,13,19395992412,11,-11142419741732,7,-11142419741732,23,4]) ++ ([1,2299003486529,0,1,7,-558489361384,31,5,1,5229079760411,0,2,23,-14650381369410,15,-1420468393975,35,3,1,2018439393975,0,1,3,437372250933,39,4,1,2013590395872,0,2,35,19395992412,7,583163001244,43,4,1,2013590395872,0,2,35,19395992412,11,583163001244,47,5,1,4799195331305] ++ [0,3,43,-13928024677165,39,-13928024677165,15,728953751555,55,5,1,2153212736218,0,2,39,-698111701730,23,728953751555,63,6,1,5083289010100,0,3,55,-17580457643292,47,-1704562072770,31,874744501866,87,5,1,165186742721,0,1,23,10669083719040,95,6,1,3095263016603,0,2,87,-17580457643292,31,12802900462848])) ++ (([119,6,1,19395992410,0,2,87,874744501866,55,12802900462848,127,7,1,2949472266292,0,3,119,-20510533917174,95,1020535252177,63,14936717206656,159,6,1,2289305490325,0,1,31,17638645620516,191,7,1,2143514740014,0,2,159,1020535252177,63,20578419890602,223,7,1,155488746517,0,2,159,14936717206656] ++ [95,20578419890602,255,8,1,9697996206,0,3,223,1166326002488,191,17070533950464,127,23518194160688,269,4,1,5258581480278,0,1,13,-1234985602236,271,5,1,5253732482175,0,2,269,24244990515,15,-1543732002795,287,6,1,5537826160970,0,2,271,-1704562072770,31,-1852478403354,303,6,1,5107941731864,0,2]) ++ ([271,874744501866,47,-1852478403354,319,7,1,5392035410659,0,3,303,-1988655751565,287,1020535252177,63,-2161224803913,351,7,1,3404009417162,0,2,287,14936717206656,95,-2161224803913,383,8,1,3258218666851,0,3,351,1166326002488,319,17070533950464,127,-2469971204472,415,7,1,2598051890884,0,2,287,20578419890602,159,-2161224803913] ++ ([447,8,1,2452261140573,0,3,415,1166326002488,319,23518194160688,191,-2469971204472,479,8,1,464235147076,0,3,415,17070533950464,351,23518194160688,223,-2469971204472,511,9,1,318444396765,0,4,479,1312116752799,447,19204350694272,383,26457968430774,255,-2778717605031,927,8,1,2279607494119,0,1,415,2547555174120,959,9] ++ [1,2133816743808,0,2,927,1312116752799,447,2865999570885,991,9,1,145790750311,0,2,927,19204350694272,479,2865999570885,1023,10,1,0,0,3,991,1457907503110,959,21338167438080,511,3184443967650]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023],41,1023,-22201813865005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2173928140492,0,14427819454273,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,2169079142389,0,14422970456170,[(0, 4848998103)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,2169079142389,0,14422970456170,[(0, 4848998103)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨3,2164230144286,0,14413272459964,[(2, 9697996206),(1, 9697996206)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2164230144286,0,14413272459964,[(1, 9697996206)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2159381146183,0,14398725465655,[(5, 14546994309),(3, 14546994309)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2164230144286,0,21599074050881,[(1, 9697996206)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2159381146183,0,21584527056572,[(9, 14546994309),(3, 14546994309)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4949835079719,0,32746342790716,[(9, -8356814806299),(5, -8356814806299)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4944986081616,0,32726946798304,[(13, 19395992412),(11, -11142419741732),(7, -11142419741732)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2299003486529,0,14957214827039,[(7, -558489361384)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5229079760411,0,34147415192279,[(23, -14650381369410),(15, -1420468393975)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2018439393975,0,15537571359663,[(3, 437372250933)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2013590395872,0,15518175367251,[(35, 19395992412),(7, 583163001244)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2013590395872,0,22422093453750,[(35, 19395992412),(11, 583163001244)],[43,47,63,127,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4799195331305,0,36350118130915,[(43, -13928024677165),(39, -13928024677165),(15, 728953751555)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2153212736218,0,16216287068981,[(39, -698111701730),(23, 728953751555)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,5083289010100,0,38054680203685,[(55, -17580457643292),(47, -1704562072770),(31, 874744501866)],[63,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,165186742721,0,4288131107999,[(23, 10669083719040)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3095263016603,0,22150472255709,[(87, -17580457643292),(31, 12802900462848)],[95,127,223,255,351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,19395992410,0,3413386606133,[(87, 874744501866),(55, 12802900462848)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2949472266292,0,23923920523307,[(119, -20510533917174),(95, 1020535252177),(63, 14936717206656)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,2289305490325,0,16508769571763,[(31, 17638645620516)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2143514740014,0,17476260313083,[(159, 1020535252177),(63, 20578419890602)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,155488746517,0,1572052365107,[(159, 14936717206656),(95, 20578419890602)],[223,255,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,9697996206,0,405726362619,[(223, 1166326002488),(191, 17070533950464),(127, 23518194160688)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,5258581480278,0,40292543832806,[(13, -1234985602236)],[269,271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨27,5253732482175,0,40268298842291,[(269, 24244990515),(15, -1543732002795)],[271,287,303,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,5537826160970,0,41972860915061,[(271, -1704562072770),(31, -1852478403354)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,5107941731864,0,43918333071045,[(271, 874744501866),(47, -1852478403354)],[303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5392035410659,0,45906988822610,[(303, -1988655751565),(287, 1020535252177),(63, -2161224803913)],[319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3404009417162,0,27842101234683,[(287, 14936717206656),(95, -2161224803913)],[351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3258218666851,0,29642412398424,[(351, 1166326002488),(319, 17070533950464),(127, -2469971204472)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,2598051890884,0,21394441024459,[(287, 20578419890602),(159, -2161224803913)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,2452261140573,0,22388794661922,[(415, 1166326002488),(319, 23518194160688),(191, -2469971204472)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,464235147076,0,4323907073995,[(415, 17070533950464),(351, 23518194160688),(223, -2469971204472)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,318444396765,0,3184443967650,[(479, 1312116752799),(447, 19204350694272),(383, 26457968430774),(255, -2778717605031)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 415 (default : Site)) (HAppend.hAppend [⟨37,2279607494119,0,20662258197382,[(415, 2547555174120)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,2133816743808,0,21338167438080,[(927, 1312116752799),(447, 2865999570885)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨39,145790750311,0,1457907503110,[(927, 19204350694272),(479, 2865999570885)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,0,0,0,[(991, 1457907503110),(959, 21338167438080),(511, 3184443967650)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(40, 898, 5188458941831606),(39, 124, 307565935533892),(38, 198, -2473233204272211),(37, 32, -459199836687597),(36, 576, 1114148802078045),(35, 92, -111445410516635),(34, 166, -2531777032441092),(33, 32, -540721602259437),(32, 183, -4066720951424564),(31, 35, -807801979254459),(30, 86, -3179860268334783),(29, 28, -972245037516736),(28, 21, -758671320893489),(27, 10, -336799709677672),(26, 2, -63558134558462),(25, 135, 48773893801219),(24, 25, -70566430929867),(23, 48, -752523673931000),(22, 11, -190423626225547),(21, 62, -1434807818985042),(20, 11, -108865932195240),(19, 14, -332544572445964),(18, 3, -36186376556193),(17, 37, -1334727471431674),(16, 8, -177726992847429),(15, 18, -610848161597352),(14, 5, -108229667880131),(13, 5, -108229667880131),(12, 2, -43499789239526),(11, 11, -384448728051223),(10, 3, -68193627713313),(9, 8, -260940209077880),(8, 2, -61088163353990),(7, 3, -66518159629161),(6, 1, -22187266870696),(5, 3, -66518159629161),(4, 1, -22187266870696),(3, 2, -44374533741392),(2, 1, -22196964866902),(1, 1, -22196964866902),(0, 1, -22201813865005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,2,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R04724

namespace NOTTKernel.R04724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,415],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04724

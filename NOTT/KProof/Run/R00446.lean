import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,51],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078476341258,[],[[2752603433718000,12,2,5],[2247396566282000,12,3,5],[250000000000000000000,25,6,20,157],[112109058940000000,1,0],[112109058940000000,1,1],[112109058940000000,1,2],[112109058940000000,1,3],[112109058940000000,1,4],[112109058940000000,1,5],[112109058940000000,1,6]]⟩
def wire : List Int := (([7,4,-30395889320809,29,0,0,0,5078476341258,0,0,1,1,1,5067265435364,0,1,0,11210905894,2,1,1,5067265435364,0,1,0,11210905894,3,2,1,5056054529470,0,2,2,22421811788,1,22421811788,5,2,1,2303451095752,0,1,1,5527628679224,7,3,1,2292240189858] ++ ([0,2,5,33632717682,3,8291443018836,9,2,1,2808657963188,0,1,1,4517214944352,11,3,1,2797447057294,0,2,9,33632717682,3,6775822416528,13,3,1,44843623576,0,2,9,8291443018836,5,6775822416528,15,4,1,33632717682,0,3,13,44843623576,11,11055257358448,7,9034429888704,18,2] ++ [1,5056054529470,0,1,2,22421811788,19,3,1,5044843623576,0,2,18,33632717682,3,33632717682,23,4,1,2281029283964,0,2,19,11055257358448,7,44843623576,27,4,1,2786236151400,0,2,19,9034429888704,11,44843623576,31,5,1,22421811788,0,3,27,13819071698060,23,11293037360880,15,56054529470])) ++ (([34,2,1,10056054529470,0,1,2,-9977578188212,35,3,1,10044843623576,0,2,34,33632717682,3,-14966367282318,39,4,1,7281029283964,0,2,35,11055257358448,7,-19955156376424,43,4,1,7786236151400,0,2,35,9034429888704,11,-19955156376424,47,5,1,5022421811788,0,3,43,13819071698060,39,11293037360880] ++ [15,-24943945470530,50,3,1,10044843623576,0,2,34,33632717682,18,-14966367282318,51,4,1,10033632717682,0,3,50,44843623576,35,44843623576,19,-19955156376424,55,5,1,7269818378070,0,3,51,13819071698060,39,56054529470,23,-24943945470530,59,5,1,7775025245506,0,3,51,11293037360880,43,56054529470,27,-24943945470530]) ++ ([63,6,1,5011210905894,0,4,59,16582886037672,55,13551644833056,47,67265435364,31,-29932734564636,115,5,1,5022421811788,0,1,51,25056054529470,119,6,1,2258607472176,0,2,115,16582886037672,55,30067265435364,123,6,1,2763814339612,0,2,115,13551644833056,59,30067265435364,127,7,1,0,0,3] ++ [123,19346700377284,119,15810252305232,63,35078476341258])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127],29,127,-30395889320809,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5078476341258,0,17561301931314,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,5067265435364,0,17550091025420,[(0, 11210905894)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5067265435364,0,22550091025420,[(0, 11210905894)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5056054529470,0,22527669213632,[(2, 22421811788),(1, 22421811788)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2303451095752,0,12022462346196,[(1, 5527628679224)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2292240189858,0,14236226194796,[(5, 33632717682),(3, 8291443018836)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2808657963188,0,13538082948504,[(1, 4517214944352)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2797447057294,0,16257053664540,[(9, 33632717682),(3, 6775822416528)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,44843623576,0,5246639929668,[(9, 8291443018836),(5, 6775822416528)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,33632717682,0,5201796306092,[(13, 44843623576),(11, 11055257358448),(7, 9034429888704)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,5056054529470,0,27527669213632,[(2, 22421811788)],[18,19,23,27,31,50,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,5044843623576,0,27494036495950,[(18, 33632717682),(3, 33632717682)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2281029283964,0,16438779137502,[(19, 11055257358448),(7, 44843623576)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2786236151400,0,18964813474682,[(19, 9034429888704),(11, 44843623576)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,22421811788,0,5145741776622,[(27, 13819071698060),(23, 11293037360880),(15, 56054529470)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,10056054529470,0,57022462346196,[(2, -9977578188212)],[34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩] [⟨16,10044843623576,0,56988829628514,[(34, 33632717682),(3, -14966367282318)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,7281029283964,0,45933572270066,[(35, 11055257358448),(7, -19955156376424)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7786236151400,0,48964813474682,[(35, 9034429888704),(11, -19955156376424)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5022421811788,0,35145741776622,[(43, 13819071698060),(39, 11293037360880),(15, -24943945470530)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,10044843623576,0,57494036495950,[(34, 33632717682),(18, -14966367282318)],[50,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend [⟨21,10033632717682,0,57449192872374,[(50, 44843623576),(35, 44843623576),(19, -19955156376424)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,7269818378070,0,45877517740596,[(51, 13819071698060),(39, 56054529470),(23, -24943945470530)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,7775025245506,0,49413965812648,[(51, 11293037360880),(43, 56054529470),(27, -24943945470530)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,5011210905894,0,35078476341258,[(59, 16582886037672),(55, 13551644833056),(47, 67265435364),(31, -29932734564636)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5022421811788,0,32393138342904,[(51, 25056054529470)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,2258607472176,0,15810252305232,[(115, 16582886037672),(55, 30067265435364)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2763814339612,0,19346700377284,[(115, 13551644833056),(59, 30067265435364)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 19346700377284),(119, 15810252305232),(63, 35078476341258)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(28, 136, 928850182014328),(27, 28, -256826127832884),(26, 28, -192159648801076),(25, 8, -166821805859192),(24, 80, -2412836823762800),(23, 20, -799762789345420),(22, 20, -759346239950540),(21, 8, -367270242094952),(20, 2, -85657247770890),(19, 20, -629554514647980),(18, 6, -236754750245574),(17, 6, -226650612896854),(16, 3, -130985871656335),(15, 1, -40362256603127),(14, 20, -229554514647980),(13, 6, -136754750245574),(12, 6, -126650612896854),(11, 3, -90985871656335),(10, 1, -30362256603127),(9, 8, -117270242094952),(8, 2, -35657247770890),(7, 3, -73006699126079),(6, 1, -25867463470563),(5, 3, -68965044186591),(4, 1, -24857049735691),(3, 2, -60724513206254),(2, 1, -30384678414915),(1, 1, -30384678414915),(0, 1, -30395889320809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,30,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,50,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨9,38,[]⟩,⟨11,12,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩]
def batchB018 : List Choice := [⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB018)))⟩
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 24, 21822623916755530779225208439836922673988329965349558211533474300167767144374245905854141460867060185594139887802227009294854712792820692490202334682116846410519521207237825961597950048159017053683547086550237959021319513118906323215602166960054554541083843909375329079496254925160582123079149926502787030408784000588765031984831788384492040308306950072614308296599750531252172855792454045929865407144795213473209260746357085267935916184513547050127218130812797818907708751911424445103481038606050814207476976599034657872759871323427829774869694683513482797818875918793890595222522633339084609507136376146905705668286086117591371409958513629643160204843094915470329308853368769557025774118132788865505615021722936547384638197457797928672018311249391097106666263536423184093109951106231274343125792757891502380963324341528089223328815770182256631741608799504361827628990492)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 6, 2574418114756248437847889661049659330707115534067928191351021586854309170562729002685613114396809667342232377941738028308515404932099030259176311697828709028044440966716468163741580470871887925734843315340836892)] 1 31),(Sparse.frame 127 [(36028797018963968, 24, 21822623916755530779225208439836922673988329965349558211533474300167767144374245905854141460867060185594139887802227009294854712792820692490202334682116846410519521207237825961597950048159017053683547086550237959021319513118906323215602166960054554541083843909375329079496254925160582123079149926502787030408784000588765031984831788384492040308306950072614308296599750531252172855792454045929865407144795213473209260746357085267935916184513547050127218130812797818907708751911424445103481038606050814207476976599034657872759871323427829774869694683513482797818875918793890595222522633339084609507136376146905705668286086117591371409958513629643160204843094915470329308853368769557025774118132788865505615021722936547384638197457797928672018311249391097106666263536423184093109951106231274343125792757891502380963324341528089223328815770182256631741608799504361827628990492)] 5 545589792118799)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB018)))
end NOTTKernel.R00446

namespace NOTTKernel.R00446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,51],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00446

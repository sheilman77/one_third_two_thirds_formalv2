import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,23,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062201339559,[],[[38449038881740000,7,6,7],[30775480559130000,7,7,8],[16897535705260000000,1,9],[1394014619342000000000,5,8,9],[62201339560000000,1,0],[62201339560000000,1,1],[62201339560000000,1,2],[62201339560000000,1,3],[62201339560000000,1,4],[62201339560000000,1,5],[62201339560000000,1,6],[62201339560000000,1,7],[62201339560000000,1,8]]⟩
def wire : List Int := ((([10,2,-17245426173707,37,0,0,0,1745734776128,0,0,1,1,0,1739514642172,0,1,0,6220133956,2,1,1,1739514642172,0,1,0,6220133956,3,2,1,1733294508216,0,2,2,12440267912,1,12440267912,5,2,1,1733294508216,0,1,1,12440267912,7,3,1,1727074374260] ++ [0,2,5,18660401868,3,18660401868,9,2,1,1733294508216,0,1,1,12440267912,11,3,1,1727074374260,0,2,9,18660401868,3,18660401868,13,3,1,1727074374260,0,2,9,18660401868,5,18660401868,15,4,1,1720854240304,0,3,13,24880535824,11,24880535824,7,24880535824,23,4]) ++ ([1,3879793428944,0,1,7,-8610876218736,31,5,1,4829224156394,0,2,23,-4747153637250,15,-15541849580450,34,2,1,1733294508216,0,1,2,12440267912,35,3,1,1727074374260,0,2,34,18660401868,3,18660401868,39,4,1,1720854240304,0,2,35,24880535824,7,24880535824,43,4,1,1720854240304] ++ [0,2,35,24880535824,11,24880535824,47,5,1,1714634106348,0,3,43,31100669780,39,31100669780,15,31100669780,55,5,1,3873573294988,0,2,39,-10763595273420,23,31100669780,63,6,1,4823004022438,0,3,55,-5696584364700,47,-18650219496540,31,37320803736,95,6,1,22449272859,0,1,31,28840649301210])) ++ (([127,7,1,16229138903,0,2,95,43540937692,63,33647424184745,159,6,1,4825435285402,0,1,31,22733225952,191,7,1,4819215151446,0,2,159,43540937692,63,26522096944,223,7,1,18660401867,0,2,159,33647424184745,95,26522096944,255,8,1,12440267911,0,3,223,49761071648,191,38454199068280] ++ [127,30310967936,279,5,1,4163092112217,0,1,23,-1416493416365,287,6,1,5112522839667,0,2,279,-5696584364700,31,-1699792099638,311,6,1,4156871978261,0,2,279,37320803736,55,-1699792099638,319,7,1,5106302705711,0,3,311,-6646015092150,287,43540937692,63,-1983090782911,351,7,1,305747956132,0,2]) ++ ([287,33647424184745,95,-1983090782911,383,8,1,299527822176,0,3,351,49761071648,319,38454199068280,127,-2266389466184,415,7,1,5108733968675,0,2,287,26522096944,159,-1983090782911,447,8,1,5102513834719,0,3,415,49761071648,319,30310967936,191,-2266389466184,479,8,1,301959085140,0,3,415,38454199068280,351,30310967936] ++ [223,-2266389466184,511,9,1,295738951184,0,4,479,55981205604,447,43260973951815,383,34099838928,255,-2549688149457,959,9,1,4806774883535,0,1,447,2661650560656,1023,10,1,0,0,2,959,48067748835350,511,2957389511840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023],37,1023,-17245426173707,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1745734776128,0,13842554328331,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,1739514642172,0,13836334194375,[(0, 6220133956)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,1739514642172,0,13836334194375,[(0, 6220133956)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,1733294508216,0,13823893926463,[(2, 12440267912),(1, 12440267912)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1733294508216,0,13823893926463,[(1, 12440267912)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1727074374260,0,13805233524595,[(5, 18660401868),(3, 18660401868)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1733294508216,0,13823893926463,[(1, 12440267912)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1727074374260,0,13805233524595,[(9, 18660401868),(3, 18660401868)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1727074374260,0,13805233524595,[(9, 18660401868),(5, 18660401868)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1720854240304,0,13780352988771,[(13, 24880535824),(11, 24880535824),(7, 24880535824)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3879793428944,0,24575048931971,[(7, -8610876218736)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4829224156394,0,29322202569221,[(23, -4747153637250),(15, -15541849580450)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1733294508216,0,15509858625996,[(2, 12440267912)],[34,35,39,43,47,55,63,127,191,255,311,319,383,447,511,959,1023]⟩] [⟨13,1727074374260,0,15491198224128,[(34, 18660401868),(3, 18660401868)],[35,39,43,47,55,63,127,191,255,311,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1720854240304,0,15466317688304,[(35, 24880535824),(7, 24880535824)],[39,47,55,63,127,191,255,311,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1720854240304,0,15466317688304,[(35, 24880535824),(11, 24880535824)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1714634106348,0,15435217018524,[(43, 31100669780),(39, 31100669780),(15, 31100669780)],[47,63,127,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3873573294988,0,28388852150364,[(39, -10763595273420),(23, 31100669780)],[55,63,127,191,255,311,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4823004022438,0,34085436515064,[(55, -5696584364700),(47, -18650219496540),(31, 37320803736)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,22449272859,0,481553268011,[(31, 28840649301210)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,16229138903,0,438012330319,[(95, 43540937692),(63, 33647424184745)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4825435285402,0,34104886618776,[(31, 22733225952)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,4819215151446,0,38861900430663,[(159, 43540937692),(63, 26522096944)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,18660401867,0,457462434031,[(159, 33647424184745),(95, 26522096944)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,12440267911,0,407701362383,[(223, 49761071648),(191, 38454199068280),(127, 30310967936)],[255,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,4163092112217,0,30992090242461,[(23, -1416493416365)],[279,287,311,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,5112522839667,0,36688674607161,[(279, -5696584364700),(31, -1699792099638)],[287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,4156871978261,0,34799673326898,[(279, 37320803736),(55, -1699792099638)],[311,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5106302705711,0,41445688419048,[(311, -6646015092150),(287, 43540937692),(63, -1983090782911)],[319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,305747956132,0,3041250422416,[(287, 33647424184745),(95, -1983090782911)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,299527822176,0,2991489350768,[(351, 49761071648),(319, 38454199068280),(127, -2266389466184)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,5108733968675,0,41467569785724,[(287, 26522096944),(159, -1983090782911)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,5102513834719,0,46218363463655,[(415, 49761071648),(319, 30310967936),(191, -2266389466184)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,301959085140,0,3013370717444,[(415, 38454199068280),(351, 30310967936),(223, -2266389466184)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,295738951184,0,2957389511840,[(479, 55981205604),(447, 43260973951815),(383, 34099838928),(255, -2549688149457)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨35,4806774883535,0,48067748835350,[(447, 2661650560656)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨36,0,0,0,[(959, 48067748835350),(511, 2957389511840)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(36, 622, 4570021758430866),(35, 142, -4634075173277834),(34, 480, 958929631405800),(33, 72, -10514530313451),(32, 142, -5012029552890986),(31, 25, -845684516963961),(30, 142, -26530071871352),(29, 25, -57994810906909),(28, 66, -2336845454453640),(27, 12, -341937154902933),(26, 14, -470992892199981),(25, 3, -81706425015216),(24, 124, 172233991925263),(23, 22, -19087385091933),(22, 51, -1717158269372977),(21, 11, -353248935509175),(20, 51, -55325109033099),(19, 11, -36251858681337),(18, 40, -1365449168056174),(17, 9, -245044563402183),(16, 20, -343042483287340),(15, 6, -103099349004882),(14, 6, -103099349004882),(13, 3, -51624316109913),(12, 1, -17226765771839),(11, 11, -353499000994647),(10, 3, -77456944766121),(9, 8, -137465798673176),(8, 2, -34416210739942),(7, 3, -51624316109913),(6, 1, -17226765771839),(5, 3, -51624316109913),(4, 1, -17226765771839),(3, 2, -34453531543678),(2, 1, -17239206039751),(1, 1, -17239206039751),(0, 1, -17245426173707)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨9,17,[]⟩]
def batchB005 : List Choice := [⟨11,15,[]⟩,⟨13,15,[]⟩,⟨15,15,[]⟩,⟨23,3,[]⟩,⟨31,13,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,2,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨95,24,[]⟩,⟨127,3,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB017))⟩
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB017))
end NOTTKernel.R04116

namespace NOTTKernel.R04116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,23,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04116

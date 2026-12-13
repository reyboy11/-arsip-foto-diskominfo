const multer = require("multer");
const path = require("path");

const db = require("../config/database");



const storage = multer.diskStorage({


    destination:(req,file,cb)=>{


        cb(
            null,
            "src/uploads"
        );


    },


    filename:(req,file,cb)=>{


        cb(

            null,

            Date.now()
            +
            path.extname(
                file.originalname
            )

        );


    }


});



const upload = multer({

    storage

});





// ========================
// UPLOAD ARSIP
// ========================


exports.uploadArsip = [


upload.single("foto"),



async(req,res)=>{


try{



const {


judul,

jenis_kegiatan,

tanggal,

lokasi,

deskripsi


}=req.body;




if(!req.file){


return res.status(400).json({

message:
"Foto wajib dipilih"

});


}





const result = await db.query(

`

INSERT INTO arsip

(

judul,

jenis_kegiatan,

tanggal,

lokasi,

deskripsi,

nama_file,

path_file

)


VALUES

($1,$2,$3,$4,$5,$6,$7)


RETURNING *

`,

[


judul,

jenis_kegiatan,

tanggal,

lokasi,

deskripsi,

req.file.filename,

"uploads/"+req.file.filename


]


);





res.json({

message:
"Arsip berhasil disimpan",


data:
result.rows[0]


});




}catch(error){


res.status(500).json({

message:
error.message

});


}



}


];








// ========================
// GET ARSIP
// ========================


exports.getArsip = async(req,res)=>{


try{


const result = await db.query(

`

SELECT *

FROM arsip

ORDER BY id_arsip DESC


`

);



res.json(

result.rows

);



}catch(error){


res.status(500).json({

message:error.message

});


}


};







// ========================
// DELETE ARSIP
// ========================


exports.deleteArsip = async(req,res)=>{


try{


await db.query(

`

DELETE FROM arsip

WHERE id_arsip=$1

`,

[
req.params.id
]


);



res.json({

message:
"Arsip berhasil dihapus"

});



}catch(error){


res.status(500).json({

message:error.message

});


}


};

// ========================
// STATISTIK ARSIP
// ========================

exports.getStatistik = async(req,res)=>{


try{


const total = await db.query(

`
SELECT COUNT(*) 
FROM arsip
`

);



const bulan = await db.query(

`
SELECT COUNT(*)
FROM arsip

WHERE 
EXTRACT(
MONTH FROM tanggal
)
=
EXTRACT(
MONTH FROM CURRENT_DATE
)

AND

EXTRACT(
YEAR FROM tanggal
)
=
EXTRACT(
YEAR FROM CURRENT_DATE
)

`

);




res.json({

total_arsip:
total.rows[0].count,


arsip_bulan_ini:
bulan.rows[0].count


});



}catch(error){


res.status(500).json({

message:error.message

});


}


};
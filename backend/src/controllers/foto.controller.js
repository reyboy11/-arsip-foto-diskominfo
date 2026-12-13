const multer = require("multer");
const path = require("path");

const db = require("../config/database");




// ============================
// STORAGE
// ============================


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




// ============================
// UPLOAD FOTO
// ============================


exports.uploadFoto = [

    upload.single("foto"),



    async(req,res)=>{


        try{


            const {

                id_kegiatan

            } = req.body;




            if(!req.file){


                return res.status(400)
                .json({

                    message:
                    "Foto belum dipilih"

                });


            }





            const result =

            await db.query(


            `
            INSERT INTO foto

            (
                id_kegiatan,
                nama_file,
                path_file
            )


            VALUES

            ($1,$2,$3)


            RETURNING *

            `,



            [

                id_kegiatan,

                req.file.filename,

                `uploads/${req.file.filename}`

            ]


            );





            res.json({


                message:

                "Foto berhasil upload",



                data:

                result.rows[0]


            });





        }catch(error){



            res.status(500)
            .json({

                message:
                error.message

            });


        }



    }


];






// ============================
// GET FOTO
// ============================


exports.getFoto = async(req,res)=>{


    try{



        const result =

        await db.query(


        `

        SELECT

        foto.id_foto,

        foto.nama_file,

        foto.path_file,


        kegiatan.judul,

        kegiatan.tanggal,

        kegiatan.lokasi,

        kegiatan.kategori


        FROM foto


        JOIN kegiatan


        ON foto.id_kegiatan =
        kegiatan.id_kegiatan


        ORDER BY foto.id_foto DESC


        `


        );




        res.json(

            result.rows

        );




    }catch(error){



        res.status(500)
        .json({

            message:
            error.message

        });



    }



};
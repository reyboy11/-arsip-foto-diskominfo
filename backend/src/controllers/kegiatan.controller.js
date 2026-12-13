const db = require("../config/database");


// GET semua kegiatan

exports.getKegiatan = async(req,res)=>{

    try {

        const result = await db.query(
            `
            SELECT * 
            FROM kegiatan
            ORDER BY id_kegiatan DESC
            `
        );


        res.json(result.rows);


    } catch(error){

        res.status(500).json({
            message:error.message
        });

    }

};




// GET detail kegiatan

exports.getKegiatanById = async(req,res)=>{

    const {id}=req.params;


    try{

        const result = await db.query(
            `
            SELECT *
            FROM kegiatan
            WHERE id_kegiatan=$1
            `,
            [id]
        );


        res.json(result.rows[0]);


    }catch(error){

        res.status(500).json({
            message:error.message
        });

    }

};




// POST tambah kegiatan

exports.createKegiatan = async(req,res)=>{


    const {
        judul,
        tanggal,
        lokasi,
        kategori,
        deskripsi

    } = req.body;



    try{


        const result = await db.query(

        `
        INSERT INTO kegiatan
        (
            judul,
            tanggal,
            lokasi,
            kategori,
            deskripsi
        )

        VALUES
        ($1,$2,$3,$4,$5)

        RETURNING *
        `,

        [
            judul,
            tanggal,
            lokasi,
            kategori,
            deskripsi
        ]

        );


        res.json(result.rows[0]);


    }catch(error){

        res.status(500).json({
            message:error.message
        });

    }


};
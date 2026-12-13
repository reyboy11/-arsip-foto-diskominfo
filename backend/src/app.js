const express = require("express");
const cors = require("cors");
const path = require("path");

require("dotenv").config();


// database
require("./config/database");


const app = express();


// middleware

app.use(cors());

app.use(express.json());


// ===============================
// FOTO STATIC ACCESS
// ===============================

app.use(
    "/uploads",
    express.static(
        path.join(__dirname, "uploads")
    )
);



// ===============================
// ROUTES
// ===============================

const kegiatanRoute =
require("./routes/kegiatan.route");


const fotoRoute =
require("./routes/foto.route");



app.use(
    "/api/kegiatan",
    kegiatanRoute
);


app.use(
    "/api/foto",
    fotoRoute
);




// TEST API

app.get("/", (req,res)=>{


    res.json({

        message:
        "API Arsip Foto Aktif"

    });


});


const arsipRoute =
require("./routes/arsip.route");



app.use(

"/api/arsip",

arsipRoute

);

// SERVER

const PORT =
process.env.PORT || 3000;



app.listen(

    PORT,

    "0.0.0.0",

    ()=>{


        console.log(

            `Server berjalan di port ${PORT}`

        );


    }

);
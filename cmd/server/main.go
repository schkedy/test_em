package main

import (
	"database/sql"
	"fmt"
	"io"
	"log"
	"os"
	api "test-em/internal/app"
	db "test-em/internal/db"
	util "test-em/util"

	_ "github.com/lib/pq"
)

func main() {
	f, err := os.OpenFile("app.log", os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0666)
	if err != nil {
		log.Fatalf("error opening log file: %v", err)
	}
	log.SetOutput(io.MultiWriter(os.Stdout, f))

	conf, err := util.LoadConfig("./configs/")
	if err != nil {
		log.Fatal("cannot load config", err)
	}

	conn, err := sql.Open(conf.DB_DRIVER, conf.DB_SOURCE)
	if err != nil {
		log.Fatal("cannot connect to db:", err)
	}

	store := db.NewStore(conn)
	server, err := api.NewServer(conf, store)
	if err != nil {
		log.Fatal("Error while setting server", err)
	}

	err = server.Start(conf.SERVER_ADDRESS)
	fmt.Print(conf.SERVER_ADDRESS)
	if err != nil {
		log.Fatal("cannot start server:", err)
	}

	log.Printf("Server started")

}

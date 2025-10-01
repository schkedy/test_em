package app

import (
	db "test-em/internal/db"
	// token "simple_bank/token"
	util "test-em/util"

	"github.com/gin-gonic/gin"
)

type Server struct {
	store  db.Store
	router *gin.Engine
	config util.Config
}

func (server *Server) Start(address string) error {
	gin.SetMode(gin.DebugMode)
	return server.router.Run(address)
}

func NewServer(config util.Config, store db.Store) (*Server, error) {

	server := &Server{
		store:  store,
		config: config,
	}
	server.setupRouter()

	return server, nil
}

func (server *Server) setupRouter() {
	routes := NewApiHandleFunctions(server.store)
	router := NewRouter(routes)
	server.router = router
}

func errorResponse(err error) gin.H {
	return gin.H{"error": err.Error()}
}

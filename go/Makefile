.PHONY: create-go-container
create-go-container:
	docker run --name go-container -t -d -v .:/go/src golang:tip-alpine3.24
	docker exec go-container chown 1000:1000 -R /go 

.PHONY: start-go-container
start-go-container:
	docker start go-container
	docker exec -it go-container sh

#nodejs iamge we want application to run on
FROM node:22-alpine
#working directory to our container
WORKDIR /usr/src/app

#copy the package json file from to this working directory
COPY package*.json ./

# run npm install
RUN npm install

# We need to copy the file of our product two dots working directory
COPY . .

# We need to expose our port which is 3000
EXPOSE 3000

# we need to run the appliaction into our container
CMD  ["node","server.js"]

# build docker image docker build -t node-docker-k8s-tutorial .
# run docker image on local container
#docker run -p 3000:3000 -d node-docker-k8s-tutorial
# docker run -p 3000:3000 -d  name (-d: means in a detached mode)
# login t odocker hub docker login -u 
# create an image tag and tag agains my user name
#docker tag node-docker-k8s-tutorial datableed/node-docker-k8s-tutorial:1.0
# push to docker hub: docker push datableed/node-docker-k8s-tutorial:1.0
#docker login -u datableed . pwd=PAT from docker

# Deployment to kubernets

#kubectl create deployment node-docker-k8s-tutorial --image=datableed/node-docker-k8s-tutorial:1.0 --dry-run=client -o yaml > deployment.yaml
# kubectl apply deployment: kubectl apply -f deployment.yaml
#kubectl expose deployment node-docker-k8s-tutorial  --port=80 --target-port=3000  --type=LoadBalancer --dry-run=client -o yaml > service.yaml
#apply service: kubectl apply -f service.yaml
#connect to the loadbalancer  to connec to port
#minikube service node-docker-k8s-tutorial-service --url
#kubectl describe service,deployment
#Individual endpoint: kubectl get endpoints node-docker-k8s-tutorial-service

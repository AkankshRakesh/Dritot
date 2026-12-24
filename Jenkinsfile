pipeline{
    agent any
    stages{
        stage('checkout'){
            checkout scm
        }
        stage('Docker build'){
            sh '''
                docker build -t akankshrakesh/nodeapp .
            '''
        }
        stage('Docker run'){
            sh '''
                docker run --name node akankshrakesh/nodeapp
            '''
        }
    } 
}
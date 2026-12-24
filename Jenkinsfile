pipeline{
    agent any
    stages{
        stage('checkout'){
            steps{
                checkout scm
            }
        }
        stage('Docker build'){
            steps{
                sh '''
                    docker build -t akankshrakesh/nodeapp .
                '''
            }
        }
        stage('Docker run'){
            steps{
                sh '''
                    docker run --name node:v1 akankshrakesh/nodeapp -p 3000:3000
                '''
            }
        }
    } 
}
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
                    docker run --name node akankshrakesh/nodeapp --port 3000:3000
                '''
            }
        }
    } 
}
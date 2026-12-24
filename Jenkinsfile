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
                    sudo docker build -t akankshrakesh/nodeapp .
                '''
            }
        }
        stage('Docker run'){
            steps{
                sh '''
                    sudo docker run --name node akankshrakesh/nodeapp
                '''
            }
        }
    } 
}
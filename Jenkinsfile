pipeline{
    agent any

    triggers {
        githubPush()
    }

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
                    docker run --name nodeapp -d -p 3000:3000 akankshrakesh/nodeapp
                '''
            }
        }
    } 
}
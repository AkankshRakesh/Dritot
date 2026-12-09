pipeline{
    agent any
    environment{
        IMAGE = "akankshrakesh/nodeNginx:latest"
    }

    stages{
        stage('checkout'){
            steps{
                sh 'checkout scm'
            }
        }
        stage("scan repo"){
            steps{
                sh '''
                    trivy fs --exit-code 1 --severity CRITICAL, HIGH .
                '''
            }
        }
        stage('build'){
            steps{
                sh '''
                    docker build -t ${IMAGE} .
                '''
            }
        }
        stage('scan image'){
            steps{
                sh '''
                    trivy image --exit-code 1 --severity HIGH, CRITICAL ${IMAGE}
                '''
            }
        }
        stage('Run'){
            steps{
                sh '''
                    docker run -p 80:80 --name app ${IMAGE}
                '''
            }
        }
    }
}
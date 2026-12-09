pipeline{
    agent any
    environment{
        IMAGE = "akankshrakesh/nodenginx:latest"
    }

    stages{
        stage('checkout'){
            steps{
                checkout scm
            }
        }
        stage("scan repo"){
            steps{
                sh '''
                    trivy fs --exit-code 0 --severity CRITICAL,HIGH .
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
                    trivy image --exit-code 0 --severity HIGH,CRITICAL ${IMAGE}
                '''
            }
        }
        stage('Run'){
            steps{
                sh '''
                    docker run -p 3000:3000 --name app ${IMAGE}
                '''
            }
        }
    }
}
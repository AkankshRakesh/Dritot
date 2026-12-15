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
        stage('Credential Test') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'doc',
                        usernameVariable: 'U',
                        passwordVariable: 'P'
                    )
                ]) {
                    sh 'test -n "$U" && test -n "$P"'
                    echo 'Credentials successfully loaded'
                }
            }
        }
        stage("Push"){
            steps{
                withCredentials([
                    usernamePassword(
                        credentialsId: "doc",
                        usernameVariable: "USER",
                        passwordVariable: "PASS"
                    )
                ]){
                    sh '''
                        echo ${PASS} | docker login -u ${USER} --password-stdin
                        docker push ${IMAGE}
                    '''
                }
            }
        }
        stage("K8 run"){
            steps{
                sh '''
                    kubectl apply -f deployment.yaml
                    kubectl apply -f service.yaml
                '''
            }
        }
        // stage('Run'){
        //     steps{
        //         sh '''
        //             docker run -p 3000:3000 --name app ${IMAGE}
        //         '''
        //     }
        // }
    }
}
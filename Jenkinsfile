pipeline{
    agent any
    triggers { githubPush() }
    stages{
        // stage('checkout'){
        //     steps{
        //         checkout scm
        //     }
        // }
        stage('build'){
            steps{
                sh 'docker build -t app .'
            }
        }
        stage('Run'){
            steps{
                sh 'docker run -d -p 5001:5000 app'
            }
        }
    }

    // post{
    //     success { echo "Succesfull"}
    //     failure { echo "Failed"}
    // }
}
pipeline{
    stages{
        stage('checkout'){
            checkout scm
        }
        stage('Docker build'){
            ssh '''
                docker build -t akankshrakesh/nodeapp .
            '''
        }
        stage('Docker run'){
            ssh '''
                docker run --name node akankshrakesh/nodeapp
            '''
        }
    } 
}